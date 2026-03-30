package com.flexishop.jms;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.flexishop.order.model.Order;
import org.apache.activemq.ActiveMQConnectionFactory;

import javax.jms.*;

public class OrderStatusProducer {

    public static void sendStatusUpdate(Order order) {
        try {
            ConnectionFactory factory = new ActiveMQConnectionFactory("tcp://localhost:61616");
            Connection connection = factory.createConnection();
            connection.start();

            Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Destination queue = session.createQueue("order.status.queue");
            MessageProducer producer = session.createProducer(queue);

            ObjectMapper mapper = new ObjectMapper();
            String json = mapper.writeValueAsString(order);

            TextMessage message = session.createTextMessage(json);
            message.setStringProperty("status", order.getStatus());
            producer.send(message);

            connection.close();
            System.out.println("Order status update sent to queue: " + order.getStatus());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
