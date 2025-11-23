<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Balance Enquiry</title>
    <link rel="stylesheet" href="balanceStyle.css">
</head>
<body>
    <div class="box">
        <h1 class="bank-name">City Bank of India</h1>
        <div class="container">
            <h2 class="title">Balance Enquiry</h2>
            <p class="account">Account Number: <strong>••••••••${myAccountNo.substring(8, 10)}</strong></p>

            <form action="output" method="post">
                <input type="password" id="inputBox" name="mPin" maxlength="4" placeholder="Enter your 4-digit PIN" required>
                <button type="submit" name="myChoice" value="balanceEnquiry">Submit</button>
            </form>
        </div>
    </div>
    
    <script type="atmUIscript.js"></script>
</body>
</html>
