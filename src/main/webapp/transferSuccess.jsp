<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction Successful</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

body {
  margin: 0;
  padding: 0;
  font-family: "Poppins", sans-serif;
  background: linear-gradient(135deg, #001f3f, #002b5c, #004080);
  background-size: 400% 400%;
  animation: bgMove 12s ease infinite;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  color: #fff;
}

@keyframes bgMove {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

.container {
  background: rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(12px);
  border-radius: 20px;
  padding: 40px 60px;
  text-align: center;
  box-shadow: 0 10px 30px rgba(0,0,0,0.4);
  transition: all 0.4s ease;
  animation: fadeIn 1s ease-in;
}

.container:hover {
  transform: scale(1.03);
  box-shadow: 0 0 20px rgba(0, 150, 255, 0.6);
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to { opacity: 1; transform: translateY(0); }
}

.success-icon {
  width: 90px;
  height: 90px;
  border-radius: 50%;
  border: 4px solid #00c853;
  display: flex;
  justify-content: center;
  align-items: center;
  margin: 0 auto 20px;
  background: rgba(0, 200, 83, 0.1);
  animation: pulse 1.5s infinite ease-in-out;
}

@keyframes pulse {
  0% { box-shadow: 0 0 0 0 rgba(0, 200, 83, 0.4); }
  70% { box-shadow: 0 0 0 20px rgba(0, 200, 83, 0); }
  100% { box-shadow: 0 0 0 0 rgba(0, 200, 83, 0); }
}

.success-icon svg {
  width: 50px;
  height: 50px;
  fill: #00e676;
}

h2 {
  font-size: 26px;
  color: #00e676;
  margin-top: 15px;
  margin-bottom: 10px;
}

p {
  font-size: 16px;
  color: rgba(255, 255, 255, 0.9);
  margin-bottom: 25px;
}

a {
  display: inline-block;
  text-decoration: none;
  background: linear-gradient(45deg, #0077ff, #00c6ff);
  color: #fff;
  padding: 12px 25px;
  border-radius: 10px;
  font-weight: 500;
  transition: all 0.3s ease;
}

a:hover {
  background: linear-gradient(45deg, #00c6ff, #0077ff);
  transform: scale(1.05);
  box-shadow: 0 0 15px rgba(0, 150, 255, 0.6);
}
</style>
</head>
<body>
  <div class="container">
    <div class="success-icon">
      <svg viewBox="0 0 24 24">
        <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/>
      </svg>
    </div>

    <h2>Transaction Successful!</h2>
    <p>
      ₹ <strong>${amount}</strong> has been successfully 
      <strong>${transactionType}</strong>.<br>
      Thank you for banking with us!
    </p>
    <a href="dashboard.jsp">Back to Dashboard</a>
  </div>
</body>
</html>
