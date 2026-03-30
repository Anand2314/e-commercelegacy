package com.flexishop.product.controller;

import com.flexishop.jms.ProductApprovalProducer;
import com.flexishop.product.model.Product;
import com.flexishop.product.service.ProductService;
import com.flexishop.user.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.util.List;

@Controller
@RequestMapping("/products")
public class ProductController {

    @Autowired
    private ProductService productService;



    // Show Product Form
    @GetMapping("/add")
    public String showForm(Model model, HttpSession session) {

        User user=(User)session.getAttribute("loggedUser");

        if(user.getRole().equalsIgnoreCase("user"))
            return "redirect:/products/list";
        model.addAttribute("product", new Product());
        return "product-form";
    }

    // =========================
    // SAVE PRODUCT (ROLE BASED STATUS)
    // =========================
    @PostMapping("/save")
    public String saveProduct(@ModelAttribute("product") Product product,
                              @RequestParam(value = "imageFile", required = false) MultipartFile imageFile,
                              HttpSession session,
                              HttpServletRequest request) {

        User user = (User) session.getAttribute("loggedUser");
        String role = user.getRole().trim();

        if ("supplier".equalsIgnoreCase(role)) {
            product.setStatus("pending");
        } else if ("admin".equalsIgnoreCase(role)) {
            product.setStatus("approved");
        } else {
            product.setStatus("pending");
        }
        product.setSupplierId(user.getId());

        if (imageFile != null && !imageFile.isEmpty()) {
            try {
                String uploadDir = request.getServletContext().getRealPath("/uploads/");
                File dir = new File(uploadDir);
                if (!dir.exists()) dir.mkdirs();
                String fileName = System.currentTimeMillis() + "_" + imageFile.getOriginalFilename();
                imageFile.transferTo(new File(uploadDir + fileName));
                product.setImagePath("/uploads/" + fileName);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        productService.saveProduct(product);
        return "redirect:/products/list";
    }




/*    // List Products
    @GetMapping("/list")
    public String listProducts(Model model) {

        model.addAttribute("products", productService.getAllProducts());

        return "product-list";
    }*/

    // Delete Product
    @GetMapping("/delete")
    public String deleteProduct(@RequestParam("id") int id,
                                HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/products/list";
        }

        productService.deleteProduct(id);

        return "redirect:/products/list";
    }
    // Edit Product
    @GetMapping("/edit")
    public String editProduct(@RequestParam("id") int id, Model model) {

        Product product = productService.getProductById(id);

        model.addAttribute("product", product);

        return "product-form";
    }

    // search controller
    @GetMapping("/search")
    public String searchProducts(@RequestParam("keyword") String keyword, Model model) {

        model.addAttribute("products", productService.searchProducts(keyword));

        return "product-list";
    }

    // =========================
    // LIST PRODUCTS (ROLE + PAGINATION)
    // =========================
    @GetMapping("/list")
    public String listProducts(@RequestParam(defaultValue = "1") int page,
                               @RequestParam(required = false) String category,
                               Model model,
                               HttpSession session) {

        int size = 5;
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/users/login";

        String role = user.getRole().trim();
        List<Product> products;
        int totalProducts;

        boolean filtering = category != null && !category.isEmpty();

        if ("admin".equalsIgnoreCase(role)) {
            if (filtering) {
                products = productService.getProductsPaginatedByCategory(category, page, size);
                totalProducts = (int) productService.countByCategory(category);
            } else {
                products = productService.getPaginatedProducts(page, size);
                totalProducts = productService.getAllProducts().size();
            }
        } else if ("supplier".equalsIgnoreCase(role)) {
            if (filtering) {
                products = productService.getSupplierProductsPaginatedByCategory(user.getId(), category, page, size);
                totalProducts = (int) productService.countSupplierByCategory(user.getId(), category);
            } else {
                products = productService.getProductsBySupplierIdPaginated(user.getId(), page, size);
                totalProducts = (int) productService.countBySupplier(user.getId());
            }
        } else {
            if (filtering) {
                products = productService.getApprovedProductsPaginatedByCategory(category, page, size);
                totalProducts = (int) productService.countApprovedByCategory(category);
            } else {
                products = productService.getApprovedProductsPaginated(page, size);
                totalProducts = productService.getApprovedProducts().size();
            }
        }

        int totalPages = (int) Math.ceil((double) totalProducts / size);
        model.addAttribute("products", products);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("categories", productService.getDistinctCategories());
        model.addAttribute("selectedCategory", category);

        if ("ADMIN".equalsIgnoreCase(role)) return "product-list";
        else if ("SUPPLIER".equalsIgnoreCase(role)) return "product-list-supplier";
        else return "product-list-for-users";
    }

    // =========================
    // APPROVE PRODUCT (ADMIN ONLY)
    // =========================
    @GetMapping("/approve")
    public String approveProduct(@RequestParam("id") int id,
                                 HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/products/list";
        }

        Product product = productService.getProductById(id);
        product.setStatus("approved");

        productService.saveProduct(product);
        ProductApprovalProducer.sendApproval(product.getId(), "supplier@email.com");



        return "redirect:/products/list";
    }


}

