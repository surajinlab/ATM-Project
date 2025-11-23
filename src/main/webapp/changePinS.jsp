<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>PIN Changed - ATM</title>
  <link rel="stylesheet" href="changePinSsStyle.css" />
</head>
<body>
  <main class="wrap">
    <div class="card">
      <!-- Decorative animated checkmark -->
      <div class="icon-wrap" aria-hidden="true">
        <svg class="check" viewBox="0 0 52 52" xmlns="http://www.w3.org/2000/svg">
          <circle class="check-circle" cx="26" cy="26" r="25" fill="none" />
          <path class="check-mark" fill="none" d="M14 27 l8 8 l16 -18" stroke-linecap="round" />
        </svg>
      </div>

      <h1>PIN Changed Successfully</h1>
      <p class="subtitle">Your ATM PIN has been updated. For security, please keep it confidential.</p>

      <ul class="info-list" aria-hidden="true">
        <li><strong>Card: </strong> •••• •••• •••• ${myATMno.substring(12, 16)} </li>
        <li><strong>Date: </strong> <span id="date"> ${date} </span></li>
        <li><strong>Time: </strong> <span id="time"> ${time} </span></li>
      </ul>

      <div class="actions">
        <a href="myInfo.jsp" class="btn primary">Return to Home</a>
        <a href="#" class="btn ghost">Print Receipt</a>
      </div>

      <p class="small">If you did not perform this action, contact your bank immediately.</p>
    </div>

    <footer class="footer">
      <small>City Bank of India • Secure Banking</small>
    </footer>
  </main>

</body>
</html>
