
package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Booking;

public class BookingRowMapper implements RowMapper<Booking> {

    @Override
    public Booking mapRow(ResultSet rs, int rowNum) throws SQLException {
        Booking booking = new Booking();

        booking.setBookingId(rs.getLong("booking_id"));
        booking.setJourneyDate(rs.getDate("journey_date")); // java.sql.Date
        booking.setSeats(rs.getInt("seats"));
        booking.setTotalPrice(rs.getDouble("total_price"));
        booking.setStatus(rs.getString("status"));

        // IMPORTANT: this should be a numeric column if flightId is long
        booking.setFlightId(rs.getLong("flight_id"));

        booking.setUserId(rs.getLong("user_id")); // if you select it
        booking.setFlightNumber(rs.getString("flight_number"));
        return booking;
    }
}
