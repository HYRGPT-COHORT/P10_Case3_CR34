package com.deloitte.service;

import com.deloitte.dto.FlightJourneyDto;
import com.deloitte.model.Booking;
import java.util.List;

public interface BookingService {

    long confirmBooking(Long flightId,
                        Long userId,
                        String journeyDate,
                        int passengerCount,
                        String[] passengerNames,
                        int[] ages,
                        String[] genders);

    List<Booking> getBookingsByUserId(Long userId);
    
    void cancelBooking(long userId, long bookingId);
    
    List<FlightJourneyDto> adminUpcomingJourneys();
    List<FlightJourneyDto> adminCompletedJourneys();
}