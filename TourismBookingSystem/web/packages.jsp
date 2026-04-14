<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Our Tour Packages</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="hero">
        <h1>Explore Our Packages</h1>
        <p>Find the perfect getaway from our curated list of destinations across India.</p>
    </div>

    <div class="container">
        <div class="package-grid"> <%-- This wrapper creates the grid layout --%>
            <%
                try {
                    String sql = "SELECT * FROM packages ORDER BY package_id DESC";
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);
                    while(rs.next()) {
            %>
            <div class="package-card">
                <h3><%= rs.getString("title") %></h3>
                <p><%= rs.getString("description") %></p>
                <p><strong>Duration:</strong> <%= rs.getString("duration") %></p>
                <p><strong>Price:</strong> ₹<%= rs.getDouble("price") %></p>
                <a href="bookPackage.jsp?id=<%= rs.getInt("package_id") %>" class="button">Book Now</a>
            </div>
            <%
                    }
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error fetching packages: " + e.getMessage() + "</p>");
                }
            %>
        </div>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>