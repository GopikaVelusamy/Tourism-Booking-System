<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check: Moved to the top for best practice
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>View All Bookings</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>All User Bookings</h2>

        <%-- Removed border="1" etc. CSS file will style the table --%>
        <table>
            <tr>
                <th>Booking ID</th>
                <th>User Name</th>
                <th>Package Title</th>
                <th>Booking Date</th>
                <th>Status</th>
                <th>Payment Status</th>
            </tr>
            <%
                try {
                    String sql = "SELECT b.booking_id, u.name as user_name, p.title, b.booking_date, b.status, b.payment_status " +
                                 "FROM bookings b " +
                                 "JOIN users u ON b.user_id = u.user_id " +
                                 "JOIN packages p ON b.package_id = p.package_id " +
                                 "ORDER BY b.booking_date DESC";
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("booking_id") %></td>
                <td><%= rs.getString("user_name") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getTimestamp("booking_date") %></td>
                <td><%= rs.getString("status") %></td>
                <td><%= rs.getString("payment_status") %></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='6' style='color:red;'>Error fetching data: " + e.getMessage() + "</td></tr>");
                }
            %>
        </table>
    </div>

    <%@ include file="footer.jsp" %>
    
</body>
</html>