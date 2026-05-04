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

        <title>Std 8-Student and Mcq List </title>
        <link rel="stylesheet" href="css/std_8_quiz.css"/>
        <link rel="icon" href="Images/list-round-bullet.svg">
        <script src = "https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
    </head>
    <body>
        <%@include file="staff_header_for_std_8.jsp"%>
        <%
            HttpSession hs = request.getSession();
            String email = (String) hs.getAttribute("email");

            if (hs != null) {
                if (email == null) {

                    response.sendRedirect("index.jsp");
                }

            }

            String msg = request.getParameter("msg");
            HttpSession hss = request.getSession(false);

            String id = (String) hs.getAttribute("id");
            String edited_email = (String) hss.getAttribute("email");

            if ("updated".equals(msg)) {

        %>

        <script>

            $(function () {

                setTimeout(function () {

                    $(".msg").fadeOut(1500);

                }, 5000);

            });

        </script>

        <span class="msg"> <%=edited_email%> is Updated.</span>

        <%
        } else if ("deleted".equals(msg)) {

        %>    

        <span class="msg"> <%=edited_email%> is Deleted.</span> 
        <script>

            $(function () {

                setTimeout(function () {

                    $(".msg").fadeOut(1500);

                }, 5000);

            });

        </script>

        <%
        } else if ("mcq_updated".equals(msg)) {

        %>    

        <span class="msg"> Mcq <%=id%> is Updated.</span> 
        <script>

            $(function () {

                setTimeout(function () {

                    $(".msg").fadeOut(1500);

                }, 5000);

            });

        </script>
        <%
        } else if ("mcq_deleted".equals(msg)) {

        %>    

        <span class="msg"> Mcq <%=id%> is Deleted.</span> 
        <script>

            $(function () {

                setTimeout(function () {

                    $(".msg").fadeOut(1500);

                }, 5000);

            });

        </script>
        <%
            }

            int count = 0;
            db_connection db = new db_connection();
            Connection con = db.getCon();
            Statement stmt = con.createStatement();
        %>
        <h2 class="fonts">Student List</h2>
        <%
            ResultSet std_8 = stmt.executeQuery("select * from std_8");
            while (std_8.next()) {
                count++;

        %>
        <form action="staff_update_std_8_student.jsp" method="post">
            <table border="1" class="staff_table">
                <tr>
                    <th style="width: 80px;">Sr. No.</th>
                    <th style="width: 150px;">Name</th>
                    <th style="width: 200px;">Email</th>
                    <th style="width: 150px;">Mobile</th>
                    <th style="width: 100px;">Gender</th>
                    <th style="width: 100px;">Standard</th>
                    <th style="width: 300px;">Address</th>
                    <th style="width: 80px;">Edit INFO</th>

                </tr>
                <tr>
                    <td><input type="hidden" name="id" value="<%=std_8.getString("id")%>"><%=std_8.getString("id")%></td>
                    <td><%=std_8.getString("name")%></td>
                    <td><%=std_8.getString("email")%></td>
                    <td><%=std_8.getString("mobile")%></td>
                    <td><%=std_8.getString("gender")%></td>
                    <td><%=std_8.getString("standard")%></td>
                    <td><%=std_8.getString("adderess")%></td>
                    <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                </tr>

            </table>       
        </form>
        <%
            }
        %>
        <h2 class="fonts">MCQ questions</h2>
        <%
            ResultSet q = stmt.executeQuery("select * from std_8_quiz");
            while (q.next()) {
        %>

        <form action="staff_update_std_8_quiz.jsp" method="post">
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
            ResultSet pdf_name = stmt.executeQuery("select * from book");
            while (pdf_name.next()) {

        %>
        <form action="staff_update_std_8_pdf.jsp" method="post">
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
        
        <div id="video_data_std_8">

            <hr></hr>

            <h2 class="fonts">Video Data Standard 8</h2>
            <%                        
                
                ResultSet std_8_video_q = stmt.executeQuery("select * from std_8_video_content");
                while (std_8_video_q.next()) {
            %>

            <form action="Staff_update_std_8_video.jsp" method="post">
                <table border="1" class="staff_table">
                    <tr>
                        <th>Number</th>
                        <th>Video Title</th>
                        <th>Video URL</th>
                        <th>Time</th>
                        <th style="width: 30px;">Edit Questions</th>
                    </tr>  
                    <tr>
                        <td><input type="hidden" name="id" value="<%=std_8_video_q.getString("id")%>"><%=std_8_video_q.getString("id")%></td>
                        <td><%=std_8_video_q.getString("video_title")%></td>
                        <td><%=std_8_video_q.getString("video_url")%></td>
                        <td><%=std_8_video_q.getString("time")%></td>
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
