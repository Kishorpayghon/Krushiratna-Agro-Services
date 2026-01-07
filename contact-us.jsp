<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Contact Us</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #74ebd5 0%, #ACB6E5 100%);
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
    }
    .contact-card {
        width: 420px;
        background: #fff;
        border-radius: 15px;
        padding: 30px 25px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.15);
        animation: fadeIn 0.7s ease-in-out;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }
    label {
        font-weight: 600;
        margin-top: 12px;
        display: block;
        color: #444;
    }
    .input-group {
        position: relative;
        margin-top: 8px;
    }
    .input-group input, .input-group textarea {
        width: 100%;
        padding: 12px 40px 12px 12px;
        border: 1.5px solid #ddd;
        border-radius: 8px;
        outline: none;
        transition: 0.3s;
        font-size: 14px;
    }
    .input-group input:focus, .input-group textarea:focus {
        border-color: #4facfe;
        box-shadow: 0 0 5px rgba(79, 172, 254, 0.3);
    }
    .input-group i {
        position: absolute;
        right: 12px;
        top: 50%;
        transform: translateY(-50%);
        color: #aaa;
    }
    input.valid, textarea.valid {
        border: 1.5px solid #28a745;
        background: #f0fff5;
    }
    input.invalid, textarea.invalid {
        border: 1.5px solid #dc3545;
        background: #fff5f5;
    }
    .error {
        color: #dc3545;
        font-size: 0.85em;
        margin-top: 5px;
    }
    button {
        width: 100%;
        margin-top: 20px;
        padding: 12px;
        background: linear-gradient(90deg, #4facfe, #00f2fe);
        border: none;
        border-radius: 8px;
        color: #fff;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
    }
    button:hover {
        background: linear-gradient(90deg, #00c6ff, #0072ff);
    }
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="contact-card">
    <h2> Contact Us</h2>
    <form name="contactForm" action="contactback_end.jsp" method="post" onsubmit="return validateForm()">
        
        <label for="name">Full Name</label>
        <div class="input-group">
            <input type="text" id="name" name="name" required>
            <i class="fa fa-user"></i>
        </div>
        <div id="nameError" class="error"></div>

        <label for="phone">Phone Number</label>
        <div class="input-group">
            <input type="text" id="phone" name="phone" required>
            <i class="fa fa-phone"></i>
        </div>
        <div id="phoneError" class="error"></div>

        <label for="message">Message</label>
        <div class="input-group">
            <textarea id="message" name="message" rows="5" required></textarea>
            <i class="fa fa-comment"></i>
        </div>
        <div id="messageError" class="error"></div>

        <button type="submit">Send Message</button>
    </form>
</div>

<script>
    const nameInput = document.getElementById("name");
    const phoneInput = document.getElementById("phone");
    const messageInput = document.getElementById("message");

    function validateName() {
        const nameError = document.getElementById("nameError");
        if (nameInput.value.trim().length < 3) {
            nameError.innerText = "Name must be at least 3 characters long";
            nameInput.classList.add("invalid");
            return false;
        }
        nameError.innerText = "";
        nameInput.classList.remove("invalid");
        nameInput.classList.add("valid");
        return true;
    }

    function validatePhone() {
        const phoneError = document.getElementById("phoneError");
        const phoneRegex = /^[6-9]\d{9}$/;
        if (!phoneRegex.test(phoneInput.value.trim())) {
            phoneError.innerText = "Enter a valid 10-digit phone number (starts with 6-9)";
            phoneInput.classList.add("invalid");
            return false;
        }
        phoneError.innerText = "";
        phoneInput.classList.remove("invalid");
        phoneInput.classList.add("valid");
        return true;
    }

    function validateMessage() {
        const messageError = document.getElementById("messageError");
        if (messageInput.value.trim().length < 10) {
            messageError.innerText = "Message must be at least 10 characters long";
            messageInput.classList.add("invalid");
            return false;
        }
        messageError.innerText = "";
        messageInput.classList.remove("invalid");
        messageInput.classList.add("valid");
        return true;
    }

    function validateForm() {
        return validateName() && validatePhone() && validateMessage();
    }

    nameInput.addEventListener("input", validateName);
    phoneInput.addEventListener("input", validatePhone);
    messageInput.addEventListener("input", validateMessage);
</script>
</body>
</html>
