
package com.deloitte.dao;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.dto.TicketDto;
import com.deloitte.mapper.TicketRowMapper;

@Repository
public class TicketDaoImpl implements TicketDao {
	
    @Autowired
	private JdbcTemplate jdbcTemplate;
    
    @Override
    public void createTicket(String passengerName, String gender, int age, String journeyDate,
                             String seatNo, Long bookingId) {
    	String sql =
                "INSERT INTO ticket" + "(passenger_name, gender, age, journey_date, seat_no, booking_id, status)" +
                "VALUES (?, ?, ?, ?, ?, ?, 'CONFIRMED')";
    	
    	        jdbcTemplate.update(sql,
                passengerName,
                gender,
                age,
                Date.valueOf(journeyDate),
                seatNo,
                bookingId
            );
                
    }

    @Override
    public int countBookedSeats(Long flightId, String journeyDate) {
        // TODO: query DB
        return 0;
    }

    @Override
    public List<TicketDto> findTicketsByBookingId(long bookingId) {
    	String sql =
    			  "SELECT t.pnr_no, t.booking_id, t.passenger_name, t.gender, t.age, t.journey_date, t.seat_no, " +
    			  "t.status AS ticket_status " +
    			  "FROM ticket t WHERE t.booking_id = ? ORDER BY t.pnr_no";

        return jdbcTemplate.query(sql, new TicketRowMapper(), bookingId);
      }

    @Override
    public List<TicketDto> findTicketByUserId(long userId) {
    	return java.util.Collections.emptyList(); 
    }

    @Override
    public void cancelTicketsByBookingId(Long bookingId) {
    	String sql = "UPDATE ticket SET status='CANCELLED' WHERE booking_id=? AND status='CONFIRMED'";
        jdbcTemplate.update(sql, bookingId);
    }
}
