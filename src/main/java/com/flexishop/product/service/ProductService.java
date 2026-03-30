package com.flexishop.product.service;

import com.flexishop.product.dao.ProductDao;
import com.flexishop.product.model.Product;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    private ProductDao productDao = new ProductDao();

    // Save or Update
    public void saveProduct(Product product) {
        productDao.save(product);
    }

    // Get all products
    public List<Product> getAllProducts() {
        return productDao.getAllProducts();
    }

    // Get product by id
    public Product getProductById(int id) {
        return productDao.getById(id);
    }

    // Delete product
    public void deleteProduct(int id) {
        productDao.delete(id);
    }


    // search for product
    public List<Product> searchProducts(String keyword) {
        return productDao.searchByName(keyword);
    }
    public List<Product> getPaginatedProducts(int page, int size) {
        return productDao.getProductsPaginated(page, size);
    }

    public List<Product> getApprovedProductsPaginated(int page, int size) {
        return productDao.getApprovedProductsPaginated(page, size);
    }
    // get approced products

    public List<Product> getApprovedProducts() {
        return productDao.getApprovedProducts();
    }
    public List<Product> getPendingProducts() {
        return productDao.getPendingProducts();
    }

    public List<Product> getProductsBySupplierIdPaginated(int supplierId, int page, int size) {
        return productDao.getProductsBySupplierIdPaginated(supplierId, page, size);
    }

    public long countBySupplier(int supplierId) {
        return productDao.countBySupplier(supplierId);
    }

    public List<String> getDistinctCategories() {
        return productDao.getDistinctCategories();
    }

    public List<Product> getProductsPaginatedByCategory(String category, int page, int size) {
        return productDao.getProductsPaginatedByCategory(category, page, size);
    }

    public long countByCategory(String category) {
        return productDao.countByCategory(category);
    }

    public List<Product> getApprovedProductsPaginatedByCategory(String category, int page, int size) {
        return productDao.getApprovedProductsPaginatedByCategory(category, page, size);
    }

    public long countApprovedByCategory(String category) {
        return productDao.countApprovedByCategory(category);
    }

    public List<Product> getSupplierProductsPaginatedByCategory(int supplierId, String category, int page, int size) {
        return productDao.getSupplierProductsPaginatedByCategory(supplierId, category, page, size);
    }

    public long countSupplierByCategory(int supplierId, String category) {
        return productDao.countSupplierByCategory(supplierId, category);
    }

}