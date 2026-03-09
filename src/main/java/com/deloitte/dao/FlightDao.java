package com.deloitte.dao;

import java.util.List;
import com.deloitte.model.Flight;

public interface FlightDao {
	List<Flight> searchFlights(String source, String destination);
	Flight findById(long flightId);
	long createFlight(Flight flight);
}
