package com.banking;

import java.io.IOException;
import java.sql.SQLException;

import com.banking.model.AccountUser;
import com.banking.model.DbLogic;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/AccountDetails")
public class ViewAccountServlet extends HttpServlet{
@Override
protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	HttpSession session=req.getSession();
	int accId=(int) session.getAttribute("accId");
	String name=(String)session.getAttribute("name");
	String password=(String)session.getAttribute("pass");
	String email=(String)session.getAttribute("email");
	double balance=(double)session.getAttribute("balance");


	AccountUser user;
	try {
		user = DbLogic.viewAccount(accId);
		req.setAttribute("user", user);
		RequestDispatcher rd=req.getRequestDispatcher("AccountDetails.jsp");
	rd.forward(req, res);
	} catch (ClassNotFoundException | SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	
	
	
}
	
	
}
