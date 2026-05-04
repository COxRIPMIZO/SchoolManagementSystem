<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="db_connection.db_connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">


        <link rel="icon" href="Images/web-content.svg">
        <title>STD 12-Content</title>
        <script src = "https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
    </head>
    <body>
        <%@include file="staff_header_for_std_12.jsp"%>

        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            if (hs != null) {
                if (email == null) {

                    response.sendRedirect("index.jsp?msg=exception");
                }
            }

        %>

<h2 align="center" class="fonts">Upload MCQ</h2>
        <form action="std_12_content_servlet" method="post">

            <label for="name" class="fonts">Enter Questions:</label>
            <br><!-- comment -->
            <textarea name="question" placeholder="Enter Question" style="width: 300px; height: 100px" required=""></textarea>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_a" class="fonts">Answer A:</label><!-- comment -->
            <br><!-- comment -->
            <textarea name="answer_a" id="answer_a" placeholder="Enter Answer A" style="width: 300px; height: 100px" required=""></textarea>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_b" class="fonts">Answer B:</label><!-- comment -->
            <br><!-- comment -->
            <textarea name="answer_b" id="answer_b" placeholder="Enter Answer B" style="width: 300px; height: 100px" required=""></textarea>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_c" class="fonts">Answer C:</label><!-- comment -->
            <br><!-- comment -->
            <textarea name="answer_c" id="answer_c" placeholder="Enter Answer C" style="width: 300px; height: 100px" required=""></textarea>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_d" class="fonts">Answer D:</label><!-- comment -->
            <br><!-- comment -->
            <textarea name="answer_d" id="answer_d"  placeholder="Enter Answer D" style="width: 300px; height: 100px" required=""></textarea>

            <br><!-- comment -->
            <br><!-- comment -->
            <label for="correct_answer" class="fonts">Select Correct Answer:</label><!-- comment -->
            <br><!-- comment -->
            <input type="radio" id="correct_answer_a" name="correct_answer" value="" required="" onclick="change();">Answer A
            <input type="radio" id="correct_answer_b" name="correct_answer" value="" required="" onclick="change();">Answer B
            <input type="radio" id="correct_answer_c" name="correct_answer" value="" required="" onclick="change();">Answer C
            <input type="radio" id="correct_answer_d" name="correct_answer" value="" required="" onclick="change();">Answer D
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit"  value="Save" class="btns" id="quiz_submit_btn"> 

        </form>

        <br>
        <h2 align="center" class="fonts">Upload PDF</h2>
        <form action="pdf_std_12" method="post" enctype="multipart/form-data">

            <label for="answer_d" class="fonts">Upload Files:</label>
            <br> 
            <input type="file" name="file" id="file">
            <br><!-- comment -->
            <br>
            <input type="submit" value="Save" class="btns">

        </form>
        
         <br>
        <h2 align="center" class="fonts">Upload Videos</h2>
        <form action="std_12_video_content_servlet" method="post">
            <label for="Video_Name" class="fonts">Name Of Video:</label>
            <br>
            <input type="text" name="video_name" id="video_name" required="" placeholder="Enter The Video Name">
            <br><!-- comment -->
            <br>
            <label for="Video_url" class="fonts">URL Of Video:</label>
            <br>
            <input type="text" name="video_url" id="video_url" required="" placeholder="Enter The Video URL">
            <br>
            <br>
            <input type="submit" value="Save" class="btns">

        </form>

        <script>

            function change() {

                if (document.getElementById("correct_answer_a").checked === true) {

                    document.getElementById("correct_answer_a").value = document.getElementById("answer_a").value;
                    alert("value of A is " + document.getElementById("answer_a").value);

                } else if (document.getElementById("correct_answer_b").checked === true) {

                    document.getElementById("correct_answer_b").value = document.getElementById("answer_b").value;
                    alert("value of B is " + document.getElementById("answer_b").value);
                } else if (document.getElementById("correct_answer_c").checked === true) {

                    document.getElementById("correct_answer_c").value = document.getElementById("answer_c").value;
                    alert("value of C is " + document.getElementById("answer_c").value);

                } else if (document.getElementById("correct_answer_d").checked === true) {

                    document.getElementById("correct_answer_d").value = document.getElementById("answer_d").value;
                    alert("value of D is " + document.getElementById("answer_d").value);

                } else {

                    console.log("Error!...");

                }

            }

        </script>

        <%            String msg = request.getParameter("msg");

            if ("okk".equals(msg)) {

        %>
        <h4 align="center" id="h4">Question Is Inserted.</h4> 

        <script>

            $(function(){

            setTimeout(function(){

            $("#h4").fadeOut(1500);
            }, 5000);
            };
        </script>

        <%}%>

        <%

            response.setHeader("Cache-Control", "no-cache");
            response.setHeader("Cache-Control", "no-store");
            response.setDateHeader("Expires", 0);
            response.setHeader("pragma", "no-cache");

            String msg_pdf = request.getParameter("msg");
            HttpSession hs_pdf = request.getSession(false);
            String pdf_name = (String) hs_pdf.getAttribute("name");
            if ("inserted".equals(msg_pdf)) {

        %>
        <br>
        <span id="msg_pdf">pdf <%=pdf_name%> is inserted.</span>

        <%
            }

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
            String q = "SELECT * FROM staff WHERE email=?";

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
                    Staff_Profile.setAttribute("profile_std",std);

                }

            } catch (Exception ex) {
                out.print(ex);
            } finally {
                con.close();
                ps.close();
                rs.close();
            }

        %>
        <script>

                    $(function () {

                    setTimeout(function () {
                    $("#msg_pdf").fadeOut(1500);
                    }, 5000);
                    });

        </script>
        <%@include file="footer.jsp"%>

    </body>
</html>
