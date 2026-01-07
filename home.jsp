<%@ page import="jakarta.servlet.http.*" %>
<%
    String email = (String) session.getAttribute("email");
    String fname = (String) session.getAttribute("fname");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Agricultural Services</title>
<link rel="stylesheet" href="homex.css">
<style>
/* Navbar adjustments */
#navbar li { display:inline-block; margin-right:15px; }
#navbar li a { text-decoration:none; color:white; font-weight:bold; }
#header { background:#009444; padding:10px 20px; display:flex; align-items:center; position:relative; }
.logo { vertical-align:middle; }
#navbar { list-style:none; display:flex; margin-left:50px; flex-grow:1; }
#navbar li a.active { text-decoration:underline; }
.user-avatar { display:flex; align-items:center; cursor:pointer; }
.user-circle { width:35px; height:35px; border-radius:50%; background:#fff; color:#009444; font-weight:bold; display:flex; align-items:center; justify-content:center; margin-right:8px; }
#userDropdown { position:absolute; right:20px; top:55px; background:white; color:#333; border-radius:5px; display:none; box-shadow:0 2px 8px rgba(0,0,0,0.2); min-width:120px; z-index:1000; }
#userDropdown a { display:block; padding:8px 12px; text-decoration:none; color:#333; }
#userDropdown a:hover { background:#f2f2f2; }
</style>
</head>
<body>

<!-- Header -->
<section id="header">
    <a href="#"><img src="img/main/img3.jpg" width="120px" class="logo" alt=""></a>
    <h1 style="color:white; margin-left:15px;">Krushiratna Agro Services</h1>

    <!-- Navbar -->
    <ul id="navbar">
        <li><a href="home.jsp" class="active">Home</a></li>
        <li><a href="about.jsp">About </a></li>
        <li><a href="contact-us.jsp">Contact</a></li>
         <li><a href="info.jsp">Information</a></li>
    </ul>

    <!-- Gmail-style login -->
    <div style="position:relative;">
        <% if(email != null){ %>
            <div class="user-avatar" id="userAvatar">
                <div class="user-circle">
                    <%= (fname != null && !fname.isEmpty()) ? fname.substring(0,1).toUpperCase() : "U" %>
                </div>
                <span style="color:white; font-weight:bold;"><%= fname %></span>
            </div>
            <div id="userDropdown">
                <a href="fetch_admin_cart.jsp">Cart</a>
                <a href="logout.jsp">Logout</a>
            </div>
            <script>
                const avatar = document.getElementById('userAvatar');
                const dropdown = document.getElementById('userDropdown');
                
                avatar.addEventListener('click', ()=>{
                    dropdown.style.display = (dropdown.style.display === 'block') ? 'none' : 'block';
                });

                document.addEventListener('click', (e)=>{
                    if(!avatar.contains(e.target) && !dropdown.contains(e.target)){
                        dropdown.style.display = 'none';
                    }
                });
            </script>
        <% } else { %>
            <a href="sign-in.jsp" style="color:white; margin-right:10px; text-decoration:none; font-weight:bold;">Sign In</a> | 
            <a href="register.jsp" style="color:white; margin-left:10px; text-decoration:none; font-weight:bold;">Sign Up</a>
        <% } %>
    </div>
</section>

<br>
<h1 style="color:red; text-align:center;">Products</h1>
<section id="feature" class="section-p1">
    <div class="product-container">
        <a href="Fungi.jsp">
            <div class="fe-box">
                <img src="img/main/fungi.webp" alt="">
                <h6>Fungicides</h6>
            </div>
        </a> 
        <a href="Tools.jsp">
            <div class="fe-box">
                <img src="img/main/tools.webp" alt="">
                <h6>Tools</h6>
            </div>
        </a>
        <a href="Seeds.jsp">
            <div class="fe-box">
                <img src="img/main/seeds.webp" alt="">
                <h6>Seeds</h6>
            </div>
        </a>
        <a href="dairy.jsp">
            <div class="fe-box">
                <img src="img/main/animalh.webp" alt="">
                <h6>Dairy Products</h6>
            </div>
        </a>
        <a href="herbs.jsp">
            <div class="fe-box">
                <img src="img/main/herbs.webp" alt="">
                <h6>Herbicides</h6>
            </div>
        </a>
    </div>
    <div class="product-container">
        <a href="insects.jsp">
            <div class="fe-box">
                <img src="img/main/insects.webp" alt="">
                <h6>Insecticides</h6>
            </div>
        </a>
        <a href="offers.jsp">
            <div class="fe-box">
                <img src="img/main/offers.webp" alt="">
                <h6>Offers</h6>
            </div>
        </a>
        <a href="Organic.jsp">
            <div class="fe-box">
                <img src="Images/Organic1.jpg" alt="">
                <h6>Organic 1</h6>
            </div>
        </a>
        <a href="Organic.jsp">
            <div class="fe-box">
                <img src="Images/Organic2.jpg" alt="">
                <h6>Organic 2</h6>
            </div>
        </a>
        <a href="Organic.jsp">
            <div class="fe-box">
                <img src="img/org/o10.jpeg" alt="">
                <h6>Organic 3</h6>
            </div>
        </a>
    </div>
</section>

<!-- Videos -->
<div class="video1">
    <video autoplay muted loop src="./video/v2.mp4" style="width:95%" controls></video>  
    <hr><br>  
    <video autoplay muted loop src="./video/tractor.mp4" style="width:95%" controls></video>  
    <hr><br> 
    <video autoplay muted loop src="./video/v1.mp4" style="width:95%" controls></video>
</div>

<!-- Features -->
<section id="features" class="feature-highlight">
    <div class="feature-box">
        <img src="./img/features/f1.png" alt="">
        <h6>Free Shipping</h6>
    </div>
    <div class="feature-box">
        <img src="./img/features/f2.png" alt="">
        <h6>Online Order</h6>
    </div>
    <div class="feature-box">
        <img src="./img/features/f3.png" alt="">
        <h6>Save Money</h6>
    </div>
    <div class="feature-box">
        <img src="./img/features/f4.png" alt="">
        <h6>Promotions</h6>
    </div>
    <div class="feature-box">
        <img src="./img/features/f5.png" alt="">
        <h6>Happy Sell</h6>
    </div>
    <div class="feature-box">
        <img src="./img/features/f6.png" alt="">
        <h6>24/7 Support</h6>
    </div>
</section>

<hr>

<!-- Footer -->
<footer class="section-p1">
    <div class="col">
        <img class="logo" src="img/main/agri.jpeg" width="150px" alt="Worldwide Agro Services Logo">
        <h4>Contact</h4>
        <p><strong>Address:</strong> Kannad, Chhatrapati Sambhajinagar.</p>
        <p><strong>Phone:</strong> 8275883809</p>
        <p><strong>Hours:</strong> 10:00-18:00, Mon-Sat</p>
        <div class="follow">
            <h4>Follow Us</h4>
            <div class="small-icons">
                <a href="https://www.instagram.com" target="_blank"><img src="img/sm/sm1.jpg" alt="Instagram" class="small-icon"></a>
                <a href="https://www.facebook.com" target="_blank"><img src="img/sm/sm2.png" alt="Facebook" class="small-icon"></a>
                <a href="https://twitter.com" target="_blank"><img src="img/sm/sm4.png" alt="Twitter" class="small-icon"></a>
                <a href="https://www.whatsapp.com" target="_blank"><img src="img/sm/sm3.jpg" alt="Whatsapp" class="small-icon"></a>
                <a href="https://www.youtube.com" target="_blank"><img src="img/sm/sm6.jpg" alt="YouTube" class="small-icon"></a>
            </div>
        </div>
    </div>
    <div class="col">
        <h4>About</h4>
        <a href="about.jsp">About</a>
        <a href="https://en.wikipedia.org/wiki/Wikipedia">Help</a>
        <a href="tandc.jsp">Terms and Conditions</a>
        <a href="contact-us.jsp">Contact</a>
    </div>
    <div class="col">
        <h2>WHO WE ARE</h2> 
        <p>We are Worldwide Agro Services</p> 
        <abbr title="Worldwide Agricultural Services">We provide all the agricultural products to the needy farmers!</abbr>
        <marquee bgcolor="#ccc" loop="-1" scrollamount="5" width="100%" style="color:red">
            <strong>KRUSHIRATNA AGRI SERVICES</strong> - Your Trusted Agri partners!
        </marquee>
    </div>
</footer>

<div class="copyright">
    <p>2025, RTC, HTML CSS E-commerce Website By-- <h6>Agricoss Tech Services</h6></p>
</div>

</body>
</html>
