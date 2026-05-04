<%@page import="db_connection.db_connection"%>
<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/online-exam.svg">
        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>STD 11 Quiz</title>
    </head>
    <body>
        <%@include file="student_header_for_std_11.jsp"%>
        <h1 align="center" class="fonts">Mini Test Std 11</h1>

        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && pass == null) {

                    response.sendRedirect("index.jsp?msg=Exception");
                }
            }

            int no = 0; //for giving the number to the qustions
            int count = 0; // for total numbber of questions
            int score = 0; //for getting score
            String q = "SELECT * FROM std_11_quiz"; // sql qurie for getting quiz data

            //initialize connection
            db_connection db = new db_connection();
            Connection con = db.getCon();

            try {
                PreparedStatement ps = con.prepareStatement(q);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {

                    no++;
        %>

        <form action="std_11_quiz_page.jsp" method="post">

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

                        String q_ans = "SELECT correct_answer FROM std_11_quiz";
                        String answer = request.getParameter("" + (no));
                        PreparedStatement pst = con.prepareStatement(q_ans);
                        ResultSet rst = pst.executeQuery();
                        while (rst.next()) {

                            String correct_answer = rst.getString("correct_answer");
                            if (correct_answer.equals(answer)) {

                                score++;

                            }

                        }

                    }

                } catch (Exception ex) {
                    out.print(ex);
                } finally {

                    con.close();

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
        <span class="fonts">Your score:- <%=score%></span>
        <br>
        <span class="fonts">Total Question:-<%=count%></span>

        <%@include file="footer.jsp"%>

    </body>
</html>
