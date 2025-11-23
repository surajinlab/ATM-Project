<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Payment via Card</title>
  <link rel="stylesheet" href="paymentCardS.css">
</head>
<body>

  <div>
  <h1>City Bank of India</h1><br>

  <div class="wrapper">

    <div class="buttons">
        <button onclick="window.location.href='myInfo.jsp'">Back</button>
        <button onclick="window.location.href='myInfo.jsp'">Home</button>
    </div>

    <div class="container">
      <div class="card-container">
        <img src="imgWarn.png" class="card-image">
      </div>
    
      <div class="card">
        <div class="chip"></div>
          <div class="card-number">**** **** **** ${myATMno % 10000}</div>
          <div class="card-details">
            <span>VALID ${myCardValid}</span>
            <span>${myName}</span>
          </div>
      </div>
    </div>

    <div class="info">
      <h2>Card Payment Unavailable</h2>
      <p>Sorry, card payments are currently unavailable.</p>
    </div>
  </div>
  </div>
</body>
</html>
