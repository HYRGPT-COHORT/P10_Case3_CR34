
package com.deloitte.controller;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.deloitte.dto.TicketDto;
import com.deloitte.model.Booking;
import com.deloitte.model.User;
import com.deloitte.service.BookingService;
import com.deloitte.service.TicketService;

@Controller
@RequestMapping("/user")
public class MyBookingsController {

    @Autowired private BookingService bookingService;
    @Autowired private TicketService ticketService;

    @GetMapping("/mybookings")
    public String myBookings(HttpSession session, Model model) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/login";

        List<Booking> bookings = bookingService.getBookingsByUserId(u.getUserId());
        model.addAttribute("bookings", bookings);
        return "user/mybookings";
    }

    @GetMapping("/mybookings/{bookingId}/tickets")
    public String viewTickets(@PathVariable long bookingId, HttpSession session, Model model) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/login";

        // secure: only allow viewing own booking’s tickets
        List<TicketDto> tickets = ticketService.getTicketsForUserBooking(u.getUserId(), bookingId);
        model.addAttribute("tickets", tickets);
        return "user/viewtickets";
    }

    @PostMapping("/mybookings/{bookingId}/cancel")
    public String cancel(@PathVariable long bookingId, HttpSession session) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/login";

        bookingService.cancelBooking(u.getUserId(), bookingId);
        return "redirect:/user/mybookings";
    }
}
