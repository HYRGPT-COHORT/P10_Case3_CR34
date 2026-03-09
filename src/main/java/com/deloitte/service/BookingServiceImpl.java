package com.deloitte.service;
import com.deloitte.dao.BookingDao;
import com.deloitte.dao.TicketDao;
import com.deloitte.dto.FlightJourneyDto;
import com.deloitte.model.Booking;
import com.deloitte.model.Flight;
import com.deloitte.service.BookingService;
import com.deloitte.service.FlightService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

@Service
public class BookingServiceImpl implements BookingService {

    @Autowired
    private BookingDao bookingDao;

    @Autowired
    private FlightService flightService;

    @Autowired
    private TicketDao ticketDao;

    @Override
    @Transactional
    public long confirmBooking(Long flightId,
                               Long userId,
                               String journeyDate,   // expected yyyy-MM-dd
                               int passengerCount,
                               String[] passengerNames,
                               int[] ages,
                               String[] genders) {

        LocalDate jd = LocalDate.parse(journeyDate); // if different format, use DateTimeFormatter
        Date journeySqlDate = Date.valueOf(jd);

        Flight flight = flightService.getFlight(flightId);
        if (flight == null) {
            throw new RuntimeException("Flight not found");
        }

        double pricePerSeat = flight.getPricePerSeat();
        int capacity = flight.getCapacity();

        int bookedSeats = bookingDao.getBookedSeats(flightId, journeySqlDate);
        if (bookedSeats + passengerCount > capacity) {
            throw new RuntimeException("Not enough seats available");
        }

        double totalPrice = passengerCount * pricePerSeat;

        // create booking (DAO inserts booking_date=CURDATE() and status='CONFIRMED')
        Long bookingId = bookingDao.createBooking(flightId, userId, journeySqlDate, passengerCount, totalPrice);
        if (bookingId == null) {
            throw new RuntimeException("Booking creation failed");
        }

        // generate tickets
        for (int i = 0; i < passengerCount; i++) {
            String seatNo = "S" + (bookedSeats + i + 1);
            ticketDao.createTicket(passengerNames[i], genders[i], ages[i], journeyDate, seatNo, bookingId);
        }
        return bookingId;
    }

    @Override
    public java.util.List<Booking> getBookingsByUserId(Long userId) {
        return bookingDao.findBookingsByUserId(userId);
    }

	@Override
	public void cancelBooking(long userId, long bookingId) {
		  
		int updated = bookingDao.cancelBookingIfConfirmed(bookingId, userId);
	    if (updated == 0) {
	        // already cancelled OR not the user’s booking OR invalid id
	        return;
	    }
	    ticketDao.cancelTicketsByBookingId(bookingId);
		
	}

	@Override
	public List<FlightJourneyDto> adminUpcomingJourneys() {
        return bookingDao.adminUpcomingJourneys();
    }
	@Override
	public List<FlightJourneyDto> adminCompletedJourneys() {
        return bookingDao.adminCompletedJourneys();
    }
}
