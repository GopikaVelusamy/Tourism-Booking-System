<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Invalidate the session first, if it exists.
    if (session != null) {
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Logged Out</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%-- 
      This is a simple, static header for the logout page.
      It does NOT use the include file to avoid the error.
    --%>
    <header class="site-header">
        <div class="container">
            <h1 class="site-title"><a href="index.jsp">Tourism Booking</a></h1>
            <nav class="main-nav">
                <ul>
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="packages.jsp">Packages</a></li>
                    <li><a href="login.jsp">Login</a></li>
                    <li><a href="register.jsp">Register</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="hero">
            <h1>You have been successfully logged out.</h1>
            <p>Thank you for visiting. We hope to see you again soon!</p>
            <br>
            <a href="index.jsp" class="button">Return to Homepage</a>
        </div>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>