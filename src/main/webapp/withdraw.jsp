<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Withdraw</title>
  <link rel="stylesheet" href="withdrawStyle.css">
</head>
<body>
    <div class="container">
        <h1 class="bank-name">City Bank of India</h1>
        <div class="atm-container">
            
            <h2 class="atm-title">ATM Withdrawal</h2>

            <div class="card-info">
            	<label>Card Number: <span> •••• •••• •••• ${myATMno.substring(12, 16)} </span></label>
            </div>

            <form action="output" class="withdraw-form">
	            <input type="text" maxlength="6" name="mAmount" placeholder="💰 Enter amount e.g. ₹1500" required>
	            <input type="password" maxlength="4" name="mPin" placeholder="🔒 Enter your 4-digit PIN" required>
	            <button type="submit" name="myChoice" value="withdraw">Withdraw</button>
            </form>
        </div>
  </div>
	
</body>
</html>
