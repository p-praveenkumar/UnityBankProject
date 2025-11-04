<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ABC Bank Dashboard</title>

<style>
body {
  margin: 0;
  font-family: "Poppins", sans-serif;
  background: radial-gradient(circle at top left, #1c384e, #0f2347);
  color: #fff;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
}

/* Navbar */
.navbar {
  width: 100%;
  background: rgba(0, 10, 25, 0.85); /* Matches background better */
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 40px;
  box-sizing: border-box;
  backdrop-filter: blur(10px);
  box-shadow: 0 4px 15px rgba(0, 180, 216, 0.2);
  border: none; /* Removed border */
  animation: fadeDown 0.8s ease;
}

@keyframes fadeDown {
  from { transform: translateY(-40px); opacity: 0; }
  to { transform: translateY(0); opacity: 1; }
}

.logo {
  font-size: 26px;
  font-weight: bold;
  color: #21c1c7;
  display: flex;
  align-items: center;
  gap: 8px;
  text-shadow: 0 0 10px #1d1905;
}

.nav-links {
  display: flex;
  gap: 30px;
}

.nav-links a {
  color: #ffffff;
  text-decoration: none;
  font-weight: 500;
  position: relative;
  transition: color 0.3s ease;
}

/* Underline animation on hover */
.nav-links a::after {
  content: '';
  position: absolute;
  bottom: -5px;
  left: 50%;
  transform: translateX(-50%) scaleX(0);
  transform-origin: center;
  width: 100%;
  height: 2px;
  background: #00b4d8;
  transition: transform 0.3s ease;
}

.nav-links a:hover {
  color: #00b4d8;
}

.nav-links a:hover::after {
  transform: translateX(-50%) scaleX(1);
}

/* Titles */
h1 {
  margin-top: 40px;
  font-size: 30px;
  text-align: center;
  letter-spacing: 1px;
  text-shadow: 0 0 10px #00b4d8;
}

header h2 {
  color: #0abaff;
  margin-top: 10px;
  text-align: center;
}

/* Content Layout */
.content {
  display: flex;
  justify-content: center;
  align-items: flex-start;
  flex-wrap: wrap;
  margin-top: 50px;
  gap: 120px;
  width: 100%;
  max-width: 1000px;
  animation: fadeUp 0.8s ease;
}

@keyframes fadeUp {
  from { transform: translateY(50px); opacity: 0; }
  to { transform: translateY(0); opacity: 1; }
}

.column {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 25px;
  background: rgba(0, 25, 50, 0.6); /* Subtle dark container background */
  padding: 25px;
  border-radius: 15px;
  transition: transform 0.4s ease, box-shadow 0.4s ease;
}

/* Container hover scale */
.column:hover {
  transform: scale(1.05);
  box-shadow: 0 0 25px rgba(0, 180, 216, 0.3);
}

/* Button Styles */
button {
  background: linear-gradient(135deg, #003049, #03045e);
  color: #fff;
  padding: 18px 60px;
  border: 2px solid #00b4d8;
  border-radius: 15px;
  font-size: 18px;
  cursor: pointer;
  font-weight: 600;
  transition: all 0.4s ease;
  box-shadow: 0 0 15px rgba(0, 180, 216, 0.3);
  width: 250px;
  letter-spacing: 0.5px;
}

button:hover {
  background: linear-gradient(135deg, #00b4d8, #0077b6);
  transform: scale(1.08);
  box-shadow: 0 0 25px rgba(0, 180, 216, 0.8);
  border-color: #90e0ef;
  animation: blink 0.8s infinite alternate;
}

@keyframes blink {
  from { filter: brightness(1); }
  to { filter: brightness(1.3); }
}

/* Footer */
.footer {
  margin-top: auto;
  padding: 20px;
  text-align: center;
  font-size: 14px;
  color: #90e0ef;
  border-top: 1px solid rgba(255,255,255,0.1);
  width: 100%;
  background: rgba(0,0,0,0.3);
}
</style>


</head>

<body>

<%
    String name = (String) session.getAttribute("name");
    if (name == null) {
        name = "User";
    }
%>

<!-- Navbar -->
<div class="navbar">
    <div class="logo"><span>🏦</span> UNITY Bank</div>
    <div class="nav-links">
        <a href="index.html">Home</a>
        <a href="about.jsp">About</a>
        <a href="login.jsp">Logout</a>
    </div>
</div>

<!-- Welcome Section -->
<div class="welcome-section">
    <h1>Welcome, <%= name %> 👋</h1>
    <h2>Choose Your Banking Options</h2>
</div>

<!-- Buttons Grid -->
<div class="content">
    <!-- Left Column -->
    <div class="column">
        <form action="AccountDetails.jsp"><button>💳 Account Details</button></form>
        <form action="withdraw.jsp"><button>💸 Withdraw</button></form>
        <form action="deposit.jsp"><button>💰 Deposit</button></form>
    </div>

    <!-- Right Column -->
    <div class="column">
        <form action="transfer.jsp"><button>🔁 Transfer</button></form>
        <form action="statement"><button>📄 Statement</button></form>
        <form action="login.jsp"><button>🚪 Exit</button></form>
    </div>
</div>

<!-- Footer -->
<div class="footer">© 2025 UNITY Bank | All Rights Reserved</div>

</body>
</html>