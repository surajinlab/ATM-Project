<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Change PIN</title>
  <link rel="stylesheet" href="changePinStyle.css">
</head>
<body>
  <div class="container">
  <h4 style="color:red; font-size:15px; margin-bottom:10px;"> ${msgError} </h4>
    <h1>City Bank of India</h1>
    <h2>ATM - Change PIN</h2>

    <div class="card">
      <form action="output" method="post">
        <label>Card Number</label>
        <input type="text" value="•••• •••• •••• ${myATMno.substring(12, 16)}" readonly>

        <label>Old PIN</label>
        <input type="password" name="mPin" maxlength="4" placeholder="Enter Old PIN" required>

        <div class="row">
          <div class="half">
            <label>New PIN</label>
            <input type="password" name="nPin1" maxlength="4" placeholder="New PIN" required>
          </div>

          <div class="half">
            <label>Re-type PIN</label>
            <input type="password" name="nPin2" maxlength="4" placeholder="Re-type PIN" required>
          </div>
        </div>

        <div class="btns">
          <button type="reset" class="cancel" onclick="window.location.href='myInfo.jsp'">Cancel</button>
          <button type="submit" class="submit" name="myChoice" value="changePIN">Change PIN</button>
        </div>
      </form>
      <p class="note">⚠️ Never share your PIN with anyone.</p>
    </div>
  </div>
  
</body>
</html>
