package com.deloitte.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;
@Service
public class FlightServiceImpl implements FlightService {

	
	@Autowired
    private FlightDao flightDao;
	
	@Override
	public List<Flight> searchFlights(String source, String destination) {

		String s = (source == null) ? "" : source.trim();
        String d = (destination == null) ? "" : destination.trim();
        return flightDao.searchFlights(s, d);
	}

	@Override
	public Flight getFlight(long flightId) {
		return flightDao.findById(flightId);
		
	}

	@Override
	public long addFlight(Flight flight) {
		return flightDao.createFlight(flight);
	}

}
