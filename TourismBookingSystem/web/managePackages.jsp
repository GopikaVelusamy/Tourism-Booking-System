<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*" %>

<%
    // Security Check
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Packages</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2>Manage Existing Tour Packages</h2>
        
        <%-- This block now displays detailed feedback for update and delete actions --%>
        <%
            String status = request.getParameter("status");
            if (status != null) {
                if (status.equals("deletesuccess")) {
                    out.println("<p style='color:green;'><strong>Package deleted successfully!</strong></p>");
                } else if (status.equals("deletefail")) {
                    String msg = request.getParameter("msg") != null ? request.getParameter("msg") : "Deletion failed.";
                    out.println("<p style='color:red;'><strong>Error: " + msg + "</strong></p>");
                } else if (status.equals("updatesuccess")) {
                    out.println("<p style='color:green;'><strong>Package updated successfully!</strong></p>");
                }
            }
        %>

        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Price (₹)</th>
                <th>Duration</th>
                <th>Action</th>
            </tr>
            <%
                try {
                    String sql = "SELECT package_id, title, price, duration FROM packages ORDER BY package_id";
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("package_id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getDouble("price") %></td>
                <td><%= rs.getString("duration") %></td>
                <td>
                    <a href="editPackage.jsp?id=<%= rs.getInt("package_id") %>">Edit</a>
                    &nbsp;|&nbsp;
                    <a href="deletePackage.jsp?id=<%= rs.getInt("package_id") %>" 
                       onclick="return confirm('Are you sure you want to delete this package?');">Delete</a>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='5' style='color:red;'>Error fetching data: " + e.getMessage() + "</td></tr>");
                }
            %>
        </table>
    </div>

    <%@ include file="footer.jsp" %>
    
</body>
</html>