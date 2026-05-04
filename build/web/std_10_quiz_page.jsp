<%@page import="db_connection.db_connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

        <meta name="viewport" content="width=device-width, initial-scale=1.0"> 

        <link rel="icon" href="Images/online-exam.svg">
        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>STD 10 Quiz </title>
    </head>
    <body>
        <%@include file="student_header_for_std_10.jsp"%>
        <h1 align="center" class="fonts">Mini Test Std 10</h1>
        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && pass == null) {

                    response.sendRedirect("index.jsp?msg=Exception");

                }

            }

            int no = 0; //for answer name
            int score = 0;//score of individual
            int q_no = 0;
            String q = "select * from std_10_quiz";
            db_connection db = new db_connection();
            Connection con = db.getCon();

            try {

                PreparedStatement ps = con.prepareStatement(q);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {

                    no++;
        %>
        <form action="std_10_quiz_page.jsp" method="post">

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

                        q_no++;
                        String q_ans = "select correct_answer from std_10_quiz";
                        String answer = request.getParameter("" + (no));
                        PreparedStatement ps_ans = con.prepareStatement(q_ans);
                        ResultSet rst = ps_ans.executeQuery();

                        while (rst.next()) {

                            String correct_answer = rst.getString("correct_answer");
                            if (correct_answer.equals(answer)) {

                                score++;

                            }

                        }

                    }

                } catch (Exception ex) {

                    out.print(ex);
                }

                response.setHeader("Cache-Control", "no-cache");
                response.setHeader("Cache-Control", "no-store");
                response.setDateHeader("Expire", 0);
                response.setHeader("pragma", "no-cache");
            %>
            <br>
            <input type="submit" value="Submit" class="fonts btns">
        </form>
            <br><!-- comment -->

        <span class="fonts">Your Score:-<%=score%></span>
        <br>
        <span class="fonts">Total Question:-<%=q_no%></span>

        <%@include  file="footer.jsp" %>
    </body>
</html>
