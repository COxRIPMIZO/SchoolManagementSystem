<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="db_connection.db_connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin</title>
 <!--=================-->
        <link rel="icon" href="Images/admin.svg">
 
    </head>
    <body>
        <%

            //-------------------------------------------
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String password = (String) hs.getAttribute("password");
            if (hs != null) {

                if ("schooladmin@school.com".equals(email) && "schooladmin@12345".equals(password)) {

        %>
        <%@include file="admin_home.jsp" %>
        <%    
            } else {
                    response.sendRedirect("index.jsp");
                }

            } else {
                response.sendRedirect("index.jsp");
            }


            //removing caches from browser
            response.setHeader("Cache-Control", "no-cache");
            response.setHeader("Cache-Control", "no-store");
            response.setDateHeader("Expires", 0);
            response.setHeader("pragma", "no-cache");
        %>

        <%@include file="footer.jsp"%>

    </body>
</html>
