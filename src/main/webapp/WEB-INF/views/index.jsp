<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%-- 1. ADD THIS TAGLIB DIRECTIVE --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Flight Reservation - Home</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background: linear-gradient(to right, #1e3c72, #2a5298);
	min-height: 100vh;
}

.search-card {
	border-radius: 18px;
	box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
	border: 0;
}

.navbar-brand {
	font-weight: 700;
}

.form-control.form-control-lg {
	border-radius: 12px;
	padding: 1rem 1.25rem;
	font-size: 1.1rem;
}
/* Style for the results table */
.results-section {
	margin-top: 2rem;
	border-top: 1px solid #eee;
	pt-4;
}
</style>
</head>
<body class="d-flex flex-column min-vh-100">

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand" href="${pageContext.request.contextPath}/">✈
				Flight Reservation</a>
			<div class="d-flex gap-2">
				<a href="${pageContext.request.contextPath}/login"
					class="btn btn-outline-light">Login</a> <a
					href="${pageContext.request.contextPath}/signup"
					class="btn btn-outline-light">SignUp</a>
			</div>
		</div>
	</nav>

	<main
		class="flex-grow-1 d-flex align-items-start align-items-md-center">
		<div class="container my-5">
			<div class="row justify-content-center">
				<div class="col-12 col-lg-11 col-xl-10">
					<div class="card search-card p-4 p-md-5">
						<h2 class="text-center mb-4">Search Flights</h2>


						<%-- Note: Method changed to POST to match Controller and action to /search --%>
						<form:form action="${pageContext.request.contextPath}/search"
							method="POST" modelAttribute="search">
							<div class="row g-3 align-items-end">
								<div class="col-12 col-md-6">
									<label class="form-label mb-2">From</label>
									<form:input path="from" cssClass="form-control form-control-lg"
										placeholder="Enter departure city" />
									<form:errors path="from" cssClass="text-danger small" />
								</div>

								<div class="col-12 col-md-6">
									<label class="form-label mb-2">To</label>
									<form:input path="to" cssClass="form-control form-control-lg"
										placeholder="Enter destination city" />
									<form:errors path="to" cssClass="text-danger small" />
								</div>

								<div class="col-12 d-grid mt-2">
									<button type="submit" class="btn btn-primary btn-lg">Search
										Flights</button>
								</div>
							</div>
						</form:form>
						<%-- 2. DYNAMIC RESULTS SECTION --%>
						<c:if test="${not empty availableFlights}">
							<div class="results-section mt-5">
								<h4 class="mb-3">Available Flights</h4>
								<div class="table-responsive">
									<table class="table table-hover align-middle">
										<thead class="table-light">
											<tr>
												<th>Flight No</th>
												<th>Departure</th>
												<th>Arrival</th>
												<th>Price</th>
												<th>Action</th>
											</tr>
										</thead>
										<tbody>
											<c:forEach var="f" items="${availableFlights}">
												<tr>
													<td><strong>${f.flightNumber}</strong></td>
													<td>${f.departureTime}</td>
													<td>${f.arrivalTime}</td>
													<td>₹${f.pricePerSeat}</td>
													<td><a
														href="${pageContext.request.contextPath}/book?flightId=${f.flightId}"
														class="btn btn-sm btn-success">Book Now</a></td>
												</tr>
											</c:forEach>
										</tbody>
									</table>
								</div>
							</div>
						</c:if>

						<%-- Show message if no flights found --%>
						<c:if test="${empty availableFlights && not empty searchSource}">
							<div class="alert alert-warning mt-4 text-center">No
								flights found from ${searchSource} to ${searchDest}.</div>
						</c:if>

					</div>
				</div>
			</div>
		</div>

	</main>

	<footer class="bg-dark text-white text-center py-3 mt-auto"> ©
		2026 Flight Reservation System </footer>

</body>
</html>
