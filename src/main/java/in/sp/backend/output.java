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


@WebServlet("/output")
public class output extends HttpServlet {
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		LocalDate date = LocalDate.now(); // current date
        LocalTime time = LocalTime.now(); // current time
        
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		HttpSession session = req.getSession();
		
		
		String ch = (String) req.getParameter("myChoice");
		
		
		String myName = (String) session.getAttribute("myName");
		String myAccountNo = (String) session.getAttribute("myAccountNo");
		String myATMno = (String) session.getAttribute("myATMno");
		String myCardValid = (String) session.getAttribute("myCardValid");
		String myPIN = (String) session.getAttribute("myPIN");
		String myBalance = (String) session.getAttribute("myBalance");
		String myDate = (String) session.getAttribute("myDate");
		
		
		String[] transHeading = {"date_time", "transaction_amount", "current_balance", "transaction_type"};
		String[][] transDetails = new String[5][4];
		
		String mAmount = req.getParameter("mAmount");
		session.setAttribute("mAmount", mAmount);
		
		int n = 0;
		String nPin = "";
		String myQuery = "";
		String trQuery = "";
		String[][] mTransactions = new String[5][4]; 	// String[rows][columns]
		String[] myTrs = {"hello", "hi", "bro"};
		
		
		if (ch.equals("withdraw")) {
			n = 1;
			myQuery = "UPDATE customers SET balance=balance-? WHERE account_number=?";
			trQuery = "insert into transaction_history (account_number, balance_before, transaction_amount, current_balance, transaction_type, transaction_status) VALUES (?,?,?,?,?,?)";
		}
		else if (ch.equals("deposit")) {
			n = 2;
			myQuery = "UPDATE customers SET balance=balance+? WHERE account_number=?";
			trQuery = "insert into transaction_history (account_number, balance_before, transaction_amount, current_balance, transaction_type, transaction_status) VALUES (?,?,?,?,?,?)";
		}
		else if (ch.equals("miniStatement")) {
			n = 3;
			trQuery = "SELECT date_time, transaction_amount, current_balance, transaction_type FROM transaction_history WHERE account_number=2103456811 ORDER BY transaction_id DESC LIMIT 5";
		}
		else if (ch.equals("changePIN")) {
			String newPin1 = req.getParameter("nPin1");
			String newPin2 = req.getParameter("nPin2");
			if (newPin1.equals(newPin2)) {
				n = 4;
				nPin = newPin1;
				myQuery = "UPDATE customers SET pin=? WHERE account_number=? AND pin=?";
			}
			else {
				session.setAttribute("msgError", "Error! Your New PIN and Re-type PIN not matching.");
				RequestDispatcher rd = req.getRequestDispatcher("/changePIN.jsp");
				rd.forward(req, resp);
			}
		}
		
		
		// n = 3;
		
		
		if (myPIN.equals(req.getParameter("mPin"))) {
			try {
				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
				} catch (ClassNotFoundException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				
				
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
				
				PreparedStatement ps, tr;
				ps = con.prepareStatement(myQuery);
				tr = con.prepareStatement(trQuery);
				
				if (n == 1) {
					ps.setFloat(1, Integer.parseInt(mAmount));
					ps.setString(2, myAccountNo);
					
					// For Transaction History
					tr.setInt(1, Integer.parseInt(myAccountNo));
					tr.setFloat(2, Float.parseFloat(myBalance));     // before
					tr.setFloat(3, Float.parseFloat(mAmount));		// amount
					tr.setFloat(4, (Float.parseFloat(myBalance) - Float.parseFloat(mAmount)));  // Current Balance
					tr.setString(5, "Withdraw");
					tr.setString(6, "Successful");
					
					System.out.println("Hello Suraj Bro Withdraw");				
				}
				else if (n == 2) {
					ps.setFloat(1, Integer.parseInt(mAmount));
					ps.setString(2, myAccountNo);
					
					// For Transaction History
					tr.setInt(1, Integer.parseInt(myAccountNo));
					tr.setFloat(2, Float.parseFloat(myBalance));     // before
					tr.setFloat(3, Float.parseFloat(mAmount));		 // amount
					tr.setFloat(4, (Float.parseFloat(myBalance) + Float.parseFloat(mAmount)));  // Current Balance
					tr.setString(5, "Deposit");
					tr.setString(6, "Successful");
				}
				else if (n == 3) {
					System.out.println("Hello Suraj Bro Mini Statement");
					//ps.setInt(1, Integer.parseInt(myAccountNo));
					
					ResultSet rs = tr.executeQuery();
					
					int i = 0;
					while (rs.next()) {
						mTransactions[i][0] = (rs.getString("date_time")).substring(0, 10);	// myDate.substring(0, 10)
						mTransactions[i][1] = rs.getString("transaction_amount");
						mTransactions[i][2] = rs.getString("current_balance");
						mTransactions[i][3] = rs.getString("transaction_type");
						
						System.out.println("Hello Suraj Bro Mini Statement");						
						i++;
					}
					
					
					
					//
					
				}
				else if (n == 4) {
					ps.setString(1, nPin);
					ps.setString(2, myAccountNo);
					ps.setString(3, myPIN);
				}
				
				
				ps.executeUpdate();
				tr.executeUpdate();
				
				
			}catch (SQLException e) {
				e.printStackTrace();
			}
		}
		
		String[][] trans = {{ "2023-10-01", "5999", "15999", "Deposit" }, { "2023-10-03", "2000", "13000", "Withdraw" }, { "2023-10-05", "3000", "16000", "Deposit" }, { "2023-10-07", "1000", "15000", "Withdraw" }, { "2023-10-09", "4000", "19000", "Deposit" } };
			
		session.setAttribute("mTransactions", mTransactions);
		req.setAttribute("trns", trans);
		req.setAttribute("name", "Its Suraj Here");
		req.setAttribute("mTransactions", mTransactions);
		
		
		if (myPIN.equals(req.getParameter("mPin"))) {
			session.setAttribute("date", date);
			session.setAttribute("time", time);
			
			if (ch.equals("withdraw")) {
				RequestDispatcher rd = req.getRequestDispatcher("/transactionAtm.jsp");
				rd.forward(req, resp);
			}
			else if (ch.equals("deposit")) {
				RequestDispatcher rd = req.getRequestDispatcher("/transactionAtm.jsp");
				rd.forward(req, resp);
			}
			else if (ch.equals("balanceEnquiry")) {
				RequestDispatcher rd = req.getRequestDispatcher("/balanceData.jsp");
				rd.forward(req, resp);
			}
			else if (ch.equals("miniStatement")) {
				RequestDispatcher rd = req.getRequestDispatcher("/miniStmtDisplay.jsp");
				rd.forward(req, resp);
			}
			else if (ch.equals("changePIN")) {
				RequestDispatcher rd = req.getRequestDispatcher("/changePinS.jsp");
				rd.forward(req, resp);
			}
			else if (ch.equals("paymentCard")) {
				RequestDispatcher rd = req.getRequestDispatcher("/paymentCard.jsp");
				rd.forward(req, resp);
			}
			else {
				RequestDispatcher rd = req.getRequestDispatcher("/transactionUnsuccessful.jsp");
				rd.forward(req, resp);
			}
		}
		else {
			RequestDispatcher rd = req.getRequestDispatcher("/wrongPin.jsp");
			rd.forward(req, resp);
		}
		
		
	}
}
