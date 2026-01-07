<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Clear the session
    session.invalidate();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Logged Out</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            text-align: center;
            width: 350px;
        }
        h2 {
            color: #009444;
            margin-bottom: 20px;
        }
        p {
            margin-bottom: 25px;
            color: #555;
        }
        a {
            display: inline-block;
            margin: 8px;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            color: white;
        }
        .signin {
            background-color: #009444;
        }
        .signup {
            background-color: #ff6600;
        }
        .signin:hover { background-color: #007a36; }
        .signup:hover { background-color: #cc5200; }
    </style>
</head>
<body>
    <div class="container">
        <h2>You have been logged out</h2>
        <p>Thank you for visiting. You can login again or create a new account.</p>
        <a href="sign-in.jsp" class="signin">Sign In</a>
        <a href="register.jsp" class="signup">Sign Up</a>
        <br><br>
        <a href="home.jsp" style="color:#009444; text-decoration:underline;">← Back to Home</a>
    </div>
</body>
</html>
