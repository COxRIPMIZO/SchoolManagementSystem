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

        <title>Std 9 - Student and Mcq List</title>
        <link rel="icon" href="Images/list-round-bullet.svg">
        <link rel="stylesheet" href="css/std_8_quiz.css"/>
    </head>
    <body>

        <%@include file="staff_header_for_std_9.jsp"%>
        <%
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");

            if (hs != null) {
                if (email == null) {

                    response.sendRedirect("index.jsp");
                }

            }

            int count = 0;
            db_connection db = new db_connection();
            Connection con = db.getCon();
            Statement stmt = con.createStatement();
        %>
        <h2 class="fonts">Student List</h2>
        <%
            ResultSet std_9 = stmt.executeQuery("select * from std_9");
            while (std_9.next()) {
                count++;

        %>
        <table border="1" class="staff_table">
            <tr>
                <th style="width: 80px;">Sr. No.</th>
                <th style="width: 150px;">Name</th>
                <th style="width: 200px;">Email</th>
                <th style="width: 150px;">Mobile</th>
                <th style="width: 100px;">Gender</th>
                <th style="width: 100px;">Standard</th>
                <th style="width: 300px;">Address</th>
            </tr>
            <tr>
                <td><%=std_9.getString("id")%></td>
                <td><%=std_9.getString("name")%></td>
                <td><%=std_9.getString("email")%></td>
                <td><%=std_9.getString("mobile")%></td>
                <td><%=std_9.getString("gender")%></td>
                <td><%=std_9.getString("standard")%></td>
                <td><%=std_9.getString("adderess")%></td>
            </tr>

        </table>       
        <%
            }
        %>
        <h2 class="fonts">MCQ questions</h2>
        <%
            ResultSet q = stmt.executeQuery("select * from std_9_quiz");
            while (q.next()) {
        %>

        <form action="staff_update_std_9_quiz.jsp" method="post">
            <table border="1" class="staff_table">
                <tr>
                    <th style="width: 100px">Number</th>
                    <th style="width: 300px">Questions</th>
                    <th style="width: 100px">Answer A</th>
                    <th style="width: 100px">Answer B</th>
                    <th style="width: 100px ">Answer C</th>
                    <th style="width: 100px">Answer D</th>
                    <th style="width: 100px">Correct Answer</th>
                    <th style="width: 200px">Time</th>
                    <th style="width: 80px;">Edit MCQ</th>
                </tr>  
                <tr>
                    <td><input type="hidden" name="id" value="<%=q.getString("id")%>"><%=q.getString("id")%></td>
                    <td><%=q.getString("question")%></td>
                    <td><%=q.getString("answer_a")%></td>
                    <td><%=q.getString("answer_b")%></td>
                    <td><%=q.getString("answer_c")%></td>
                    <td><%=q.getString("answer_d")%></td>
                    <td><%=q.getString("correct_answer")%></td>
                    <td><%=q.getString("time")%></td>
                    <td><input type="image" src="Images/Edit.svg" alt="Edit MCQ" width="30px" height="30px"></td>
                </tr>
            </table>
        </form>
        <%
            }
        %>

        <h2 class="fonts">PDF Books</h2>
        <%
            ResultSet pdf_name = stmt.executeQuery("SELECT * FROM std_9_pdf");
            while (pdf_name.next()) {

        %>

        <form action="staff_update_std_9_pdf.jsp" method="post">
            <table border="1" class="staff_table">
                <tr>
                    <th style="width: 100px">Number</th>
                    <th style="width: 300px">name</th>
                    <th style="width: 200px">Time</th>
                    <th style="width: 80px;">Edit PDF</th>
                </tr>  
                <tr>
                    <td><input type="hidden" name="id" value="<%=pdf_name.getString("id")%>"><%=pdf_name.getString("id")%></td>
                    <td><%=pdf_name.getString("name")%></td>
                    <td><%=pdf_name.getString("time")%></td>
                    <td><input type="image" src="Images/Edit.svg" alt="Edit MCQ" width="30px" height="30px"></td>
                </tr>
            </table>
        </form>
        <%

            }
        %>

        <div id="video_data_std_9">

            <hr></hr>

            <h2 class="fonts">Video Data Standard 9</h2>
            <%
                ResultSet std_9_video_q = stmt.executeQuery("select * from std_9_video_content");
                while (std_9_video_q.next()) {
            %>

            <form action="staff_update_std_9_video.jsp" method="post">
                <table border="1" class="staff_table">
                    <tr>
                        <th>Number</th>
                        <th>Video Title</th>
                        <th>Video URL</th>
                        <th>Time</th>
                        <th style="width: 30px;">Edit Questions</th>
                    </tr>  
                    <tr>
                        <td><input type="hidden" name="id" value="<%=std_9_video_q.getString("id")%>"><%=std_9_video_q.getString("id")%></td>
                        <td><%=std_9_video_q.getString("video_title")%></td>
                        <td><%=std_9_video_q.getString("video_url")%></td>
                        <td><%=std_9_video_q.getString("time")%></td>
                        <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                    </tr>
                </table>
            </form>
            <%

                }
                con.close();
                response.setHeader("Cache-Control", "no-cache");
                response.setHeader("Cache-Control", "no-store");
                response.setDateHeader("Expire", 0);
                response.setHeader("pragma", "no-cache");

            %>

        </div>

        <%@include file="footer.jsp"%>
    </body>
</html>
