<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link rel="stylesheet" href="indexStyle.css">
  <title>Open Bank Account</title>
</head>
<body align="center">
  <h1>CITY BANK of INDIA</h1>
  <div class="container">
  	<h3>Fill the Form to Open Account</h3>
    <div class="card">
	    <form id="custForm" action="userData" method="post">
	      <div>
	        <label for="name">First Name </label>
	        <input id="fname" name="name1" type="text" placeholder="e.g. Rahul" required />
	      </div>
	      
	      <div>
	        <label for="name">Last Name </label>
	        <input id="lname" name="name2" type="text" placeholder="e.g. Kumar" required />
	      </div>
	      
	      <div>
	        <label for="contact">Contact Number </label>
	        <input id="contact" name="contact1" type="tel" inputmode="numeric" placeholder="10-digit mobile number" pattern="[0-9]{10}" maxlength="10" required />
	      </div>
	
	      <div>
	        <label for="email">Email </label>
	        <input id="email" name="email1" type="email" placeholder="e.g. name@example.com" required />
	      </div>
	
	      <div>
	        <label for="dob">Date of Birth </label>
	        <input id="dob" name="dob1" type="date" required />
	      </div>
	      
	      <div>
	        <label for="branch">Branch </label>
	        <select id="branch" name="branch1" required>
	          <option value="">Select branch</option>
	          <option>Chinhat Branch</option>
	          <option>Faizabad Branch</option>
	          <option>Gomtinagar Branch</option>
	          <option>Hajartganj Branch</option>
	          <option>Muncipuliya Branch</option>
	          <option>Tiwariganj Branch</option>
	          <option>Hajartganj Branch</option>
	          <option>Other</option>
	        </select>
	      </div>
	      
	      <div>
	        <label for="pin">Area Pincode </label>
	        <input id="pincode" name="pincode1" type="text" pattern="[0-9]{6}" maxlength="6" placeholder="6-digit PIN" required />
	      </div>
	            
	
	      <div>
	        <label for="city">City </label>
	        <input id="city" name="city1" type="text" placeholder="e.g. Mumbai" required />
	      </div>	
	      
	      <div>
	        <label for="state">State </label>
	        <input id="state" name="state1" type="text" placeholder="e.g. Uttar Pradesh" required />
	      </div>
	
	      <div>
	        <label for="country">Country </label>
	        <input id="country" name="country1" type="text" placeholder="e.g. India" required />
	      </div>
	      
	      <div class="full">
	        <label for="address">Address </label>
	        <textarea id="address" name="address1" placeholder="Street, building, landmark..." required></textarea>
	      </div>
	    
	      <div>
	        <button id="clear" type="reset">Clear</button>
	       </div>
	       <div>
	       	<button id="sub" type="submit">Submit</button>
	      </div>
	
	     </form>
    </div>
  </div>

</body>
</html>
