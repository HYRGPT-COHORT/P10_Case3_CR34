
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Booking Confirmation</title>

  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css" />

  <style>
    :root{
      --nav-bg: #1f232a;

      /* Match your UI background */
      --grad-top: #2f63b8;
      --grad-bottom: #193a76;

      --border: rgba(17, 24, 39, 0.10);
      --muted: #6b7280;

      --radius-lg: 18px;
      --radius-md: 12px;
    }

    body{ margin:0; background:#0f172a; }

    .topbar{
      background: var(--nav-bg);
      border-bottom: 1px solid rgba(255,255,255,.10);
    }
    .brand{
      font-weight: 800;
      letter-spacing: -0.02em;
      color: #fff;
      text-decoration: none;
      font-size: 22px;
      display:inline-flex;
      align-items:center;
      gap: 10px;
    }

    .page-wrap{
      min-height: calc(100vh - 64px - 64px);
      display:flex;
      align-items:center;
      justify-content:center;
      padding: 34px 14px;
      background: linear-gradient(180deg, var(--grad-top), var(--grad-bottom));
    }

    .card-shell{
      width: 980px;
      max-width: 100%;
      background:#fff;
      border:1px solid var(--border);
      border-radius: var(--radius-lg);
      overflow:hidden;
      box-shadow: 0 18px 60px rgba(0,0,0,.28);
    }

    .card-head{
      padding: 26px 28px 18px;
      border-bottom: 1px solid rgba(17,24,39,.08);
      text-align:center;
    }

    .title{
      margin:0;
      font-size: 46px;
      font-weight: 900;
      letter-spacing: -0.02em;
    }

    .card-body{ padding: 22px 28px 28px; }

    .pill-row{
      display:flex;
      justify-content:flex-start;
      margin: 8px 0 10px;
    }
    .pill{
      display:inline-flex;
      align-items:center;
      gap: 10px;
      padding: 10px 14px;
      border-radius: 999px;
      border: 1px solid rgba(13,110,253,.22);
      background: rgba(13,110,253,.06);
      font-weight: 900;
      color:#0b2d64;
    }
    .pill .label{ color:#0d6efd; }

    .route{
      text-align:center;
      margin: 12px 0 4px;
      font-size: 26px;
      font-weight: 900;
      letter-spacing: -0.01em;
    }
    .sub{
      text-align:center;
      color: var(--muted);
      font-weight: 700;
      margin: 0 0 18px;
    }

    /* Center + align details (fixes left-heavy look) */
    .details-wrap{
      max-width: 820px;
      margin: 0 auto; /* center the whole section */
      border: 1px solid rgba(17,24,39,.10);
      border-radius: var(--radius-md);
      background: #f8fafc;
      padding: 18px;
    }
    .details-grid{
      display:grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 14px 16px;
    }
    .tile{
      background:#fff;
      border: 1px solid rgba(17,24,39,.10);
      border-radius: 12px;
      padding: 14px 16px;
      min-height: 74px;
    }
    .k{
      font-size: 12px;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: .10em;
      font-weight: 900;
      margin: 0 0 6px;
    }
    .v{
      font-size: 18px;
      font-weight: 900;
      color: #111827;
      margin: 0;
      line-height: 1.2;
      word-break: break-word;
    }

    .actions{
      display:flex;
      justify-content:center;
      align-items:center;
      gap: 14px;
      flex-wrap: wrap;
      margin-top: 18px;
    }
    .btn-solid{
      min-width: 260px;
      height: 48px;
      border-radius: 12px;
      font-weight: 900;
    }

    .footer{
      background: var(--nav-bg);
      color: #fff;
      text-align:center;
      padding: 18px 12px;
      border-top: 1px solid rgba(255,255,255,.10);
    }

    @media (max-width: 768px){
      .title{ font-size: 34px; }
      .route{ font-size: 20px; }
      .details-grid{ grid-template-columns: 1fr; }
      .pill-row{ justify-content:center; }
      .btn-solid{ width: 100%; min-width: 0; }
      .card-head, .card-body{ padding-left: 18px; padding-right: 18px; }
    }

    @media print{
      .no-print{ display:none !important; }
      body{ background:#fff !important; }
      .page-wrap{ background:#fff !important; min-height:auto; padding:0; }
      .card-shell{ box-shadow:none; border:none; }
      .details-wrap{ border-color:#d1d5db; background:#fff; }
    }
  </style>
</head>

<body>
  <!-- Topbar -->
  <div class="topbar no-print">
    <div class="container-fluid px-4">
      <div class="d-flex align-items-center" style="height:64px;">
        <a class="brand" href="${pageContext.request.contextPath}/">
          ✈ <span>Flight Reservation</span>
        </a>

        <a class="btn btn-outline-light ms-auto"
           href="${pageContext.request.contextPath}/booking/user/dashboard">
          Dashboard
        </a>
      </div>
    </div>
  </div>

  <!-- Page -->
  <div class="page-wrap">
    <div class="card-shell">

      <div class="card-head">
        <h1 class="title">Booking Confirmed</h1>
      </div>

      <div class="card-body">
        <div class="pill-row">
          <div class="pill">
            <span class="label">Booking ID</span>
            <span><c:out value="${bookingId}" default="(not available)" /></span>
          </div>
        </div>

        <div class="route">
          <c:out value="${flight.source}" default="-" /> → <c:out value="${flight.destination}" default="-" />
        </div>
        <p class="sub">Please save or print this confirmation.</p>

        <div class="details-wrap">
          <div class="details-grid">
            <div class="tile">
              <div class="k">Flight Number</div>
              <p class="v"><c:out value="${flight.flightNumber}" default="-" /></p>
            </div>

            <div class="tile">
              <div class="k">Flight ID</div>
              <p class="v"><c:out value="${flight.flightId}" default="-" /></p>
            </div>

            <div class="tile">
              <div class="k">Journey Date</div>
              <p class="v"><c:out value="${journeyDate}" default="-" /></p>
            </div>

            <div class="tile">
              <div class="k">Passengers</div>
              <p class="v"><c:out value="${passengerCount}" default="-" /></p>
            </div>
          </div>
        </div>

        <div class="actions no-print">
          
          <button type="button" class="btn btn-primary btn-solid" onclick="window.print()">
            Print Confirmation
          </button>
        </div>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <div class="footer no-print">
    © 2026 Flight Reservation System
  </div>

  <script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>
</body>
</html>
