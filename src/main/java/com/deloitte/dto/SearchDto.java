
package com.deloitte.dto;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;

public class SearchDto {

    @NotBlank(message = "From is required.")
    @Size(min = 2, max = 40, message = "From must be 2–40 characters.")
    @Pattern(regexp = "^[a-zA-Z ]+$", message = "From must contain only letters.")
    private String from;

    @NotBlank(message = "To is required.")
    @Size(min = 2, max = 40, message = "To must be 2–40 characters.")
    @Pattern(regexp = "^[a-zA-Z ]+$", message = "To must contain only letters.")
    private String to;

	public String getFrom() {
		return from;
	}

	public void setFrom(String from) {
		this.from = from;
	}

	public String getTo() {
		return to;
	}

	public void setTo(String to) {
		this.to = to;
	}
}
