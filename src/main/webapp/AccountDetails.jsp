<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>
<%@ page import="com.banking.model.AccountUser" %>
<%@ page import="com.banking.model.DbLogic" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Account Details</title>

  <style>
    /* ===== BODY & BACKGROUND ===== */
    body {
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #001f3f, #003973, #002147);
      color: #fff;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
    }

    /* ===== CARD CONTAINER ===== */
    .card {
      width: 480px;
      background: rgba(20, 30, 48, 0.9);
      border-radius: 20px;
      padding: 35px;
      box-shadow: 0 8px 35px rgba(0, 0, 0, 0.6);
      backdrop-filter: blur(20px);
      animation: fadeIn 1s ease;
      border: 1px solid rgba(255, 255, 255, 0.15);
      transition: all 0.3s ease;
    }

    .card:hover {
      transform: scale(1.02);
      box-shadow: 0 12px 45px rgba(0, 123, 255, 0.6);
      border: 1px solid rgba(0, 153, 255, 0.4);
    }

    /* ===== TITLE ===== */
    h2 {
      text-align: center;
      color: #00c6ff;
      margin-bottom: 25px;
      font-size: 28px;
      letter-spacing: 1px;
      text-shadow: 0 0 8px rgba(0, 198, 255, 0.6);
    }

    /* ===== TABLE ===== */
    table {
      width: 100%;
      border-collapse: collapse;
    }

    td {
      padding: 12px 8px;
      font-size: 16px;
    }

    .label {
      color: #ccc;
      width: 40%;
      font-weight: 500;
    }

    .value {
      color: #fff;
      font-weight: 600;
      text-shadow: 0 0 4px rgba(0, 255, 255, 0.3);
    }

    /* ===== BUTTON ===== */
    .back {
      display: block;
      width: fit-content;
      margin: 25px auto 5px;
      padding: 10px 24px;
      background: linear-gradient(90deg, #007bff, #00c6ff);
      color: #fff;
      border: none;
      border-radius: 30px;
      text-decoration: none;
      font-weight: 600;
      letter-spacing: 0.5px;
      text-align: center;
      transition: all 0.3s ease;
      box-shadow: 0 0 10px rgba(0, 198, 255, 0.3);
    }

    .back:hover {
      background: linear-gradient(90deg, #00c6ff, #007bff);
      box-shadow: 0 0 20px rgba(0, 198, 255, 0.6);
      transform: translateY(-3px);
    }

    /* ===== ANIMATIONS ===== */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 600px) {
      .card {
        width: 90%;
        padding: 25px;
      }
      h2 {
        font-size: 22px;
      }
      td {
        font-size: 14px;
      }
    }
  </style>
</head>
<body>
<%
    Integer accId = (Integer) session.getAttribute("accId");
    if (accId == null) {
%>
    <div style="text-align:center;margin-top:80px;">
      <h3>Session expired — please <a href="login.jsp">login</a> again.</h3>
    </div>
<%
    } else {
        AccountUser user = DbLogic.viewAccount(accId);
        if (user == null) {
%>
    <div style="text-align:center;margin-top:80px;">
      <h3>Account not found. Please contact admin.</h3>
    </div>
<%
        } else {
%>

  <div class="card">
    <h2>🏦 Account Details</h2>
    <table>
      <tr><td class="label">Account ID</td><td class="value"><%= user.getId() %></td></tr>
      <tr><td class="label">Name</td><td class="value"><%= user.getName() %></td></tr>
      <tr><td class="label">Email</td><td class="value"><%= user.getEmail() %></td></tr>
      <tr><td class="label">Phone</td><td class="value"><%= user.getPhone() %></td></tr>
      <tr><td class="label">Balance</td><td class="value">₹ <%= user.getBalance() %></td></tr>
    </table>
    <a class="back" href="dashboard.jsp">⬅ Back to Dashboard</a>
  </div>

<%
        }
    }
%>
</body>
</html>
