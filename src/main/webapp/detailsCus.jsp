<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Create PIN</title>
	<link rel="stylesheet" href="myStyle.css">
</head>
<body>

<h1>CITY BANK of INDIA</h1>
 <div class="container">
  <h2>Customer Account Details</h2>

  <table cellspacing="2px">
    <tr>
      <th>Account Number</th>
      <td>${ac_num}</td>
    </tr>
    <tr>
      <th>Name</th>
      <td>${s_name}</td>
    </tr>
    <tr>
      <th>Contact Number</th>
      <td>${numContact}</td>
    </tr>
    <tr>
      <th>Email</th>
      <td>${s_email}</td>
    </tr>
    <tr>
      <th>Date of Birth</th>
      <td>${s_dob}</td>
    </tr>
    <tr>
      <th>Branch</th>
      <td>${s_branch}</td>
    </tr>
    <tr>
      <th>Area Pincode</th>
      <td>${s_areaPincode}</td>
    </tr>
    <tr>
      <th>City</th>
      <td>${s_city}</td>
    </tr>
    <tr>
      <th>State</th>
      <td>${s_state}</td>
    </tr>
    <tr>
      <th>Country</th>
      <td>${s_country}</td>
    </tr>
    <tr>
      <th>IFSC Code</th>
      <td>${s_ifsc}</td>
    </tr>
    <tr>
      <th>ATM Card Number</th>
      <td>${atm_num}</td>
    </tr>
    <tr>
      <th>CVV</th>
      <td>${s_cvv}</td>
    </tr>
    <tr>
      <th>PIN</th>
      <td>${s_pin}</td>
    </tr>
    <tr>
      <th>Balance</th>
      <td>${s_balance}</td>
    </tr>
  </table>
 </div>
	<% 
		session.invalidate();
	%>
</body>
</html>
