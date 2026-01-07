<%@ page import="java.sql.*" %>
<%
String fname = request.getParameter("fname");
String lname = request.getParameter("lname");
String email = request.getParameter("mail");
String pass1 = request.getParameter("pass1");
String pass2 = request.getParameter("pass2");
String role = "user";

if(fname == null || lname == null || email == null || pass1 == null || pass2 == null ||
   fname.isEmpty() || lname.isEmpty() || email.isEmpty() ||
   pass1.isEmpty() || pass2.isEmpty()) {

    session.setAttribute("errorMsg", "❌ All fields are required");
    response.sendRedirect("register.jsp");
    return;
}

if(!pass1.equals(pass2)){
    session.setAttribute("errorMsg", "❌ Passwords do not match");
    response.sendRedirect("register.jsp");
    return;
}

Connection con = null;
PreparedStatement pstCheck = null;
PreparedStatement pstInsert = null;
ResultSet rs = null;

try {
    // ✅ MYSQL DRIVER
    Class.forName("com.mysql.cj.jdbc.Driver");

    // ✅ MYSQL CONNECTION
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/agri?useSSL=false&serverTimezone=UTC",
        "root",
        "Kishor@2244"
    );

    System.out.println("✅ MySQL DB Connected");

    // ✅ CHECK EMAIL
    pstCheck = con.prepareStatement(
        "SELECT COUNT(*) FROM REGISTER WHERE LOWER(email)=LOWER(?)"
    );
    pstCheck.setString(1, email);
    rs = pstCheck.executeQuery();
    rs.next();

    if(rs.getInt(1) > 0){
        session.setAttribute("errorMsg", "❌ User already exists. Please sign in.");
        response.sendRedirect("register.jsp");
    } else {
        pstInsert = con.prepareStatement(
            "INSERT INTO REGISTER (fname, lname, email, password, role) VALUES (?,?,?,?,?)"
        );

        pstInsert.setString(1, fname);
        pstInsert.setString(2, lname);
        pstInsert.setString(3, email);
        pstInsert.setString(4, pass1);
        pstInsert.setString(5, role);

        int rows = pstInsert.executeUpdate();

        if(rows > 0){
            System.out.println("✅ Data Inserted Successfully");
            session.setAttribute("successMsg", "✅ Registration successful! Please login.");
            response.sendRedirect("sign-in.jsp");
        } else {
            session.setAttribute("errorMsg", "❌ Registration failed");
            response.sendRedirect("register.jsp");
        }
    }

} catch(Exception e){
    e.printStackTrace();
    session.setAttribute("errorMsg", "❌ Database error: " + e.getMessage());
    response.sendRedirect("register.jsp");
} finally {
    try{ if(rs!=null) rs.close(); }catch(Exception e){}
    try{ if(pstCheck!=null) pstCheck.close(); }catch(Exception e){}
    try{ if(pstInsert!=null) pstInsert.close(); }catch(Exception e){}
    try{ if(con!=null) con.close(); }catch(Exception e){}
}
%>
