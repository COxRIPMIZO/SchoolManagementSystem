<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="db_connection.db_connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/library.svg"/>
        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>Mini Library STD 8</title>
    </head>
    <body>

        <%@include file="student_header_for_std_8.jsp"%>
        <h1 align="center" class="fonts">Mini Library - STD 8</h1>
        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && pass == null) {

                    response.sendRedirect("index.jsp?msg=okk");

                }
            }

            String q = "select * from book";

            db_connection db = new db_connection();
            Connection con = db.getCon();
            try {
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(q);

                while (rs.next()) {

        %>
        <form action="std_8_pdf_view" method="post" enctype="multipart/form-data">
            <table border="1" class="staff_table">
                <tr>
                    <th style="width: 100px;">Number</th>
                    <th style="width: 400px;">name</th>
                    <th style="width: 100px;">View Pdf</th>
                </tr>  
                <tr>
                    <td><input type="hidden" name="pdf_id" value="<%=rs.getString("id")%>"><%=rs.getString("id")%></td>
                    <td><input type="hidden" name="pdf_name" value="<%=rs.getString("name")%>"><%=rs.getString("name")%></td>
                    <td><input type="submit"  value="Download"></td>
                </tr>
            </table>
        </form>

        <%

                }

            } catch (Exception ex) {

                out.print(ex);

            }

        %>

        <%@include file="footer.jsp"%>
    </body>
</html>
