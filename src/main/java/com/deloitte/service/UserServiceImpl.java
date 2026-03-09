package com.deloitte.service;

import java.util.regex.Pattern;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.exception.InvalidInputException;
import com.deloitte.model.User;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;
    
    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");

    @Override
//    public User authenticate(String email, String password) {
//        if (email == null || email.isBlank() || password == null || password.isBlank()) return null;
//        return userDao.findByEmailAndPassword(email.trim(), password);
//    }
    
    public User authenticate(String email, String password) {
        if (email == null || email.isBlank()) {
            throw new InvalidInputException("Email is required.");
        }
        if (password == null || password.isBlank()) {
            throw new InvalidInputException("Password is required.");
        }
        return userDao.findByEmailAndPassword(email.trim(), password);
    }

    @Override
    public boolean register(User user) {
    	
    	//exception
    	if (user == null) {
            throw new InvalidInputException("User details are required.");
    	}
    	
        String email = user.getEmail() == null ? "" : user.getEmail().trim();
        if (email.isBlank() || !EMAIL_PATTERN.matcher(email).matches()) {
            throw new InvalidInputException("Please enter a valid email address.");
        }
        String password = (user.getPassword() == null) ? "" : user.getPassword().trim();
        if (password.isBlank()) {
            throw new InvalidInputException("Password is required.");
        }

        if (userDao.emailExists(email)) {
            throw new com.deloitte.exception.InvalidInputException("Email already registered.");
        }
        
        
        user.setEmail(email);
        if (user.getRole() == null || user.getRole().isBlank()) user.setRole("User");

        userDao.insert(user);
        return true;
    }
}