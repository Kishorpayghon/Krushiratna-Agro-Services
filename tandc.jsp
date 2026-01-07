<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Terms & Conditions</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
        padding: 20px;
    }

    .tandc-card {
        max-width: 800px;
        width: 100%;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        padding: 40px 30px;
        overflow-y: auto;
        max-height: 80vh;
        animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h1 {
        text-align: center;
        color: #007bff;
        margin-bottom: 25px;
    }

    h2 {
        color: #333;
        margin-top: 20px;
    }

    p {
        font-size: 16px;
        color: #555;
        line-height: 1.6;
        margin-bottom: 15px;
    }

    ul {
        margin-left: 20px;
        margin-bottom: 15px;
    }

    .consent {
        margin-top: 20px;
        display: flex;
        align-items: center;
        font-size: 15px;
    }

    .consent input {
        margin-right: 10px;
        width: 18px;
        height: 18px;
    }

    .btn-home {
        display: block;
        width: 220px;
        margin: 20px auto 0 auto;
        padding: 12px;
        background: linear-gradient(90deg, #4facfe, #00f2fe);
        color: #fff;
        font-size: 16px;
        font-weight: 600;
        text-align: center;
        border-radius: 8px;
        text-decoration: none;
        transition: 0.3s;
        cursor: pointer;
        pointer-events: none; /* Disabled initially */
        opacity: 0.6;
    }

    .btn-home.enabled {
        pointer-events: auto;
        opacity: 1;
    }

    .btn-home:hover {
        background: linear-gradient(90deg, #00c6ff, #0072ff);
    }

    @media (max-width:768px) {
        .tandc-card {
            padding: 25px 20px;
            max-height: 90vh;
        }
        h1 { font-size: 22px; }
        p { font-size: 15px; }
    }
</style>
</head>
<body>
<div class="tandc-card">
    <h1> Terms & Conditions</h1>

    <p>Welcome to our website. By accessing or using our services, you agree to comply with and be bound by the following terms and conditions. Please read them carefully.</p>

    <h2>1. Use of Website</h2>
    <p>You agree to use the website only for lawful purposes and in a way that does not infringe the rights of, restrict, or inhibit anyone else's use of the website.</p>

    <h2>2. Account Responsibility</h2>
    <p>If you create an account, you are responsible for maintaining the confidentiality of your login information and for all activities that occur under your account.</p>

    <h2>3. Privacy</h2>
    <p>Your use of this website is also subject to our Privacy Policy. Please ensure you read and understand it.</p>

    <h2>4. Intellectual Property</h2>
    <p>All content, including text, graphics, logos, and images, is the property of the website owner and protected by copyright and intellectual property laws.</p>

    <h2>5. Limitation of Liability</h2>
    <p>We are not liable for any direct, indirect, incidental, or consequential damages arising from the use or inability to use the website.</p>

    <h2>6. Changes to Terms</h2>
    <p>We reserve the right to update or modify these terms at any time. Your continued use of the website constitutes acceptance of those changes.</p>

    <h2>7. Governing Law</h2>
    <p>These terms are governed by the laws of the jurisdiction in which the website operates.</p>

    <div class="consent">
        <input type="checkbox" id="consentCheck">
        <label for="consentCheck">I have read and agree to the Terms & Conditions.</label>
    </div>

    <a class="btn-home" id="homeBtn" href="home.jsp"> Go Back Home</a>
</div>

<script>
    const consentCheck = document.getElementById('consentCheck');
    const homeBtn = document.getElementById('homeBtn');

    consentCheck.addEventListener('change', function() {
        if(consentCheck.checked){
            homeBtn.classList.add('enabled');
        } else {
            homeBtn.classList.remove('enabled');
        }
    });
</script>
</body>
</html>
