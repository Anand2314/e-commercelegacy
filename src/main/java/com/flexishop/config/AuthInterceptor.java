package com.flexishop.config;

import com.flexishop.user.model.User;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false);

        // not logged in
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/users/login");
            return false;
        }

        String uri = request.getRequestURI();
        User user = (User) session.getAttribute("loggedUser");

        // only ADMIN can delete users or products
        if (uri.contains("/users/delete") || uri.contains("/products/delete")) {
            if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/products/list");
                return false;
            }
        }

        // only ADMIN can access admin dashboard
        if (uri.contains("/admin/")) {
            if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/products/list");
                return false;
            }
        }

        // only ADMIN can approve products
        if (uri.contains("/products/approve")) {
            if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/products/list");
                return false;
            }
        }

        // only ADMIN can update order status
        if (uri.contains("/orders/updateStatus")) {
            if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/orders/list");
                return false;
            }
        }

        return true;
    }
}
