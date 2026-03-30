package com.flexishop.order.dao;

import com.flexishop.order.model.Order;
import com.flexishop.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class OrderDao {

    // SAVE ORDER
    public void save(Order order) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.save(order);

            transaction.commit();

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }

    public List<Order> getAllOrders() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Order o join fetch o.user join fetch o.product", Order.class).list();
        }
    }

    public List<Order> getOrdersByUserId(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Order o join fetch o.user join fetch o.product where o.user.id = :uid", Order.class)
                    .setParameter("uid", userId)
                    .list();
        }
    }
    public void update(Order order) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.createQuery(
                "update Order set status = :status, invoicePath = :invoicePath where id = :id")
                .setParameter("status", order.getStatus())
                .setParameter("invoicePath", order.getInvoicePath())
                .setParameter("id", order.getId())
                .executeUpdate();
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }
    public Order getOrderById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Order o join fetch o.user join fetch o.product where o.id = :id", Order.class)
                    .setParameter("id", id)
                    .uniqueResult();
        }
    }

    public void cancelOrder(int id) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Order order = session.get(Order.class, id);
            if (order != null) {
                order.setStatus("CANCELLED");
                session.update(order);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

}