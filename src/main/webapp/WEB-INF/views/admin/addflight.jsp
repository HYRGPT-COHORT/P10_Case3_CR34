<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<title>Add Flight</title>
<style>
body {
	font-family: Arial, sans-serif;
	background: #f5f7fa;
	margin: 0;
}

.wrap {
	max-width: 820px;
	margin: 22px auto;
	padding: 0 16px;
}

.card {
	background: #fff;
	border: 1px solid #e5e7eb;
	border-radius: 10px;
	padding: 18px;
}

.row {
	display: flex;
	gap: 16px;
	margin-bottom: 12px;
}

.col {
	flex: 1;
}

label {
	font-size: 12px;
	color: #374151;
	font-weight: 700;
	display: block;
	margin-bottom: 6px;
}

input {
	width: 100%;
	padding: 10px;
	border: 1px solid #d1d5db;
	border-radius: 8px;
}

.err {
	color: #dc2626;
	font-size: 12px;
	margin-top: 4px;
}

.btn {
	width: 100%;
	padding: 12px;
	background: #059669;
	color: #fff;
	border: none;
	border-radius: 8px;
	font-weight: 800;
	cursor: pointer;
}

.top {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 12px;
}

.link {
	text-decoration: none;
	font-weight: 700;
	color: #2563eb;
	font-size: 13px;
}

.ok {
	background: #ecfdf5;
	border: 1px solid #10b981;
	color: #065f46;
	padding: 10px;
	border-radius: 8px;
	margin-bottom: 12px;
}

@media ( max-width : 760px) {
	.row {
		flex-direction: column;
	}
}
</style>
</head>
<body>
	<div class="wrap">
		<div class="top">
			<h2 style="margin: 0;">Add Flight</h2>
			<a class="link"
				href="${pageContext.request.contextPath}/admin/dashboard">Back
				to Dashboard</a>
		</div>

		<div class="card">
			<c:if test="${not empty success}">
				<div class="ok">${success}</div>
			</c:if>

			<form:form method="post"
				action="${pageContext.request.contextPath}/admin/flights"
				modelAttribute="flightForm">

				<div class="row">
					<div class="col">
						<label>Flight Number</label>
						<form:input path="flightNumber" placeholder="Enter flight number" />
						<form:errors path="flightNumber" cssClass="err" />
					</div>
					<div class="col">
						<label>Capacity</label>
						<form:input path="capacity" type="number" min="1"
							placeholder="Enter capacity" />
						<form:errors path="capacity" cssClass="err" />
					</div>
				</div>

				<div class="row">
					<div class="col">
						<label>Source</label>
						<form:input path="source" placeholder="Enter source city" />
						<form:errors path="source" cssClass="err" />
					</div>
					<div class="col">
						<label>Destination</label>
						<form:input path="destination"
							placeholder="Enter destination city" />
						<form:errors path="destination" cssClass="err" />
					</div>
				</div>

				<div class="row">
					<div class="col">
						<label>Departure Time</label>
						<form:input path="departureTime" type="time" />
						<form:errors path="departureTime" cssClass="err" />
					</div>
					<div class="col">
						<label>Arrival Time</label>
						<form:input path="arrivalTime" type="time" />
						<form:errors path="arrivalTime" cssClass="err" />
					</div>
				</div>

				<div class="row">
					<div class="col">
						<label>Price per Seat</label>
						<form:input path="pricePerSeat" type="number" step="0.01"
							min="0.01" placeholder="0.00" />
						<form:errors path="pricePerSeat" cssClass="err" />
					</div>
				</div>

				<button class="btn" type="submit">Add Flight</button>
			</form:form>
		</div>
	</div>
</body>
</html>
