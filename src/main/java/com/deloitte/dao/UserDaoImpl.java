package com.deloitte.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.model.User;

@Repository
public class UserDaoImpl implements UserDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public User findByEmail(String email) {
        String sql = "SELECT user_id AS userId, email, password, role FROM `user` WHERE email = ?";
        List<User> list = jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(User.class), email);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public User findByEmailAndPassword(String email, String password) {
        String sql = "SELECT user_id AS userId, email, password, role FROM `user` WHERE email = ? AND password = ?";
        List<User> list = jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(User.class), email, password);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public boolean emailExists(String email) {
        String sql = "SELECT COUNT(*) FROM `user` WHERE email = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
        return count != null && count > 0;
    }

    @Override
    public int insert(User user) {
        String sql = "INSERT INTO `user` (email, password, role) VALUES (?, ?, ?)";
        String role = (user.getRole() == null || user.getRole().isBlank()) ? "User" : user.getRole();
        return jdbcTemplate.update(sql, user.getEmail(), user.getPassword(), role);
    }
}