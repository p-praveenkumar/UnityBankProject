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

@WebServlet("/deposit")
public class DepositServlet extends HttpServlet {
    @Override
    protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("accId") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int accId = (Integer) session.getAttribute("accId");
        double amount = Double.parseDouble(req.getParameter("amount"));

        try {
            boolean success = DbLogic.deposit(amount, accId);
            if (success) {
            	double damount = Double.parseDouble(req.getParameter("amount"));

            	req.setAttribute("amount", damount);
            	req.setAttribute("transactionType", "Deposited");
                RequestDispatcher rd = req.getRequestDispatcher("depositSuccess.jsp");
                rd.forward(req, res);
            } else {
                //req.setAttribute("message", "Deposit Failed! Enter The Vaild Amount To Deposit ");
                RequestDispatcher rd = req.getRequestDispatcher("transactionfailed.jsp");
                rd.forward(req, res);
              
            } 
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        

    }
}
