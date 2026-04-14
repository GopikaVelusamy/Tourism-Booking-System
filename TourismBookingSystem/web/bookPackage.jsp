<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check: User must be logged in to book.
    Integer userId = (Integer) session.getAttribute("user_id");
    if (userId == null) {
        response.sendRedirect("login.jsp?error=loginrequired");
        return;
    }

    String packageIdStr = request.getParameter("id");
    String message = "";

    // --- Handle the booking submission ---
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String pId = request.getParameter("package_id"); 
            String sql = "INSERT INTO bookings (user_id, package_id, booking_date, status, payment_status) VALUES (?, ?, NOW(), 'Confirmed', 'Pending')";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, Integer.parseInt(pId));
            
            int row = ps.executeUpdate();
            if (row > 0) {
                response.sendRedirect("bookingHistory.jsp?status=success");
                return;
            }
        } catch (Exception e) {
            message = "Error creating booking: " + e.getMessage();
        }
    }
    
    // --- Variables to hold package details ---
    String title = "";
    String description = "";
    double price = 0.0;

    // --- Fetch package details to display ---
    if (packageIdStr == null || packageIdStr.isEmpty()) {
        message = "No package selected.";
    } else {
        try {
            String sql = "SELECT * FROM packages WHERE package_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(packageIdStr));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                title = rs.getString("title");
                description = rs.getString("description");
                price = rs.getDouble("price");
            } else {
                message = "Package not found.";
            }
        } catch (Exception e) {
            message = "Error fetching package details: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Book Package</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>Confirm Your Booking</h2>
        
        <% if (!message.isEmpty()) { %>
            <p style="color:red;"><strong><%= message %></strong></p>
        <% } else { %>
            <div class="package-card">
                <h3><%= title %></h3>
                <p><%= description %></p>
                <p><strong>Price:</strong> ₹<%= price %></p>
            </div>
            
            <form method="post" action="bookPackage.jsp?id=<%= packageIdStr %>">
                <input type="hidden" name="package_id" value="<%= packageIdStr %>">
                <p>You are booking this package as <strong><%= session.getAttribute("user_name") %></strong>.</p>
                <input type="submit" value="Confirm Booking" class="button">
            </form>
        <% } %>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>