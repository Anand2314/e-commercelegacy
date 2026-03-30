package com.flexishop.notification;

public class EmailService {

    public static void sendEmail(String to, String content) {

        System.out.println("\n===== EMAIL SENT =====");
        System.out.println("To: " + to);
        System.out.println("Content:\n" + content);
        System.out.println("======================\n");
    }
}