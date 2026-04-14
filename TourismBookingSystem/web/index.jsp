<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tourism Booking System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <div class="hero">
            <h1>Welcome to Your Next Adventure!</h1>
            <p>Discover and book amazing tour packages across India with ease.</p>
            
            <%-- This is the new Call-to-Action button --%>
            <a href="packages.jsp" class="cta-button">Explore Packages Now</a>
        </div>
    </div>

    <div class="container">
        <h2>Why Book With Us?</h2>
        <p style="text-align:center;">We offer hand-picked destinations and a seamless booking experience to make your dream vacation a reality. Our experts handle all the details so you can focus on making memories.</p>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>