package com.banking;

import java.io.IOException;
import java.sql.SQLException;

import com.banking.model.DbLogic;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/withdraw")
public class WithdrawServlet extends HttpServlet{

	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		double wamnt=Double.parseDouble(req.getParameter("amount"));
		String pass=(String)req.getParameter("password");
		
		HttpSession session=req.getSession(false);
		if(session !=null && session.getAttribute("accId") != null) {
			
		
	int accId=(int)session.getAttribute("accId");
	
	try {
		boolean success=DbLogic.withdraw(wamnt, pass, accId);
	if(success) {
		double wamount = Double.parseDouble(req.getParameter("amount"));

    	req.setAttribute("amount", wamount);
    	req.setAttribute("transactionType", "Withdrawl");
        RequestDispatcher rd = req.getRequestDispatcher("withdrawSuccess.jsp");
        rd.forward(req, res);
    } else {
        //req.setAttribute("message", "Deposit Failed! Enter The Vaild Amount To Deposit ");
        RequestDispatcher rd = req.getRequestDispatcher("transactionfailed.jsp");
        rd.forward(req, res);
	}
	} catch (SQLException | ClassNotFoundException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
		
	
	}
	}
}
