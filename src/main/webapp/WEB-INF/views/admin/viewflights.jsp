<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
  <title>View Flights</title>
  <style>
    body { font-family: Arial, sans-serif; background:#f5f7fa; margin:0; }
    .wrap { max-width: 1050px; margin: 22px auto; padding: 0 16px; }
    .top { display:flex; justify-content:space-between; align-items:center; margin-bottom:12px; }
    .link { text-decoration:none; font-weight:700; color:#2563eb; font-size:13px; }
    .card { background:#fff; border:1px solid #e5e7eb; border-radius:10px; padding:14px; }
    .tabs { display:flex; gap:10px; margin-bottom:12px; }
    .tab { padding:10px 12px; border-radius:8px; border:1px solid #d1d5db; text-decoration:none; font-weight:800; font-size:13px; color:#111827; background:#fff; }
    .tab.active { background:#111827; color:#fff; border-color:#111827; }
    table { width:100%; border-collapse: collapse; }
    th, td { padding:10px; border-bottom:1px solid #e5e7eb; text-align:left; font-size:13px; }
    th { background:#f9fafb; font-size:12px; color:#374151; }
    .muted { color:#6b7280; font-size:13px; padding:12px 0; }
    .num { text-align:right; }
  </style>
</head>
<body>
  <div class="wrap">
    <div class="top">
      <h2 style="margin:0;">View Flights</h2>
      <a class="link" href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a>
    </div>

    <div class="card">
      <div class="tabs">
        <a class="tab ${activeTab == 'upcoming' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/flights?tab=upcoming">Upcoming Journeys</a>

        <a class="tab ${activeTab == 'completed' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/flights?tab=completed">Completed Journeys</a>
      </div>

      <c:if test="${empty journeys}">
        <div class="muted">No journeys found.</div>
      </c:if>

      <c:if test="${not empty journeys}">
        <table>
          <thead>
            <tr>
              <th>Flight Number</th>
              <th>Journey Date</th>
              <th class="num">Total Passengers</th>
              <th class="num">Total Bookings</th>
              <th class="num">Total Revenue</th>
              <th class="num">Days Until Journey</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="j" items="${journeys}">
              <tr>
                <td><c:out value="${j.flightNumber}"/></td>
                <td><fmt:formatDate value="${j.journeyDate}" pattern="yyyy-MM-dd"/></td>
                <td class="num"><c:out value="${j.totalPassengers}"/></td>
                <td class="num"><c:out value="${j.totalBookings}"/></td>
                <td class="num"><fmt:formatNumber value="${j.totalRevenue}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                <td class="num"><c:out value="${j.daysUntilJourney}"/></td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </c:if>
    </div>
  </div>
</body>
</html>
