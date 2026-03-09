package com.deloitte.service;

import com.deloitte.model.User;

public interface UserService {
    User authenticate(String email, String password);
    boolean register(User user); // false if email already exists
}