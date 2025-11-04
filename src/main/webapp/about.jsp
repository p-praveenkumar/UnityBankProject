<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About - ABC Online Banking</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

body {
  margin: 0;
  padding: 0;
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #000814, #001d3d, #003566);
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

.container {
  background: rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(12px);
  border-radius: 20px;
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.6);
  padding: 50px;
  width: 70%;
  max-width: 900px;
  transition: all 0.4s ease;
  animation: fadeIn 1s ease-in;
  text-align: justify;
  line-height: 1.8;
}

.container:hover {
  transform: scale(1.02);
  box-shadow: 0 0 25px rgba(0, 180, 216, 0.5);
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(25px); }
  to { opacity: 1; transform: translateY(0); }
}

h1 {
  text-align: center;
  color: #00b4d8;
  font-size: 30px;
  margin-bottom: 25px;
  text-shadow: 0 0 15px #00b4d8;
}

h2 {
  color: #90e0ef;
  margin-top: 30px;
  margin-bottom: 15px;
  text-align: center;
}

p {
  font-size: 16px;
  color: #e0f7fa;
}

.btn {
  display: block;
  text-align: center;
  margin-top: 35px;
  text-decoration: none;
  background: linear-gradient(135deg, #00b4d8, #0077b6);
  color: #fff;
  padding: 12px 25px;
  border-radius: 10px;
  font-weight: 500;
  transition: all 0.4s ease;
  width: 180px;
  margin-left: auto;
  margin-right: auto;
}

.btn:hover {
  background: linear-gradient(135deg, #ffb300, #ff6f00);
  transform: scale(1.05);
  box-shadow: 0 0 15px rgba(255, 255, 255, 0.3);
}
</style>
</head>

<body>
<div class="container">
  <h1>Welcome to ABC Online Banking 💳</h1>

  <p>
    Experience a new way of digital banking with <strong>ABC Online Banking</strong>.  
    Here, you can perform all essential banking operations such as <strong>Deposits</strong>, <strong>Withdrawals</strong>, <strong>Fund Transfers</strong>,  
    <strong>Account Balance Checks</strong>, and <strong>Transaction History Viewing</strong> — all from one secure and user-friendly platform.
  </p>

  <h2>About Our Banking System</h2>

  <p>
    The <strong>ABC Online Banking System</strong> is a secure, efficient, and fully automated web-based banking application designed to simplify your financial activities.  
    With modern technologies like <strong>Java, JSP, Servlets, JDBC, and MySQL</strong>, our platform ensures that every transaction is processed safely and quickly.
  </p>

  <p>
    Customers can log in anytime to view their account details, transfer funds, or download transaction statements.  
    The system provides real-time updates, secure authentication, and smooth user interaction.  
    Its clean interface and responsive design make online banking simple, reliable, and accessible from any device.
  </p>

  <p>
    Whether you're checking your balance, transferring money, or tracking your expenses, ABC Online Banking keeps your data safe with end-to-end encryption.  
    It’s built to deliver the same reliability and trust you expect from real-world banking — now online, faster, and smarter.
  </p>

  <a href="dashboard.jsp" class="btn">Back to Dashboard</a>
</div>
</body>
</html>
