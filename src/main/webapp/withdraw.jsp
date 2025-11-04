<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdraw</title>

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

/* ===== Animated Glow Background ===== */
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
}



        form {
            width: 100%;
            display: flex;
            justify-content: center;
        }

        .container {
            backdrop-filter: blur(12px);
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
            transition: transform 0.4s ease, box-shadow 0.4s ease;
        }

       .container:hover {
            transform: scale(1.05);
  box-shadow: 0 0 40px rgba(0, 180, 216, 0.6);
  border-color: #00b4d8;
  transition: transform 0.4s ease, box-shadow 0.4s ease;      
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

        h1 {
            letter-spacing: 2px;
             font-size: 28px;
  margin-bottom: 25px;
  text-shadow: 0 0 10px #00b4d8;
  color: #90e0ef;
        }

        label {
            font-weight: bold;
            font-size: 15px;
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

        p {
            text-align: center;
            color: #ff5050;
            margin-top: 20px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form action="withdraw" method="post">
        <div class="container">
            <h1>💸 WITHDRAW</h1>
            <label for="wdl">Enter amount to withdraw</label>
            <input type="number" placeholder="Enter Amount to Withdraw" name="amount" id="wdl">
            
            <label for="pin">Enter Password</label>
            <input type="password" placeholder="Enter Password" name="password" id="pin">
            
            <button type="submit">Withdraw</button>
            <a href="dashboard.jsp">Back To DashBoard</a>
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