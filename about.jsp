<%@ page import="jakarta.servlet.http.*" %>
<%
    String fname = (String) session.getAttribute("fname");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>About Us</title>
  <link rel="stylesheet" href="about.css">
</head>
<body>

  <!-- Header Section -->
  <header class="header">
    <h1>About Us</h1>
    <p>Welcome to Agri Services, where innovation meets agriculture. Learn more about our mission, history, and dedication to a sustainable future.</p>
  </header>
  <!-- Avatar & Username in header (top-right) -->
    <div class="header-user">
        <img src="img/logos/nature.jpeg"<%= fname != null ? fname : "User" %>&background=4CAF50&color=fff"
             alt="User Avatar" class="user-avatar">
        <span class="user-name">Hello, <%= fname != null ? fname : "User" %>!</span>
        <div class="dropdown">
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

  <section class="mission">
    <h2>Our Mission</h2>
    <p>We aim to empower farmers and promote sustainable agriculture by introducing innovative practices, advanced technology, and a commitment to community welfare.</p>
  </section>

  <section class="history">
    <h2>Our History</h2>
    <p>Founded in 2015, we started as a small organization dedicated to helping local farmers improve their yield. Over the years, we have expanded globally, introducing eco-friendly solutions and modern farming techniques.</p>
  </section>

  <section class="team">
    <h2>Meet the Team</h2>
    <div class="team-members">
      <div class="team-member">
        <img src="img/logos/kishor payghon photo.jpeg" alt="Kishor payghon">
        <h3>Kishor Payghon</h3>
        <p>Founder & CEO</p>
      </div>

      <div class="team-member">
        <img src="img/logos/tiger.jpg" alt="Raghuvir Ghule">
        <h3>Raghuvir Ghule</h3>
        <p>Technology Specialist</p>
      </div>

      <div class="team-member">
        <img src="img/logos/pp.jpg" alt="Prashant Sonawane">
        <h3>Pavan Chavan</h3>
        <p>Agricultural Officer</p>
      </div>

      <div class="team-member">
        <img src="img/logos/kp.jpg" alt="Karan Rajput">
        <h3>Hari Shide</h3>
        <p>Vendor</p>
      </div>
    </div>
  </section>

  <section class="values">
    <h2>Our Values</h2>
    <ul>
      <li>Sustainability</li>
      <li>Innovation</li>
      <li>Community Empowerment</li>
      <li>Eco-Friendly Practices</li>
    </ul>
  </section>

  <section class="cta">
    <h2>Join Our Mission</h2>
    <p>Be part of a sustainable agricultural revolution. Contact us to learn how you can make a difference.</p>
    <a href="contact-us.jsp" class="cta-button">Contact Us</a>
    <br>
    <a href="home.jsp" style="color:red">Go back to Home</a>
  </section>

</body>
</html>
