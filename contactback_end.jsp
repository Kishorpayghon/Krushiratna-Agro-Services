<%@ page import="java.sql.*" %>
<%
    String name = request.getParameter("name");
    String phone = request.getParameter("phone");
    String msg = request.getParameter("message");

    Connection conn = null;
    PreparedStatement pstmt = null;

    boolean success = false;
    String errorMsg = "";

    try {
        // ✅ Load MySQL JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // ✅ Connect to MySQL Database
        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/agri",
            "root",
            "Kishor@2244"
        );

        // ✅ MySQL Insert Query
        String sql = "INSERT INTO contact_messages (name, phone, message) VALUES (?, ?, ?)";
        pstmt = conn.prepareStatement(sql);

        pstmt.setString(1, name);
        pstmt.setString(2, phone);
        pstmt.setString(3, msg);

        int rowsInserted = pstmt.executeUpdate();
        if (rowsInserted > 0) {
            success = true;
        } else {
            errorMsg = "Failed to send message. Please try again.";
        }

    } catch (Exception e) {
        errorMsg = "Database Error: " + e.getMessage();
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception ignore) {}
        try { if (conn != null) conn.close(); } catch (Exception ignore) {}
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Message Acknowledgment</title>
</head>
<body>
    <% if(success) { %>
        <h2 style="color:green;">Message Sent Successfully!</h2>
        <p>Thank you, <%= name %>! We have received your message.</p>
    <% } else { %>
        <h2 style="color:red;">Message Sending Failed</h2>
        <p><%= errorMsg %></p>
    <% } %>
</body>
</html>
