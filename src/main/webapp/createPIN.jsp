<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Create PIN</title>
	<link rel="stylesheet" href="pinStyle.css">
</head>
<body>

	${requestScope.s_name}
	${requestScope.ac_num}
	${requestScope.numContact}
	${requestScope.s_ifsc}
	${requestScope.s_cvv}
	${requestScope.atm_num}
		
	<h1>Create Your ATM PIN</h1>
	
	<div class="container">
		<h3>ATM Card Number : ${atm_num}</h3>
			<form action="genPIN" method="post">
				<label>Create PIN </label>
				<input type="password" name="pin1" placeholder="e.g. 3172" pattern="[0-9]{4}" minlength="4" maxlength="4" title="Please enter only 4 digits!" required />
				<br><br>
				<button type="reset">Reset</button>
				<button type="submit">Submit</button>
			</form>
	</div>

	
</body>
</html>