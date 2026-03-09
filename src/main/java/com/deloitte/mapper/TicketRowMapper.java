
package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.dto.TicketDto;

public class TicketRowMapper implements RowMapper<TicketDto> {
  @Override
  public TicketDto mapRow(ResultSet rs, int rowNum) throws SQLException {
    TicketDto t = new TicketDto();

    long pnr = rs.getLong("pnr_no");
    t.setPnrNo(rs.wasNull() ? null : pnr);

    t.setBookingId(rs.getLong("booking_id"));
    t.setPassengerName(rs.getString("passenger_name"));
    t.setGender(rs.getString("gender"));
    t.setAge(rs.getInt("age"));

    java.sql.Date jd = rs.getDate("journey_date");
    t.setJourneyDate(jd == null ? null : jd.toLocalDate());

    t.setSeatNo(rs.getString("seat_no"));
    t.setStatus(rs.getString("ticket_status"));

    return t;
  }
}
