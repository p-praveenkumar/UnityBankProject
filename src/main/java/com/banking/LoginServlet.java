package com.banking;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import com.banking.model.AccountUser;
import com.banking.model.DbLogic;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class LoginServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
String email=req.getParameter("email");
		String pass=req.getParameter("password");
try {
	AccountUser acc	=DbLogic.login(email, pass);
	if(acc!=null) {
	HttpSession session=req.getSession();
	session.setAttribute("accId", acc.getId());
	session.setAttribute("fromId", acc.getId());
	session.setAttribute("name", acc.getName());
	session.setAttribute("email", acc.getEmail());
	session.setAttribute("password", acc.getPassword());
	session.setAttribute("balance", acc.getBalance());
System.out.println("login servlet values setted ");
	res.sendRedirect("dashboard.jsp");
	}else {
		res.sendRedirect("loginerror.jsp");
	}

} catch (ClassNotFoundException | SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}


		}

}
