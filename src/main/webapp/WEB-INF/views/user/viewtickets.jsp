
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>My Tickets</title>
  <style>
    body{font-family:Arial,Helvetica,sans-serif;background:#f6f8fb;margin:0}
    .wrap{max-width:1100px;margin:24px auto;padding:0 16px}
    .top{display:flex;justify-content:space-between;align-items:flex-end;gap:12px;margin-bottom:12px}
    .top h2{margin:0}
    .muted{color:#6b7280;font-size:13px}
    .grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(320px,1fr));gap:14px}
    .card{background:#fff;border:1px solid #e5e7eb;border-radius:10px;overflow:hidden}
    .head{background:#1976d2;color:#fff;padding:10px 12px;display:flex;justify-content:space-between;align-items:center;font-weight:700}
    .badge{background:rgba(255,255,255,.18);border:1px solid rgba(255,255,255,.25);padding:4px 10px;border-radius:999px;font-size:12px}
    .body{padding:12px}
    .sec{border-top:1px solid #e5e7eb;margin-top:10px;padding-top:10px}
    .sec:first-child{border-top:none;margin-top:0;padding-top:0}
    .sec h4{margin:0 0 8px;color:#1976d2;font-size:13px;letter-spacing:.4px;text-transform:uppercase}
    .row{display:flex;gap:14px;flex-wrap:wrap}
    .field{flex:1 1 140px}
    .label{font-size:12px;color:#6b7280}
    .value{font-size:14px;font-weight:700;margin-top:2px}
    .chip{display:inline-block;padding:4px 10px;border-radius:999px;border:1px solid #e5e7eb;background:#eef2ff;font-size:12px}
    .status{display:inline-block;padding:4px 10px;border-radius:999px;border:1px solid #e5e7eb;background:#fff;font-size:12px}
    .confirmed{background:#ecfdf5;border-color:#a7f3d0;color:#065f46}
    .cancelled{background:#fef2f2;border-color:#fecaca;color:#991b1b}
    .empty{background:#fff;border:1px dashed #e5e7eb;border-radius:10px;padding:16px;color:#6b7280}
  </style>
</head>
<body>
<div class="wrap">
  <div class="top">
    <div>
      <h2>My Tickets</h2>
      <div class="muted">Tickets shown: <b><c:out value="${fn:length(tickets)}"/></b></div>
    </div>
    <div class="muted">
      <a href="${pageContext.request.contextPath}/user/mybookings">← Back to My Bookings</a>
    </div>
  </div>

  <c:if test="${empty tickets}">
    <div class="empty">No tickets found for this booking.</div>
  </c:if>

  <c:if test="${not empty tickets}">
    <div class="grid">
      <c:forEach var="t" items="${tickets}">
        <div class="card">
          <div class="head">
            <div>Flight Ticket</div>
            <div class="badge">PNR: <c:out value="${t.pnrNo}"/></div>
          </div>

          <div class="body">
            <div class="sec">
              <h4>Passenger Information</h4>
              <div class="row">
                <div class="field"><div class="label">Name</div><div class="value"><c:out value="${t.passengerName}"/></div></div>
                <div class="field"><div class="label">Gender</div><div class="value"><c:out value="${t.gender}"/></div></div>
                <div class="field"><div class="label">Age</div><div class="value"><c:out value="${t.age}"/></div></div>
              </div>
            </div>

            <div class="sec">
              <h4>Travel Information</h4>
              <div class="row">
                <div class="field"><div class="label">Journey Date</div><div class="value"><c:out value="${t.journeyDate}"/></div></div>
                <div class="field"><div class="label">Seat Number</div><div class="value"><span class="chip"><c:out value="${t.seatNo}"/></span></div></div>
              </div>
            </div>

            <div class="sec">
              <h4>Booking Details</h4>
              <div class="row">
                <div class="field"><div class="label">Booking ID</div><div class="value">#<c:out value="${t.bookingId}"/></div></div>
                <div class="field">
                  <div class="label">Status</div>
                  <div class="value">
                    <c:choose>
                      <c:when test="${t.status == 'CONFIRMED'}"><span class="status confirmed">CONFIRMED</span></c:when>
                      <c:when test="${t.status == 'CANCELLED'}"><span class="status cancelled">CANCELLED</span></c:when>
                      <c:otherwise><span class="status"><c:out value="${t.status}"/></span></c:otherwise>
                    </c:choose>
                  </div>
                </div>
              </div>
            </div>

          </div>
        </div>
      </c:forEach>
    </div>
  </c:if>
</div>
</body>
</html>
