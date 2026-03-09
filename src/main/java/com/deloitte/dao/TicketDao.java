package com.deloitte.dao;
 
import java.util.List;
 
import com.deloitte.dto.TicketDto;
 
public interface TicketDao {
	void createTicket(String passengerName, String gender, int age, String journeyDate, String seatNo, Long bookingId);
	int countBookedSeats(Long flightId, String journeyDate);
	
	List<TicketDto> findTicketsByBookingId(long bookingId);
	List<TicketDto> findTicketByUserId(long userId);
	void cancelTicketsByBookingId(Long bookingId);
	
	
 
 
}
 