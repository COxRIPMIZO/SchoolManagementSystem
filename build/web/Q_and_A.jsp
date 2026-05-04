<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="db_connection.db_connection"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/feedback.svg">
        <title>Q and A</title>
    </head>
    <body>

        <%

            //getting user session
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            //authenticate th sessoin
            if (hs != null) {
                if (email == null && pass == null) {
        %>
        <%@include file="index_header.jsp"%>
        <h2 align="center" style="-webkit-text-stroke: thin; font-family: none">Ask Your Questions Here.</h2>
        <span class="fonts" style="-webkit-text-stroke: thin; font-family: none">Please Login First.</span>

        <%
        } else {

        %>
        <%@include file="header.jsp"%>
        <h2 align="center" style="-webkit-text-stroke: thin; font-family: none">Ask Your Questions Here.</h2>
        <div class="body">

            <form style="width: 55%" action="Q_and_A" method="post" class="index_from">
                <span class="fonts"><%=email%></span>
                <br>
                <br>
                <label for="feedback_textarea" class="fonts">Ask Your Question:</label>
                <br>
                <textarea id="feedback_textarea" name="user_question" style="width: 400px; height: 100px"></textarea>
                <br>
                <br>
                <input type="submit"  class="btns" value="Ask">
                <input type="reset" class="btns" value="Reset">
            </form>
            <%

                String msg = request.getParameter("msg");
                String answer_msg = request.getParameter("answer_msg");

                if ("question_added".equals(msg)) {

            %>

            <span class="fonts hide_span_2"><%=email%> Your Question Added Successfully.😊</span>

            <%

            } else if ("answer_added".equals(answer_msg)) {

            %>

            <span class="fonts hide_span_2"><%=email%> Your Answer is Added Successfully.😊</span>

            <%

            } else {

            %>
            <span class="fonts hide_span_2"><%=email%> Add Your Question And Answer.👍</span>

        </div>

        <%
            }

            //Database querys
            String q_data = "SELECT * FROM q_and_a";

            //databse variables
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            //establish databse connection 
            db_connection db = new db_connection();
            con = db.getCon();

            //feching data
            try {
                ps = con.prepareStatement(q_data);

                //executing statament with ResultSet for fetching data
                rs = ps.executeQuery();

                //displaying data
                while (rs.next()) {
        %>

        <hr style="width:1000px; margin-left: auto; margin-right:auto;"></hr>

        <form style="width: 55%;height: 500px;color: black" action="Q_and_A_with_answer" method="post" class="index_from">
            <input type="hidden" name="Q_and_A_id" value="<%=rs.getString("id")%>">
            <label for="email" class="fonts">Question From : 
                <input type="hidden" name="question_user_email" value="<%=rs.getString("question_user_email")%>"><span class="fonts" style="color:cyan"><%=rs.getString("question_user_email")%></span>
            </label>
            <br>
            <label>At : 
                <input type="hidden" name="question_time" value="<%=rs.getString("question_time")%>"><span style="color:cyan"><%=rs.getString("question_time")%></span>
            </label>         
            <br>
            <label for="question_textarea" class="fonts">Question:</label>
            <br>
            <textarea id="question_textarea" readonly="readonly" name="user_question" style="width: 400px; height: 100px"><%=rs.getString("question")%></textarea>
            <br>
            <label for="answer_textarea" class="fonts">Give Answer:</label>
            <br>
            <textarea id="answer_textarea" name="user_answer" style="width: 400px; height: 100px"></textarea>
            <br>
            <br>
            <input type="submit"  class="btns" value="Answer">
            <input type="reset" class="btns" value="Reset">
            <a class="fonts" href="Q_and_A_with_answer.jsp" style="margin-left: 90px;text-decoration-line:revert;">Check Answer Here.</a>
        </form>

        <%

                        }

                    } catch (Exception ex) {

                        out.print(ex);
                    } finally {
                        try {
                            con.close();
                            ps.close();
                            rs.close();
                        } catch (Exception ex) {
                            out.print(ex);
                        }
                    }

                }
            }
        %>

        <%@include file="footer.jsp"%>        

    </body>
</html>
