<%@ page import="java.sql.*" %>

<%
    String email = request.getParameter("email");
    String productName = request.getParameter("product_name");
    String priceStr = request.getParameter("price");
    String quantityStr = request.getParameter("quantity");
    String cardNumber = request.getParameter("card_number");
    String expiryDate = request.getParameter("expiry_date");
    String cvvStr = request.getParameter("cvv");
    String cardHolderName = request.getParameter("card_holder_name");

    if(email == null || cardNumber == null || expiryDate == null || cvvStr == null || cardHolderName == null){
        out.println("<p style='color:red;'>Missing payment details!</p>");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    String message = "";

    try {
        // ✅ Load MySQL Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // ✅ Connect MySQL Database
        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/agri",
            "root",
            "Kishor@2244"
        );

        // ✅ MySQL Insert Query
        String sql = "INSERT INTO payments (card_number, expiry_date, cvv, card_holder_name, email) VALUES (?, ?, ?, ?, ?)";

        ps = conn.prepareStatement(sql);
        ps.setString(1, cardNumber);
        ps.setString(2, expiryDate);
        ps.setInt(3, Integer.parseInt(cvvStr));
        ps.setString(4, cardHolderName);
        ps.setString(5, email);

        int rows = ps.executeUpdate();

        if(rows > 0){
            response.sendRedirect(
                "thankyou.jsp?product_name=" + java.net.URLEncoder.encode(productName, "UTF-8") +
                "&quantity=" + quantityStr +
                "&price=" + priceStr
            );
            return;
        } else {
            message = "Payment failed!";
        }

    } catch(Exception e){
        message = "Database Error: " + e.getMessage();
    } finally {
        try { if(ps != null) ps.close(); } catch(Exception e){}
        try { if(conn != null) conn.close(); } catch(Exception e){}
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment Status</title>
</head>
<body>
<p style="color:red;"><%= message %></p>
</body>
</html>
