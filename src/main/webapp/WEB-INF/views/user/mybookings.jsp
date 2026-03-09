
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
.page {
	max-width: 1050px;
	margin: 28px auto;
	padding: 0 14px;
	font-family: Arial, sans-serif;
	color: #1f2937;
}

.card {
	background: #fff;
	border: 1px solid #e5e7eb;
	border-radius: 10px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, .05);
	overflow: hidden;
}

.card-hd {
	padding: 14px 18px;
	border-bottom: 1px solid #e5e7eb;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.title {
	font-size: 18px;
	font-weight: 700;
	margin: 0;
}

.muted {
	color: #6b7280;
	font-size: 12px;
}

.table-wrap {
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 720px;
}

thead th {
	text-align: left;
	font-size: 12px;
	letter-spacing: .02em;
	text-transform: uppercase;
	color: #6b7280;
	background: #f9fafb;
	padding: 12px 14px;
	border-bottom: 1px solid #e5e7eb;
}

tbody td {
	padding: 12px 14px;
	border-bottom: 1px solid #f1f5f9;
	vertical-align: middle;
}

tbody tr:hover {
	background: #fafafa;
}

.pill {
	display: inline-block;
	padding: 4px 10px;
	border-radius: 999px;
	font-size: 12px;
	font-weight: 700;
}

.pill-green {
	background: #e7f6ec;
	color: #166534;
	border: 1px solid #b7e3c4;
}

.pill-gray {
	background: #f3f4f6;
	color: #374151;
	border: 1px solid #e5e7eb;
}

.btn {
	display: inline-block;
	padding: 8px 12px;
	border-radius: 8px;
	font-size: 13px;
	font-weight: 700;
	border: 1px solid transparent;
	text-decoration: none;
	cursor: pointer;
}

.btn-info {
	background: #0ea5e9;
	border-color: #0ea5e9;
	color: #fff;
}

.btn-danger {
	background: #ef4444;
	border-color: #ef4444;
	color: #fff;
}

.btn:disabled, .btn[disabled] {
	opacity: .55;
	cursor: not-allowed;
}

.actions {
	display: flex;
	gap: 10px;
	align-items: center;
}

.inline {
	display: inline;
	margin: 0;
}
</style>

<div class="page">
	<div class="card">
		<div class="card-hd">
			<h2 class="title">My Bookings</h2>
			<div class="hd-right">
				<a class="btn btn-outline"
					href="${pageContext.request.contextPath}/user/dashboard"> Go to
					Dashboard </a>
		</div>
		</div>

		<div class="table-wrap">
			<table>
				<thead>
					<tr>
						<th>Booking ID</th>
						<th>Flight Number</th>
						<th>Journey Date</th>
						<th>Status</th>
						<th style="width: 260px;">Actions</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="b" items="${bookings}">
						<tr>
							<td><b>${b.bookingId}</b></td>
							<td><c:choose>
									<c:when test="${not empty b.flightNumber}">${b.flightNumber}</c:when>
									<c:otherwise>${b.flightId}</c:otherwise>
								</c:choose></td>
							<td>${b.journeyDate}</td>

							<td><c:choose>
									<c:when test="${b.status eq 'CONFIRMED'}">
										<span class="pill pill-green">BOOKED</span>
									</c:when>
									<c:when test="${b.status eq 'CANCELLED'}">
										<span class="pill pill-gray">CANCELLED</span>
									</c:when>
									<c:otherwise>
										<span class="pill pill-gray">${b.status}</span>
									</c:otherwise>
								</c:choose></td>

							<td>
								<div class="actions">
									<a class="btn btn-info"
										href="${pageContext.request.contextPath}/user/mybookings/${b.bookingId}/tickets">
										View Tickets </a>

									<form class="inline" method="post"
										action="${pageContext.request.contextPath}/user/mybookings/${b.bookingId}/cancel">
										<button type="submit" class="btn btn-danger"
											<c:if test="${b.status eq 'CANCELLED'}">disabled</c:if>>
											Cancel</button>
									</form>
								</div>
							</td>
						</tr>
					</c:forEach>

					<c:if test="${empty bookings}">
						<tr>
							<td colspan="4" class="muted" style="padding: 16px 14px;">No
								bookings found.</td>
						</tr>
					</c:if>
				</tbody>
			</table>
		</div>
	</div>
</div>
