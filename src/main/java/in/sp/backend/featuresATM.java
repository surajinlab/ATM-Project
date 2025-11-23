package in.sp.backend;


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


@WebServlet("/atmFeatures")
public class featuresATM extends HttpServlet {
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		HttpSession session = req.getSession();
		
		
		String myName = "";
		String myAccountNo = "";
		String myATMno = "";
		String myPIN = "";
		String myBalance = "";
		String myCardValid = "12/29";
		String myDate = "";
		
		
		try {
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
			String myQuery = "SELECT name, account_number, atm_card_no, pin, balance, created_at FROM customers WHERE contact_number=?";
			PreparedStatement ps = con.prepareStatement(myQuery);
			//ps.setString(1, req.getParameter("pin1"));
			ps.setString(1, (String) req.getParameter("contact"));
			
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				myName = rs.getString(1);
				myAccountNo = rs.getString(2);
				myATMno = rs.getString(3);
				myPIN = rs.getString(4);
				myBalance = rs.getString(5);
				myDate = rs.getString(6);
			}
			
		}catch (SQLException e) {
			e.printStackTrace();
		}
		
		
		String choice = (String) session.getAttribute("choice");
		System.out.println("Choice selected Test2 : " + choice);
		
		
		session.setAttribute("myName", myName);
		session.setAttribute("myAccountNo", myAccountNo);
		session.setAttribute("myATMno", myATMno);
		session.setAttribute("myCardValid", "12/29");
		session.setAttribute("myPIN", myPIN);
		session.setAttribute("myBalance", myBalance);
		session.setAttribute("myDate", myDate);
		
		if (choice.equals("withdraw")) {
			RequestDispatcher rd = req.getRequestDispatcher("/withdraw.jsp");
			rd.forward(req, resp);
		}
		else if (choice.equals("deposit")) {
			RequestDispatcher rd = req.getRequestDispatcher("/deposit.jsp");
			rd.forward(req, resp);
		}
		else if (choice.equals("balanceEnquiry")) {
			RequestDispatcher rd = req.getRequestDispatcher("/balanceEnquiry.jsp");
			rd.forward(req, resp);
		}
		else if (choice.equals("miniStatement")) {
			RequestDispatcher rd = req.getRequestDispatcher("/miniStatement.jsp");
			rd.forward(req, resp);
		}
		else if (choice.equals("changePIN")) {
			RequestDispatcher rd = req.getRequestDispatcher("/changePIN.jsp");
			rd.forward(req, resp);
		}
		else if (choice.equals("paymentCard")) {
			RequestDispatcher rd = req.getRequestDispatcher("/paymentCard.jsp");
			rd.forward(req, resp);
		}
		else {
			out.println("<h1 style='font-size: 30px; color:white;'> Error! Try again </h1>");
		}
		
		
		
	}
}
