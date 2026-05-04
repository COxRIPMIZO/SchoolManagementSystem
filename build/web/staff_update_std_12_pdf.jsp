<%@page import="java.sql.*"%>
<%@page import="db_connection.db_connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/sync.svg">
        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>Std 12 Pdf Update</title>
    </head>
    <body>
        <%@include file="staff_header_for_std_12.jsp"%>
        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");

            if (hs != null) {
                if (email == null) {
                    response.sendRedirect("index.jsp");
                }
            }

            //database variables
            Connection con = null;
            ResultSet rs = null;
            PreparedStatement ps = null;
            
            //database quries
            String q ="SELECT * FROM std_12_pdf WHERE id=?";

            //getting user input from jsp
            String id = request.getParameter("id");
           //database connection
            db_connection db = new db_connection();
            con = db.getCon();

            try {

                ps = con.prepareStatement(q);

                ps.setString(1, id);
                //feching data useing resultset
                rs = ps.executeQuery();
                while(rs.next()) {

        %>

        <form action="staff_update_std_12_pdf" method="post" class="index_from" style="color:#000000">
            <input type="hidden" name="id" value="<%=rs.getString("id")%>">
            <label class="fonts">Name Of Pdf:</label>
            <br>
            <input type="text" name="pdf_name" value="<%=rs.getString("name")%>">
            <br>
            <br>
            <label class="fonts">Time Of Pdf:</label>
            <br>
            <input type="text" name="pdf_time" value="<%=rs.getString("time")%>">
            <br>
            <br>
            <input class="btns" type="submit" name="btns" value="Update">
            <input class="btns" type="submit" name="btns" value="Delete">
        </form>

        <%   
                }

            } catch (Exception ex) {
                out.print(ex);
            } finally {
                con.close();
                ps.close();
                rs.close();
            }
        %>
        <%@include file="footer.jsp"%>
    </body>
</html>
