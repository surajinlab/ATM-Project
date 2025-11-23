<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>ATM - Welcome</title>
  <link rel="stylesheet" href="atmUIstyle.css">
</head>
<body>

	<div class="left" style="width: 60%;">
		<iframe src="myInfo.jsp" id="inputFrame" frameborder="0" style="border:0; width:100%; height:100vh;"></iframe>
	</div>

	<div class="right" style="width: 40%;">
	  	<div class="atm-card">
	      <div class="screen">
	        <div class="welcome">
	          <h2>Welcome</h2>
	          <div class="status">Machine ready</div>
	        </div>
	
	        <form action="#" method="post" aria-label="ATM PIN form">
	          <div class="pin-box">
	            <p class="ready">Always cover the keypad when entering your PIN.</p>
	            
	            <div class="card-actions">
	              <button type="button" onclick="deleteChar()" class="btn btn-primary">Clear</button>
	            </div>
	          </div>
	        
	        <div class="keypad" role="group" aria-label="numeric keypad">
	          <button type="button" onclick="changeValue('1')" class="key" value="1">1</button>
	          <button type="button" onclick="changeValue('2')"  class="key" value="2">2</button>
	          <button type="button" onclick="changeValue('3')"  class="key" value="3">3</button>
	          <button type="button" onclick="changeValue('4')"  class="key" value="4">4</button>
	          <button type="button" onclick="changeValue('5')"  class="key" value="5">5</button>
	          <button type="button" onclick="changeValue('6')"  class="key" value="6">6</button>
	          <button type="button" onclick="changeValue('7')"  class="key" value="7">7</button>
	          <button type="button" onclick="changeValue('8')"  class="key" value="8">8</button>
	          <button type="button" onclick="changeValue('9')"  class="key" value="9">9</button>
	          <button type="button" onclick="keyCancel()"  class="key small" id="cancel">Cancel</button>
	          <button type="button" onclick="changeValue('0')"  class="key" value="0">0</button>
	          <button type="submit" onclick="keyEnter()"  class="key small" id="enter">Enter</button>
	        </div>
	        </form>
	        
	        
	        
	        <footer>
	          <div>© City Bank of India - Secure ATM</div>
	        </footer>
	      </div>
	    </div>
  	
  </div>
  
</body>
</html>
