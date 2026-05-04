<%@page import="db_connection.db_connection" %>
<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, inline-scale=1.0">

        <link rel="icon" href="Images/library.svg"/>
        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>Mini Library STD 10</title>
    </head>
    <body>
        <%@include file="student_header_for_std_10.jsp"%>
        <h1 align="center" class="fonts">Mini Library - STD 10</h1>

        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && pass == null) {

                    response.sendRedirect("index.jsp?msg=Exception");

                }

            }

            String q = "select * from std_10_pdf ";
            db_connection db = new db_connection();

            Connection con = db.getCon();

            try {

                PreparedStatement ps = con.prepareStatement(q);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {

        %>

        <form action="std_10_pdf_view" method="post" enctype="multipart/form-data">
            <table border="1" class="staff_table">
                <tr>
                    <th style="width: 100px; font-weight: bold">Number</th>
                    <th style="width: 400px;font-weight:bold">Name</th>
                    <th style="width: 100px; font-weight:bold ">View Pdf</th>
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

            } finally {

                con.close();

            }

        %>
        <%@include file="footer.jsp"%>
    </body>
</html>
