package com.flexishop.jms;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.flexishop.order.model.Order;
import com.flexishop.order.dao.OrderDao;

import javax.jms.*;
import org.apache.activemq.ActiveMQConnectionFactory;

public class OrderConsumer {

    public static void startConsumer() {

        try {
            ConnectionFactory factory =
                    new ActiveMQConnectionFactory("tcp://localhost:61616");

            Connection connection = factory.createConnection();
            connection.start();

            Session session =
                    connection.createSession(false, Session.AUTO_ACKNOWLEDGE);

            Destination destination = session.createQueue("order.queue");

            MessageConsumer consumer = session.createConsumer(destination);

            ObjectMapper mapper = new ObjectMapper();
            OrderDao orderDao = new OrderDao();

            consumer.setMessageListener(msg -> {
                try {
                    if (msg instanceof TextMessage) {

                        String json = ((TextMessage) msg).getText();

                        Order order = mapper.readValue(json, Order.class);

                        // SAVE ORDER
                        orderDao.save(order);

                        System.out.println("Order saved from queue!");

                        // SEND TO NOTIFICATION QUEUE
                        ConnectionFactory factory2 =
                                new ActiveMQConnectionFactory("tcp://localhost:61616");

                        Connection connection2 = factory2.createConnection();
                        connection2.start();

                        Session session2 =
                                connection2.createSession(false, Session.AUTO_ACKNOWLEDGE);

                        Destination notificationQueue =
                                session2.createQueue("notification.queue");

                        MessageProducer producer =
                                session2.createProducer(notificationQueue);

                        TextMessage notificationMsg =
                                session2.createTextMessage(json);

                        producer.send(notificationMsg);

                        System.out.println("Notification pushed to queue!");

                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            });

            System.out.println("Order Consumer running...");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}