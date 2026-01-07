<%@ page import="java.net.URLEncoder" %>
<%@ page import="jakarta.servlet.http.*" %>
<%
    String name = request.getParameter("name");
    String priceStr = request.getParameter("price");
    String image = request.getParameter("image");

    String email = (String) session.getAttribute("email");
    String fname = (String) session.getAttribute("fname");

    String redirectURL = "product.jsp?name=" + URLEncoder.encode(name,"UTF-8") 
                        + "&price=" + priceStr 
                        + (image != null ? "&image=" + URLEncoder.encode(image,"UTF-8") : "");

    // Simple short description mapping
    String description = "";
    switch(name){
        case "Product 1": description = "Freshly harvested organic item, perfect for daily use."; break;
        case "Product 2": description = "High-quality product sourced directly from local farms."; break;
        case "Product 3": description = "Premium selection, known for its rich taste and aroma."; break;
        case "Product 4": description = "Eco-friendly and sustainable product for healthy living."; break;
        default: description = "Explore this amazing product, crafted for your satisfaction."; break;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%= name %> - Product Details</title>
<style>
body { font-family: 'Poppins', sans-serif; margin:0; background:#f8f9fa; color:#333; }
.container { display:flex; justify-content:center; align-items:center; padding:50px 10px; }
.card { background:#fff; border-radius:15px; box-shadow:0 8px 20px rgba(0,0,0,0.15); display:flex; max-width:800px; width:100%; overflow:hidden; transition: transform 0.3s ease;}
.card:hover { transform: translateY(-5px); }
.card img { width:50%; object-fit:cover; border-right:1px solid #eee; }
.details { padding:25px; width:50%; display:flex; flex-direction:column; }
.details h2 { margin-top:0; font-size:28px; color:#007BFF; }
.details p { margin:10px 0; font-size:16px; }
.price { font-size:20px; font-weight:bold; color:#ff5722; margin-bottom:10px; }
.details select, .details input[type="number"] { width:100%; padding:10px; margin:8px 0; border-radius:8px; border:1px solid #ccc; }
.btn-container { display:flex; gap:15px; margin-top:20px; }
.btn { flex:1; padding:12px; border:none; border-radius:8px; font-size:16px; cursor:pointer; color:white; transition:0.3s ease; font-weight:bold; }
.btn-cart { background:#ff9800; }
.btn-cart:hover { background:#e68900; }
.btn-buy { background:#4CAF50; }
.btn-buy:hover { background:#3d8b41; }
.user-greet { text-align:center; font-weight:bold; color:#28a745; margin-bottom:10px; }
.login-msg { color:red; font-size:14px; margin-top:10px; text-align:center; }
@media (max-width:768px){
    .card { flex-direction:column; }
    .card img { width:100%; border-right:none; border-bottom:1px solid #eee; }
    .details { width:100%; padding:20px; }
}
</style>
</head>
<body>

<div class="container">
<div class="card">
    <!-- Product Image -->
    <img src="<%= image!=null?image:"placeholder.png" %>" alt="<%= name %>">

    <!-- Product Details -->
    <div class="details">
        <% if(fname != null){ %>
            <div class="user-greet">Hi, <%= fname %>! You are logged in.</div>
        <% } %>

        <h2><%= name %></h2>
        <p class="description"><%= description %></p>
        <p class="price">Rs <%= priceStr %></p>

        <p><b>Size:</b></p>
        <select id="size">
            <option>100 ml</option>
            <option>250 ml</option>
            <option>500 ml</option>
            <option>1 L</option>
        </select>

        <p><b>Quantity:</b></p>
        <input type="number" id="qty" value="1" min="1">

        <div class="btn-container">
            <% if(email != null){ %>
                <button class="btn btn-cart"
                    onclick="window.location.href='demo.jsp?name=<%=name%>&price=<%=priceStr%>&quantity='+document.getElementById('qty').value+'&size='+document.getElementById('size').value">
                    Add to Cart
                </button>

                <button class="btn btn-buy"
                    onclick="window.location.href='payment.jsp?product_name=<%=name%>&price=<%=priceStr%>&quantity='+document.getElementById('qty').value+'&size='+document.getElementById('size').value">
                    Buy Now
                </button>
            <% } else { %>
                <button class="btn btn-cart" onclick="window.location.href='sign-in.jsp?redirect=<%=redirectURL%>'">Add to Cart</button>
                <button class="btn btn-buy" onclick="window.location.href='sign-in.jsp?redirect=<%=redirectURL%>'">Buy Now</button>
            <% } %>
        </div>

        <% if(email == null){ %>
            <p class="login-msg">Please sign in to purchase this product.</p>
        <% } %>
    </div>
</div>
</div>

</body>
</html>
