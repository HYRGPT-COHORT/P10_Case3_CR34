package com.deloitte.dao;

import com.deloitte.dto.FlightJourneyDto;
import com.deloitte.model.Booking;

import java.sql.Date;
import java.util.List;

public interface BookingDao {

    int getBookedSeats(long flightId, Date journeyDate);

    Long createBooking(Long flightId, Long userId, Date journeyDate, int seats, double totalPrice);

    List<Booking> findBookingsByUserId(Long userId);
    
    int cancelBookingIfConfirmed(long bookingId, long userId);
    
    List<FlightJourneyDto> adminUpcomingJourneys();
    List<FlightJourneyDto> adminCompletedJourneys();
   
}