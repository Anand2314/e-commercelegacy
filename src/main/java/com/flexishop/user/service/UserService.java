package com.flexishop.user.service;

import com.flexishop.user.dao.UserDao;
import com.flexishop.user.model.User;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserService {

    private UserDao userDao = new UserDao();

    public boolean saveUser(User user) {
        if (userDao.findByEmail(user.getEmail()) != null) {
            return false;
        }
        userDao.save(user);
        return true;
    }

    public List<User> getAllUser(){
        return userDao.getAllUsers();
    }

    public void deleteUser(int id){
        userDao.deleteUserByEmail(id);
    }

    public User getByUserId(int id){
        return userDao.getById(id);
    }

    public User login(String email, String password){
        User user = userDao.findByEmail(email);
        if (user != null && user.getPassword().equals(password))
            return user;
        return null;
    }

    public boolean checkPassword(String rawPassword, String storedPassword) {
        return rawPassword.equals(storedPassword);
    }

    public void updatePassword(User user, String newPassword) {
        user.setPassword(newPassword);
        userDao.update(user);
    }

    public void updateUser(User user) {
        userDao.update(user);
    }
}
