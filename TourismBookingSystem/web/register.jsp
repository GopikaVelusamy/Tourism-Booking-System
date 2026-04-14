<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, com.tourism.util.PasswordUtil" %>
<%@ include file="dbconnect.jsp" %>

<%
    String errorMessage = "";
    // Process the form only when it's submitted (POST request)
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (name != null && !name.isEmpty() && email != null && !email.isEmpty() && password != null && !password.isEmpty()) {
            try {
                // Hash the password before storing it
                String hashedPassword = PasswordUtil.hashPassword(password);

                String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, hashedPassword);
                
                int row = ps.executeUpdate();
                if (row > 0) {
                    // Redirect to the login page with a success message
                    response.sendRedirect("login.jsp?status=regsuccess");
                    return; // Stop further execution
                }
            } catch (Exception e) {
                // This is a helpful check for when a user tries to register with an email that already exists
                if (e.getMessage().contains("duplicate key value violates unique constraint")) {
                    errorMessage = "An account with this email already exists.";
                } else {
                    errorMessage = "An error occurred during registration: " + e.getMessage();
                }
            }
        } else {
            errorMessage = "All fields are required.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container form-container">
        <h2>Register an Account</h2>

        <%-- Display error message if it exists --%>
        <% if (!errorMessage.isEmpty()) { %>
            <p style="color:red;"><%= errorMessage %></p>
        <% } %>

        <form method="post" action="register.jsp">
            Name: <input type="text" name="name" required><br><br>
            Email: <input type="email" name="email" required><br><br>
            Password: <input type="password" name="password" required><br><br>
            <input type="submit" value="Register">
        </form>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>