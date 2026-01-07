<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*" %>
<%
    // Session check
    String email = (String) session.getAttribute("email");
    if(email == null){
        response.sendRedirect("sign-in.jsp?redirect=home.jsp");
        return;
    }

    // Get parameters from product page
    String productName = request.getParameter("name");
    String priceStr = request.getParameter("price");
    String qtyStr = request.getParameter("quantity");

    if(productName == null || priceStr == null || qtyStr == null){
        out.println("<script>alert('Invalid product data!'); window.history.back();</script>");
        return;
    }

    int quantity = 1;
    double price = 0;
    try {
        quantity = Integer.parseInt(qtyStr);
        price = Double.parseDouble(priceStr);
    } catch(Exception e) {
        out.println("<script>alert('Invalid quantity or price!'); window.history.back();</script>");
        return;
    }

    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521/orcl.mshome.net","system","Raghu123");

        // Get user_id
        int userId = 0;
        pst = conn.prepareStatement("SELECT id FROM register WHERE email=?");
        pst.setString(1, email);
        rs = pst.executeQuery();
        if(rs.next()) {
            userId = rs.getInt("id");
        } else {
            out.println("<script>alert('User not found!'); window.location='sign-in.jsp';</script>");
            return;
        }
        rs.close();
        pst.close();

        // Check if product already exists in cart
        pst = conn.prepareStatement("SELECT quantity FROM cart WHERE product_name=? AND user_id=?");
        pst.setString(1, productName);
        pst.setInt(2, userId);
        rs = pst.executeQuery();

        if(rs.next()) {
            // Product exists → update quantity
            int existingQty = rs.getInt("quantity");
            pst.close();
            pst = conn.prepareStatement("UPDATE cart SET quantity=? WHERE product_name=? AND user_id=?");
            pst.setInt(1, existingQty + quantity);
            pst.setString(2, productName);
            pst.setInt(3, userId);
            int rows = pst.executeUpdate();
            if(rows > 0){
                out.println("<script>alert('Product quantity updated in cart!'); window.location='cart.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to update cart!'); window.history.back();</script>");
            }
        } else {
            // Product does not exist → insert new
            pst.close();
            pst = conn.prepareStatement(
                "INSERT INTO cart (PRODUCT_NAME, PRICE, QUANTITY, USER_ID, CREATED_AT) VALUES (?,?,?,?,SYSTIMESTAMP)"
            );
            pst.setString(1, productName);
            pst.setDouble(2, price);
            pst.setInt(3, quantity);
            pst.setInt(4, userId);
            int rows = pst.executeUpdate();
            if(rows > 0){
                out.println("<script>alert('Product added to cart successfully!'); window.location='cart.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to add product to cart!'); window.history.back();</script>");
            }
        }

    } catch(Exception e) {
        e.printStackTrace();
        out.println("<script>alert('Database error!'); window.history.back();</script>");
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e){}
        try { if(pst != null) pst.close(); } catch(Exception e){}
        try { if(conn != null) conn.close(); } catch(Exception e){}
    }
%>
