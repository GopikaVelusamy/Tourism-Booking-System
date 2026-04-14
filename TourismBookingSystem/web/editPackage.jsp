<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String message = "";
    String packageId = request.getParameter("id");

    // This block handles the form submission (POST request)
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String pId = request.getParameter("package_id");
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            String duration = request.getParameter("duration");

            String sql = "UPDATE packages SET title=?, description=?, price=?, duration=? WHERE package_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setString(4, duration);
            ps.setInt(5, Integer.parseInt(pId));
            
            int row = ps.executeUpdate();
            if (row > 0) {
                // Redirect back to the list with the correct success message status
                response.sendRedirect("managePackages.jsp?status=updatesuccess");
                return;
            } else {
                message = "Could not update package. Package not found.";
            }
        } catch (Exception e) {
            message = "Error updating package: " + e.getMessage();
        }
    }
    
    // These variables will hold the package data to pre-fill the form
    String title = "";
    String description = "";
    double price = 0.0;
    String duration = "";

    // This block fetches the package data for the form (GET request)
    try {
        if (packageId != null && !packageId.isEmpty()) {
            String sql = "SELECT * FROM packages WHERE package_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(packageId));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                title = rs.getString("title");
                description = rs.getString("description");
                price = rs.getDouble("price");
                duration = rs.getString("duration");
            } else {
                message = "Package with ID " + packageId + " not found.";
            }
        } else {
            message = "No package ID provided.";
        }
    } catch (Exception e) {
        message = "Error fetching package details: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Package</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>Edit Tour Package</h2>
        
        <form method="post" action="editPackage.jsp?id=<%= packageId %>">
            <input type="hidden" name="package_id" value="<%= packageId %>">
            
            Title: <input type="text" name="title" required value="<%= title %>"><br><br>
            Description: <textarea name="description" required rows="4"><%= description %></textarea><br><br>
            Price (₹): <input type="number" step="0.01" name="price" required value="<%= price %>"><br><br>
            Duration: <input type="text" name="duration" required value="<%= duration %>"><br><br>
            <input type="submit" value="Update Package">
        </form>

        <% if (!message.isEmpty()) { %>
            <p style="color:red;"><strong><%= message %></strong></p>
        <% } %>
    </div>

    <%@ include file="footer.jsp" %>
    
</body>
</html>