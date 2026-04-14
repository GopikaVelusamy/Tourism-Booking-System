<%@ page import="java.sql.*" %>
<%
    Connection conn = null;
    try {
        String dbURL = "jdbc:postgresql://localhost:5432/tourism_db";
        String dbUser = "postgres";
        String dbPass = "gopika@2004"; 

        Class.forName("org.postgresql.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
        
    } catch(Exception e) {
        // This now prints the full error to your server log (NetBeans output)
        // instead of printing it on the web page.
        e.printStackTrace();
    }
%>