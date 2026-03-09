
package com.deloitte.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.FlightJourneyDto;
import com.deloitte.service.BookingService;

@Controller
public class AdminViewController {

  @Autowired
  private BookingService bookingService;

  @GetMapping("/admin/flights")
  public String viewFlights(@RequestParam(value="tab", defaultValue="upcoming") String tab,
                            Model model) {

    List<FlightJourneyDto> rows;
    if ("completed".equalsIgnoreCase(tab)) {
      rows = bookingService.adminCompletedJourneys();
      model.addAttribute("activeTab", "completed");
    } else {
      rows = bookingService.adminUpcomingJourneys();
      model.addAttribute("activeTab", "upcoming");
    }

    model.addAttribute("journeys", rows);
    return "admin/viewflights"; // /WEB-INF/views/admin/viewflights.jsp
  }
}
