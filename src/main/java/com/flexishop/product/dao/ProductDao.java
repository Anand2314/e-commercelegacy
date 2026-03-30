package com.flexishop.product.dao;

import com.flexishop.product.model.Product;
import com.flexishop.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class ProductDao {

    // SAVE or UPDATE
    public void save(Product product) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.saveOrUpdate(product);

            transaction.commit();

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }

    // GET ALL
    public List<Product> getAllProducts() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from Product where deleted = false", Product.class).list();
        }
    }

    // GET BY ID
    public Product getById(int id) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(Product.class, id);
        }
    }

    // SOFT DELETE
    public void delete(int id) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Product product = session.get(Product.class, id);
            if (product != null) {
                product.setDeleted(true);
                session.update(product);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }
    public List<Product> searchByName(String keyword) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where name like :key and deleted = false", Product.class)
                    .setParameter("key", "%" + keyword + "%")
                    .list();
        }
    }

    // ALL PRODUCTS PAGINATION
    public List<Product> getProductsPaginated(int page, int size) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where deleted = false order by id desc", Product.class)
                    .setFirstResult((page - 1) * size)
                    .setMaxResults(size)
                    .list();
        }
    }
    // APPROVED PRODUCTS PAGINATION
    public List<Product> getApprovedProductsPaginated(int page, int size) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where status='approved' and deleted = false order by id desc",
                            Product.class)
                    .setFirstResult((page - 1) * size)
                    .setMaxResults(size)
                    .list();
        }
    }
    public List<Product> getApprovedProducts(){
        try(Session session= HibernateUtil.getSessionFactory().openSession()){
            return session.createQuery(
                            "from Product where status = 'approved' and deleted = false", Product.class)
                    .list();
        }
    }
    public List<Product> getPendingProducts() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where status='pending' and deleted = false", Product.class)
                    .list();
        }
    }

    public List<Product> getProductsBySupplierIdPaginated(int supplierId, int page, int size) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where supplierId = :sid and deleted = false order by id desc", Product.class)
                    .setParameter("sid", supplierId)
                    .setFirstResult((page - 1) * size)
                    .setMaxResults(size)
                    .list();
        }
    }

    public long countBySupplier(int supplierId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "select count(*) from Product where supplierId = :sid and deleted = false", Long.class)
                    .setParameter("sid", supplierId)
                    .uniqueResult();
        }
    }

    public List<String> getDistinctCategories() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "select distinct category from Product where deleted = false and category is not null", String.class)
                    .list();
        }
    }

    public List<Product> getProductsPaginatedByCategory(String category, int page, int size) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where deleted = false and category = :cat order by id desc", Product.class)
                    .setParameter("cat", category)
                    .setFirstResult((page - 1) * size)
                    .setMaxResults(size)
                    .list();
        }
    }

    public long countByCategory(String category) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "select count(*) from Product where deleted = false and category = :cat", Long.class)
                    .setParameter("cat", category)
                    .uniqueResult();
        }
    }

    public List<Product> getApprovedProductsPaginatedByCategory(String category, int page, int size) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where status='approved' and deleted = false and category = :cat order by id desc", Product.class)
                    .setParameter("cat", category)
                    .setFirstResult((page - 1) * size)
                    .setMaxResults(size)
                    .list();
        }
    }

    public long countApprovedByCategory(String category) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "select count(*) from Product where status='approved' and deleted = false and category = :cat", Long.class)
                    .setParameter("cat", category)
                    .uniqueResult();
        }
    }

    public List<Product> getSupplierProductsPaginatedByCategory(int supplierId, String category, int page, int size) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "from Product where supplierId = :sid and deleted = false and category = :cat order by id desc", Product.class)
                    .setParameter("sid", supplierId)
                    .setParameter("cat", category)
                    .setFirstResult((page - 1) * size)
                    .setMaxResults(size)
                    .list();
        }
    }

    public long countSupplierByCategory(int supplierId, String category) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "select count(*) from Product where supplierId = :sid and deleted = false and category = :cat", Long.class)
                    .setParameter("sid", supplierId)
                    .setParameter("cat", category)
                    .uniqueResult();
        }
    }

}