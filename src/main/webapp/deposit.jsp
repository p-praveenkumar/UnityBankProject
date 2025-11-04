<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>💰 Deposit Funds</title>

<style>
/* ===== Base Setup ===== */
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
  animation: moveGlow 10s infinite alternate ease-in-out;
  z-index: 0;
}

@keyframes moveGlow {
  0% { transform: translate(0, 0); }
  100% { transform: translate(200px, 150px); }
}

/* ===== Container ===== */
.container {
  position: relative;
  z-index: 1;
  background: rgba(0, 25, 50, 0.6);
  border: 2px solid rgba(0, 180, 216, 0.4);
  border-radius: 20px;
  padding: 40px 50px;
  width: 380px;
  text-align: center;
  backdrop-filter: blur(15px);
  box-shadow: 0 0 25px rgba(0, 180, 216, 0.2);
  transition: all 0.5s ease;
  animation: fadeIn 1s ease forwards;
 
}

/* Smooth Hover Scale Effect */
.container:hover {
  transform: scale(1.05);
  box-shadow: 0 0 40px rgba(0, 180, 216, 0.6);
  border-color: #00b4d8;
  transition: transform 0.4s ease, box-shadow 0.4s ease;
}

/* Fade In Animation */
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(30px); }
  to { opacity: 1; transform: translateY(0); }
}

/* ===== Header ===== */
h1 {
  font-size: 28px;
  margin-bottom: 25px;
  text-shadow: 0 0 10px #00b4d8;
  color: #90e0ef;
}

/* ===== Labels ===== */
label {
  display: block;
  text-align: left;
  font-weight: 500;
  margin-bottom: 8px;
  color: #caf0f8;
  letter-spacing: 0.5px;
}

/* ===== Input Fields ===== */
input[type="number"], input[type="password"] {
  width: 100%;
  height: 45px;
  margin-bottom: 20px;
  padding: 10px;
  border: 1px solid rgba(0,180,216,0.3);
  border-radius: 10px;
  background: rgba(0, 0, 0, 0.4);
  color: #fff;
  font-size: 16px;
  transition: all 0.3s ease;
  outline: none;
}

input[type="number"]:focus, input[type="password"]:focus {
  border-color: #00b4d8;
  box-shadow: 0 0 15px rgba(0,180,216,0.4);
}

/* ===== Button ===== */
button[type="submit"] {
  width: 100%;
  height: 45px;
  background: linear-gradient(135deg, #00b4d8, #0077b6);
  color: #fff;
  border: none;
  border-radius: 10px;
  cursor: pointer;
  font-weight: 600;
  letter-spacing: 0.5px;
  font-size: 16px;
  transition: all 0.3s ease;
  box-shadow: 0 0 15px rgba(0,180,216,0.3);
}

button[type="submit"]:hover {
  transform: scale(1.08);
  background: linear-gradient(135deg, #0077b6, #00b4d8);
  box-shadow: 0 0 25px rgba(0,180,216,0.8);
}

/* ===== Animated Emoji ===== */
.title-emoji {
  font-size: 40px;
  display: block;
  margin-bottom: 5px;
  animation: glowEmoji 1.5s infinite alternate;
}

@keyframes glowEmoji {
  from { filter: drop-shadow(0 0 5px #00b4d8); }
  to { filter: drop-shadow(0 0 15px #90e0ef); }
}

/* ===== Background Glow Dots ===== */
.glow-dot {
  position: absolute;
  background: #00b4d8;
  border-radius: 50%;
  opacity: 0.5;
  animation: float 6s infinite ease-in-out alternate;
}
.glow-dot:nth-child(1) { width: 8px; height: 8px; top: 10%; left: 20%; animation-delay: 1s; }
.glow-dot:nth-child(2) { width: 10px; height: 10px; top: 80%; left: 70%; animation-delay: 2s; }
.glow-dot:nth-child(3) { width: 6px; height: 6px; top: 40%; left: 85%; animation-delay: 3s; }

@keyframes float {
  from { transform: translateY(0); opacity: 0.4; }
  to { transform: translateY(-15px); opacity: 1; }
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
</style>
</head>

<body>
  <!-- Glowing background dots -->
  <div class="glow-dot"></div>
  <div class="glow-dot"></div>
  <div class="glow-dot"></div>

  <!-- Deposit Form -->
  <div class="container">
    <span class="title-emoji">💳</span>
    <h1>Deposit Funds</h1>
    <form action="deposit" method="post">
      <label for="dpt">💰 Enter Amount to Deposit</label>
      <input type="number" id="dpt" name="amount" placeholder="Enter Amount" required>

      <label for="pin">🔑 Enter Password</label>
      <input type="password" id="pin" name="password" placeholder="Enter Password" required>

      <input type="hidden" name="accId" value="${sessionScope.id }"/>
      <button type="submit">💸 Deposit Now</button>
      <a href="dashboard.jsp">Back To DashBoard</a>
    </form>
  </div>
</body>
</html>
