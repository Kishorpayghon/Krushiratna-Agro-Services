<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*" %>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String redirectURL = request.getParameter("redirect");

    Connection con = null;
    PreparedStatement pst = null;
    ResultSet rs = null;

    try {
        // Load MySQL Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // MySQL connection
        String url = "jdbc:mysql://localhost:3306/agri?useSSL=false&serverTimezone=UTC";
        con = DriverManager.getConnection(url, "root", "Kishor@2244");

        String sql = "SELECT * FROM REGISTER WHERE LOWER(EMAIL)=LOWER(?) AND PASSWORD=?";
        pst = con.prepareStatement(sql);
        pst.setString(1, email);
        pst.setString(2, password);
        rs = pst.executeQuery();

        if (rs.next()) {
            String role = rs.getString("role").trim().toLowerCase();
            session.setAttribute("email", email);
            session.setAttribute("role", role);
            session.setAttribute("fname", rs.getString("fname"));

            if (redirectURL != null && !redirectURL.isEmpty()) {
                response.sendRedirect(redirectURL);
            } else if ("admin".equals(role)) {
                response.sendRedirect("adminDashboard.jsp");
            } else {
                response.sendRedirect("home.jsp");
            }
        } else {
            session.setAttribute("loginError", "❌ Invalid email or password!");
            response.sendRedirect("sign-in.jsp" + (redirectURL != null && !redirectURL.isEmpty() ? "?redirect=" + redirectURL : ""));
        }

    } catch(Exception e) {
        e.printStackTrace();
        session.setAttribute("loginError", "Database Error: " + e.getMessage());
        response.sendRedirect("sign-in.jsp" + (redirectURL != null && !redirectURL.isEmpty() ? "?redirect=" + redirectURL : ""));
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(pst != null) pst.close(); } catch(Exception e) {}
        try { if(con != null) con.close(); } catch(Exception e) {}
    }
%>
