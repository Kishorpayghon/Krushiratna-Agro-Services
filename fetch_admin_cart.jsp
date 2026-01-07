<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Cart Records</title>
    <style>
        body { font-family: Arial, sans-serif; background:#f4f4f4; padding:0; margin:0; }
        h1 { text-align:center; background:#009444; color:white; padding:15px 0; margin-bottom:20px; }
        table { width:90%; margin:0 auto 30px auto; border-collapse: collapse; background:white; border-radius:6px; overflow:hidden; box-shadow:0 0 10px rgba(0,0,0,0.1); }
        th, td { padding:10px; text-align:center; border:1px solid #ddd; }
        th { background:#009444; color:white; }
        tr:nth-child(even) { background:#f9f9f9; }
        tr:hover { background:#f2f2f2; }
        tfoot td { font-weight:bold; background:#f0f0f0; }
    </style>
</head>
<body>
<h1> All Users Cart Records</h1>
<table>
<thead>
<tr>
    <th>ID</th>
    <th>Product Name</th>
    <th>Price (Rs)</th>
    <th>Quantity</th>
    <th>Total (Rs)</th>
    <th>User Name</th>
    <th>User Email</th>
    <th>Created At</th>
</tr>
</thead>
<tbody>
<%
    String dbURL = "jdbc:oracle:thin:@localhost:1521/orcl.mshome.net";
    String dbUser = "system";
    String dbPassword = "Raghu123";
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    double grandTotal = 0;

    try{
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        String query = "SELECT c.id, c.product_name, c.price, c.quantity, (c.price*c.quantity) as total_price, " +
                       "r.fname AS user_name, r.email AS user_email, c.created_at " +
                       "FROM cart c JOIN register r ON c.user_id=r.id ORDER BY c.created_at DESC";

        stmt = conn.createStatement();
        rs = stmt.executeQuery(query);

        boolean hasData = false;
        while(rs.next()){
            hasData = true;
            int id = rs.getInt("id");
            String pname = rs.getString("product_name");
            double price = rs.getDouble("price");
            int qty = rs.getInt("quantity");
            double total = rs.getDouble("total_price");
            String uname = rs.getString("user_name");
            String uemail = rs.getString("user_email");
            Timestamp createdAt = rs.getTimestamp("created_at");

            grandTotal += total;
%>
<tr>
    <td><%=id%></td>
    <td><%=pname%></td>
    <td><%=price%></td>
    <td><%=qty%></td>
    <td><%=total%></td>
    <td><%=uname%></td>
    <td><%=uemail%></td>
    <td><%=createdAt%></td>
</tr>
<%
        }
        if(!hasData){
            out.println("<tr><td colspan='8'>No records found</td></tr>");
        }
    } catch(Exception e){
        out.println("<tr><td colspan='8'>Error: "+e.getMessage()+"</td></tr>");
    } finally {
        try{ if(rs!=null) rs.close(); } catch(Exception e){}
        try{ if(stmt!=null) stmt.close(); } catch(Exception e){}
        try{ if(conn!=null) conn.close(); } catch(Exception e){}
    }
%>
</tbody>
<tfoot>
<tr>
    <td colspan="4">Grand Total (All Carts)</td>
    <td colspan="4">Rs <%=String.format("%.2f", grandTotal)%></td>
</tr>
</tfoot>
</table>
</body>
</html>
