<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Services</title>
<link rel="stylesheet" href="atmUIstyle.css">
</head>
<body>
	<form action="loginContact.jsp" method="post">
	<div class="info" id="inf">
      <div class="brand">
        <div class="logo">ATM</div>
        <div>
          <h1>City Bank of India</h1>
          <p class="lead">Welcome! Please choose a service.</p>
        </div>
      </div>

      <div class="features">
      	
        <button type="submit" class="feature" name="myFeature" value="withdraw">
          <h4>Withdraw Cash</h4>
          <p>Fast cash withdrawals up to your daily limit.</p>
        </button>
        
        
        <button type="submit" class="feature" name="myFeature" value="deposit">
          <h4>Deposit Money</h4>
          <p>Deposit cash directly into your account safely.</p>
        </button>
        
        
        <button type="submit" class="feature" name="myFeature" value="balanceEnquiry">
          <h4>Balance Enquiry</h4>
          <p>Check your account balance instantly.</p>
        </button>
        
        
        <button type="submit" class="feature" name="myFeature" value="miniStatement">
          <h4>Mini Statement</h4>
          <p>Get a short transaction history printout.</p>
        </button>
        
        
        <button type="submit" class="feature" name="myFeature" value="changePIN">
          <h4>Change PIN</h4>
          <p>Securely update your PIN at the machine.</p>
        </button>
        
        
        <button type="submit" class="feature" name="myFeature" value="paymentCard">
          <h4>Payment via Card</h4>
          <p style="color: rgb(255, 103, 83);">Pay or transfer using your Card currently not available.</p>
        </button>
      </div>

      <div class="quick">
        <div class="chip">Support: +91 1800-100-200</div>
        <div class="chip">Language: English</div>
      </div>
    </div>
    </form>
 
</body>
</html>