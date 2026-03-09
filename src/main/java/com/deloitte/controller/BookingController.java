
package com.deloitte.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.BookingForm;
import com.deloitte.dto.PassengerForm;
import com.deloitte.model.Flight;
import com.deloitte.model.User;
import com.deloitte.service.BookingService;
import com.deloitte.service.FlightService;

@Controller
public class BookingController {

    @Autowired
    private FlightService flightService;

    @Autowired
    private BookingService bookingService;

    // session keys
    private static final String S_USER_1 = "user";
    private static final String S_USER_2 = "loggedInUser";
    private static final String S_PENDING_FLIGHT_ID = "pendingFlightId";

    private static final String S_FLIGHT_ID = "flightId";
    private static final String S_JOURNEY_DATE = "journeyDate"; // LocalDate
    private static final String S_TOTAL_PASSENGERS = "totalPassengers";

    private static final String S_P_NAMES = "passengerNames";
    private static final String S_P_AGES = "passengerAges";
    private static final String S_P_GENDERS = "passengerGenders";
    private static final String S_BOOKING_ID = "bookingId";
    
    private User getLoggedInUser(HttpSession session) {
        Object a = session.getAttribute(S_USER_1);
        if (a instanceof User) return (User) a;

        Object b = session.getAttribute(S_USER_2);
        if (b instanceof User) return (User) b;

        return null;
    }

    @GetMapping("/booking/form")
    public String bookingForm(@RequestParam("flightId") long flightId,
                              HttpSession session,
                              Model model) {

        User loggedIn = getLoggedInUser(session);
        if (loggedIn == null) {
            session.setAttribute(S_PENDING_FLIGHT_ID, flightId);
            return "redirect:/login";
        }

        Flight flight = flightService.getFlight(flightId);
        if (flight == null) {
            model.addAttribute("error", "Flight not found.");
            return "index";
        }

        BookingForm bookingForm = new BookingForm();
        bookingForm.setFlightId(flight.getFlightId());
        // bookingForm.setJourneyDate(LocalDate.now()); // optional
        // bookingForm.setPassengerCount(1);            // optional

        model.addAttribute("flight", flight);
        model.addAttribute("bookingForm", bookingForm);

        return "user/bookingform";
    }

    @PostMapping("/booking/bookNow")
    public String bookNow(@Valid @ModelAttribute("bookingForm") BookingForm bookingForm,
                          BindingResult bindingResult,
                          HttpSession session,
                          Model model) {

        User loggedIn = getLoggedInUser(session);
        if (loggedIn == null) {
            session.setAttribute(S_PENDING_FLIGHT_ID, bookingForm.getFlightId());
            return "redirect:/login";
        }

        Flight flight = flightService.getFlight(bookingForm.getFlightId());
        if (flight == null) {
            model.addAttribute("error", "Flight not found.");
            return "index";
        }

        // needed when returning bookingform.jsp
        model.addAttribute("flight", flight);

        if (bindingResult.hasErrors()) {
            return "user/bookingform";
        }

        // store booking context in session (NO bookingId step)
        session.setAttribute(S_FLIGHT_ID, bookingForm.getFlightId());
        session.setAttribute(S_JOURNEY_DATE, bookingForm.getJourneyDate()); // LocalDate
        session.setAttribute(S_TOTAL_PASSENGERS, bookingForm.getPassengerCount());

        // init passenger accumulators
        session.setAttribute(S_P_NAMES, new ArrayList<String>());
        session.setAttribute(S_P_AGES, new ArrayList<Integer>());
        session.setAttribute(S_P_GENDERS, new ArrayList<String>());

        return "redirect:/passenger/add?index=1";
    }

    @GetMapping("/passenger/add")
    public String showAddPassenger(@RequestParam("index") int index,
                                   HttpSession session,
                                   Model model) {

        Integer totalPassengers = (Integer) session.getAttribute(S_TOTAL_PASSENGERS);
        Long flightId = (Long) session.getAttribute(S_FLIGHT_ID);
        LocalDate journeyDate = (LocalDate) session.getAttribute(S_JOURNEY_DATE);

        if (totalPassengers == null || flightId == null || journeyDate == null) {
            return "redirect:/dashboard";
        }
        if (index < 1 || index > totalPassengers) {
            return "redirect:/passenger/add?index=1";
        }

        Flight flight = flightService.getFlight(flightId);
        if (flight == null) {
            model.addAttribute("error", "Flight not found.");
            return "index";
        }

        model.addAttribute("flight", flight);

        // if your JSP expects bookingForm fields
        BookingForm bookingForm = new BookingForm();
        bookingForm.setFlightId(flightId);
        bookingForm.setJourneyDate(journeyDate);
        bookingForm.setPassengerCount(totalPassengers);
        model.addAttribute("bookingForm", bookingForm);

        model.addAttribute("currentPassengerIndex", index);
        model.addAttribute("totalPassengers", totalPassengers);
        model.addAttribute("isLastPassenger", index == totalPassengers);

        model.addAttribute("passengerForm", new PassengerForm());

        return "user/addpassenger";
    }

    @SuppressWarnings("unchecked")
    @PostMapping("/passenger/submit")
    public String submitPassenger(@Valid @ModelAttribute("passengerForm") PassengerForm passengerForm,
                                  BindingResult bindingResult,
                                  @RequestParam("currentPassengerIndex") int index,
                                  @RequestParam("totalPassengers") int totalPassengers,
                                  HttpSession session,
                                  Model model) {

        Long flightId = (Long) session.getAttribute(S_FLIGHT_ID);
        LocalDate journeyDate = (LocalDate) session.getAttribute(S_JOURNEY_DATE);

        if (flightId == null || journeyDate == null) {
            return "redirect:/user/dashboard";
        }

        if (bindingResult.hasErrors()) {
            Flight flight = flightService.getFlight(flightId);
            model.addAttribute("flight", flight);

            BookingForm bookingForm = new BookingForm();
            bookingForm.setFlightId(flightId);
            bookingForm.setJourneyDate(journeyDate);
            bookingForm.setPassengerCount(totalPassengers);
            model.addAttribute("bookingForm", bookingForm);

            model.addAttribute("currentPassengerIndex", index);
            model.addAttribute("totalPassengers", totalPassengers);
            model.addAttribute("isLastPassenger", index == totalPassengers);

            return "user/addpassenger";
        }

        List<String> names = (List<String>) session.getAttribute(S_P_NAMES);
        List<Integer> ages = (List<Integer>) session.getAttribute(S_P_AGES);
        List<String> genders = (List<String>) session.getAttribute(S_P_GENDERS);

        if (names == null || ages == null || genders == null) {
            return "redirect:/user/dashboard";
        }

        names.add(passengerForm.getPassengerName());
        ages.add(passengerForm.getAge());
        genders.add(passengerForm.getGender());

        if (index < totalPassengers) {
            return "redirect:/passenger/add?index=" + (index + 1);
        }

        // last passenger -> confirm booking
        User loggedIn = getLoggedInUser(session);
        if (loggedIn == null) {
            session.setAttribute(S_PENDING_FLIGHT_ID, flightId);
            return "redirect:/login";
        }

        try {
        	long bookingId = bookingService.confirmBooking(
        	        flightId,
        	        loggedIn.getUserId(),
        	        journeyDate.toString(),
        	        totalPassengers,
        	        names.toArray(new String[0]),
        	        ages.stream().mapToInt(Integer::intValue).toArray(),
        	        genders.toArray(new String[0])
        	);
        	session.setAttribute(S_BOOKING_ID, bookingId);
        	
            return "redirect:/booking/confirmation";

        } catch (RuntimeException ex) {
            Flight flight = flightService.getFlight(flightId);
            model.addAttribute("flight", flight);
            model.addAttribute("error", ex.getMessage());

            BookingForm bookingForm = new BookingForm();
            bookingForm.setFlightId(flightId);
            bookingForm.setJourneyDate(journeyDate);
            bookingForm.setPassengerCount(totalPassengers);
            model.addAttribute("bookingForm", bookingForm);

            return "user/bookingform";
        }

        
    }

    @GetMapping("/booking/confirmation")
    public String confirmation(HttpSession session, Model model) {
        Long bookingId = (Long) session.getAttribute(S_BOOKING_ID);
        Long flightId = (Long) session.getAttribute(S_FLIGHT_ID);
        LocalDate journeyDate = (LocalDate) session.getAttribute(S_JOURNEY_DATE);
        Integer passengerCount = (Integer) session.getAttribute(S_TOTAL_PASSENGERS);

        model.addAttribute("bookingId", bookingId);

        if (flightId != null) {
            model.addAttribute("flight", flightService.getFlight(flightId));
        }
        model.addAttribute("journeyDate", journeyDate);
        model.addAttribute("passengerCount", passengerCount);
     
        return "user/bookingconfirmation";
    }

    @GetMapping("/booking/user/dashboard")
    public String backToDashboard() {
        return "redirect:/user/dashboard";
    }
}
