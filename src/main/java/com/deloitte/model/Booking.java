package com.deloitte.model;
 
import java.sql.Date;
public class Booking {
 
    long bookingId;
    Date bookingDate;
    Date journeyDate;
    int seats;
    double totalPrice;
    String status;
    long flightId;
    long userId;
    
    String flightNumber; // <-- add

    public String getFlightNumber() { 
    	return flightNumber; 
    	}
    public void setFlightNumber(String flightNumber) { 
    	this.flightNumber = flightNumber; 
    	}
 
    public long getBookingId() {
        return bookingId;
    }
 
    public void setBookingId(long bookingId) {
        this.bookingId = bookingId;
    }
 
    public Date getBookingDate() {
        return bookingDate;
    }
 
    public void setBookingDate(Date bookingDate) {
        this.bookingDate = bookingDate;
    }
 
    public Date getJourneyDate() {
        return journeyDate;
    }
 
    public void setJourneyDate(Date journeyDate) {
        this.journeyDate = journeyDate;
    }
 
    public int getSeats() {
        return seats;
    }
 
    public void setSeats(int seats) {
        this.seats = seats;
    }
 
    public double getTotalPrice() {
        return totalPrice;
    }
 
    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
 
    public String getStatus() {
        return status;
    }
 
    public void setStatus(String status) {
        this.status = status;
    }
 
    public long getFlightId() {
        return flightId;
    }
 
    public void setFlightId(long flightId) {
        this.flightId = flightId;
    }
 
    public long getUserId() {
        return userId;
    }
 
    public void setUserId(long userId) {
        this.userId = userId;
    }
   
}