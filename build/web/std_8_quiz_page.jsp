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

        <link rel="icon" href="Images/online-exam.svg">
        <title>STD 8 Quiz</title>

        <link rel="stylesheet" href="css/std_8_quiz.css"/>

    </head>
    <body>

        <%@include file="student_header_for_std_8.jsp"%>
        <h1 align="center" class="fonts">Mini Test Std 8</h1>

        <%
            String correct_answer;
            int count = 0;
            int no = 0;
            int sc = 0;
            db_connection db = new db_connection();

            Connection con = db.getCon();

            Statement stmt = con.createStatement();

            ResultSet rs = stmt.executeQuery("select * from std_8_quiz");

            while (rs.next()) {
                no++;

        %>

        <form action="std_8_quiz_page.jsp" method="post">

            <table border="1" class="std_8_quiz_table">
                <tr>
                    <th style="width: 100px">Questions No.:</th>
                    <th style="width: 250px">Questions:</th>
                    <th style="width: 250px">Answers:</th>

                </tr>
                <tr>
                    <td><%=rs.getString("id")%></td>
                    <td><%=rs.getString("question")%></td>
                    <td>
                        <input type="radio"  id="answer_a"  name="<%=no%>" value="<%=rs.getString("answer_a")%>"><%=rs.getString("answer_a")%><br><br>
                        <input type="radio"  id="answer_b"  name="<%=no%>" value="<%=rs.getString("answer_b")%>"><%=rs.getString("answer_b")%><br><br>
                        <input type="radio"  id="answer_c"  name="<%=no%>" value="<%=rs.getString("answer_c")%>"><%=rs.getString("answer_c")%><br><br>
                        <input type="radio"  id="answer_d"  name="<%=no%>" value="<%=rs.getString("answer_d")%>"><%=rs.getString("answer_d")%><br><br>

                    </td>
                </tr>

            </table>





            <%
                    count++;

                    String answer = request.getParameter("" + (no));
                    Statement st = con.createStatement();
                    ResultSet rst = st.executeQuery("select correct_answer from std_8_quiz");
                    while (rst.next()) {

                        correct_answer = rst.getString("correct_answer");
                        if (correct_answer.equals(answer)) {

                            sc++;

                        }

                    }
                }

                response.setHeader("Cache-Control", "no-cache");
                response.setHeader("Cache-Control", "no-store");
                response.setDateHeader("Expire", 0);
                response.setHeader("pragma", "no-cache");

            %>


            <input type="submit" value="Submit" class="btns fonts">
        </form>
        <br>
        <span class="fonts">Your Score = <%=(sc)%></span> 
        <br>
        <span id="span" class="fonts">Total Question:<%=count%></span>

        <%@include file="footer.jsp"%>
    </body>
</html>
