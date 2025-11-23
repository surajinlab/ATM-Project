<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ATM Mini Statement</title>
    <link rel="stylesheet" href="miniDisplayStyle.css">
</head>
<body>
    <div class="atm-container">
        <h1>🏦 City Bank of India</h1>
        <h2>Mini Statement</h2>

        <div class="info-card">
            <p><strong>Account No : </strong> ••••••••${myAccountNo.substring(8, 10)} </p>
            <p><strong>Name : </strong> ${myName}</p>
            <p><strong>Date & Time : </strong> ${date} || ${time} </p>
            <p><strong> DATE : </strong> ${myDate.substring(0, 10)} </p>
        </div>
        
        
        <% 
        	String[][] mTransactions = (String[][]) request.getAttribute("mTransactions");
        %>
        
        <div class="statement-card">
        
	        <table>
                <thead>
                    <tr>
                        <th>DATE</th>
                        <th>TRANSACTION AMOUNT</th>
                        <th>BALANCE</th>
                    </tr>
                </thead>
                
                
                <tbody>
                    <tr>
                        <td>12-Oct-2025</td>
                        <td class="debit">-₹2000</td>
                        <td>₹24,850</td>
                    </tr>
                    <tr>
                        <td>10-Oct-2025</td>
                        <td class="debit">-₹1250</td>
                        <td>₹26,850</td>
                    </tr>
                    <tr>
                        <td>08-Oct-2025</td>
                        <td class="credit">+₹30,000</td>
                        <td>₹28,100</td>
                    </tr>
                    <tr>
                        <td>30-Sep-2025</td>
                        <td class="debit">-₹8000</td>
                        <td>₹-1,900</td>
                    </tr>
                    <tr>
                        <td>20-Sep-2025</td>
                        <td class="credit">+₹500</td>
                        <td>₹6,100</td>
                    </tr>
                </tbody>
                
                
            </table>
        
            
        </div>

        <p class="note">💡 This is a short summary of your recent transactions.</p>
    </div> 
    
    
    
    <% 
    	out.println("Its Suraj Here"); 
    	String[][] trans = {{ "2023-10-01", "5000", "15000", "Deposit" }, { "2023-10-03", "2000", "13000", "Withdraw" }, { "2023-10-05", "3000", "16000", "Deposit" }, { "2023-10-07", "1000", "15000", "Withdraw" }, { "2023-10-09", "4000", "19000", "Deposit" } };
    	out.println("<br> Transactions from JSP:<br>");
    	for (int i=0; i<5; i++) {
    		for (int j=0; j<4; j++) {
    			out.print(trans[i][j] + ", ");
    		}
    		out.println("<br>");
    	}
    	
    	
    	//String[] myTrs = (String[]) session.getAttribute("myTrs");
    	//for (int i=0; i<3; i++) {
    	//	out.println("Transaction " + (i+1) + ": " + myTrs[i] + "<br>");
    	//}
    %>
    
    
    <%
    	String[][] mTrs = (String[][]) session.getAttribute("mTransactions");
    	out.println("<br> Transactions from Request Attribute:<br>");
    	
    	for (int i=0; i<5; i++) {
    		for (int j=0; j<4; j++) {
    			out.print(mTrs[i][j] + ", ");
    		}
    		out.println("<br>");
    	}
    %>
    
    
    <%
    	String[][] trns = (String[][]) request.getAttribute("trns");
    	out.println("<br> Transactions from Request Attribute:<br>");
    	
    	for (int i=0; i<5; i++) {
    		for (int j=0; j<4; j++) {
    			out.print(trns[i][j] + ", ");
    		}
    		out.println("<br>");
    	}
    %>
    
    
    
</body>
</html>
