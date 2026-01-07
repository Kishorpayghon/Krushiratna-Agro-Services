<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<style>
body { font-family: Arial; background:#f5f5f5; display:flex; justify-content:center; align-items:center; height:100vh; }
.container { width:400px; background:#fff; padding:30px; border-radius:10px; box-shadow:0 0 10px #aaa; }
input, button { width:100%; padding:10px; margin:8px 0; }
button { background:#009444; color:white; border:none; font-weight:bold; }
.error { color:red; }
.success { color:green; }
</style>
</head>
<body>

<div class="container">
<h2>Create Account</h2>

<%
String errorMsg = (String) session.getAttribute("errorMsg");
String successMsg = (String) session.getAttribute("successMsg");

if(errorMsg != null){
%>
<p class="error"><%= errorMsg %></p>
<%
session.removeAttribute("errorMsg");
}

if(successMsg != null){
%>
<p class="success"><%= successMsg %></p>
<%
session.removeAttribute("successMsg");
}
%>

<form action="rgback_end.jsp" method="post">
<input type="text" name="fname" placeholder="First Name" required>
<input type="text" name="lname" placeholder="Last Name" required>
<input type="email" name="mail" placeholder="Email" required>
<input type="password" name="pass1" placeholder="Password" required>
<input type="password" name="pass2" placeholder="Confirm Password" required>
<button type="submit">Register</button>
</form>

<p>Already registered? <a href="sign-in.jsp">Sign In</a></p>
</div>

</body>
</html>
