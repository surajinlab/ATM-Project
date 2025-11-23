<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Transaction Unsuccessful</title>
  <link rel="stylesheet" href="transactionUnStyle.css" />
</head>
<body>
  <div class="container">
    <h1>City College of Management</h1>

    <div class="icon">
      <svg viewBox="0 0 64 64" width="96" height="96" aria-hidden="true">
        <circle cx="32" cy="32" r="30" fill="rgba(255,135,135,0.12)" />
        <g stroke="#ff4d4d" stroke-width="5" stroke-linecap="round">
          <line x1="20" y1="20" x2="44" y2="44" />
          <line x1="44" y1="20" x2="20" y2="44" />
        </g>
      </svg>
    </div>

    <h2>Transaction Unsuccessful</h2>
    <p class="message">We couldn't complete your transaction. Please try again later.</p>

    <div class="details">
      <p><span>Date & Time:</span> 2025-10-14 11:34</p>
    </div>

    <div class="buttons">
      <a href="#" class="btn home">Home</a>
      <a href="#" class="btn retry">Retry</a>
    </div>

    <footer>If the amount was debited, it will be reversed <br> within 3-5 business days.</footer>
  </div>
</body>
</html>

