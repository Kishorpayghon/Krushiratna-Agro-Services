<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registered Users</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8f9fa;
        padding: 20px;
    }
    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }
    table {
        width: 90%;
        margin: auto;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 2px 8px rgba(0,0,0,0.2);
    }
    th, td {
        border: 1px solid #ddd;
        padding: 10px;
        text-align: center;
    }
    th {
        background-color: #007bff;
        color: white;
    }
    tr:nth-child(even) {
        background-color: #f2f2f2;
    }
</style>
</head>
<body>
    <h2>Registered Users</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Password</th>
            <th>Role</th>
        </tr>
        <%
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("oracle.jdbc.driver.OracleDriver"); 
                con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:ORCL", 
                    "system", 
                    "Raghu123"
                );

                stmt = con.createStatement();
                rs = stmt.executeQuery("SELECT * FROM REGISTER ORDER BY ID");

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("ID") %></td>
            <td><%= rs.getString("FNAME") %></td>
            <td><%= rs.getString("LNAME") %></td>
            <td><%= rs.getString("EMAIL") %></td>
            <td><%= rs.getString("PASSWORD") %></td>
            <td><%= rs.getString("ROLE") %></td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='6' style='color:red'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception ignore) {}
                if (stmt != null) try { stmt.close(); } catch (Exception ignore) {}
                if (con != null) try { con.close(); } catch (Exception ignore) {}
            }
        %>
    </table>
</body>
</html>
