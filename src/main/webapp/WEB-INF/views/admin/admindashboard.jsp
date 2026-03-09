
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
  <title>Admin Dashboard</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background: #f5f7fa;
    }

    .topbar {
      background: #1f2937;
      color: #fff;
      padding: 12px 18px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .brand { font-weight: 700; }

    .pill {
      background: #fbbf24;
      color: #111827;
      padding: 3px 10px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 700;
      margin-left: 8px;
    }

    /* Right-side actions */
    .nav-actions{
      display:flex;
      align-items:center;
      gap: 10px;
    }
    .top-link{
      display:inline-flex;
      align-items:center;
      justify-content:center;
      height: 34px;
      padding: 0 12px;
      border-radius: 10px;
      text-decoration:none;
      font-weight: 700;
      font-size: 13px;
      color: #e5e7eb;
      border: 1px solid rgba(255,255,255,.22);
      background: transparent;
    }
    .top-link:hover{
      background: rgba(255,255,255,.08);
    }
    .top-link.logout{
      border-color: rgba(239,68,68,.45);
      color: #fecaca;
    }
    .top-link.logout:hover{
      background: rgba(239,68,68,.12);
    }

    .container {
      max-width: 980px;
      margin: 24px auto;
      padding: 0 16px;
    }

    h2 {
      margin: 0 0 6px 0;
      color: #111827;
    }

    .sub {
      margin: 0 0 18px 0;
      color: #6b7280;
      font-size: 13px;
    }

    .grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 18px;
    }

    .card {
      background: #fff;
      border: 1px solid #e5e7eb;
      border-radius: 10px;
      padding: 18px;
      box-shadow: 0 1px 2px rgba(0, 0, 0, .05);
    }

    .card h3 {
      margin: 0 0 8px 0;
      color: #111827;
    }

    .card p {
      margin: 0 0 14px 0;
      color: #6b7280;
      font-size: 13px;
    }

    .btn {
      display: inline-block;
      padding: 10px 14px;
      border-radius: 8px;
      text-decoration: none;
      font-weight: 700;
      font-size: 13px;
    }

    .btn-primary {
      background: #2563eb;
      color: #fff;
    }

    .btn-outline {
      border: 1px solid #10b981;
      color: #10b981;
      background: #fff;
    }

    @media ( max-width : 760px) {
      .grid { grid-template-columns: 1fr; }
    }
  </style>
</head>

<body>
  <div class="topbar">
    <div class="brand">
      Flight Reservation <span class="pill">Admin</span>
    </div>

    <div class="nav-actions">
      <a class="top-link" href="${pageContext.request.contextPath}/">Home</a>
      <a class="top-link logout" href="${pageContext.request.contextPath}/admin/logout">Logout</a>
    </div>
  </div>

  <div class="container">
    <h2>Admin Dashboard</h2>
    <p class="sub">Flight Management</p>

    <div class="grid">
      <div class="card">
        <h3>Add New Flight</h3>
        <p>Create new flight routes and schedules.</p>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/flights/new">Add Flight</a>
      </div>

      <div class="card">
        <h3>View Flights</h3>
        <p>View flights with bookings (Upcoming / Completed).</p>
        <a class="btn btn-outline" href="${pageContext.request.contextPath}/admin/flights">View Flights</a>
      </div>
    </div>
  </div>
</body>
</html>
