<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Sign In</title>
<style>
body {
    margin:0;
    font-family: Arial, sans-serif;
    background:#f2f5f9;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}
.container {
    display:flex;
    background:#fff;
    border-radius:12px;
    box-shadow:0 4px 20px rgba(0,0,0,0.1);
    overflow:hidden;
    width:700px;
    max-width:95%;
}

/* Left side - Sign In */
.signin {
    flex:1;
    padding:40px;
    background:#4CAF50;
    color:white;
}
.signin h2 {
    margin-top:0;
    font-size:28px;
}
input {
    width:100%;
    padding:12px;
    margin:10px 0;
    border-radius:6px;
    border:1px solid #ccc;
}
button {
    width:100%;
    padding:12px;
    margin-top:10px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}
.signin button {
    background:#fff;
    color:#4CAF50;
    font-weight:bold;
}
.signin button:hover {
    background:#e0e0e0;
}

/* Right side - Professional New User Panel */
.new-panel {
    flex:1;
    background:#f9f9f9;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    text-align:center;
    padding:40px;
}
.new-panel h2 {
    color:#333;
    font-size:24px;
    margin-bottom:15px;
}
.new-panel p {
    color:#555;
    font-size:16px;
    margin-bottom:25px;
    line-height:1.5;
}
.new-panel button {
    background:#4CAF50;
    color:white;
    font-weight:bold;
    padding:12px 25px;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
    border:none;
}
.new-panel button:hover {
    background:#3d8b41;
}
</style>
</head>
<body>
<div class="container">
    <!-- Sign In Form -->
    <div class="signin">
        <h2>Welcome Back</h2>
        <form action="signin_backend.jsp" method="post">
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Sign In</button>
        </form>
    </div>

    <!-- Right side professional panel -->
    <div class="new-panel">
        <h2>New to Our Store?</h2>
        <p>Create your account to enjoy fast checkout, track orders, and access exclusive offers.</p>
        <button onclick="window.location='register.jsp'">Create Account</button>
    </div>
</div>
</body>
</html>
