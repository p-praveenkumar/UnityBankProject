<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction Failed</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

body {
  margin: 0;
  padding: 0;
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #0d1117, #1e1e2f, #111827);
  background-size: 400% 400%;
  animation: gradientMove 12s ease infinite;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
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
  border-radius: 18px;
  padding: 40px;
  text-align: center;
  width: 380px;
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
  animation: fadeIn 1s ease-in;
  transition: all 0.4s ease;
}

.container:hover {
  transform: scale(1.03);
  box-shadow: 0 0 20px rgba(255, 77, 77, 0.5);
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to { opacity: 1; transform: translateY(0); }
}

h2 {
  color: #ff4d4d;
  margin-bottom: 20px;
  font-size: 28px;
  letter-spacing: 1px;
}

p {
  color: rgba(255,255,255,0.9);
  font-size: 16px;
  margin-bottom: 25px;
}

a {
  display: inline-block;
  text-decoration: none;
  background: linear-gradient(45deg, #ff4d4d, #ff6666);
  color: #fff;
  padding: 12px 25px;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
}

a:hover {
  background: linear-gradient(45deg, #ff6666, #ff4d4d);
  transform: scale(1.05);
  box-shadow: 0 0 12px rgba(255, 77, 77, 0.6);
}
</style>
</head>
<body>
  <div class="container">
    <h2>Transaction Failed!</h2>
    <p>Something went wrong during your transaction.<br>
       Please try again later or check your account balance.</p>
    <a href="dashboard.jsp">Back to Dashboard</a>
  </div>
</body>
</html>
