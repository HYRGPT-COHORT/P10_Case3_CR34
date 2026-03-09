<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%><!DOCTYPE html> <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Flight Reservation - Login</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
	height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.login-card {
	width: 100%;
	max-width: 400px;
	border: none;
	border-radius: 15px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
	background-color: #ffffff;
}

.brand-title {
	font-weight: 800;
	color: #1e3c72;
	letter-spacing: -1px;
}

.btn-primary {
	background-color: #1e3c72;
	border: none;
	padding: 10px;
	font-weight: 600;
}

.btn-primary:hover {
	background-color: #2a5298;
}

.signup-section {
	border-top: 1px solid #eee;
	margin-top: 20px;
	padding-top: 20px;
}
</style>
</head>
<body>
	<div class="card login-card p-4">
		<div class="text-center mb-4">
			<h2 class="brand-title">✈ FLIGHT BOOKING SYSTEM</h2>
			<p class="text-muted">Welcome back! Please login.</p>
		</div>
		<%-- Handling Error Messages from Servlet --%>
		<%
		if (request.getAttribute("error") != null) {
		%>
		<div class="alert alert-danger py-2 text-center"
			style="font-size: 0.85rem;">
			<%=request.getAttribute("error")%>
		</div>
		<%
		}
		%>
		<form:form action="${pageContext.request.contextPath}/processLogin"
			method="post" modelAttribute="user">

			<div class="mb-3">
				<label class="form-label fw-semibold">Email Address</label>
				<form:input path="email" type="email" class="form-control"
					placeholder="name@example.com" />
				<form:errors path="email" cssClass="text-danger" />
			</div>

			<div class="mb-4">
				<label class="form-label fw-semibold">Password</label>
				<form:password path="password" class="form-control"
					placeholder="••••••••" />
				<form:errors path="password" cssClass="text-danger" />
			</div>

			<div class="d-grid mb-3">
				<button type="submit" class="btn btn-primary">Sign In</button>
			</div>
		</form:form>
		<div class="signup-section text-center">
			<span class="text-muted">Don’t have an account?</span> <a
				href="${pageContext.request.contextPath}/signup" class="fw-semibold">
				Sign up here </a>
		</div>
	</div>
</body>
</html>
