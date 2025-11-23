package in.sp.backend;

import java.util.Random;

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


@WebServlet("/userData")
public class userInfo extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Random rnd = new Random();
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		
		
		// Data received from jsp page
		String myName = req.getParameter("name1") +" "+ req.getParameter("name2");
		String contactNo = req.getParameter("contact1");
		String myEmail = req.getParameter("email1");
		String dob = req.getParameter("dob1");
		String myBranch = req.getParameter("branch1");
		String areaPincode = req.getParameter("pincode1");
		String myCity = req.getParameter("city1");
		String myState = req.getParameter("state1");
		String myCountry = req.getParameter("country1");
		String myAddress = req.getParameter("address1");
		String ifsc = "CITY7052";
		String cvv = Integer.toString(100 + rnd.nextInt(900));
		// connection using jdbc
		try {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
			
			String myQuery = "INSERT INTO customers (name, Contact_number, Email, dob, branch, area_pincode, city, state, Country, Address, ifsc_code, cvv) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)";
			
			PreparedStatement ps = con.prepareStatement(myQuery);
			ps.setString(1, myName);
			ps.setString(2, contactNo);
			ps.setString(3, myEmail);
			ps.setString(4, dob);
			ps.setString(5, myBranch);
			ps.setString(6, areaPincode);
			ps.setString(7, myCity);
			ps.setString(8, myState);
			ps.setString(9, myCountry);
			ps.setString(10, myAddress);
			ps.setString(11, ifsc);
			ps.setString(12, cvv);
			
			int count = ps.executeUpdate();
			
			myQuery = "UPDATE customers SET atm_card_no = account_number*1000001 WHERE contact_number=?" ;
			ps = con.prepareStatement(myQuery);
			ps.setString(1, contactNo);
			ps.executeUpdate();
			
			myQuery = "SELECT account_number, atm_card_no, balance from customers where contact_number=?";
			ps = con.prepareStatement(myQuery);
			ps.setString(1, contactNo);
			
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				HttpSession session = req.getSession();
				
				session.setAttribute("ac_num", rs.getString("account_number"));
				session.setAttribute("s_name", myName);
				session.setAttribute("numContact", contactNo);
				session.setAttribute("s_email", myEmail);
				session.setAttribute("s_dob", dob);
				session.setAttribute("s_branch", myBranch);
				session.setAttribute("s_areaPincode", areaPincode);
				session.setAttribute("s_city", myCity);
				session.setAttribute("s_state", myState);
				session.setAttribute("s_country", myCountry);
				session.setAttribute("s_address", myAddress);
				session.setAttribute("s_ifsc", ifsc);
				session.setAttribute("atm_num", rs.getString("atm_card_no"));
				session.setAttribute("s_cvv", cvv);
				session.setAttribute("s_balance", rs.getString("balance"));
				
				
			}
			// Name, accountNum, contactN, IFSC, cvv, atmNum, pin ;
			
			if (count > 0) {
				
				
				resp.setContentType("text/html");
				
				out.println("<h3 style= 'color:green; text-shadow:1px 1px 10px white; font-size:25px'> User Successfully Registered.</h3> ");
				
				RequestDispatcher rd = req.getRequestDispatcher("/createPIN.jsp");
				rd.include(req, resp);
			}
			else {
				resp.setContentType("text/html");
				
				out.println("<h3 style= 'color:white; text-shadow:1px 1px 5px red; font-size: 25px'> Failled ! Not register. </h3> ");
				
				RequestDispatcher rd = req.getRequestDispatcher("/userInfo.jsp");
				rd.include(req, resp);
			}
			
		}catch(SQLException e) {
			e.printStackTrace();
			
			resp.setContentType("text/html");
			
			out.println("<h3 style= 'color:white; text-shadow:1px 1px 5px red; font-size:25px'> Exception Occured : "+ e.getMessage() +" </h3> ");
			
			RequestDispatcher rd = req.getRequestDispatcher("/userInfo.jsp");
			rd.include(req, resp);
		}
		
	}
}
