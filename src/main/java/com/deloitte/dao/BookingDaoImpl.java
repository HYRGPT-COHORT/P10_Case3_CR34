package com.deloitte.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.deloitte.dto.FlightJourneyDto;
import com.deloitte.model.Booking;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

@Repository
public class BookingDaoImpl implements BookingDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public int getBookedSeats(long flightId, Date journeyDate) {
        // Counts seats already reserved for the same flight + journey_date.
        // Include INITIATED to prevent parallel overbooking during passenger entry.
        String sql = "SELECT COALESCE(SUM(seats), 0) " +
                "FROM booking " +
                "WHERE flight_id = ? AND journey_date = ? " +
                "AND COALESCE(status,'') IN ('INITIATED','CONFIRMED')";

        Integer total = jdbcTemplate.queryForObject(sql, Integer.class, flightId, journeyDate);
        return total == null ? 0 : total;
    }

    @Override
    public Long createBooking(Long flightId, Long userId, Date journeyDate, int seats, double totalPrice) {
        String sql = "INSERT INTO booking " +
                "(booking_date, journey_date, seats, total_price, status, flight_id, user_id) " +
                "VALUES (CURDATE(), ?, ?, ?, 'CONFIRMED', ?, ?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setDate(1, journeyDate);
            ps.setInt(2, seats);
            ps.setDouble(3, totalPrice);
            ps.setLong(4, flightId);
            ps.setLong(5, userId);
            return ps;
        }, keyHolder);

        Number key = keyHolder.getKey();
        return key == null ? null : key.longValue();
    }

	@Override
	public List<Booking> findBookingsByUserId(Long userId) {
	    String sql =
	        "SELECT b.booking_id, b.booking_date, b.journey_date, b.seats, b.total_price, b.status, " +
	        "       b.flight_id, b.user_id, f.flight_number AS flight_number " +
	        "FROM booking b " +
	        "JOIN flight f ON f.flight_id = b.flight_id " +
	        "WHERE b.user_id = ? " +
	        "ORDER BY b.booking_date DESC";
	    return jdbcTemplate.query(sql, new com.deloitte.mapper.BookingRowMapper(), userId);
	}

	@Override
	public int cancelBookingIfConfirmed(long bookingId, long userId) {
		String sql =
		        "UPDATE booking SET status='CANCELLED' " +
		        "WHERE booking_id=? AND user_id=? AND status='CONFIRMED'";
		    return jdbcTemplate.update(sql, bookingId, userId);
	}

	@Override
	public List<FlightJourneyDto> adminUpcomingJourneys() {
		String sql =
			      "SELECT f.flight_number AS flightNumber, " +
			      "       b.journey_date  AS journeyDate, " +
			      "       COALESCE(SUM(b.seats), 0)         AS totalPassengers, " +
			      "       COUNT(*)                          AS totalBookings, " +
			      "       COALESCE(SUM(b.total_price), 0)   AS totalRevenue, " +
			      "       DATEDIFF(b.journey_date, CURDATE()) AS daysUntilJourney " +
			      "FROM booking b " +
			      "JOIN flight f ON f.flight_id = b.flight_id " +
			      "WHERE b.status = 'CONFIRMED' " +
			      "  AND b.journey_date >= CURDATE() " +
			      "GROUP BY f.flight_number, b.journey_date " +
			      "ORDER BY b.journey_date ASC, f.flight_number ASC";

			  return jdbcTemplate.query(
			      sql,
			      new org.springframework.jdbc.core.BeanPropertyRowMapper<>(com.deloitte.dto.FlightJourneyDto.class)
			  );
			}

	@Override
	public List<FlightJourneyDto> adminCompletedJourneys() {
		String sql =
			      "SELECT f.flight_number AS flightNumber, " +
			      "       b.journey_date  AS journeyDate, " +
			      "       COALESCE(SUM(b.seats), 0)         AS totalPassengers, " +
			      "       COUNT(*)                          AS totalBookings, " +
			      "       COALESCE(SUM(b.total_price), 0)   AS totalRevenue, " +
			      "       DATEDIFF(b.journey_date, CURDATE()) AS daysUntilJourney " +
			      "FROM booking b " +
			      "JOIN flight f ON f.flight_id = b.flight_id " +
			      "WHERE b.status = 'CONFIRMED' " +
			      "  AND b.journey_date < CURDATE() " +
			      "GROUP BY f.flight_number, b.journey_date " +
			      "ORDER BY b.journey_date DESC, f.flight_number ASC";

			  return jdbcTemplate.query(
			      sql,
			      new org.springframework.jdbc.core.BeanPropertyRowMapper<>(com.deloitte.dto.FlightJourneyDto.class)
			  );
			}

}