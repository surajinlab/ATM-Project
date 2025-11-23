<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>deposit</title>
  <link rel="stylesheet" href="depositStyle.css">
</head>
<body>
    <div class="container">
        <h1 class="bank-name">City Bank of India</h1>
        <div class="atm-container">
            
            <h2 class="atm-title">ATM Deposit</h2>

            <div class="card-info">
            	<label>Account Number: <span>••••••••${myAccountNo.substring(8, 10)}</span></label>
            </div>
            
            <form action="output" class="deposit-form">
            <input type="text" maxlength="6" name="mAmount" placeholder="💰 Enter amount e.g. ₹1500" required>
            <input type="password" maxlength="4" name="mPin" placeholder="🔒 Enter your 4-digit PIN" required>
            <button type="submit" name="myChoice" value="deposit">Deposit</button>
            </form>
        </div>
  </div>

</body>
</html>
