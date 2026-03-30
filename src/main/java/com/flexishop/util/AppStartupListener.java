package com.flexishop.util;


import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

import com.flexishop.jms.OrderConsumer;
import com.flexishop.jms.NotificationConsumer;
import com.flexishop.jms.OrderStatusConsumer;
import com.flexishop.jms.ProductApprovalConsumer;

public class AppStartupListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {

        System.out.println("Starting JMS Consumers...");

        OrderConsumer.startConsumer();
        NotificationConsumer.startConsumer();
        OrderStatusConsumer.startConsumer();
        ProductApprovalConsumer.startConsumer();

        System.out.println("JMS Consumers Started...");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}