package com.deloitte.dao;

import com.deloitte.model.User;

public interface UserDao {
    User findByEmail(String email);
    User findByEmailAndPassword(String email, String password);
    boolean emailExists(String email);
    int insert(User user);
}