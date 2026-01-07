<%@ page import="java.net.URLEncoder" %>
<%@ page import="jakarta.servlet.http.*" %>
<%
    String email = (String) session.getAttribute("email");
    String fname = (String) session.getAttribute("fname");

    // Get product info from request
    String productName = request.getParameter("product_name");
    String priceStr = request.getParameter("price");
    String quantityStr = request.getParameter("quantity");

    if(email == null){
        String redirectURL = "payment.jsp?product_name=" + URLEncoder.encode(productName,"UTF-8") +
                             "&price=" + priceStr + "&quantity=" + quantityStr;
        response.sendRedirect("sign-in.jsp?redirect=" + URLEncoder.encode(redirectURL,"UTF-8"));
        return;
    }

    // Prepare Gmail avatar URL (Google user email avatar)
    String avatarURL = "https://www.google.com/s2/favicons?domain=" + email;
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Payment - <%= productName %></title>
<style>
body { font-family: Arial, sans-serif; background:#f4f4f9; margin:0; padding:0; }
.header { display:flex; justify-content:flex-end; align-items:center; background:#fff; padding:10px 20px; box-shadow:0 2px 5px rgba(0,0,0,0.1); }
.header img { width:35px; height:35px; border-radius:50%; margin-left:10px; }
.header span { font-weight:bold; color:#009444; margin-left:10px; }
.payment-box { background:#fff; padding:30px; border-radius:12px; box-shadow:0 4px 15px rgba(0,0,0,0.1); width:400px; margin:40px auto; }
h2 { text-align:center; margin-bottom:20px; }
input { width:100%; padding:12px; margin:8px 0; border:1px solid #ccc; border-radius:6px; font-size:15px; }
button { width:100%; padding:12px; background:#009444; border:none; border-radius:6px; color:#fff; font-size:16px; cursor:pointer; margin-top:10px; }
button:hover { background:#007a36; }
.error-msg { color:red; text-align:center; font-weight:bold; margin-bottom:10px; }
</style>
</head>
<body>

<!-- Top Header with Avatar -->
<div class="header">
    <span>Hi, <%= fname %></span>
    <img src="<%= avatarURL %>" alt="Avatar">
</div>

<div class="payment-box">
    <h2>Payment for <%= productName %></h2>
    <p style="text-align:center; font-weight:bold;">Amount: Rs <%= priceStr %></p>
    <form action="paymentback_end.jsp" method="post">
        <input type="hidden" name="email" value="<%= email %>">
        <input type="hidden" name="product_name" value="<%= productName %>">
        <input type="hidden" name="price" value="<%= priceStr %>">
        <input type="hidden" name="quantity" value="<%= quantityStr != null ? quantityStr : "1" %>">
        <input type="text" name="card_number" placeholder="Card Number" required>
        <input type="text" name="expiry_date" placeholder="MM/YY" required>
        <input type="text" name="cvv" placeholder="CVV" required>
        <input type="text" name="card_holder_name" placeholder="Card Holder Name" required>
        <button type="submit">Pay Now</button>
    </form>
</div>

</body>
</html>
