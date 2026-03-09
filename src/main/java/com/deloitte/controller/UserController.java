
package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.deloitte.exception.InvalidInputException;
import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Controller
public class UserController {

    private static final Logger log = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String loginPage(Model model) {
        model.addAttribute("user", new User());
        return "login";
    }

    
    
    @PostMapping("/processLogin")
    public String processLogin(@Valid @ModelAttribute("user") User user,
                               BindingResult result,
                               Model model,
                               HttpSession session) {

        if (result.hasErrors()) {
            log.warn("Login validation failed. errors={}", result.getErrorCount());
            return "login";
        }

        String email = (user.getEmail() == null) ? "" : user.getEmail().trim();
        log.info("Login attempt. email={}", email);

        // Never log passwords
        User dbUser = userService.authenticate(email, user.getPassword());

//        if (dbUser == null) {
//            log.warn("Login failed. email={}", email);
//            model.addAttribute("error", "Invalid email or password!");
//            return "login";
//        }
        if (dbUser == null) {
            throw new com.deloitte.exception.InvalidCredentialsException("Invalid email or password!");
        }

        log.info("Login success. userId={}, role={}", dbUser.getUserId(), dbUser.getRole());
        session.setAttribute("loggedInUser", dbUser);

        Object pending = session.getAttribute("pendingFlightId");
        if (pending != null) {
            session.removeAttribute("pendingFlightId");
            return "redirect:/booking/form?flightId=" + pending;
        }

        if ("Admin".equalsIgnoreCase(dbUser.getRole())) return "redirect:/admin/dashboard";
        return "redirect:/user/dashboard";
    }

    
    
    @GetMapping("/signup")
    public String signupPage(Model model) {
        model.addAttribute("user", new User());
        return "signup";
    }
    
    

    @PostMapping("/registerUser")
    public String registerUser(@Valid @ModelAttribute("user") User user,
                               BindingResult result,
                               Model model) {

        if (result.hasErrors()) {
            log.warn("Signup validation failed. errors={}", result.getErrorCount());
            return "signup";
        }

        String email = (user.getEmail() == null) ? "" : user.getEmail().trim();
        log.info("Signup attempt. email={}", email);

        try {
            userService.register(user);
            log.info("Signup success. email={}", email);
            return "redirect:/login";
        } catch (InvalidInputException ex) {
            log.warn("Signup failed. email={}, reason={}", email, ex.getMessage());
            // shows under <form:errors path="email" .../>
            result.rejectValue("email", "invalid", ex.getMessage());
            return "signup";
        }
    }
    
    

    @GetMapping("/test/invalid")
    public String testInvalid() {
        log.warn("Test invalid endpoint called; throwing InvalidInputException");
        throw new InvalidInputException("Test exception works.");
    }
}
