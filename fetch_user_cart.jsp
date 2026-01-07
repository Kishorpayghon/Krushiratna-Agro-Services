<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*" %>
<%
    String email = (String) session.getAttribute("email");
    String fname = (String) session.getAttribute("fname");

    if(email == null){
        response.sendRedirect("sign-in.jsp?redirect=home.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <style>
        body { font-family: Arial,sans-serif; background:#f4f4f4; padding:20px; }
        h2 { text-align:center; color:#333; }
        table { width:90%; margin:auto; border-collapse:collapse; background:#fff; border-radius:8px; box-shadow:0 0 10px rgba(0,0,0,0.1); }
        th, td { padding:12px; text-align:center; border:1px solid #ddd; }
        th { background:#009444; color:white; }
        .btn { padding:8px 12px; border:none; border-radius:6px; cursor:pointer; color:white; }
        .btn-remove { background:#f44336; }
        .btn-remove:hover { background:#d32f2f; }
        .total-row { font-weight:bold; }
        .empty-msg { text-align:center; color:#888; padding:20px; font-size:18px; }
        .home-button { padding:12px 20px; background:#009444; color:white; border-radius:6px; text-decoration:none; }
        .home-button:hover { background:#00772f; }
    </style>
</head>
<body>
<h2><%= (fname != null ? fname : email) %>, Your Shopping Cart</h2>
<table>
<tr>
    <th>Product Name</th>
    <th>Price (Rs)</th>
    <th>Quantity</th>
    <th>Total (Rs)</th>
    <th>Action</th>
</tr>
<%
    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    double grandTotal = 0;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521/orcl.mshome.net","system","Raghu123"
        );

        String sql = "SELECT id, product_name, price, quantity, (price*quantity) as total_price " +
                     "FROM cart WHERE user_id = (SELECT id FROM register WHERE email=?) " +
                     "ORDER BY created_at DESC";
        pst = conn.prepareStatement(sql);
        pst.setString(1,email);
        rs = pst.executeQuery();

        boolean hasItems = false;
        while(rs.next()){
            hasItems = true;
            int id = rs.getInt("id");
            String pname = rs.getString("product_name");
            double price = rs.getDouble("price");
            int qty = rs.getInt("quantity");
            double total = rs.getDouble("total_price");
            grandTotal += total;
%>
<tr>
    <td><%= pname %></td>
    <td><%= price %></td>
    <td><%= qty %></td>
    <td><%= total %></td>
    <td>
        <form action="cart_backend.jsp" method="post" style="display:inline;">
            <input type="hidden" name="cart_id" value="<%= id %>">
            <button type="submit" name="action" value="remove" class="btn btn-remove">Remove</button>
        </form>
    </td>
</tr>
<%
        }
        if(!hasItems){
%>
<tr><td colspan="5" class="empty-msg">Your cart is empty</td></tr>
<%
        } else {
%>
<tr class="total-row">
    <td colspan="3">Grand Total</td>
    <td colspan="2">Rs <%= grandTotal %></td>
</tr>
<%
        }
    } catch(Exception e){
        e.printStackTrace();
%>
<tr><td colspan="5" class="empty-msg">Error loading cart</td></tr>
<%
    } finally {
        if(rs!=null) try{ rs.close(); } catch(Exception ex){}
        if(pst!=null) try{ pst.close(); } catch(Exception ex){}
        if(conn!=null) try{ conn.close(); } catch(Exception ex){}
    }
%>
</table>

<br>
<div style="text-align:center;">
    <% if(grandTotal>0){ %>
        <a href="payment.jsp?price=<%=grandTotal%>&product_name=Multiple+Items" class="home-button">Proceed to Payment</a>
    <% } %>
</div>

<br>
<div style="text-align:center;">
    <a href="home.jsp" class="home-button">Go Back to Home</a>
</div>
</body>
</html>
