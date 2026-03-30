package com.flexishop.user.controller;


import com.flexishop.jms.NotificationConsumer;
import com.flexishop.jms.OrderConsumer;
import com.flexishop.user.model.User;
import com.flexishop.user.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/users")
public class UserController {


    @Autowired
    UserService userService;

    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session,
                        Model model){
        User user = userService.login(email, password);

        if(user != null){
            session.setAttribute("loggedUser", user);
            String role = user.getRole();
            if(role.equalsIgnoreCase("user") || role.equalsIgnoreCase("supplier"))
                return "redirect:/products/list";

            return "redirect:/admin/dashboard";
        } else {
            model.addAttribute("error", "invalid credentials");
            return "login";
        }
    }






    /*    // show registration form
    @GetMapping("/register")
    public String showForm(Model model){
        model.addAttribute("user", new User());
        return "user-form";
    }*/
    @GetMapping("/registerUser")
    public String showUserForm(Model model) {
        model.addAttribute("user", new User());
        return "user-register"; // JSP name
    }

    @GetMapping("/registerSupplier")
    public String showSupplierForm(Model model) {
        model.addAttribute("user", new User());
        return "supplier-registration"; // JSP name
    }

    @PostMapping("/saveUser")
    public String saveUser(@ModelAttribute User user, Model model) {
        user.setRole("user");
        boolean saved = userService.saveUser(user);
        if (!saved) {
            model.addAttribute("error", "Email already registered");
            return "user-register";
        }
        return "redirect:/users/login";
    }

    @PostMapping("/saveSupplier")
    public String saveSupplier(@ModelAttribute User user, Model model) {
        user.setRole("supplier");
        boolean saved = userService.saveUser(user);
        if (!saved) {
            model.addAttribute("error", "Email already registered");
            return "supplier-registration";
        }
        return "redirect:/users/login";
    }

    /**
     * anyone can access the all users endpoint wihtout
     * login also, so we want to secure it for that we will do session checks
     */
/*
    @GetMapping("/allUsers")
    public String allUsers(Model model){

        model.addAttribute("users", userService.getAllUser());
        return "users-list";
    }
    */


    /*  protected api to see all users with proper login   */

    @GetMapping("/allUsers")
    public String allUsers(Model model, HttpSession session){
        model.addAttribute("users", userService.getAllUser());
        return "users-list";
    }


    // logout method

    @GetMapping("/logout")
    public  String logout(HttpSession session){
        session.invalidate();
        return "redirect:/users/login";
    }


    @GetMapping("/delete")
    public String deleteUser(@RequestParam("id") int id){
        userService.deleteUser(id);
        return "redirect:/users/allUsers";
    }

    @GetMapping("/edit")
    public String editUser(@RequestParam("id") int id, Model model){

        User user = userService.getByUserId(id);
        model.addAttribute("user", user);
        return "user-form";
    }

    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        model.addAttribute("user", user);
        return "profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@RequestParam String name,
                                @RequestParam String currentPassword,
                                @RequestParam String newPassword,
                                HttpSession session,
                                Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        User user = userService.getByUserId(loggedUser.getId());
        model.addAttribute("user", user);

        if (!userService.checkPassword(currentPassword, user.getPassword())) {
            model.addAttribute("error", "Current password is incorrect");
            return "profile";
        }

        user.setName(name);
        if (!newPassword.isEmpty()) {
            userService.updatePassword(user, newPassword);
        } else {
            userService.updateUser(user);
        }

        session.setAttribute("loggedUser", userService.getByUserId(user.getId()));
        model.addAttribute("success", "Profile updated successfully");
        return "profile";
    }

    @GetMapping("/login")
    public String showLoginForm() {
        return "login";
    }

}
