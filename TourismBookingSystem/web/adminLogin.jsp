<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*, com.tourism.util.PasswordUtil" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String errorMessage = "";

    if ("POST".equalsIgnoreCase(request.getMethod()) && username != null && !username.isEmpty()) {
        try {
            String hashedPassword = PasswordUtil.hashPassword(password);
            String sql = "SELECT admin_id FROM admin WHERE username = ? AND password = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, hashedPassword);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("admin_id", rs.getInt("admin_id"));
                response.sendRedirect("adminDashboard.jsp");
                return; 
            } else {
                errorMessage = "Invalid username or password.";
            }
        } catch (Exception e) {
            errorMessage = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>Administrator Login</h2>
        
        <form method="post" action="adminLogin.jsp">
            Username: <input type="text" name="username" required><br><br>
            Password: <input type="password" name="password" required><br><br>
            <input type="submit" value="Login">
        </form>
        
        <% if (!errorMessage.isEmpty()) { %>
            <p style="color:red;"><%= errorMessage %></p>
        <% } %>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>