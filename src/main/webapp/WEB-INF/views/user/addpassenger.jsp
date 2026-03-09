<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Add Passenger</title>

  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css" />

  <style>
    :root{
      --bg: #f4f6f9;
      --card: #ffffff;
      --text: #111827;
      --muted: #6b7280;
      --border: rgba(17, 24, 39, 0.10);
      --shadow: 0 18px 50px rgba(17, 24, 39, 0.10);

      --brand: #0d6efd;
      --brand-2: #0b5ed7;

      --info-bg: #d9f3ff;
      --info-border: #b9e7fb;
      --info-text: #0b4d67;

      --radius-lg: 14px;
      --radius-md: 12px;
      --radius-sm: 10px;
    }

    *{ box-sizing: border-box; }
    body{ margin:0; background: var(--bg); color: var(--text); font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif; }

    .page-wrap{
      min-height: 100vh;
      display:flex;
      align-items:center;
      justify-content:center;
      padding: 32px 14px;
    }

    .card-shell{
      width: 980px;
      max-width: 100%;
      background: var(--card);
      border:1px solid var(--border);
      border-radius: var(--radius-lg);
      overflow:hidden;
      box-shadow: var(--shadow);
    }

    .card-head{
      padding: 16px 20px;
      border-bottom: 1px solid var(--border);
      background: #fff;
    }

    .title{
      margin:0;
      font-size: 22px;
      font-weight: 900;
      letter-spacing: -0.02em;
      line-height: 1.15;
    }

    .sub{
      margin: 6px 0 0 0;
      color: var(--muted);
      font-size: 14px;
      font-weight: 650;
    }

    .card-body{ padding: 20px; }

    /* Progress (right side) */
    .progress-wrap{ min-width: 240px; }
    .progress{
      height: 10px;
      border-radius: 999px;
      background: rgba(17,24,39,0.08);
      overflow: hidden;
    }
    .progress-bar{
      height: 100%;
      background: var(--brand);
    }

    /* Info area (match the “nice tiles” look) */
    .info-panel{
      background: var(--info-bg);
      border: 1px solid var(--info-border);
      color: var(--info-text);
      border-radius: var(--radius-md);
      padding: 14px 16px;
      font-weight: 800;
    }

    .tiles{
      margin-top: 12px;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      padding: 14px;
      background: #fbfcfe;
    }

    .tiles-grid{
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
      font-size: 12px;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      font-weight: 900;
      margin-bottom: 2px;
    }

    .v{
      font-size: 16px;
      font-weight: 950;
      letter-spacing: 0.01em;
      word-break: break-word;
      color: var(--text);
    }

    /* Form */
    .form-shell{
      margin-top: 16px;
      display:flex;
      justify-content:center;
    }

    .form-inner{
      width: 720px;
      max-width: 100%;
    }

    .field-block{
      padding: 16px;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      background:#fff;
    }

    /* label + input in the same row */
    .form-grid{
      display: grid;
      grid-template-columns: 200px 1fr;
      gap: 12px 14px;
      align-items: center;
    }

    .form-label{
      font-weight: 900;
      margin: 0;
      justify-self: end;
    }

    .req{ color:#dc3545; font-weight: 900; }

    .control{
      width: 100% !important;
      display: block;
      height: 46px;
      border-radius: var(--radius-sm);
      border: 1px solid rgba(17, 24, 39, 0.18);
      padding: 0 12px;
      font-size: 1rem;
      background: #fff;
      outline: none;
    }

    select.control{
      padding-right: 34px;
    }

    .control:focus{
      border-color: rgba(13, 110, 253, 0.55);
      box-shadow: 0 0 0 .22rem rgba(13,110,253,.12);
    }

    /* Validation */
    .invalid-feedback{
      display:none;
      margin-top: 6px;
      font-size: .86rem;
      color: #dc3545;
      font-weight: 650;
    }
    .was-validated .control:invalid + .invalid-feedback{ display:block; }

    .err{
      margin-top: 6px;
      display:block;
    }

    .actions{
      margin-top: 16px;
      display:flex;
      justify-content:center; /* center button */
    }

    .btn-cta{
      height: 48px;
      min-width: 260px;
      border-radius: 10px;
      font-weight: 950;
      letter-spacing: 0.01em;
      background: var(--brand);
      border: 1px solid var(--brand);
      color:#fff;
    }
    .btn-cta:hover{
      background: var(--brand-2);
      border-color: var(--brand-2);
      color:#fff;
    }

    .alert{ border-radius: var(--radius-md); }

    @media (max-width: 992px){
      .tiles-grid{ grid-template-columns: repeat(2, 1fr); }
    }

    @media (max-width: 640px){
      .card-body{ padding: 16px; }
      .tiles-grid{ grid-template-columns: 1fr; }

      .form-grid{ grid-template-columns: 1fr; }
      .form-label{ justify-self: start; margin-bottom: -6px; }

      .actions .btn-cta{ width: 100%; min-width: 0; }
      .progress-wrap{ min-width: 0; width: 100%; }
    }
  </style>
</head>

<body>
  <div class="page-wrap">
    <div class="card-shell">

      <div class="card-head">
        <div class="d-flex align-items-start align-items-md-center justify-content-between gap-3 flex-wrap">
          <div>
            <h1 class="title">Add Passenger <c:out value="${currentPassengerIndex}" /></h1>
            <p class="sub">
              Passenger <c:out value="${currentPassengerIndex}" /> of <c:out value="${totalPassengers}" /> (all fields required)
            </p>
          </div>

          <div class="text-end progress-wrap">
            <div class="sub mb-2" style="margin:0;">
              Remaining:
              <strong style="color: var(--text);">
                <c:out value="${totalPassengers - currentPassengerIndex}" />
              </strong>
            </div>

            <div class="progress" aria-label="Passenger progress">
              <div class="progress-bar"
                   role="progressbar"
                   style="width: ${ (currentPassengerIndex * 100) / totalPassengers }%;"
                   aria-valuenow="${currentPassengerIndex}"
                   aria-valuemin="0"
                   aria-valuemax="${totalPassengers}">
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="card-body">

        <!-- Compact info panel (like the nice “summary” feel) -->
        <div class="info-panel">
          You’re adding passenger details for the selected booking.
        </div>

        <!-- Tiles (similar to the Book Flight page style) -->
        <div class="tiles">
          <div class="tiles-grid">
            <div class="tile">
              <div class="k">Flight Number</div>
              <div class="v"><c:out value="${flight.flightNumber}" /></div>
            </div>

            <div class="tile">
              <div class="k">Journey Date</div>
              <div class="v"><c:out value="${bookingForm.journeyDate}" /></div>
            </div>

            <div class="tile">
              <div class="k">Passenger</div>
              <div class="v"><c:out value="${currentPassengerIndex}" /> / <c:out value="${totalPassengers}" /></div>
            </div>

            <div class="tile">
              <div class="k">Remaining</div>
              <div class="v"><c:out value="${totalPassengers - currentPassengerIndex}" /></div>
            </div>
          </div>
        </div>

        <!-- Form (aligned rows) -->
        <div class="form-shell">
          <div class="form-inner">
            <div class="field-block">

              <form:form method="post"
                         modelAttribute="passengerForm"
                         action="${pageContext.request.contextPath}/passenger/submit"
                         cssClass="needs-validation"
                         novalidate="novalidate">

                <form:hidden path="bookingId" />
                <input type="hidden" name="currentPassengerIndex" value="${currentPassengerIndex}" />
                <input type="hidden" name="totalPassengers" value="${totalPassengers}" />

                <form:errors element="div" cssClass="alert alert-danger mb-3" />

                <div class="form-grid">
                  <!-- Passenger Name -->
                  <label for="passengerName" class="form-label">
                    Passenger Name <span class="req">*</span>
                  </label>
                  <div>
                    <form:input path="passengerName"
                                id="passengerName"
                                cssClass="control"
                                placeholder="Enter full name"
                                required="required" />
                    <div class="invalid-feedback">Please enter passenger name.</div>
                    <form:errors path="passengerName" cssClass="text-danger small d-block err" />
                  </div>

                  <!-- Age -->
                  <label for="age" class="form-label">
                    Age <span class="req">*</span>
                  </label>
                  <div>
                    <form:input path="age"
                                id="age"
                                type="number"
                                min="0"
                                step="1"
                                cssClass="control"
                                placeholder="Enter age"
                                required="required" />
                    <div class="invalid-feedback">Please enter a valid age.</div>
                    <form:errors path="age" cssClass="text-danger small d-block err" />
                  </div>

                  <!-- Gender -->
                  <label for="gender" class="form-label">
                    Gender <span class="req">*</span>
                  </label>
                  <div>
                    <form:select path="gender"
                                 id="gender"
                                 cssClass="control"
                                 required="required">
                      <form:option value="" label="Select gender" />
                      <form:option value="Male" label="Male" />
                      <form:option value="Female" label="Female" />
                      <form:option value="Other" label="Other" />
                    </form:select>
                    <div class="invalid-feedback">Please select gender.</div>
                    <form:errors path="gender" cssClass="text-danger small d-block err" />
                  </div>
                </div>

                <div class="actions">
                  <c:choose>
                    <c:when test="${isLastPassenger}">
                      <button type="submit" class="btn-cta">Complete Booking</button>
                    </c:when>
                    <c:otherwise>
                      <button type="submit" class="btn-cta">Add Passenger &amp; Continue</button>
                    </c:otherwise>
                  </c:choose>
                </div>

              </form:form>

            </div>

            <div class="mt-3 text-center" style="color: var(--muted); font-size: 13px; font-weight: 650;">
              Tip: After the last passenger, you’ll be redirected to booking confirmation.
            </div>
          </div>
        </div>

      </div>
    </div>
  </div>

  <script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>
  <script>
    // Code Generated by Sidekick is for learning and experimentation purposes only.
    (function () {
      var form = document.querySelector('.needs-validation');
      if (!form) return;

      form.addEventListener('submit', function (event) {
        if (!form.checkValidity()) {
          event.preventDefault();
          event.stopPropagation();
        }
        form.classList.add('was-validated');
      }, false);
    })();
  </script>
</body>
</html>
