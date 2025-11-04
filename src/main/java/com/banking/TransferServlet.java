package com.banking;

import com.banking.model.DbLogic;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/transfer")
public class TransferServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("accId") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        int fromId = (Integer) session.getAttribute("accId");
        int toId = Integer.parseInt(req.getParameter("receiverId"));
        double amount = Double.parseDouble(req.getParameter("amount"));
        String password = req.getParameter("password");

        try {
            boolean ok = DbLogic.transfer(fromId, amount, toId, password);
            if (ok) {
            	double tamount = Double.parseDouble(req.getParameter("amount"));

            	req.setAttribute("amount", tamount);
            	req.setAttribute("transactionType", "Transfered");
                RequestDispatcher rd = req.getRequestDispatcher("transferSuccess.jsp");
                rd.forward(req, res);
            } else {
                //req.setAttribute("message", "Deposit Failed! Enter The Vaild Amount To Deposit ");
                RequestDispatcher rd = req.getRequestDispatcher("transactionfailed.jsp");
                rd.forward(req, res);
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.sendError(500, "Server error");
        }
    }
}



//package com.banking;
//
//import java.io.IOException;
//import java.sql.Connection;
//import java.sql.SQLException;
//
//import com.banking.model.DbLogic;
//
//import dbConnection.DBconnection;
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
//@WebServlet("/transfer")
//public class TransferServlet extends HttpServlet{
//
//	@Override
//	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
//	    HttpSession session=req.getSession();
//		int fromId=(Integer)session.getAttribute("fromId") ;
//		String pass=(String)req.getParameter("password");
//		int  toId=Integer.parseInt(req.getParameter("receiverId")) ;
//	double tamnt=Double.parseDouble(req.getParameter("amount"));
//	
//	boolean success;
//	try {
//		Connection conn=DBconnection.giveConnection();
//		success = DbLogic.transfer(fromId, tamnt, toId, pass);
//		
//		if(success) {
//			req.setAttribute("message", "Transfer Succesful !");
//			RequestDispatcher rd=req.getRequestDispatcher("transferSuccess.jsp");
//		rd.forward(req, res);
//		}else {
//			req.setAttribute("message", "Transfer Failed ! Check detaild or Balance");
//			RequestDispatcher rd=req.getRequestDispatcher("transfer.jsp");
//		rd.forward(req, res);
//		}
//	} catch (ClassNotFoundException | SQLException e) {
//		// TODO Auto-generated catch block
//		e.printStackTrace();
//	}
//	
//	
//	}
//	
//	
//}
