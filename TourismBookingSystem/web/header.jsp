<header class="site-header">
    <div class="container">
        <h1 class="site-title"><a href="index.jsp">Tourism Booking</a></h1>
        <nav class="main-nav">
            <ul>
                <li><a href="index.jsp">Home</a></li>
                <li><a href="packages.jsp">Packages</a></li>
                <%-- Check if a user is logged in --%>
                <% if (session.getAttribute("user_id") != null) { %>
                    <li><a href="bookingHistory.jsp">My Bookings</a></li>
                    <li><a href="logout.jsp">Logout</a></li>
                <% } else { %>
                    <%-- Check if an admin is logged in --%>
                    <% if (session.getAttribute("admin_id") != null) { %>
                        <li><a href="adminDashboard.jsp">Dashboard</a></li>
                        <li><a href="adminLogout.jsp">Admin Logout</a></li>
                        <li><a href="managePackages.jsp">Manage Packages</a></li>
                        <li><a href="viewBookings.jsp">View Bookings</a></li>
                    <% } else { %>
                        <li><a href="login.jsp">Login</a></li>
                        <li><a href="register.jsp">Register</a></li>
                    <% } %>
                <% } %>
            </ul>
        </nav>
    </div>
</header>
