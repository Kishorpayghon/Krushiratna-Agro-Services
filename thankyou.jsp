<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String productName = request.getParameter("product_name");
    String quantityStr = request.getParameter("quantity");
    String priceStr = request.getParameter("price");

    int quantity = 1;
    double price = 0;
    double total = 0;
    try {
        quantity = quantityStr != null ? Integer.parseInt(quantityStr) : 1;
        price = priceStr != null ? Double.parseDouble(priceStr) : 0;
        total = quantity * price;
    } catch(Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Thank You</title>
<style>
body {
    font-family: Arial, sans-serif;
    margin:0;
    padding:0;
    background: linear-gradient(120deg, #f6f9fc, #d9e2ec);
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    overflow: hidden;
}
.container {
    text-align: center;
    background: rgba(255,255,255,0.95);
    padding: 30px 50px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    max-width: 550px;
    width: 90%;
    position: relative;
}
.img-container {
    position: relative;
    display: inline-block;
}
.img-container img {
    max-width: 80%;
    height: 300px;
    border-radius: 10px;
    margin-bottom: 20px;
}
.checkmark {
    width: 80px;
    height: 80px;
    border-radius: 50%;
    border: 4px solid #28a745;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%) scale(0);
    animation: pop 0.5s ease forwards;
}
.checkmark::after {
    content: '';
    position: absolute;
    left: 20px;
    top: 35px;
    width: 20px;
    height: 10px;
    border-left: 4px solid #28a745;
    border-bottom: 4px solid #28a745;
    transform: rotate(-45deg);
    opacity: 0;
    animation: draw 0.5s ease 0.3s forwards;
}
@keyframes pop {
    0% { transform: translate(-50%, -50%) scale(0); }
    100% { transform: translate(-50%, -50%) scale(1); }
}
@keyframes draw {
    0% { width: 0; opacity: 1; }
    100% { width: 20px; opacity: 1; }
}
.container h1 { font-size: 2.2em; color: #28a745; margin: 10px 0; }
.container p { font-size: 1.1em; color: #555; margin: 5px 0; }
.container a {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 25px;
    background-color: #007BFF;
    color: #fff;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: background-color 0.3s, transform 0.2s;
}
.container a:hover { background-color: #0056b3; transform: translateY(-2px); }

/* Confetti */
.confetti {
    position: fixed;
    width: 10px;
    height: 10px;
    opacity: 0.7;
    animation: fall 3s linear infinite;
}
@keyframes fall {
    0% { transform: translateY(-100px) rotate(0deg); }
    100% { transform: translateY(100vh) rotate(360deg); }
}
</style>
</head>
<body>

<!-- Confetti -->
<script>
for(let i=0;i<100;i++){
    let confetti = document.createElement('div');
    confetti.classList.add('confetti');
    confetti.style.backgroundColor = `hsl(${Math.random()*360}, 70%, 50%)`;
    confetti.style.left = Math.random()*100 + 'vw';
    confetti.style.animationDuration = (2+Math.random()*3)+'s';
    confetti.style.width = confetti.style.height = (5+Math.random()*5)+'px';
    document.body.appendChild(confetti);
}
</script>

<div class="container">
    <div class="img-container">
        <!-- Your original thank-you image -->
        <img src="img/main/thank2.jpg" alt="Thank You Image">

        <!-- Checkmark overlay -->
        <div class="checkmark"></div>
    </div>

    <h1>Thank You!</h1>
    <p>Your payment has been <span style="color: #28a745;">successfully processed</span>.</p>

    <% if(productName != null){ %>
        <p>Product: <b><%= productName %></b></p>
        <p>Quantity: <b><%= quantity %></b></p>
        <p>Total Amount: Rs <b><%= total %></b></p>
    <% } %>

    <a href="home.jsp">Go Back to Home</a>
</div>
</body>
</html>
