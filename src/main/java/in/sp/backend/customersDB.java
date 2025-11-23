package in.sp.backend;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;


import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/adminVerify")
public class customersDB extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		
		// Verification
		String adminID = (String) req.getParameter("adminID");
		String adminPasswd = (String) req.getParameter("password");
		// (adminID == "$city3994") && (adminPasswd == "coder$123")
		
		if ((adminID.equals("$city3994")) && (adminPasswd.equals("coder$123"))) {			
			// connection using jdbc
			try {
				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
				} catch (ClassNotFoundException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/city_bank", "root", "suraj123");
							
				String myQuery = "SELECT COUNT(*) FROM customers";
				PreparedStatement ps = con.prepareStatement(myQuery);
				ResultSet rs = ps.executeQuery();
				int rows = 0;
				if (rs.next()) {
					rows = rs.getInt(1);
				}
				
				String[] heading = {"account_number", "name", "contact_number", "email", "dob", "branch", "area_pincode", "city", "state","country", "ifsc_code", "atm_card_no", "cvv", "pin", "balance", "created_at" };
				String[][] accountDetails = new String[rows][16];
				
				
				
				myQuery = "SELECT * FROM customers";
				ps = con.prepareStatement(myQuery);
				rs = ps.executeQuery();
				
				
				int i = 0;
				while (rs.next()) {
				  for (int j=0; j<16; j++) {
						accountDetails[i][j] = rs.getString(heading[j]);
				  }
				  i++;
				}
				
				req.setAttribute("customersData", accountDetails);
				
				RequestDispatcher rd = req.getRequestDispatcher("/viewCustomersAll.jsp");
				rd.forward(req, resp);
				
				
			}catch(SQLException e) {
				e.printStackTrace();
				out.println("<h3 style= 'color:white; text-shadow:1px 1px 5px red; font-size:25px'> Exception Occured : "+ e.getMessage() +" </h3> ");
				
				RequestDispatcher rd = req.getRequestDispatcher("/adminVerification.jsp");
				rd.forward(req, resp);
			}
		}
		else {
			out.println("<h3 style= 'color:white; text-shadow:1px 1px 5px red; font-size:20px; position:absolute; top:5px'> ERROR !!! Incorrect Password </h3> ");
			
			RequestDispatcher rd = req.getRequestDispatcher("/adminVerification.jsp");
			rd.include(req, resp);
		}
	}
}
