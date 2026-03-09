package com.deloitte.service;

import java.util.List;
import com.deloitte.dto.TicketDto;

public interface TicketService {
	List<TicketDto> getTicketsForUserBooking(long userId, long bookingId);
}