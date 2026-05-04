<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="db_connection.db_connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/std-11.svg"/>

        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>STD 11 Home</title>
    </head>
    <body>

        <%@include file="student_header_for_std_11.jsp"%>
        <h1 align="center" class="fonts">Std 11</h1>
        <%
            HttpSession hs = request.getSession();
            String email = (String) hs.getAttribute("email");

            if (hs != null) {

                if (email == null) {

                    response.sendRedirect("index.jsp");

                }
            }
            response.setHeader("Cache-Control", "no-cache");
            response.setHeader("Cache-Control", "no-store");
            response.setDateHeader("Expires", 0);
            response.setHeader("Pragma", "no-cache");
        %>
        <br>
        <h3 class="fonts">Dear Student You Can Give MCQ Exam From Below Link.</h3>
        <a href="std_11_quiz_page.jsp">Give MCQ Exam</a>
        <br>
        <br>
        <h3 class="fonts">Dear Student You Can Download PDF of Subject From Below Link.</h3>
        <a href="std_11_pdf_page.jsp">View Pdf</a>

        <%
        
             //code for feching data of loged in user from database
            //-------------------
            //Database querys
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            String id = null;
            String name = null;
            String profile_email = null;
            String std = null;

            //Query
            String q = "SELECT * FROM std_11 WHERE email=?";

            db_connection db = new db_connection();
            con = db.getCon();

            try {

                ps = con.prepareStatement(q);

                ps.setString(1, email);

                rs = ps.executeQuery();

                while (rs.next()) {

                    id = rs.getString("id");
                    name = rs.getString("name");
                    profile_email = rs.getString("email");
                    std = rs.getString("standard");

                    HttpSession Staff_Profile = request.getSession(true);
                    Staff_Profile.setAttribute("profile_name", name);
                    Staff_Profile.setAttribute("profile_id", id);
                    Staff_Profile.setAttribute("profile_email", profile_email);
                    Staff_Profile.setAttribute("profile_std", std);

                }

            } catch (Exception ex) {
                out.print(ex);
            } 
        %>
        
        <%//database connectio variables
            PreparedStatement video_ps = null;
            ResultSet video_rs = null;

            //database qurey
            String video_q = "SELECT * FROM std_11_video_content";

            try {

                //executing statement
                video_ps = con.prepareStatement(video_q);

                //getting resultset
                video_rs = video_ps.executeQuery();

                //feching data 
                while (video_rs.next()) {

        %>
        <h3 class="fonts" align="center">Watch Video </h3>
        <div align="center">
        <figure>
            <iframe width="700" height="400" src="<%=video_rs.getString("video_url")%>"></iframe>
            <figcaption style="padding-left: 30px" class="fonts"><%=video_rs.getString("video_title")%></figcaption>
        </figure>
            </div>
        <%

                }

            } catch (Exception ex) {

                out.print(ex);
            } finally {
                con.close();
                rs.close();
                ps.close();
                video_ps.close();
                video_rs.close();
            }

        %>

        <%@include file="footer.jsp"%>

    </body>
</html>
