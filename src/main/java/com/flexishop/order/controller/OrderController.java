package com.flexishop.order.controller;

import com.flexishop.jms.OrderProducer;
import com.flexishop.jms.OrderStatusConsumer;
import com.flexishop.jms.OrderStatusProducer;
import com.flexishop.order.model.Order;
import com.flexishop.order.service.OrderService;
import com.flexishop.product.model.Product;
import com.flexishop.product.service.ProductService;
import com.flexishop.user.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.Date;

@Controller
@RequestMapping("/orders")
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private ProductService productService;

    // Place Order
    @GetMapping("/place")
    public String placeOrder(@RequestParam("productId") int productId,
                             HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        Product product = productService.getProductById(productId);

        Order order = new Order();
        order.setUser(user);
        order.setProduct(product);
        order.setOrderDate(new Date());
        order.setStatus("placed");

        OrderProducer.sendOrder(order);

        return "redirect:/orders/list";
    }

    @GetMapping("/list")
    public String listOrders(Model model, HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            model.addAttribute("orders", orderService.getAllOrders());
        } else {
            model.addAttribute("orders",
                    orderService.getOrdersByUserId(user.getId()));
        }

        return "order-list";
    }

    @GetMapping("/updateStatus")
    public String updateOrderStatus(@RequestParam("id") int id,
                                    @RequestParam("status") String status,
                                    HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        // Only ADMIN can update
        if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/orders/list";
        }

        Order order = orderService.getOrderById(id);
        order.setStatus(status);
        orderService.updateOrder(order);

        // generate PDF directly when DELIVERED
        if ("delivered".equalsIgnoreCase(status)) {
            try {
                java.util.Map<String, Object> data = new java.util.HashMap<>();
                data.put("userName", order.getUser().getName());
                data.put("productName", order.getProduct().getName());
                data.put("price", order.getProduct().getPrice());
                data.put("status", status);
                data.put("orderDate", new Date().toString());

                String invoicePath = com.flexishop.util.FreeMarkerUtil.generatePdfInvoice(data);
                System.out.println("Invoice generated at: " + invoicePath);

                if (invoicePath != null) {
                    order.setInvoicePath(invoicePath);
                    orderService.updateOrder(order);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        return "redirect:/orders/list";
    }

    @PostMapping("/placeAjax")
    @ResponseBody
    public String placeOrderAjax(@RequestParam("productId") int productId,
                                 HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "ERROR: Not logged in";
        }

        orderService.placeOrder(productId, user.getId());

        return "SUCCESS";
    }

    @GetMapping("/cancel")
    public String cancelOrder(@RequestParam("id") int id, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        orderService.cancelOrder(id, user.getId());
        return "redirect:/orders/list";
    }

    @GetMapping("/detail")
    public String orderDetail(@RequestParam("id") int id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        Order order = orderService.getOrderById(id);
        if (!"ADMIN".equalsIgnoreCase(user.getRole()) && order.getUser().getId() != user.getId()) {
            return "redirect:/orders/list";
        }
        model.addAttribute("order", order);
        return "order-detail";
    }

    @GetMapping("/downloadInvoice")
    public void downloadInvoice(@RequestParam("id") int id,
                                HttpServletResponse response) throws Exception {
        Order order = orderService.getOrderById(id);

        if (order.getInvoicePath() == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invoice not found");
            return;
        }

        java.io.File file = new java.io.File(order.getInvoicePath());
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=invoice_" + id + ".pdf");

        java.nio.file.Files.copy(file.toPath(), response.getOutputStream());
        response.getOutputStream().flush();
    }

}