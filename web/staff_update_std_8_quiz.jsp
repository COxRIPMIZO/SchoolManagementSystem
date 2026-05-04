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

        <link rel="icon" href="Images/sync.svg">
        <link rel="stylesheet" href="css/std_8_quiz.css">
        <title>Std 8 Quiz Update</title>
    </head>
    <body>
        
        <%@include file="staff_header_for_std_8.jsp"%>
        <%
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && pass == null) {

                    response.sendRedirect("index.jsp?msg=Exception");

                } 
            }

            String id = request.getParameter("id");
            String q = "Select * from std_8_quiz where id = '" + id + "'";
            db_connection db = new db_connection();
            Connection con = db.getCon();

            try {
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(q);
                while (rs.next()) {

        %>


        <form action="std_8_content_update_by_staff" method="post">

            <input type="hidden" id="id" name="id" required="" value="<%=rs.getString("id")%>"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="name">Enter Questions:</label>
            <br><!-- comment -->
            <input type="text" id="question" name="question" required="" value="<%=rs.getString("question")%>"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_a">Answer A:</label><!-- comment -->
            <br><!-- comment -->
            <input type="text" id="answer_a" name="answer_a" value="<%=rs.getString("answer_a")%>" required="" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_b">Answer B:</label><!-- comment -->
            <br><!-- comment -->
            <input type="text" id="answer_b" name="answer_b" value="<%=rs.getString("answer_b")%>" required="" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_c">Answer C:</label><!-- comment -->
            <br><!-- comment -->
            <input type="text" id="answer_c" name="answer_c" value="<%=rs.getString("answer_c")%>" required="" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="answer_d">Answer D:</label><!-- comment -->
            <br><!-- comment -->
            <input type="text" id="answer_d" name="answer_d" value="<%=rs.getString("answer_d")%>" required="" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="correct_answer">Select Correct Answer:</label><!-- comment -->
            <br><!-- comment -->
            <input type="radio" id="correct_answer_a" name="correct_answer" value=""  onclick="change();">Answer A
            <input type="radio" id="correct_answer_b" name="correct_answer" value=""  onclick="change();">Answer B
            <input type="radio" id="correct_answer_c" name="correct_answer" value=""  onclick="change();">Answer C
            <input type="radio" id="correct_answer_d" name="correct_answer" value=""  onclick="change();">Answer D
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit"  value="Update" name="quiz_btn"> 
            <input type="submit"  value="Delete" name="quiz_btn">

        </form>

        <script>

            function change() {

                if (document.getElementById("correct_answer_a").checked == true) {

                    document.getElementById("correct_answer_a").value = document.getElementById("answer_a").value;
                    alert("value of A is " + document.getElementById("answer_a").value);

                } else if (document.getElementById("correct_answer_b").checked == true) {

                    document.getElementById("correct_answer_b").value = document.getElementById("answer_b").value;
                    alert("value of B is " + document.getElementById("answer_b").value);
                } else if (document.getElementById("correct_answer_c").checked == true) {

                    document.getElementById("correct_answer_c").value = document.getElementById("answer_c").value;
                    alert("value of C is " + document.getElementById("answer_c").value);

                } else if (document.getElementById("correct_answer_d").checked == true) {

                    document.getElementById("correct_answer_d").value = document.getElementById("answer_d").value;
                    alert("value of D is " + document.getElementById("answer_d").value);

                } else {

                    console.log("Error!...");

                }

            }

        </script>

        <%
                }

            } catch (Exception ex) {
                out.print(ex);
            } finally {
                con.close();
            }
        %>
       <%@include file="footer.jsp"%>
    </body>
</html>
