package com.flexishop.util;

import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;
import freemarker.template.Configuration;
import freemarker.template.Template;

import java.io.FileOutputStream;
import java.io.StringWriter;
import java.util.Map;

public class FreeMarkerUtil {

    public static String generateTemplate(Map<String, Object> data) {

        try {
            Configuration config = new Configuration(Configuration.VERSION_2_3_32);
            config.setClassForTemplateLoading(FreeMarkerUtil.class, "/templates");

            Template template = config.getTemplate("order-confirmation.ftl");
            System.out.println("Template loaded successfully");

            StringWriter writer = new StringWriter();
            template.process(data, writer);

            return writer.toString();

        } catch (Exception e) {

                System.out.println("FTL ERROR OCCURRED:");
                e.printStackTrace();

        }

        return null;
    }

    public static String generateStatusTemplate(Map<String, Object> data) {

        try {
            Configuration config = new Configuration(Configuration.VERSION_2_3_32);
            config.setClassForTemplateLoading(FreeMarkerUtil.class, "/templates");

            Template template = config.getTemplate("order-status.ftl");

            StringWriter writer = new StringWriter();
            template.process(data, writer);

            return writer.toString();

        } catch (Exception e) {
            System.out.println("FTL STATUS ERROR:");
            e.printStackTrace();
        }

        return null;
    }

    public static String generateXmlTemplate(Map<String, Object> data) {

        try {
            Configuration cfg = new Configuration(Configuration.VERSION_2_3_31);

            cfg.setClassForTemplateLoading(FreeMarkerUtil.class,
                    "/templates");


            Template template = cfg.getTemplate("invoice.ftl");

            StringWriter writer = new StringWriter();
            template.process(data, writer);

            return writer.toString();

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
    public static String generatePdfInvoice(Map<String, Object> data) {
        try {
            Configuration config = new Configuration(Configuration.VERSION_2_3_32);
            config.setClassForTemplateLoading(FreeMarkerUtil.class, "/templates");

            Template template = config.getTemplate("invoice.ftl");
            StringWriter writer = new StringWriter();
            template.process(data, writer);
            String content = writer.toString();

            String filePath = System.getProperty("user.home") + "/invoices/invoice_" + System.currentTimeMillis() + ".pdf";
            new java.io.File(System.getProperty("user.home") + "/invoices").mkdirs();

            Document document = new Document();
            PdfWriter.getInstance(document, new FileOutputStream(filePath));
            document.open();
            document.add(new Paragraph(content));
            document.close();

            System.out.println("PDF Invoice generated: " + filePath);
            return filePath;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }


}