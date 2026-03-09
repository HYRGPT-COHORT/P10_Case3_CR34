package com.deloitte.controller;

import java.util.List;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.SearchDto;
import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

@Controller
public class FlightController {

    @Autowired
    private FlightService flightService;
    

    @PostMapping("/search")
    public String searchFlights(@Valid @ModelAttribute("search") SearchDto search,
                                BindingResult result,
                                Model model) {

        // normalize
        String source = (search.getFrom() == null) ? "" : search.getFrom().trim();
        String destination = (search.getTo() == null) ? "" : search.getTo().trim();
        search.setFrom(source);
        search.setTo(destination);

        // cross-field validation
        if (!source.isBlank() && source.equalsIgnoreCase(destination)) {
            result.reject("sameRoute", "From and To cannot be the same.");
        }

        if (result.hasErrors()) {
            return "index";
        }

        List<Flight> flights = flightService.searchFlights(source, destination);

        model.addAttribute("availableFlights", flights);
        model.addAttribute("searchSource", source);
        model.addAttribute("searchDest", destination);

        return "index";
    }
}

// search flight controller