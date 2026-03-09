package com.deloitte.dao;

import com.deloitte.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class FlightDaoImpl implements FlightDao {
	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public List<Flight> searchFlights(String source, String destination) {
	    
		String sql =
		        "SELECT " +
		        " flight_id      AS flightId, " +
		        " flight_number  AS flightNumber, " +
		        " source         AS source, " +
		        " destination    AS destination, " +
		        " departure_time AS departureTime, " +
		        " arrival_time   AS arrivalTime, " +
		        " capacity       AS capacity, " +
		        " price_per_seat AS pricePerSeat " +
		        "FROM flight " +
		        "WHERE source = ? AND destination = ?";

		    return jdbcTemplate.query(sql,
		        new org.springframework.jdbc.core.BeanPropertyRowMapper<>(com.deloitte.model.Flight.class),
		        source, destination);
		}

	@Override
	public Flight findById(long flightId) {
		 String sql =
			        "SELECT " +
			        " flight_id      AS flightId, " +
			        " flight_number  AS flightNumber, " +
			        " source         AS source, " +
			        " destination    AS destination, " +
			        " departure_time AS departureTime, " +
			        " arrival_time   AS arrivalTime, " +
			        " capacity       AS capacity, " +
			        " price_per_seat AS pricePerSeat " +
			        "FROM flight " +
			        "WHERE flight_id = ?";

			    return jdbcTemplate.queryForObject(sql,
			        new org.springframework.jdbc.core.BeanPropertyRowMapper<>(com.deloitte.model.Flight.class),
			        flightId);
			}

	@Override
	public long createFlight(Flight flight) {
		String sql = "INSERT INTO flight (flight_number, source, destination, capacity, departure_time, arrival_time, price_per_seat) " +
	               "VALUES (?, ?, ?, ?, ?, ?, ?)";

	  org.springframework.jdbc.support.GeneratedKeyHolder kh = new org.springframework.jdbc.support.GeneratedKeyHolder();

	  jdbcTemplate.update(con -> {
	    java.sql.PreparedStatement ps = con.prepareStatement(sql, java.sql.Statement.RETURN_GENERATED_KEYS);
	    ps.setString(1, flight.getFlightNumber());
	    ps.setString(2, flight.getSource());
	    ps.setString(3, flight.getDestination());
	    ps.setInt(4, flight.getCapacity());
	    ps.setString(5, flight.getDepartureTime()); // if DB column is TIME, change to java.sql.Time (tell me your column type)
	    ps.setString(6, flight.getArrivalTime());
	    ps.setDouble(7, flight.getPricePerSeat());
	    return ps;
	  }, kh);

	  Number key = kh.getKey();
	  return key == null ? 0L : key.longValue();
	}
}
