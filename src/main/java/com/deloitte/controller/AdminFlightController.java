package com.deloitte.controller;

import javax.validation.Valid;

import com.deloitte.dto.FlightFormDto;
import com.deloitte.model.Flight;
import com.deloitte.service.BookingService;
import com.deloitte.service.FlightService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminFlightController {

  @Autowired
  private FlightService flightService;

  @GetMapping("/admin/flights/new")
  public String showAddFlightForm(Model model) {
    model.addAttribute("flightForm", new FlightFormDto());
    return "admin/addflight";
  }

  @PostMapping("/admin/flights")
  public String addFlight(@Valid @ModelAttribute("flightForm") FlightFormDto form,
                          BindingResult br,
                          Model model) {

    if (br.hasErrors()) return "admin/addflight";

    Flight f = new Flight();
    f.setFlightNumber(form.getFlightNumber().trim());
    f.setSource(form.getSource().trim());
    f.setDestination(form.getDestination().trim());
    f.setCapacity(form.getCapacity());
    f.setDepartureTime(form.getDepartureTime());
    f.setArrivalTime(form.getArrivalTime());
    f.setPricePerSeat(form.getPricePerSeat());

    try {
      flightService.addFlight(f);
    } catch (DuplicateKeyException ex) {
      br.rejectValue("flightNumber", "duplicate", "Flight Number already exists");
      return "admin/addflight";
    }

    model.addAttribute("success", "Flight added successfully");
    model.addAttribute("flightForm", new FlightFormDto()); // clear form
    return "admin/addflight";
  }
  
}
 

