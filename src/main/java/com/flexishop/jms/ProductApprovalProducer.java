package com.flexishop.jms;

import org.apache.activemq.ActiveMQConnectionFactory;
import javax.jms.*;

public class ProductApprovalProducer {

    public static void sendApproval(int productId, String supplierEmail) {
        try {
            ConnectionFactory factory = new ActiveMQConnectionFactory("tcp://localhost:61616");
            Connection connection = factory.createConnection();
            connection.start();

            Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Destination queue = session.createQueue("product.approval.queue");
            MessageProducer producer = session.createProducer(queue);

            TextMessage message = session.createTextMessage();
            message.setText("Product " + productId + " approved. Notify: " + supplierEmail);
            producer.send(message);

            connection.close();
            System.out.println("Approval message sent to product.approval.queue");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
