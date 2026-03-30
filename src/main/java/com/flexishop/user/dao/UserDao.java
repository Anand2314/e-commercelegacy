package com.flexishop.user.dao;

import com.flexishop.user.model.User;
import com.flexishop.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class UserDao {


    public  void save(User user){
        Transaction transaction=null;
        try(Session session= HibernateUtil.getSessionFactory().openSession()){
            transaction=session.beginTransaction();

            session.save(user);

            transaction.commit();

        }catch (Exception e){
            if(transaction!=null){
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    public List<User> getAllUsers() {
        try(Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from User", User.class).list();
        }
    }

    public void deleteUserByEmail(int id){

        Transaction transaction=null;
        try(Session session= HibernateUtil.getSessionFactory().openSession()){

            transaction =  session.beginTransaction();
            User user = session.get(User.class, id);
            if(user != null){
                session.delete(user);
            }
            transaction.commit();

        }catch (Exception e){
            if(transaction!=null){
                transaction.rollback();
            }
            e.printStackTrace();
        }

    }

    public User getById(int id){

        try (Session session= HibernateUtil.getSessionFactory().openSession()){

            return session.get(User.class, id);

        }
    }

    public User findByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from User where email = :email", User.class)
                    .setParameter("email", email)
                    .uniqueResult();
        }
    }

    public void update(User user) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.update(user);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }
}
