
package com.deloitte.dto;

import javax.validation.constraints.Max;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;

public class PassengerForm {

    @NotBlank(message = "Passenger name is required")
    @Size(min = 2, max = 60, message = "Passenger name must be 2 to 60 characters")
    private String passengerName;

    @NotNull(message = "Age is required")
    @Min(value = 0, message = "Age must be 0 or more")
    @Max(value = 120, message = "Age must be 120 or less")
    private Integer age;

    @NotBlank(message = "Gender is required")
    @Pattern(
        regexp = "(?i)MALE|FEMALE|OTHER",
        message = "Gender must be MALE, FEMALE, or OTHER"
    )
    private String gender;
    
    private Long bookingId;

    public Long getBookingId() { return bookingId; }
    public void setBookingId(Long bookingId) { this.bookingId = bookingId; }

    public String getPassengerName() {
        return passengerName;
    }

    public void setPassengerName(String passengerName) {
        this.passengerName = passengerName;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }
}
