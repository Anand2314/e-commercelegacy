package com.flexishop.jms;

import org.apache.activemq.ActiveMQConnectionFactory;
import javax.jms.*;

public class ProductApprovalConsumer {

    public static void startConsumer() {
        try {
            ConnectionFactory factory = new ActiveMQConnectionFactory("tcp://localhost:61616");
            Connection connection = factory.createConnection();
            connection.start();

            Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Destination queue = session.createQueue("product.approval.queue");
            MessageConsumer consumer = session.createConsumer(queue);

            consumer.setMessageListener(msg -> {
                try {
                    TextMessage textMessage = (TextMessage) msg;
                    System.out.println("SUPPLIER NOTIFIED: " + textMessage.getText());
                    // call EmailService here if needed
                } catch (Exception e) {
                    e.printStackTrace();
                }
            });

            System.out.println("Product Approval Consumer running...");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
