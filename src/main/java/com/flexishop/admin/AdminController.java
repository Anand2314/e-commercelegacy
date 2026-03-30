package com.flexishop.admin;

import com.flexishop.order.model.Order;
import com.flexishop.product.model.Product;
import com.flexishop.product.service.ProductService;
import com.flexishop.order.service.OrderService;
import com.flexishop.user.model.User;
import com.flexishop.user.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;

@Controller
public class AdminController {

    @Autowired
    private ProductService productService;

    @Autowired
    private OrderService orderService;

    @Autowired
    private UserService userService;

    @GetMapping("/admin/dashboard")
    public String dashboard(Model model, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/users/login";
        }

        List<Order> orders = orderService.getAllOrders();
        List<Product> products = productService.getAllProducts();

        // order status counts for chart
        Map<String, Integer> orderStatusMap = new LinkedHashMap<>();
        orderStatusMap.put("PLACED", 0);
        orderStatusMap.put("SHIPPED", 0);
        orderStatusMap.put("DELIVERED", 0);
        orderStatusMap.put("CANCELLED", 0);
        for (Order o : orders) {
            String s = o.getStatus().toUpperCase();
            orderStatusMap.put(s, orderStatusMap.getOrDefault(s, 0) + 1);
        }

        // products by category for chart
        Map<String, Integer> categoryMap = new LinkedHashMap<>();
        for (Product p : products) {
            String cat = p.getCategory() != null ? p.getCategory() : "Uncategorized";
            categoryMap.put(cat, categoryMap.getOrDefault(cat, 0) + 1);
        }

        model.addAttribute("totalProducts", products.size());
        model.addAttribute("pendingProducts", productService.getPendingProducts().size());
        model.addAttribute("totalOrders", orders.size());
        model.addAttribute("totalUsers", userService.getAllUser().size());
        model.addAttribute("orderStatusMap", orderStatusMap);
        model.addAttribute("categoryMap", categoryMap);

        return "admin-dashboard";
    }

    @GetMapping("/admin/exportOrders")
    public void exportOrders(HttpServletResponse response, HttpSession session) throws Exception {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) return;

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=orders.csv");

        PrintWriter writer = response.getWriter();
        writer.println("Order ID,Customer,Product,Price,Order Date,Status");
        for (Order o : orderService.getAllOrders()) {
            writer.println(o.getId() + "," + o.getUser().getName() + "," +
                    o.getProduct().getName() + "," + o.getProduct().getPrice() + "," +
                    o.getOrderDate() + "," + o.getStatus());
        }
        writer.flush();
    }

    @GetMapping("/admin/exportUsers")
    public void exportUsers(HttpServletResponse response, HttpSession session) throws Exception {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) return;

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=users.csv");

        PrintWriter writer = response.getWriter();
        writer.println("User ID,Name,Email,Role");
        for (User u : userService.getAllUser()) {
            writer.println(u.getId() + "," + u.getName() + "," + u.getEmail() + "," + u.getRole());
        }
        writer.flush();
    }

    @GetMapping("/admin/registerAdmin")
    public String showAdminRegisterForm(Model model, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
            return "redirect:/users/login";
        }
        model.addAttribute("user", new User());
        return "admin-register";
    }

    @PostMapping("/admin/saveAdmin")
    public String saveAdmin(@ModelAttribute User user, HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
            return "redirect:/users/login";
        }
        user.setRole("admin");
        boolean saved = userService.saveUser(user);
        if (!saved) {
            model.addAttribute("error", "Email already registered");
            return "admin-register";
        }
        return "redirect:/admin/dashboard";
    }

}