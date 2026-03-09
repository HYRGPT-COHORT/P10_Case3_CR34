package com.deloitte.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.deloitte.dao.TicketDao;
import com.deloitte.dto.TicketDto;

@Service
public class TicketServiceImpl implements TicketService {

    @Autowired private JdbcTemplate jdbcTemplate;
    @Autowired private TicketDao ticketDao;

    @Override
    @Transactional(readOnly = true)
    public List<TicketDto> getTicketsForUserBooking(long userId, long bookingId) {
        Integer ok = jdbcTemplate.queryForObject(
            "SELECT COUNT(*) FROM booking WHERE booking_id=? AND user_id=?",
            Integer.class, bookingId, userId
        );
        if (ok == null || ok == 0) return java.util.Collections.emptyList();
        return ticketDao.findTicketsByBookingId(bookingId);
    }
}