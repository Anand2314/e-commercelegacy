package com.flexishop.order.service;

import com.flexishop.jms.OrderProducer;
import com.flexishop.order.dao.OrderDao;
import com.flexishop.order.model.Order;
import com.flexishop.product.dao.ProductDao;
import com.flexishop.product.model.Product;
import com.flexishop.user.dao.UserDao;
import com.flexishop.user.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class OrderService {

    private OrderDao orderDao = new OrderDao();


    private UserDao userDao = new UserDao();

        private ProductDao productDao = new ProductDao();
    public void placeOrder(Order order) {
        orderDao.save(order);
    }

    public List<Order> getAllOrders() {
        return orderDao.getAllOrders();
    }
    public List<Order> getOrdersByUserId(int userId) {
        return orderDao.getOrdersByUserId(userId);
    }

    public Order getOrderById(int id) {
        return orderDao.getOrderById(id);
    }
    public void placeOrder(int productId, int userId) {
        User user = userDao.getById(userId);
        Product product = productDao.getById(productId);

        if (product.getStock() != null && product.getStock() > 0) {
            product.setStock(product.getStock() - 1);
            productDao.save(product);
        }

        Order order = new Order();
        order.setUser(user);
        order.setProduct(product);
        order.setOrderDate(new java.util.Date());
        order.setStatus("PLACED");

        orderDao.save(order);
    }

    public void updateOrder(Order order) {
        orderDao.update(order);
    }

    public void cancelOrder(int orderId, int userId) {
        Order order = orderDao.getOrderById(orderId);
        if (order != null && order.getUser().getId() == userId
                && "PLACED".equalsIgnoreCase(order.getStatus())) {
            orderDao.cancelOrder(orderId);
        }
    }

}