<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Transaction Table</title>
  <link rel="stylesheet" href="miniStmtStyle.css">
</head>
<body>


	<h1>🏦 City Bank of India</h1>
        <h2>Mini Statement</h2>

        <div class="info-card">
            <p><strong>Account No : </strong> ••••••••${myAccountNo.substring(8, 10)} </p>
            <p><strong>Name : </strong> ${myName}</p>
            <p><strong> DATE : </strong> ${myDate.substring(0, 10)} </p>
        </div>



  <h1>Last 5 Transactions</h1>

  <!-- Simple HTML-only table with visible borders -->


  	<% 
  		// Display our Name for Testing purpose
  	    String myName = (String) request.getAttribute("name");
  		
  
        String tDate = (String) request.getAttribute("tDate");
        String tAmount = (String) request.getAttribute("tAmount");
        String curBalance = (String) request.getAttribute("curBalance");
        
        String trType = (String) request.getAttribute("trType");
        
        
        
        String[][] transactions = (String[][]) request.getAttribute("myTransactions"); 
        
        
       %>
  	   <br><br>
  	
  	
  	<table class="transaction-table" border="1" cellpadding="6" cellspacing="0">
  		<tr>
  			<th>Date</th>
  			<th>Transaction Amount</th>
  			<th>Balance</th>
  			<!--  <th>Transaction Type</th>  -->
  		</tr>
  		  		
  		
  		<% for (int i=0; i<5; i++) { %>
	  		<tr>
		  		<% for (int j=0; j<3; j++) { %>
		  			<td> 
		  					<% 
		  					if (j ==1) {
          						if (transactions[i][3].equals("Deposit")) {
          							out.print("+" + transactions[i][j]);
          						} else if (transactions[i][3].equals("Withdraw")) {
          							out.print("-" + transactions[i][j]);
          						}
          					} else
		  					out.print(transactions[i][j]); 
		  					%> 
		  			</td>
		  		<% } %>
	  		</tr>
	  	<% } %>
	  	
  	</table>
  	<br><br>
  	
   
  
</body>
</html>
