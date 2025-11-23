package in.sp.backend;


import java.time.LocalDate;
import java.time.LocalTime;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;


import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/miniStmtTest")
public class miniTest extends HttpServlet {
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		LocalDate date = LocalDate.now(); // current date
        LocalTime time = LocalTime.now(); // current time
        
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		HttpSession session = req.getSession();
		
		System.out.println("5 Transactions will be displayed here.");
		
		
		String myQuery;
		
		String[][] myTransactions = new String[5][4]; 	// String[rows][columns]
		
		
		
		String myName = (String) session.getAttribute("myName");
		String myAccountNo = (String) session.getAttribute("myAccountNo");
		String myATMno = (String) session.getAttribute("myATMno");
		String myCardValid = (String) session.getAttribute("myCardValid");
		String myPIN = (String) session.getAttribute("myPIN");
		String myBalance = (String) session.getAttribute("myBalance");
		String myDate = (String) session.getAttribute("myDate");
		
		
		// myAccountNo = "2103456813";	// for testing purpose only 2103456811
		
		try {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
			} catch (ClassNotFoundException e) {
				e.printStackTrace();
			}
			
			
			
			myQuery = "SELECT date_time, transaction_amount, current_balance, transaction_type FROM transaction_history WHERE account_number=? ORDER BY transaction_id DESC LIMIT 5";
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
			PreparedStatement tr = con.prepareStatement(myQuery);
			tr.setString(1, myAccountNo);
			
			ResultSet rs = tr.executeQuery();
			
			System.out.println("DATE & TIME	|	AMOUNT		|	BALANCE			|	TRANSACTION TYPE");
			
			out.println("<b>| DATE & TIME	|	AMOUNT		|	BALANCE			|	TRANSACTION TYPE | </b>");
			out.println("<br>");
			
			int i = 0;
			while (rs.next()) {
				out.println(rs.getString("date_time") + "    	|	  " + rs.getString("transaction_amount") + "	|	" + rs.getString("current_balance") + "		|	" + rs.getString("transaction_type"));
				out.println("<br>");
				
				System.out.println(rs.getString("date_time") + "    	|	  " + rs.getString("transaction_amount") + "	|	" + rs.getString("current_balance") + "		|	" + rs.getString("transaction_type"));
				
				myTransactions[i][0] = (rs.getString("date_time")).substring(0, 10);	// myDate.substring(0, 10)
				myTransactions[i][1] = rs.getString("transaction_amount");
				myTransactions[i][2] = rs.getString("current_balance");
				myTransactions[i][3] = rs.getString("transaction_type");
				
				i++;
			}
		
			
		}catch (SQLException e) {
			e.printStackTrace();
		}
		
		
		
		req.setAttribute("name", "Hello Suraj");
		
		req.setAttribute("tDate", "2025/11/28");
		req.setAttribute("tAmount", "800");
		req.setAttribute("curBalance", "58000");
		req.setAttribute("trType", "Withdraw");			// Deposit or Withdraw
		
		
		String[][] arr = {{"2024/08/17", "1200", "61000", "Deposit"}, {"2021/04/29", "800", "59800", "Withdraw"}, {"2024/08/10", "2000", "60300", "Deposit"}, {"2024/08/05", "1500", "58300", "Withdraw"}, {"2024/08/01", "3000", "59800", "Deposit"}};
		req.setAttribute("transactions", arr);
		
		
		// 5 transactions
		req.setAttribute("myTransactions", myTransactions);
		
		
		RequestDispatcher rd = req.getRequestDispatcher("/miniTestWeb.jsp");
		rd.forward(req, resp);
		
		
		
		/*
		
		//String ch = (String) req.getParameter("myChoice");
		String ch = "miniStatement";
		
		
		String myName = (String) session.getAttribute("myName");
		String myAccountNo = (String) session.getAttribute("myAccountNo");
		String myATMno = (String) session.getAttribute("myATMno");
		String myCardValid = (String) session.getAttribute("myCardValid");
		String myPIN = (String) session.getAttribute("myPIN");
		String myBalance = (String) session.getAttribute("myBalance");
		String myDate = (String) session.getAttribute("myDate");
		
		
		String[] transHeading = {"date_time", "transaction_amount", "current_balance", "transaction_type"};
		String[][] transDetails = new String[5][4];
		
		
		int n = 3;
		String trQuery = "";
		
		
		if (ch.equals("miniStatement")) {
			n = 3;
			trQuery = "SELECT date_time, transaction_amount, current_balance, transaction_type FROM transaction_history WHERE account_number = ? ORDER BY transaction_id DESC LIMIT 5";
		}
		
		
		try {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
			} catch (ClassNotFoundException e) {
				e.printStackTrace();
			}
			
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
			
			PreparedStatement tr = con.prepareStatement(trQuery);
			
			if (n == 3) {
				ResultSet rs = tr.executeQuery();
				
				int i = 0;
				while (rs.next()) {
				  for (int j=0; j<5; j++) {
						transDetails[i][j] = rs.getString(transHeading[j]);
				  }
				  i++;
				}
				session.setAttribute("transDetails", transDetails);
				
			}
			
			
		}catch (SQLException e) {
			e.printStackTrace();
		}
		
			
		
		
		
		if (ch.equals("miniStatement")) {
			RequestDispatcher rd = req.getRequestDispatcher("/miniStmtDisplay.jsp");
			rd.forward(req, resp);
		}
		else {
			RequestDispatcher rd = req.getRequestDispatcher("/transactionUnsuccessful.jsp");
			rd.forward(req, resp);
		}
		
		*/
	}
}
