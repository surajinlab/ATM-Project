<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Login Page</title>
  <link rel="stylesheet" href="verifyStyle.css">
</head>
<body>

	<!-- ((adminID.equals("$city3994")) && (adminPasswd.equals("coder$123"))) -->

  <h1>City Bank of India</h1>
  <div class="form-box">
    <h2>Admin Login</h2>
    <form action="adminVerify" method="post">
      <div>
        <label>Admin ID</label>
        <input type="text" name="adminID" placeholder="Enter Admin ID" autocomplete="off" required>
      </div>
      <div>
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter Password" required>
      </div>
      <div class="btn-group">
        <button type="reset">Clear</button>
        <button type="submit">Verify</button>
      </div>
    </form>
  </div>
</body>
</html>
