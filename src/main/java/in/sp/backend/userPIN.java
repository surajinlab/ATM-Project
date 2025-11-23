package in.sp.backend;

import java.util.Random;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;


import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/genPIN")
public class userPIN extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		
		// connection using jdbc
		try {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
			
			HttpSession session = req.getSession();
			
			String myQuery = "UPDATE customers SET pin=? WHERE contact_number=?";
			PreparedStatement ps = con.prepareStatement(myQuery);
			ps.setString(1, req.getParameter("pin1"));
			ps.setString(2, (String) session.getAttribute("numContact"));
			int count = ps.executeUpdate();
			
			session.setAttribute("s_pin", req.getParameter("pin1"));

			if (count > 0) {
				resp.setContentType("text/html");
				
				out.println("<h3 style= 'color:green; text-shadow:1px 1px 5px white; font-size: 25px'> ATM PIN is Created Successfully.</h3> ");
				
				RequestDispatcher rd = req.getRequestDispatcher("/detailsCus.jsp");
				rd.include(req, resp);
			}
			else {
				resp.setContentType("text/html");
				
				out.println("<h3 style= 'color: white; text-shadow:1px 1px 10px red; font-size-30px'> Try Again! Failed to Generate PIN. </h3> ");
				
				RequestDispatcher rd = req.getRequestDispatcher("/createPIN.jsp");
				rd.include(req, resp);
			}
			
		}catch(SQLException e) {
			e.printStackTrace();
			
			resp.setContentType("text/html");
			
			out.println("<h3 style= 'color: white; text-shadow:1px 1px 10px red; font-size: 30px'> Exception Occured : "+ e.getMessage() +" </h3> ");
			
			RequestDispatcher rd = req.getRequestDispatcher("/createPIN.jsp");
			rd.include(req, resp);
		}
		
	}
}
