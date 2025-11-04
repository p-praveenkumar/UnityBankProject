<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank Login</title>

<style>
    /* ===== BACKGROUND ===== */
    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #001f3f, #003973, #002147);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
    }

    /* glowing background animation */
    body::before {
        content: '';
        position: absolute;
        width: 400px;
        height: 400px;
        background: radial-gradient(circle, rgba(0, 123, 255, 0.4), transparent 70%);
        top: 20%;
        left: 60%;
        filter: blur(100px);
        animation: float 6s ease-in-out infinite alternate;
    }

    @keyframes float {
        0% { transform: translateY(0); }
        100% { transform: translateY(-30px); }
    }

    /* ===== CONTAINER ===== */
    .container {
        background: rgba(20, 30, 48, 0.9);
        width: 400px;
        border-radius: 20px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.6);
        padding: 35px 40px;
        text-align: center;
        backdrop-filter: blur(15px);
        border: 1px solid rgba(255,255,255,0.15);
        animation: fadeIn 1s ease;
        transition: all 0.4s ease;
        
    }
    .container:hover {
  transform: scale(1.05);
  border-color: rgba(0, 198, 255, 0.6);
  box-shadow: 0 0 40px rgba(2, 60, 120, 0.5);
}
    

    /* ===== HEADER ===== */
    h1 {
        color: #00c6ff;
        margin-bottom: 8px;
        text-shadow: 0 0 8px rgba(0,198,255,0.6);
        font-size: 26px;
    }

    h2 {
        color: #90e0ef;
        margin-bottom: 25px;
        font-weight: 600;
        letter-spacing: 1px;
    }

    /* ===== INPUT FIELDS ===== */
    input {
        width: 100%;
        padding: 12px;
        margin: 12px 0;
        border-radius: 10px;
        border: none;
        background: rgba(255,255,255,0.1);
        color: #fff;
        font-size: 15px;
        transition: 0.3s ease;
        outline: none;
    }

    input::placeholder {
        color: #bbb;
    }

    input:focus {
        background: rgba(255,255,255,0.2);
        box-shadow: 0 0 10px #00c6ff;
    }

    /* ===== BUTTON ===== */
    button {
        width: 100%;
        background: linear-gradient(90deg, #007bff, #00c6ff);
        border: none;
        color: #fff;
        padding: 12px;
        border-radius: 10px;
        font-size: 16px;
        cursor: pointer;
        font-weight: 600;
        transition: 0.3s ease;
        box-shadow: 0 0 10px rgba(0, 198, 255, 0.3);
    }

    button:hover {
        background: linear-gradient(90deg, #00c6ff, #007bff);
        box-shadow: 0 0 25px rgba(0, 198, 255, 0.6);
        transform: translateY(-2px);
    }

    /* ===== SIGNUP LINK ===== */
    .signup-link {
        margin-top: 15px;
        display: block;
        color: #00c6ff;
        text-decoration: none;
        font-weight: 500;
        transition: 0.3s;
    }

    .signup-link:hover {
        color: #fff;
        text-shadow: 0 0 8px #00c6ff;
    }

    /* ===== ANIMATION ===== */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>

<body>

<div class="container">
<%
String name = (String)request.getParameter("name");
if(name == null){
	name = "Back";
}
%>
    <h1>👋 Welcome, <%= name %>!</h1>
    <h2>Secure Bank Login 💳</h2>

    <form action="login" method="post">
        <input type="email" name="email" placeholder="Enter your Email" required>
        <input type="password" name="password" placeholder="Enter your Password" required>
        <button type="submit">Login</button>
    </form>

    <a href="signup.html" class="signup-link">Don’t have an account? Sign up</a>
</div>

</body>
</html>
