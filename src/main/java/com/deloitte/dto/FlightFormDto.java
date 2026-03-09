
package com.deloitte.dto;

import javax.validation.constraints.*;

public class FlightFormDto {

  @NotBlank(message="Flight Number is required")
  private String flightNumber;

  @NotBlank(message="Source is required")
  private String source;

  @NotBlank(message="Destination is required")
  private String destination;

  @NotNull(message="Capacity is required")
  @Min(value=1, message="Capacity must be at least 1")
  private Integer capacity;

  @NotBlank(message="Departure Time is required")
  private String departureTime;   // keep as "HH:mm" string from JSP

  @NotBlank(message="Arrival Time is required")
  private String arrivalTime;     // keep as "HH:mm" string from JSP

  @NotNull(message="Price per Seat is required")
  @DecimalMin(value="0.01", message="Price must be > 0")
  private Double pricePerSeat;

  // getters/setters
	public String getFlightNumber() {
		return flightNumber;
	}

	public void setFlightNumber(String flightNumber) {
		this.flightNumber = flightNumber;
	}

	public String getSource() {
		return source;
	}

	public void setSource(String source) {
		this.source = source;
	}

	public String getDestination() {
		return destination;
	}

	public void setDestination(String destination) {
		this.destination = destination;
	}

	public Integer getCapacity() {
		return capacity;
	}

	public void setCapacity(Integer capacity) {
		this.capacity = capacity;
	}

	public String getDepartureTime() {
		return departureTime;
	}

	public void setDepartureTime(String departureTime) {
		this.departureTime = departureTime;
	}

	public String getArrivalTime() {
		return arrivalTime;
	}

	public void setArrivalTime(String arrivalTime) {
		this.arrivalTime = arrivalTime;
	}

	public Double getPricePerSeat() {
		return pricePerSeat;
	}

	public void setPricePerSeat(Double pricePerSeat) {
		this.pricePerSeat = pricePerSeat;
	}
}
