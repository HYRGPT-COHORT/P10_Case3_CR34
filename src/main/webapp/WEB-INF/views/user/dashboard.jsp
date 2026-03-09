
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>User Dashboard</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <style>
    :root{
      --bg:#F4F7FF;
      --card:#FFFFFF;
      --text:#0B1B33;
      --muted:#5B6B84;
      --border:#D7E2F2;
      --blue:#1D4F91;
      --blueDark:#0E3A70;
      --shadow:0 10px 28px rgba(14,58,112,.12);
      --radius:14px;
    }

    *{ box-sizing:border-box; }
    body{
      margin:0;
      min-height:100vh;
      font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
      background: var(--bg);
      color: var(--text);
      display:flex;
      justify-content:center;
      padding:26px 14px;
    }

    .wrap{ width:min(900px, 100%); }

    .topbar{
      background: var(--blue);
      color:#fff;
      border-radius: var(--radius);
      padding:16px 18px;
      display:flex;
      align-items:center;
      justify-content:space-between;
      gap:12px;
      flex-wrap:wrap;
      box-shadow: var(--shadow);
    }

    .title{
      margin:0;
      font-size:18px;
      font-weight:800;
      letter-spacing:.2px;
    }

    .user{
      font-size:13px;
      font-weight:700;
      opacity:.95;
      word-break: break-word;
    }

    .btn{
      display:inline-block;
      padding:10px 12px;
      border-radius:10px;
      text-decoration:none;
      font-weight:800;
      font-size:14px;
      border:1px solid transparent;
      transition: filter .12s ease, transform .12s ease;
      user-select:none;
    }
    .btn:active{ transform: translateY(1px); }

    .btn-light{
      background:#fff;
      color: var(--blueDark);
      border-color: rgba(255,255,255,.45);
    }
    .btn-light:hover{ filter: brightness(.98); }

    .card{
      margin-top:14px;
      background: var(--card);
      border:1px solid var(--border);
      border-radius: var(--radius);
      box-shadow: var(--shadow);
      padding:18px;
    }

    .subtitle{
      margin:0 0 6px;
      font-size:16px;
      font-weight:900;
      color: var(--blueDark);
    }

    .hint{
      margin:0 0 14px;
      color: var(--muted);
      font-weight:600;
      line-height:1.35;
    }

    .grid{
      display:grid;
      grid-template-columns: repeat(12, 1fr);
      gap:12px;
    }

    .tile{
      grid-column: span 6;
      border:1px solid var(--border);
      border-radius: 12px;
      padding:14px;
      background:#fff;
    }

    .tile h3{
      margin:0 0 6px;
      font-size:15px;
      font-weight:900;
      color: var(--text);
    }

    .tile p{
      margin:0 0 12px;
      color: var(--muted);
      font-size:13.5px;
      line-height:1.35;
      font-weight:600;
    }

    .btn-primary{
      background: var(--blueDark);
      color:#fff;
    }
    .btn-primary:hover{ filter: brightness(1.06); }

    .btn-outline{
      background:#fff;
      color: var(--blueDark);
      border-color: var(--blueDark);
    }
    .btn-outline:hover{ filter: brightness(.98); }

    .footer{
      margin-top:10px;
      color: var(--muted);
      font-size:12.5px;
      font-weight:600;
      padding: 0 2px;
    }

    @media (max-width: 760px){
      .tile{ grid-column: span 12; }
    }
  </style>
</head>

<body>
  <div class="wrap">

    <div class="topbar">
      <div>
        <h1 class="title">User Dashboard</h1>
        <div class="user">${sessionScope.loggedInUser.email}</div>
      </div>
      <a class="btn btn-light" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

    <div class="card">
      <h2 class="subtitle">Quick actions</h2>
      <p class="hint">Use the options below to manage your bookings or search for flights.</p>

      <div class="grid">
        <div class="tile">
          <h3>My Bookings</h3>
          <p>See all your bookings and booking details.</p>
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/user/mybookings">Open My Bookings</a>
        </div>

        <div class="tile">
          <h3>Search Flights</h3>
          <p>Search available flights and start a new booking.</p>
          <a class="btn btn-outline" href="${pageContext.request.contextPath}/?hideHeader=true">Search Flights</a>
        </div>
      </div>
    </div>

    <div class="footer">
      Tip: If you don’t see bookings yet, book a flight first.
    </div>

  </div>
</body>
</html>
