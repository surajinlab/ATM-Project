<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ATM Balance Enquiry</title>
  <link rel="stylesheet" href="balanceDataStyle.css">
</head>
<body>
  <div class="atm-container">
    <h1 class="bank-name">City Bank of India</h1>
    <h2 class="page-title">Balance Enquiry</h2>

    <div class="balance-box">
      <p class="account-info">Account Holder: <span> ${myName} </span></p>
      <p class="account-info">Account No: <span> ••••••••${myAccountNo.substring(8, 10)} </span></p>

      <div class="balance-section">
        <h3>Current Balance</h3>
        <p class="amount">₹ ${myBalance} </p>
      </div>

      <div class="transaction">
        <h4>Date and Time</h4>
        <p> ${date} || ${time} </p>
      </div>

      <div class="buttons">
        <button class="btn primary">Print Receipt</button>
        <button class="btn secondary" onclick="window.location.href='myInfo.jsp'">Back</button>
      </div>
    </div>

    <footer>
      <p>Thank you for banking with us 💳</p>
    </footer>
  </div>
</body>
</html>
