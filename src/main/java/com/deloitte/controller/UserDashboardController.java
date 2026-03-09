package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import com.deloitte.model.User;

@Controller
public class UserDashboardController {

    @GetMapping("/user/dashboard")
    public String dashboard(HttpSession session) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/login";
        return "user/dashboard";
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
      session.invalidate();
      return "redirect:/"; // index page
    }
}
