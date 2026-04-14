<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check: User must be logged in to view this page.
    Integer userId = (Integer) session.getAttribute("user_id");
    if (userId == null) {
        response.sendRedirect("login.jsp?error=loginrequired");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Booking History</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>My Bookings</h2>

        <%-- Optional message for successful booking --%>
        <%
            if ("success".equals(request.getParameter("status"))) {
                out.println("<p style='color:green;'>Your package has been booked successfully!</p>");
            }
        %>

        <table>
            <tr>
                <th>Booking ID</th>
                <th>Package</th>
                <th>Price</th>
                <th>Date</th>
                <th>Status</th>
                <th>Payment</th>
            </tr>
            <%
                try {
                    String sql = "SELECT b.booking_id, b.booking_date, b.status, b.payment_status, p.title, p.price " +
                                 "FROM bookings b JOIN packages p ON b.package_id = p.package_id " +
                                 "WHERE b.user_id = ? ORDER BY b.booking_date DESC";
                    PreparedStatement ps = conn.prepareStatement(sql);
                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();
                    
                    boolean hasRows = rs.isBeforeFirst(); // Check if there are any rows at all

                    if (!hasRows) {
                        out.println("<tr><td colspan='6' style='text-align:center;'>You have no bookings yet.</td></tr>");
                    } else {
                        while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("booking_id") %></td>
                <td><%= rs.getString("title") %></td>
                <td>₹<%= rs.getDouble("price") %></td>
                <td><%= rs.getTimestamp("booking_date") %></td>
                <td><%= rs.getString("status") %></td>
                <td><%= rs.getString("payment_status") %></td>
            </tr>
            <%
                        }
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='6' style='color:red;'>Error fetching bookings: " + e.getMessage() + "</td></tr>");
                }
            %>
        </table>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>