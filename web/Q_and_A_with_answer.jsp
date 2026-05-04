<%@page import="db_connection.db_connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/feedback.svg">
        <title>Q and A </title>
    </head>
    <body>

        <%
            //getting user session
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");

            //database variables
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            //database querys
            String question_q = "SELECT * FROM q_and_a_with_answer";

            if (hs != null) {

                if (email == null) {
        %>
        <%@include file="index_header.jsp"%>
        <h4 class="fonts" align="center" style="font-family: none; -webkit-text-stroke: thin">Please Login First.</h4>

        <%
        } else {

            //database connection
            db_connection db = new db_connection();
            con = db.getCon();

            //executing statement or loop
            try {

                ps = con.prepareStatement(question_q);

                //Taking Result set
                rs = ps.executeQuery();

                //feching data with while
                while (rs.next()) {
        %>
        <%@include file="header.jsp"%>
        <hr style="width:1000px; margin-left: auto; margin-right:auto;"></hr>

        <form style="width: 55%;height: 550px;color: black" class="index_from">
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
            <label for="answer_email" class="fonts">Answer From : 
                <input type="hidden" name="answer_user_email" value="<%=rs.getString("question_user_email")%>"><span class="fonts" style="color:cyan"><%=rs.getString("answer_user_email")%></span>
            </label>
            <br>
            <label>At : 
                <input type="hidden" name="answer_time" value="<%=rs.getString("question_time")%>"><span style="color:cyan"><%=rs.getString("answer_time")%></span>
            </label>         
            <br>
            <label for="answer_textarea" class="fonts">Answer:</label>
            <br>
            <textarea id="answer_textarea" readonly="readonly" name="user_answer" style="width: 400px; height: 100px"><%=rs.getString("answer")%></textarea>
            <br>
            <a class="fonts" href="Q_and_A.jsp" style="margin-left: 100px;text-decoration-line:revert;">Go Back</a>
        </form>


        <%
                        }

                    } catch (Exception ex) {

                        out.print(ex);
                    }

                }
            }

        %> 
        <%@include file="footer.jsp"%>
    </body>
</html>
