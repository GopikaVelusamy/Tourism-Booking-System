<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*, com.tourism.util.PasswordUtil" %>

<%
    String errorMessage = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email != null && !email.isEmpty() && password != null && !password.isEmpty()) {
            try {
                String hashedPassword = PasswordUtil.hashPassword(password);
                String sql = "SELECT * FROM users WHERE email=? AND password=?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, email);
                ps.setString(2, hashedPassword);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    session.setAttribute("user_id", rs.getInt("user_id"));
                    session.setAttribute("user_name", rs.getString("name"));
                    response.sendRedirect("packages.jsp");
                    return;
                } else {
                    errorMessage = "Invalid email or password.";
                }
            } catch (Exception e) {
                errorMessage = "An error occurred: " + e.getMessage();
            }
        } else {
            errorMessage = "Email and password are required.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container form-container">
        <h2>Login</h2>
        
        <%
            if ("regsuccess".equals(request.getParameter("status"))) {
                out.println("<p style='color:green;'>Registration successful! Please log in.</p>");
            }
        %>
        <% if (!errorMessage.isEmpty()) { %>
            <p style="color:red;"><%= errorMessage %></p>
        <% } %>
        
        <form method="post" action="login.jsp">
            Email: <input type="email" name="email" required><br><br>
            Password: <input type="password" name="password" required><br><br>
            <input type="submit" value="Login">
        </form>
    </div>

    <%-- The footer is now correctly placed OUTSIDE the container div --%>
    <%@ include file="footer.jsp" %>

</body>
</html>