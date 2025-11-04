package com.banking;

import java.io.IOException;
import java.sql.SQLException;

import com.banking.model.DbLogic;

//import jakarta.servlet.GenericServlet;
import jakarta.servlet.ServletException;
//import jakarta.servlet.ServletRequest;
//import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/signup")
public class SignupServlet extends HttpServlet{
	
public  String name;
public  String email;
public  String pass;
public  long phone;

	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
 
 name= req.getParameter("name");
 email= req.getParameter("email");
 pass=req.getParameter("password");
 phone=Long.parseLong(req.getParameter("phone"));
     


if(name!=null) {
try { 
	int accId= DbLogic.crateAccount(name, email, pass, phone);
	if(accId>0) {
		HttpSession session=req.getSession();
		session.setAttribute("accId", accId);
		session.setAttribute("name",name);
		session.setAttribute("email",email);
		session.setAttribute("password",pass);
		session.setAttribute("phone",phone);
		res.sendRedirect("login.jsp?name="+name);
	}
	else {
		res.sendRedirect("index.html");
	}
	
} catch (ClassNotFoundException | SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}
}
	}
}
