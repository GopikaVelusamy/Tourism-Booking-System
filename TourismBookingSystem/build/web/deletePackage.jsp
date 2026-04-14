<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="dbconnect.jsp" %>
<%@ page import="java.sql.*, java.net.URLEncoder" %>

<%
    // Security Check
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String redirectURL = "managePackages.jsp";
    String packageId = request.getParameter("id");

    if (packageId != null && !packageId.isEmpty()) {
        try {
            String sql = "DELETE FROM packages WHERE package_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(packageId));
            
            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                redirectURL = "managePackages.jsp?status=deletesuccess";
            } else {
                redirectURL = "managePackages.jsp?status=deletefail&msg=" + URLEncoder.encode("Package not found or already deleted.", "UTF-8");
            }
        } catch (Exception e) {
            // This error often happens if a user has already booked this package (foreign key constraint)
            String errorMessage = "Could not delete package. It may be part of an existing booking.";
            redirectURL = "managePackages.jsp?status=deletefail&msg=" + URLEncoder.encode(errorMessage, "UTF-8");
        }
    }
    
    response.sendRedirect(redirectURL);
%>