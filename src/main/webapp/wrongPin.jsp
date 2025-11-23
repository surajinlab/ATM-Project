<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>PIN Incorrect - ATM</title>
  <link rel="stylesheet" href="wrong_Pin.css" />
</head>
<body>
  <main class="wrap">
    <div class="card">
      <div class="icon">🔒</div>
      <h1>Incorrect PIN</h1>
      <p class="message">
        The PIN you entered is incorrect. For your security, please try again.
      </p>

      <div class="details">
        <p><strong>Limited attempts :</strong></p>
        <p class="hint">If you forgot your PIN, use the bank app or contact support.</p>
      </div>

      <div class="actions">
        <button id="tryAgain" class="btn primary" onclick="window.location.href='myInfo.jsp'">Try Again</button>
        <a href="tel:1800123456" class="btn outline">Contact Support</a>
      </div>

      <small class="foot">If you enter the wrong PIN multiple times, your card may be blocked.</small>
    </div>
    <div class="decor-left"></div>
    <div class="decor-right"></div>
  </main>
</body>
</html>
