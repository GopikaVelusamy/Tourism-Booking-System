<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check and all Java logic is moved to the top
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String message = "";
    String messageColor = "red"; // Default to red for errors

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            String duration = request.getParameter("duration");

            String sql = "INSERT INTO packages (title, description, price, duration) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setString(4, duration);
            
            int row = ps.executeUpdate();
            if (row > 0) {
                message = "Package added successfully!";
                messageColor = "green"; // Change to green for success
            }
        } catch (Exception e) {
            message = "Error adding package: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add New Package</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>Add a New Tour Package</h2>
        
        <%-- Display success or error message --%>
        <% if (!message.isEmpty()) { %>
            <p style="color:<%= messageColor %>;"><strong><%= message %></strong></p>
        <% } %>
        
        <form method="post" action="addPackage.jsp">
            Title: <input type="text" name="title" required><br><br>
            Description: <textarea name="description" required rows="4"></textarea><br><br>
            Price (₹): <input type="number" step="0.01" name="price" required><br><br>
            Duration: <input type="text" name="duration" required><br><br>
            <input type="submit" value="Add Package">
        </form>
    </div>

    <%@ include file="footer.jsp" %>
    
</body>
</html>