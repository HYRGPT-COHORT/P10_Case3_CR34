package com.deloitte.controller;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.User;

@Controller
public class BookingRedirectController {

    @GetMapping("/book")
    public String book(@RequestParam("flightId") long flightId, HttpSession session) {

        User loggedIn = (User) session.getAttribute("loggedInUser");
        if (loggedIn == null) {
            session.setAttribute("pendingFlightId", flightId);
            return "redirect:/login";
        }

        return "redirect:/booking/form?flightId=" + flightId;
    }
}