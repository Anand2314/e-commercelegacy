package com.flexishop.jms;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.flexishop.order.model.Order;
import javax.jms.*;
import org.apache.activemq.ActiveMQConnectionFactory;

public class OrderProducer {

    public static void sendOrder(Order order) {

        try {
            ObjectMapper mapper = new ObjectMapper();
            String json = mapper.writeValueAsString(order);

            ConnectionFactory factory =
                    new ActiveMQConnectionFactory("tcp://localhost:61616");

            Connection connection = factory.createConnection();
            connection.start();

            Session session =
                    connection.createSession(false, Session.AUTO_ACKNOWLEDGE);

            Destination destination = session.createQueue("order.queue");

            MessageProducer producer = session.createProducer(destination);

            TextMessage msg = session.createTextMessage(json);

            producer.send(msg);

            System.out.println("Sent JSON: " + json);

            session.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}