package com.banking;

import com.banking.model.Transactions;

import dbConnection.DBconnection;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

@WebServlet("/statement")
public class AccountStatementServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
//        if (session == null || session.getAttribute("accId") == null) {
//            resp.sendRedirect("login.jsp");
//            return;
//        }
        int accId = (Integer) session.getAttribute("accId");
        try {
//            ArrayList<Transactions> list = DbLogic.getTransactions(accId);
//            req.setAttribute("transactionsList", list);
//            req.getRequestDispatcher("Statement.jsp").forward(req, resp);
           Connection  conn = DBconnection.giveConnection();
            String qry = "SELECT * FROM transaction WHERE accNum=? order by date desc";
          PreparedStatement  ps = conn.prepareStatement(qry);
            ps.setInt(1, accId);
           ResultSet rSet = ps.executeQuery();

            ArrayList list = new ArrayList();
            while (rSet.next()) {
                String type = rSet.getString("type");
                double amount = rSet.getDouble("amount");
                int accNum = rSet.getInt("accNum");
                java.sql.Timestamp date = rSet.getTimestamp("date");

                Transactions t = new Transactions(type, amount, accNum, date);
                list.add(t);
              
        }
            session.setAttribute("transactionsList", list);
            resp.sendRedirect("Statement.jsp");
        }catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, "Server error");
        }
    
    }
    }

