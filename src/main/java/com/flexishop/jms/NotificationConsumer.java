package com.flexishop.jms;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.flexishop.order.model.Order;
import com.flexishop.util.FreeMarkerUtil;

import javax.jms.*;
import org.apache.activemq.ActiveMQConnectionFactory;

import java.util.HashMap;
import java.util.Map;

public class NotificationConsumer {

    public static void startConsumer() {

        try {
            ConnectionFactory factory =
                    new ActiveMQConnectionFactory("tcp://localhost:61616");

            Connection connection = factory.createConnection();
            connection.start();

            Session session =
                    connection.createSession(false, Session.CLIENT_ACKNOWLEDGE);

            Destination destination = session.createQueue("notification.queue");

            MessageConsumer consumer = session.createConsumer(destination);

            ObjectMapper mapper = new ObjectMapper();

            consumer.setMessageListener(msg -> {
                TextMessage textMessage = (TextMessage) msg;

                try {
                    String json = textMessage.getText();

                    Order order = mapper.readValue(json, Order.class);

                    // ================= EMAIL TEMPLATE =================
                    Map<String, Object> data = new HashMap<>();
                    data.put("userName", order.getUser().getName());
                    data.put("productName", order.getProduct().getName());
                    data.put("price", order.getProduct().getPrice());
                    data.put("status", order.getStatus());

                    String message = FreeMarkerUtil.generateTemplate(data);

                    System.out.println("EMAIL SENT:");
                    System.out.println(message);

                    // ✅ acknowledge after successful processing
                    msg.acknowledge();

                } catch (Exception e) {

                    try {
                        int retryCount = 0;

                        if (textMessage.propertyExists("retryCount")) {
                            retryCount = textMessage.getIntProperty("retryCount");
                        }

                        retryCount++;

                        // ✅ Bug 3 fixed - close connection after retry/DLQ
                        ConnectionFactory factory2 =
                                new ActiveMQConnectionFactory("tcp://localhost:61616");
                        Connection connection2 = factory2.createConnection();
                        connection2.start();
                        Session session2 =
                                connection2.createSession(false, Session.AUTO_ACKNOWLEDGE);

                        if (retryCount <= 3) {

                            System.out.println("Retrying... Attempt " + retryCount);

                            Destination retryQueue = session2.createQueue("notification.queue");
                            MessageProducer producer = session2.createProducer(retryQueue);

                            TextMessage retryMsg =
                                    session2.createTextMessage(textMessage.getText());
                            retryMsg.setIntProperty("retryCount", retryCount);
                            producer.send(retryMsg);

                        } else {

                            System.out.println("Max retries reached. Sending to DLQ...");

                            Destination dlq = session2.createQueue("notification.dlq");
                            MessageProducer producer = session2.createProducer(dlq);
                            producer.send(textMessage);
                        }

                        connection2.close(); // ✅ close connection

                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }
                }
            });

            System.out.println("Notification Consumer running...");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
