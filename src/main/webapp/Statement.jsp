<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.banking.model.Transactions" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Transaction Statement</title>

  <style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

body {
  margin: 0;
  padding: 0;
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #0a0f1a, #162447, #1f4068, #1b1b2f);
  background-size: 400% 400%;
  animation: gradientMove 12s ease infinite;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  color: #fff;
}

@keyframes gradientMove {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

.card {
  background: rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(14px);
  border-radius: 20px;
  box-shadow: 0 8px 25px rgba(0,0,0,0.6);
  padding: 40px;
  width: 650px;
  text-align: center;
  transition: all 0.4s ease;
  animation: fadeIn 1s ease-in;
}

.card:hover {
  transform: scale(1.03);
  box-shadow: 0 0 25px rgba(66,165,245,0.5);
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(25px); }
  to { opacity: 1; transform: translateY(0); }
}

h2 {
  margin-bottom: 20px;
  font-weight: 600;
  color: #42a5f5;
}

.txn-table {
  width: 100%;
  border-collapse: collapse;
  margin-bottom: 25px;
}

.txn-table th, .txn-table td {
  padding: 12px;
  text-align: center;
  border-bottom: 1px solid rgba(255,255,255,0.2);
}

.txn-table th {
  color: #64b5f6;
  font-weight: 600;
  font-size: 16px;
}

.txn-table td {
  color: #e3f2fd;
  font-size: 15px;
}

.txn-table tr:hover {
  background: rgba(255,255,255,0.1);
  transition: 0.3s ease;
}

.btn {
  display: inline-block;
  text-decoration: none;
  background: linear-gradient(45deg, #1e88e5, #42a5f5);
  color: #fff;
  padding: 12px 25px;
  border-radius: 8px;
  font-weight: 500;
  transition: all 0.4s ease;
}

.btn:hover {
  background: linear-gradient(45deg, #1565c0, #64b5f6);
  transform: scale(1.05);
  box-shadow: 0 0 10px rgba(66,165,245,0.4);
}
  </style>
</head>

<body>
  <div class="card">
    <h2>Transaction History</h2>
    <%
      ArrayList<Transactions> list = (ArrayList<Transactions>) session.getAttribute("transactionsList");
      if (list == null || list.isEmpty()) {
    %>
      <p>No transactions found.</p>
    <% } else { %>
      <table class="txn-table">
        <tr><th>Type</th><th>Amount</th><th>Account</th><th>Date</th></tr>
        <%
          for (Transactions t : list) {
        %>
        <tr>
          <td><%= t.getType() %></td>
          <td>₹ <%= t.getAmount() %></td>
          <td><%= t.getAccNum() %></td>
          <td><%= t.getDate() %></td>
        </tr>
        <% } %>
      </table>
    <% } %>
    <a class="btn" href="dashboard.jsp">Back to Dashboard</a>
  </div>
</body>
</html>
