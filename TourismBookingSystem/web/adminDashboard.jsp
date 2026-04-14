<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check: Redirect to login if admin is not in session
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    // Variables to hold our statistics
    int userCount = 0;
    int packageCount = 0;
    int bookingCount = 0;

    try {
        Statement stmt = conn.createStatement();
        
        // Query for total users
        ResultSet rsUsers = stmt.executeQuery("SELECT COUNT(*) FROM users");
        if (rsUsers.next()) {
            userCount = rsUsers.getInt(1);
        }

        // Query for total packages
        ResultSet rsPackages = stmt.executeQuery("SELECT COUNT(*) FROM packages");
        if (rsPackages.next()) {
            packageCount = rsPackages.getInt(1);
        }

        // Query for total bookings
        ResultSet rsBookings = stmt.executeQuery("SELECT COUNT(*) FROM bookings");
        if (rsBookings.next()) {
            bookingCount = rsBookings.getInt(1);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>Admin Dashboard</h2>
        <p>Welcome, Administrator! Here is a summary of your site's activity.</p>
        
        <div class="stats-container">
            <div class="stat-box">
                <h3><%= userCount %></h3>
                <p>Total Users</p>
            </div>
            <div class="stat-box">
                <h3><%= packageCount %></h3>
                <p>Total Packages</p>
            </div>
            <div class="stat-box">
                <h3><%= bookingCount %></h3>
                <p>Total Bookings</p>
            </div>
        </div>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>