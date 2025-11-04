<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Transfer</title>

  <style>
    body {
      margin: 0;
      font-family: "Poppins", sans-serif;
      background: radial-gradient(circle at top left, #00111f, #000814);
      color: #fff;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
    }

    /* ===== Glowing Background Animation ===== */
    body::before {
      content: "";
      position: absolute;
      top: -100px;
      left: -100px;
      width: 400px;
      height: 400px;
      background: radial-gradient(circle, #00b4d8 10%, transparent 70%);
      filter: blur(100px);
      z-index: 0;
      animation: pulse 6s infinite alternate ease-in-out;
    }

    @keyframes pulse {
      0% { opacity: 0.5; transform: scale(1); }
      100% { opacity: 1; transform: scale(1.3); }
    }

    form {
      width: 100%;
      display: flex;
      justify-content: center;
      z-index: 1;
    }

    .container {
      background: rgba(0, 25, 50, 0.6);
      border: 2px solid rgba(0, 180, 216, 0.4);
      border-radius: 20px;
      padding: 40px;
      width: 400px;
      display: flex;
      flex-direction: column;
      gap: 20px;
      text-align: center;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
      transition: transform 0.4s ease, box-shadow 0.4s ease, border-color 0.4s ease;
      backdrop-filter: blur(12px);
    }

    .container:hover {
      transform: scale(1.05);
      box-shadow: 0 0 40px rgba(0, 180, 216, 0.6);
      border-color: #00b4d8;
    }

    h1 {
      font-size: 28px;
      letter-spacing: 2px;
      color: #90e0ef;
      text-shadow: 0 0 10px #00b4d8;
      margin-bottom: 20px;
    }

    label {
      font-weight: bold;
      font-size: 15px;
      color: #caf0f8;
      text-align: left;
      width: 100%;
    }

    input {
      padding: 12px;
      width: 100%;
      border: none;
      border-radius: 10px;
      background: rgba(255, 255, 255, 0.2);
      color: white;
      outline: none;
      font-size: 15px;
      transition: box-shadow 0.3s ease;
    }

    input:focus {
      box-shadow: 0 0 10px #00b4d8;
    }

    input::placeholder {
      color: rgba(255, 255, 255, 0.6);
    }

    button {
      padding: 14px;
      width: 100%;
      border: none;
      border-radius: 12px;
      background: linear-gradient(135deg, #00b4d8, #0077b6);
      color: #fff;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      letter-spacing: 1px;
      transition: background 0.3s ease, transform 0.2s ease;
    }

    button:hover {
      background: linear-gradient(135deg, #ffb300, #ff5c00);
      transform: scale(1.05);
    }

    a {
      text-decoration: none;
      color: #90e0ef;
      font-weight: bold;
      margin-top: 10px;
      transition: color 0.3s ease;
    }

    a:hover {
      color: #ffb300;
    }

    p {
      text-align: center;
      color: #ff5050;
      margin-top: 20px;
      font-weight: bold;
    }
  </style>
</head>

<body>
  <form action="transfer" method="post">
    <div class="container">
      <h1>🔁 TRANSFER</h1>
      
      <label for="receiverId">Receiver Account ID</label>
      <input type="number" id="receiverId" name="receiverId" placeholder="Enter Receiver Account ID" required>
      
      <label for="amount">Amount (₹)</label>
      <input type="number" id="amount" name="amount" placeholder="Enter Amount to Transfer" required>
      
      <label for="password">Enter Password</label>
      <input type="password" id="password" name="password" placeholder="Enter Password" required>
      
      <button type="submit">Transfer</button>
      <a href="dashboard.jsp">Back To Dashboard</a>
    </div>
  </form>

  <%
    String msg = (String) request.getAttribute("message");
    if (msg != null) {
      out.print("<p>" + msg + "</p>");
    }
  %>
</body>
</html>
