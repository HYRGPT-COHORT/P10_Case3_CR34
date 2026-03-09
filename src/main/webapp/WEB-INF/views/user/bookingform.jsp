<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!doctype html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Book Flight</title>

  <style>
    :root{
      --bg: #f4f6f9;
      --card: #ffffff;
      --text: #111827;
      --muted: #6b7280;
      --border: rgba(17, 24, 39, .12);
      --shadow: 0 18px 55px rgba(17,24,39,.12);
      --brand: #0d6efd;
      --brand2: #0b5ed7;
      --danger: #dc3545;
      --radius-lg: 16px;
      --radius-md: 12px;
      --radius-sm: 10px;
    }

    *{ box-sizing: border-box; }
    body{
      margin: 0;
      font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
      background: var(--bg);
      color: var(--text);
    }

    .page{
      min-height: 100vh;
      display: grid;
      place-items: center;
      padding: 28px 14px;
    }

    .card{
      width: 980px;
      max-width: 100%;
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow);
      overflow: hidden;
    }

    .header{
      padding: 16px 18px;
      display: flex;
      align-items: center;
      gap: 12px;
      border-bottom: 1px solid var(--border);
    }

    .hgroup{ flex: 1; min-width: 0; }
    .title{
      margin: 0;
      font-size: 22px;
      font-weight: 900;
      letter-spacing: -0.02em;
      line-height: 1.15;
    }
    .subtitle{
      margin: 4px 0 0;
      color: var(--muted);
      font-weight: 600;
      font-size: .95rem;
    }

    .btn{
      display: inline-flex;
      align-items: center;
      justify-content: center;
      height: 40px;
      padding: 0 14px;
      border-radius: 10px;
      border: 1px solid transparent;
      font-weight: 800;
      text-decoration: none;
      cursor: pointer;
      user-select: none;
      white-space: nowrap;
    }
    .btn-secondary{
      background: #6c757d;
      border-color: #6c757d;
      color: #fff;
    }
    .btn-secondary:hover{ background: #5c636a; border-color: #5c636a; }

    .body{ padding: 18px; }

    /* Flight tiles */
    .flight-grid{
      background: #fbfcfe;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      padding: 14px;
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 12px;
    }
    .tile{
      background: #fff;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      padding: 12px;
      min-height: 68px;
    }
    .k{
      color: var(--muted);
      font-size: .78rem;
      text-transform: uppercase;
      letter-spacing: .08em;
      font-weight: 900;
      margin-bottom: 2px;
    }
    .v{
      font-weight: 950;
      font-size: 1.05rem;
      word-break: break-word;
    }

    .route{
      margin: 14px 0 10px;
      text-align: center;
      font-weight: 950;
      font-size: 1.2rem;
      letter-spacing: -0.01em;
    }
    .route small{
      display: block;
      margin-top: 4px;
      color: var(--muted);
      font-weight: 650;
      font-size: .92rem;
    }

    /* Form */
    .form-wrap{
      margin-top: 10px;
      display: flex;
      justify-content: center;
    }
    .form-card{
      width: 720px;
      max-width: 100%;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      padding: 16px;
      background: #fff;
    }

    .alert{
      border: 1px solid rgba(220,53,69,.35);
      background: rgba(220,53,69,.06);
      color: #7a1c26;
      border-radius: var(--radius-md);
      padding: 10px 12px;
      margin-bottom: 12px;
      font-weight: 700;
    }

    .form-grid{
      display: grid;
      grid-template-columns: 200px 1fr; /* keeps label + box on same row */
      gap: 12px 14px;
      align-items: center;
    }

    label{
      font-weight: 900;
      justify-self: end; /* right-align labels */
    }
    .req{ color: var(--danger); font-weight: 900; }

    .control{
      width: 100%;
      height: 46px;
      border-radius: var(--radius-sm);
      border: 1px solid rgba(17,24,39,.20);
      padding: 0 12px;
      font-size: 1rem;
      outline: none;
      background: #fff;
    }
    .control:focus{
      border-color: rgba(13,110,253,.65);
      box-shadow: 0 0 0 .22rem rgba(13,110,253,.12);
    }

    .help{
      grid-column: 2 / 3;
      margin-top: -6px;
      font-size: .86rem;
      color: var(--danger);
      font-weight: 650;
    }

    .invalid-feedback{
      display: none;
      grid-column: 2 / 3;
      margin-top: -6px;
      font-size: .86rem;
      color: var(--danger);
      font-weight: 650;
    }
    .was-validated .control:invalid + .invalid-feedback{ display: block; }

    .actions{
      margin-top: 16px;
      display: flex;
      justify-content: center; /* centers the button */
    }
    .btn-primary{
      height: 48px;
      min-width: 220px;
      padding: 0 18px;
      border-radius: var(--radius-sm);
      background: var(--brand);
      border-color: var(--brand);
      color: #fff;
      font-weight: 950;
      letter-spacing: .01em;
    }
    .btn-primary:hover{ background: var(--brand2); border-color: var(--brand2); }

    /* Responsive */
    @media (max-width: 900px){
      .flight-grid{ grid-template-columns: repeat(2, 1fr); }
    }
    @media (max-width: 640px){
      .header{ flex-wrap: wrap; }
      .flight-grid{ grid-template-columns: 1fr; }
      .form-grid{
        grid-template-columns: 1fr; /* stack on mobile */
      }
      label{ justify-self: start; }
      .help, .invalid-feedback{ grid-column: 1 / 2; }
      .actions .btn-primary{ width: 100%; min-width: 0; }
    }
  </style>
</head>

<body>
  <div class="page">
    <div class="card">

      <div class="header">
        <div class="hgroup">
          <h1 class="title">Book Flight</h1>
          <p class="subtitle">Fill the details below to confirm booking.</p>
        </div>

        <a class="btn btn-secondary"
           href="${pageContext.request.contextPath}/user/dashboard">
          Go to Dashboard
        </a>
      </div>

      <div class="body">

        <div class="flight-grid">
          <div class="tile">
            <div class="k">Flight Number</div>
            <div class="v"><c:out value="${flight.flightNumber}" /></div>
          </div>
          <div class="tile">
            <div class="k">Flight ID</div>
            <div class="v"><c:out value="${flight.flightId}" /></div>
          </div>
          <div class="tile">
            <div class="k">Source</div>
            <div class="v"><c:out value="${flight.source}" /></div>
          </div>
          <div class="tile">
            <div class="k">Destination</div>
            <div class="v"><c:out value="${flight.destination}" /></div>
          </div>
        </div>

        <div class="route">
          <span><c:out value="${flight.source}" /></span>
          <span style="color: var(--muted); margin: 0 8px;">→</span>
          <span><c:out value="${flight.destination}" /></span>
          <small>Choose date and passengers to proceed</small>
        </div>

        <div class="form-wrap">
          <div class="form-card">
            <form:form method="post"
                       modelAttribute="bookingForm"
                       action="${pageContext.request.contextPath}/booking/bookNow"
                       cssClass="needs-validation"
                       novalidate="novalidate">

              <form:hidden path="flightId" />

              <form:errors element="div" cssClass="alert" />

              <div class="form-grid">
                <!-- Journey Date -->
                <label for="journeyDate">Journey Date <span class="req">*</span></label>
                <div>
                  <form:input path="journeyDate"
                              id="journeyDate"
                              type="date"
                              cssClass="control"
                              required="required" />
                  <div class="invalid-feedback">Please choose a valid journey date.</div>
                  <form:errors path="journeyDate" cssClass="help" />
                </div>

                <!-- Passenger Count -->
                <label for="passengerCount">Passengers <span class="req">*</span></label>
                <div>
                  <form:input path="passengerCount"
                              id="passengerCount"
                              type="number"
                              min="1"
                              step="1"
                              cssClass="control"
                              placeholder="e.g., 1"
                              required="required" />
                  <div class="invalid-feedback">Please enter a valid number.</div>
                  <form:errors path="passengerCount" cssClass="help" />
                </div>
              </div>

              <div class="actions">
                <button type="submit" class="btn btn-primary btn-primary">
                  Book Now
                </button>
              </div>

            </form:form>
          </div>
        </div>

      </div>
    </div>
  </div>

  <script>
    (function () {
      var dateInput = document.getElementById('journeyDate');
      if (dateInput) {
        var today = new Date();
        var yyyy = today.getFullYear();
        var mm = String(today.getMonth() + 1).padStart(2, '0');
        var dd = String(today.getDate()).padStart(2, '0');
        dateInput.min = yyyy + '-' + mm + '-' + dd;
      }

      var form = document.querySelector('.needs-validation');
      if (form) {
        form.addEventListener('submit', function (event) {
          if (!form.checkValidity()) {
            event.preventDefault();
            event.stopPropagation();
          }
          form.classList.add('was-validated');
        }, false);
      }
    })();
  </script>
</body>
</html>
