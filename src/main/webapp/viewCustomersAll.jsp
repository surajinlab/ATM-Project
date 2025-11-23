<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Account Table</title>
  <link rel="stylesheet" href="viewDB.css">
</head>
<body>
  <h1>City Bank of India</h1>
  <h2>Bank Account Records</h2>
  <div class="table-container">
    <table>
      <thead>
        <tr>
          <th>Account Number</th>
          <th>Name</th>
          <th>Contact Number</th>
          <th>Email</th>
          <th>Date of Birth</th>
          <th>Branch</th>
          <th>Area Pincode</th>
          <th>City</th>
          <th>State</th>
          <th>Country</th>
          <th>IFSC Code</th>
          <th>ATM Card Number</th>
          <th>CVV</th>
          <th>PIN</th>
          <th>Balance</th>
          <th>Created At</th>
        </tr>
      </thead>
      
      <tbody>
        <%
    String[][] userAll = (String[][]) request.getAttribute("customersData");
	for (String[] user : userAll) {
		
  %>
   <tr>
  	<% for (int j=0; j<16; j++){ %>
  
  		<td> <%= user[j] %> </td>
  	
  	<% } %>
  	
  	</tr>
  	
  	<% } %>
      </tbody>
    </table>
  </div>
</body>
</html>
