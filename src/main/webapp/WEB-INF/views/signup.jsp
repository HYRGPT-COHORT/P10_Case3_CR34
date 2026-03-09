<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%><!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>SignUp - Flight Reservation</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
	height: 100vh;
}

.signup-box {
	margin-top: 100px;
}

.card {
	border-radius: 15px;
	border: none;
}

.navbar-brand {
	font-weight: bold;
}
.error-msg { 
    font-size: 0.85rem; color: #dc3545; margin-top: 5px; display: block; 
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark bg-transparent">
		<div class="container-fluid">
			<a class="navbar-brand" href="index">✈ Flight Reservation System</a>
			<div class="d-flex">
				<a href="${pageContext.request.contextPath}/index">Home</a>
			</div>
		</div>
	</nav>
	<div class="container signup-box">
		<div class="row justify-content-center">
			<div class="col-md-4">
				<div class="card shadow-lg p-4">
					<h4 class="text-center mb-4" style="color: #1e3c72;">Create
						Account</h4>
					<%-- 1. Changed action to /registerUser and added modelAttribute --%>
					<form:form action="${pageContext.request.contextPath}/registerUser"
						method="post" modelAttribute="user">
						<div class="mb-3">
							<label class="form-label fw-semibold">Email Address</label>
							<%-- 2. Used form:input and path --%>
							<form:input path="email" class="form-control"
								placeholder="Enter your email" />
							<%-- 3. Added error tag --%>
							<form:errors path="email" cssClass="error-msg" />
						</div>
						<div class="mb-3">
							<label class="form-label fw-semibold">Password</label>
							<%-- 4. Used form:password and path --%>
							<form:password path="password" class="form-control"
								placeholder="Min. 6 characters" />
							<form:errors path="password" cssClass="error-msg" />
						</div>
						<button type="submit" class="btn btn-primary w-100 mb-3"
							style="background-color: #1e3c72; border: none;">Sign Up
						</button>
						<div class="text-center">
							<small class="text-muted">Already have an account? </small> <a
								href="${pageContext.request.contextPath}/login">Login here</a>
						</div>
					</form:form>
				</div>
			</div>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
