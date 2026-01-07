<%@ page import="jakarta.servlet.http.*" %>
<%
    String email = (String) session.getAttribute("email");
    String fname = (String) session.getAttribute("fname");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Fungi Collection - Welcome Page</title>
<link rel="stylesheet" href="demo.css">
<style>
/* Header Container */
.header-container {
    display:flex; 
    justify-content:space-between; 
    align-items:center; 
    margin-bottom:10px; 
    position: relative; 
    z-index: 1000;
}

/* Gmail-style login/avatar */
.user-avatar { display:flex; align-items:center; cursor:pointer; }
.user-circle { width:35px; height:35px; border-radius:50%; background:#009444; color:white; font-weight:bold; display:flex; align-items:center; justify-content:center; margin-right:8px; }

/* Dropdown container */
.user-avatar-container {
    position: relative;
    display: inline-block;
    z-index: 1000;
}

.user-dropdown {
    display: none;
    position: absolute;
    right: 0;
    top: 45px;
    background: white;
    border-radius: 5px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    min-width: 130px;
    z-index: 2000;
}

.user-dropdown a {
    display: block;
    padding: 10px 15px;
    color: #333;
    text-decoration: none;
    font-weight: bold;
}

.user-dropdown a:hover {
    background: #f2f2f2;
}

/* Show dropdown on hover */
.user-avatar-container:hover .user-dropdown {
    display: block;
}

/* Product Grid */
.container { display:flex; flex-wrap:wrap; justify-content:center; margin-bottom:20px; gap:20px; }
.item { width:220px; padding:10px; background:#fff; border-radius:8px; text-align:center; cursor:pointer; box-shadow:0 4px 12px rgba(0,0,0,0.1); transition:0.3s; }
.item:hover { transform:translateY(-5px); box-shadow:0 8px 20px rgba(0,0,0,0.2); }
.item img { width:100%; height:150px; object-fit:cover; border-radius:5px; }
.name { font-weight:bold; margin:10px 0 5px 0; color:#333; }
.price { color:#009444; font-weight:bold; }

/* Buttons */
.button-container { text-align:center; margin:30px 0; }
.home-button { padding:12px 25px; background:#009444; color:white; text-decoration:none; border-radius:8px; font-weight:bold; transition:0.3s; }
.home-button:hover { background:#007a36; }
</style>
</head>
<body>

<!-- Header with login/avatar -->
<header class="header-container">
    <div>
        <h1 style="color:green">Welcome to Our Fungi Collection</h1>
        <hr>
        <p class="p">Explore our collection of items below. Click on any product to view more details.</p>
    </div>

    <!-- Gmail-style login -->
    <div>
        <% if(email != null){ %>
            <div class="user-avatar-container">
                <div class="user-avatar">
                    <div class="user-circle">
                        <%= (fname != null && !fname.isEmpty()) ? fname.substring(0,1).toUpperCase() : "U" %>
                    </div>
                    <span style="font-weight:bold;"><%= fname %></span>
                </div>
                <div class="user-dropdown">
                    <a href="cart.jsp">Cart</a>
                    <a href="logout.jsp">Logout</a>
                </div>
            </div>
        <% } else { %>
            <a href="sign-in.jsp" style="margin-right:10px; font-weight:bold;">Sign In</a> | 
            <a href="register.jsp" style="margin-left:10px; font-weight:bold;">Sign Up</a>
        <% } %>
    </div>
</header>

<!-- Image Grid Section -->
<div class="container">
    <div class="item" onclick="location.href='product.jsp?name=Product%201&price=499.00&image=img/fungi/f1.avif'">
        <img src="img/fungi/f1.avif" alt="Product 1">
        <p class="name">Product 1</p>
        <p class="price">Rs 499.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Product%202&price=599.00&image=img/fungi/f2.avif'">
        <img src="img/fungi/f2.avif" alt="Product 2">
        <p class="name">Product 2</p>
        <p class="price">Rs 599.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Product%203&price=699.00&image=img/fungi/f6.avif'">
        <img src="img/fungi/f6.avif" alt="Product 3">
        <p class="name">Product 3</p>
        <p class="price">Rs 699.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Product%204&price=299.00&image=img/fungi/f4.avif'">
        <img src="img/fungi/f4.avif" alt="Product 4">
        <p class="name">Product 4</p>
        <p class="price">Rs 299.00</p>
    </div>
</div>

<div class="container">
    <div class="item" onclick="location.href='product.jsp?name=Product%205&price=699.00&image=img/fungi/f5.avif'">
        <img src="img/fungi/f5.avif" alt="Product 5">
        <p class="name">Product 5</p>
        <p class="price">Rs 699.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Product%206&price=799.00&image=img/fungi/f6.avif'">
        <img src="img/fungi/f6.avif" alt="Product 6">
        <p class="name">Product 6</p>
        <p class="price">Rs 799.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Product%207&price=599.00&image=img/insects/i3.avif'">
        <img src="img/insects/i3.avif" alt="Product 7">
        <p class="name">Product 7</p>
        <p class="price">Rs 599.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Product%208&price=399.00&image=img/insects/i1.avif'">
        <img src="img/insects/i1.avif" alt="Product 8">
        <p class="name">Product 8</p>
        <p class="price">Rs 399.00</p>
    </div>
</div>

<!-- Go Back to Home Button -->
<div class="button-container">
    <a href="home.jsp" class="home-button">Go Back to Home</a>
</div>

</body>
</html>
