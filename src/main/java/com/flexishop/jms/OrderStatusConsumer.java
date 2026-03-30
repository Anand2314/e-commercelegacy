package com.flexishop.jms;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.flexishop.order.dao.OrderDao;
import com.flexishop.order.model.Order;
import com.flexishop.util.FreeMarkerUtil;
import org.apache.activemq.ActiveMQConnectionFactory;

import javax.jms.*;
import java.util.HashMap;
import java.util.Map;

public class OrderStatusConsumer {

    public static void startConsumer() {
        try {
            ConnectionFactory factory = new ActiveMQConnectionFactory("tcp://localhost:61616");
            Connection connection = factory.createConnection();
            connection.start();

            Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Destination queue = session.createQueue("order.status.queue");
            MessageConsumer consumer = session.createConsumer(queue);

            ObjectMapper mapper = new ObjectMapper();

            consumer.setMessageListener(msg -> {
                try {
                    TextMessage textMessage = (TextMessage) msg;
                    Order order = mapper.readValue(textMessage.getText(), Order.class);

                    Map<String, Object> data = new HashMap<>();
                    data.put("userName", order.getUser().getName());
                    data.put("productName", order.getProduct().getName());
                    data.put("price", order.getProduct().getPrice());
                    data.put("status", order.getStatus());
                    data.put("orderDate", new java.util.Date().toString());

                    // send status notification for all statuses
                    String notification = FreeMarkerUtil.generateStatusTemplate(data);
                    System.out.println("ORDER STATUS NOTIFICATION [" + order.getStatus() + "]:");
                    System.out.println(notification);

                    // generate PDF invoice only when DELIVERED
                    if ("DELIVERED".equalsIgnoreCase(order.getStatus())) {
                        data.put("orderDate", new java.util.Date().toString());
                        String invoicePath = FreeMarkerUtil.generatePdfInvoice(data);

                        // save invoice path to DB
                        if (invoicePath != null) {
                            OrderDao orderDao = new OrderDao();
                            Order dbOrder = orderDao.getOrderById(order.getId());
                            dbOrder.setInvoicePath(invoicePath);
                            orderDao.update(dbOrder);
                        }
                    }


                } catch (Exception e) {
                    e.printStackTrace();
                }
            });


            System.out.println("Order Status Consumer running...");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
