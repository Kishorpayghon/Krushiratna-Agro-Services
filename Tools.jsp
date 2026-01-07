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
<title>Tools Collection</title>
<link rel="stylesheet" href="demo.css">
<style>
/* Gmail-style login/avatar */
.header-container { display:flex; justify-content:space-between; align-items:center; }
.user-avatar { display:flex; align-items:center; cursor:pointer; }
.user-circle { width:35px; height:35px; border-radius:50%; background:#009444; color:white; font-weight:bold; display:flex; align-items:center; justify-content:center; margin-right:8px; }
#userDropdown { position:absolute; right:20px; top:60px; background:white; color:#333; border-radius:5px; display:none; box-shadow:0 2px 8px rgba(0,0,0,0.2); min-width:120px; z-index:1000; }
#userDropdown a { display:block; padding:8px 12px; text-decoration:none; color:#333; }
#userDropdown a:hover { background:#f2f2f2; }

/* Product grid */
.container { display:flex; flex-wrap:wrap; justify-content:center; margin:20px 0; }
.item { width:220px; margin:15px; border:1px solid #ddd; border-radius:8px; padding:10px; text-align:center; cursor:pointer; transition:0.3s; background:#fff; box-shadow:0 2px 5px rgba(0,0,0,0.1);}
.item:hover { transform:scale(1.05); box-shadow:0 4px 12px rgba(0,0,0,0.2);}
.item img { width:100%; height:180px; object-fit:cover; border-radius:5px; }
.name { font-weight:bold; margin:10px 0 5px; }
.price { color:#009444; font-weight:bold; }

/* Go back button */
.button-container { text-align:center; margin:20px 0; }
.home-button { padding:12px 25px; background:#009444; color:white; border-radius:8px; text-decoration:none; font-weight:bold; transition:0.3s; }
.home-button:hover { background:#00772f; }
</style>
</head>
<body>

<!-- Header with login/avatar -->
<header class="header-container">
    <div>
        <h1 style="color:red">Welcome to Our Tools Page</h1>
        <hr>
        <p>Explore our collection of tools below. Click on any product to view more details.</p>
    </div>

    <!-- Gmail-style login -->
    <div style="position:relative;">
        <% if(email != null){ %>
            <div class="user-avatar" id="userAvatar">
                <div class="user-circle">
                    <%= (fname != null && !fname.isEmpty()) ? fname.substring(0,1).toUpperCase() : "U" %>
                </div>
                <span style="font-weight:bold;"><%= fname %></span>
            </div>
            <div id="userDropdown">
                <a href="cart.jsp">Cart</a>
                <a href="logout.jsp">Logout</a>
            </div>
            <script>
                const avatar = document.getElementById('userAvatar');
                const dropdown = document.getElementById('userDropdown');
                avatar.addEventListener('mouseover', ()=>{ dropdown.style.display='block'; });
                avatar.addEventListener('mouseout', ()=>{ dropdown.style.display='none'; });
                dropdown.addEventListener('mouseover', ()=>{ dropdown.style.display='block'; });
                dropdown.addEventListener('mouseout', ()=>{ dropdown.style.display='none'; });
            </script>
        <% } else { %>
            <a href="sign-in.jsp" style="margin-right:10px; font-weight:bold;">Sign In</a> | 
            <a href="register.jsp" style="margin-left:10px; font-weight:bold;">Sign Up</a>
        <% } %>
    </div>
</header>

<!-- Product Grid Section -->
<div class="container">
    <div class="item" onclick="location.href='product.jsp?name=Tool 1&price=499.00&image=img/tools/tool1.avif'">
      <img src="img/tools/tool1.avif" alt="Tool 1">
      <p class="name">Tool 1</p>
      <p class="price">Rs 499.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Tool 2&price=599.00&image=img/tools/tool2.avif'">
      <img src="img/tools/tool2.avif" alt="Tool 2">
      <p class="name">Tool 2</p>
      <p class="price">Rs 599.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Tool 3&price=699.00&image=img/tools/tool3.avif'">
      <img src="img/tools/tool3.avif" alt="Tool 3">
      <p class="name">Tool 3</p>
      <p class="price">Rs 699.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Tool 4&price=299.00&image=img/tools/tool4.avif'">
      <img src="img/tools/tool4.avif" alt="Tool 4">
      <p class="name">Tool 4</p>
      <p class="price">Rs 299.00</p>
    </div>
</div>

<div class="container">
    <div class="item" onclick="location.href='product.jsp?name=Tool 5&price=699.00&image=img/tools/tool5.avif'">
      <img src="img/tools/tool5.avif" alt="Tool 5">
      <p class="name">Tool 5</p>
      <p class="price">Rs 699.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Tool 6&price=799.00&image=img/tools/tool6.avif'">
      <img src="img/tools/tool6.avif" alt="Tool 6">
      <p class="name">Tool 6</p>
      <p class="price">Rs 799.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Tool 7&price=599.00&image=img/tools/tool3.avif'">
      <img src="img/tools/tool3.avif" alt="Tool 7">
      <p class="name">Tool 7</p>
      <p class="price">Rs 599.00</p>
    </div>
    <div class="item" onclick="location.href='product.jsp?name=Tool 8&price=399.00&image=img/tools/tool1.avif'">
      <img src="img/tools/tool1.avif" alt="Tool 8">
      <p class="name">Tool 8</p>
      <p class="price">Rs 399.00</p>
    </div>
</div>

<!-- Go Back to Home Button -->
<div class="button-container">
    <a href="home.jsp" class="home-button">Go Back to Home</a>
</div>

</body>
</html>
