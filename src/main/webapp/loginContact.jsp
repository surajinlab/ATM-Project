<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="loginContS.css">
</head>
<body>
	<% 
		session.setAttribute("choice", request.getParameter("myFeature"));
		
	%>
	
	<h1>Welcome</h1>
    <div class="container">
        <h2>City Bank of India</h2>
        <div class="myContact">
	        <form  action="atmFeatures" post="post">
	            <div class="input-group">
	                <label for="contact">Contact Number</label>
	                <input type="text" name="contact" minlength="10" maxlength="10" placeholder="Enter your contact number" oninput="this.value = this.value.replace(/[^0-9]/g, '')" aria-label="Contact Number Input">
	            </div>
	            
	            <div class="buttons">
	                <button type="reset">Clear</button>
	                <button type="submit">Submit</button>
	            </div>
            </form>
        </div>
    </div>
    
</body>
</html>