<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="db_connection.db_connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p" crossorigin="anonymous"></script>

        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css"
              integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous">
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.2.0/css/all.css"
              integrity="sha384-hWVjflwFxL6sNzntih27bfxkr27PmbbK/iSvJ+a4+0owXq79v+lsFkW54bOGbiDQ" crossorigin="anonymous">

        <!--=================-->
        <link rel="stylesheet" href="css/footer.css"/>
        <link rel="stylesheet" href="css/std_8_quiz.css"/>
        <link rel="stylesheet" href="css/index.css">
        <script src="Js/admin.js"></script>

    </head>
    <body>
        <script src = "https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>

        <nav class="navbar navbar-expand-lg navbar-light bg-light stick_nav">
            <div class="container-fluid">
                <a class="navbar-brand" href="#"><img id="logo" src="Images/eagle.jpg" alt="icon"/></a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                Data
                            </a>
                            <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                                <li><a class="dropdown-item" onclick="admission_data()">Admission</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" onclick="show_staff_data()">Staff</a></li>
                                <li><a class="dropdown-item" onclick="show_std_8_data()">Std 8</a></li>
                                <li><a class="dropdown-item" onclick="show_std_9_data()">Std 9</a></li>
                                <li><a class="dropdown-item" onclick="show_std_10_data()">Std 10</a></li>
                                <li><a class="dropdown-item" onclick="show_std_11_data()">Std 11</a></li>
                                <li><a class="dropdown-item" onclick="show_std_12_data()">Std 12</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" onclick="show_other_standard_data()">Other Standard<a></li>
                                            <li><hr class="dropdown-divider"></li>
                                            <li><a class="dropdown-item" onclick="show_feedback_data()">Feedback Data</a></li>
                                            <li><a class="dropdown-item" onclick="show_Q_and_A_data()">Q and A Data</a></li>
                                            </ul>
                                            </li>
                                            <li class="nav-item dropdown">
                                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    MCQ And Video
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">            
                                                    <li><a class="dropdown-item" onclick="show_mcq_data()">Mcq Data Std 8</a></li>
                                                    <li><a class="dropdown-item" onclick="show_mcq_data_for_std_9()">Mcq Data Std 9</a></li>
                                                    <li><a class="dropdown-item" onclick="show_mcq_data_for_std_10()">Mcq Data Std 10</a></li>
                                                    <li><a class="dropdown-item" onclick="show_mcq_data_for_std_11()">Mcq Data Std 11</a></li>
                                                    <li><a class="dropdown-item" onclick="show_mcq_data_for_std_12()">Mcq Data Std 12</a></li>
                                                    <li><hr class="dropdown-divider"></li>
                                                    <li><a class="dropdown-item" onclick="video_data_std_8()">Video Data Std 8</a></li>
                                                    <li><a class="dropdown-item" onclick="video_data_std_9()">Video Data Std 9</a></li>
                                                    <li><a class="dropdown-item" onclick="video_data_std_10()">Video Data Std 10</a></li>
                                                    <li><a class="dropdown-item" onclick="video_data_std_11()">Video Data Std 11</a></li>
                                                    <li><a class="dropdown-item" onclick="video_data_std_12()">Video Data Std 12</a></li>
                                                </ul>
                                            </li>
                                            <li class="nav-item">
                                                <a class="nav-link" href="admission.jsp">Admission</a>
                                            </li>
                                            <li class="nav-item dropdown">
                                                <a class="nav-link dropdown-toggle" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    Profile
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                                                    <li><a class="dropdown-item" href="index.jsp">Home</a></li>
                                                    <li><a class="dropdown-item" href="about.jsp">About Us</a></li>
                                                    <li><a class="dropdown-item" href="contact.jsp">Contact Us</a></li>
                                                    <li><hr class="dropdown-divider"></li>
                                                    <li>
                                                        <form action="logout" method="post">
                                                            <li>
                                                                <a class="dropdown-item">
                                                                    <input type="submit" value="Log out" style="background: none;border: none;font-family: none;-webkit-text-stroke: thin;">
                                                                </a>
                                                            </li>                 
                                                        </form>
                                                    </li>
                                                </ul>
                                            </li>
                                            <li class="nav-item dropdown">
                                                <a class="nav-link dropdown-toggle" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    Social
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                                                    <li><a class="dropdown-item" href="feedback.jsp">Feedback</a></li>
                                                    <li><a class="dropdown-item" href="Q_and_A.jsp">Q and A</a></li>
                                                    <li><a class="dropdown-item" href="Q_and_A_with_answer.jsp">Q and A With Answer</a></li>
                                                </ul>
                                            </li>
                                            </ul>
                                            <form class="d-flex">

                                                <input class="form-control me-2" type="search" required="" placeholder="Search" aria-label="Search">
                                                <button class="btn btn-outline-success" type="submit">Search</button>
                                            </form>
                                            </div>
                                            </div>
                                            </nav>

                                            <%
                                                //making connection of database
                                                db_connection db = new db_connection();
                                                Connection con = db.getCon();
                                                //creating statement for sql quries
                                                Statement stmt = con.createStatement();
                                            %>

                                            <div id="application_table">
                                                <h2 class="fonts">Application For Admission</h2>
                                                <%
                                                    //feching data from admission_from table
                                                    ResultSet admission_rs = stmt.executeQuery("SELECT * FROM admission_form");
                                                    //feching all data with next() method
                                                    while (admission_rs.next()) {

                                                %>

                                                <form action="admin_update_admission_form.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th style="width: 100px;">Sr. No.</th>
                                                            <th style="width: 150px;">Name</th>
                                                            <th style="width: 250px;">Email</th>
                                                            <th style="width: 150px;">Mobile</th>
                                                            <th style="width: 200px;">Address</th>
                                                            <th style="width: 120px;">Date</th>
                                                            <th style="width: 100px;">Gender</th>
                                                            <th style="width: 100px;">Standard</th>
                                                            <th style="width: 200px;">Uploaded IMG</th>
                                                            <th style="width: 200px;">Uploaded Result</th>
                                                            <th style="width: 200px;">Uploaded Sign</th>
                                                            <th style="width: 80px;">Time</th>
                                                            <th style="width: 80px">Edit INFO</th>
                                                        </tr>
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=admission_rs.getString("id")%>"><%=admission_rs.getString("id")%></td>
                                                            <td><%=admission_rs.getString("name")%></td>
                                                            <td><%=admission_rs.getString("email")%></td>
                                                            <td><%=admission_rs.getString("phone")%></td>
                                                            <td><%=admission_rs.getString("address")%></td>
                                                            <td><%=admission_rs.getString("date")%></td>
                                                            <td><%=admission_rs.getString("gender")%></td>
                                                            <td><%=admission_rs.getString("std")%></td>
                                                            <td><%=admission_rs.getString("student_img_name")%></td>
                                                            <td><%=admission_rs.getString("student_result_name")%></td>
                                                            <td><%=admission_rs.getString("student_sign_name")%></td>
                                                            <td><%=admission_rs.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Info" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>

                                                </form>

                                                <%

                                                    }

                                                %>

                                            </div>

                                            <div id="staff_table" style="display:none">
                                                <h2 class="fonts">School Staff</h2>
                                                <%                //feching data from staff table
                                                    ResultSet rs = stmt.executeQuery("select * from staff");
                                                    while (rs.next()) {

                                                %> 

                                                <form action="admin_update_page_staff.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th style="width: 100px;">Sr. No.</th>
                                                            <th style="width: 150px;">Name</th>
                                                            <th style="width: 300px;">Email</th>
                                                            <th style="width: 150px;">Mobile</th>
                                                            <th style="width: 100px;">Gender</th>
                                                            <th style="width: 100px;">Standard</th>
                                                            <th style="width: 120px;">Subject</th>
                                                            <th style="width: 300px;">Address</th>
                                                            <th style="width: 80px;">Edit INFO</th>
                                                        </tr>
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=rs.getString("id")%>"><%=rs.getString("id")%></td>
                                                            <td><%=rs.getString("name")%></td>
                                                            <td><%=rs.getString("email")%></td>
                                                            <td><%=rs.getString("mobile")%></td>
                                                            <td><%=rs.getString("gender")%></td>
                                                            <td><%=rs.getString("standard")%></td>
                                                            <td><%=rs.getString("subject")%></td>
                                                            <td><%=rs.getString("adderess")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }
                                                %>
                                            </div>

                                            <div id="std_8_data_table" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">Std 8 Students</h2>
                                                <%
                                                    ResultSet std_8 = stmt.executeQuery("select * from std_8");
                                                    while (std_8.next()) {

                                                %>

                                                <form action="admin_update_std8.jsp" method="post">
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
                                            </div>

                                            <div id="std_9_data_table" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">Std 9 Students</h2>
                                                <%                ResultSet std_9 = stmt.executeQuery("select * from std_9");
                                                    while (std_9.next()) {

                                                %>

                                                <form action="admin_update_std9.jsp" method="post">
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
                                                            <td><input type="hidden" name="id" value="<%=std_9.getString("id")%>"><%=std_9.getString("id")%></td>
                                                            <td><%=std_9.getString("name")%></td>
                                                            <td><%=std_9.getString("email")%></td>
                                                            <td><%=std_9.getString("mobile")%></td>
                                                            <td><%=std_9.getString("gender")%></td>
                                                            <td><%=std_9.getString("standard")%></td>
                                                            <td><%=std_9.getString("adderess")%></td>
                                                            <!--                //making images as submit buttom-->
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%
                                                    }
                                                %>
                                            </div>

                                            <div id="std_10_data_table" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">Std 10 Students</h2>
                                                <%
                                                    ResultSet std_10 = stmt.executeQuery("select * from std_10");
                                                    while (std_10.next()) {

                                                %>
                                                <form action="admin_update_std10.jsp" method="post">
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
                                                            <td><input type="hidden" name="id" value="<%=std_10.getString("id")%>"><%=std_10.getString("id")%></td>
                                                            <td><%=std_10.getString("name")%></td>
                                                            <td><%=std_10.getString("email")%></td>
                                                            <td><%=std_10.getString("mobile")%></td>
                                                            <td><%=std_10.getString("gender")%></td>
                                                            <td><%=std_10.getString("standard")%></td>
                                                            <td><%=std_10.getString("adderess")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }
                                                %>
                                            </div>

                                            <div id="std_11_data_table" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">Std 11 Students</h2>

                                                <%
                                                    ResultSet std_11 = stmt.executeQuery("select * from std_11");
                                                    while (std_11.next()) {

                                                %>

                                                <form action="admin_update_std11.jsp" method="post">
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
                                                            <td><input type="hidden" name="id" value="<%=std_11.getString("id")%>"><%=std_11.getString("id")%></td>
                                                            <td><%=std_11.getString("name")%></td>
                                                            <td><%=std_11.getString("email")%></td>
                                                            <td><%=std_11.getString("mobile")%></td>
                                                            <td><%=std_11.getString("gender")%></td>
                                                            <td><%=std_11.getString("standard")%></td>
                                                            <td><%=std_11.getString("adderess")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>

                                                <%
                                                    }

                                                %>

                                            </div>

                                            <div id="std_12_data_table" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">Std 12 Students</h2>

                                                <%                ResultSet std_12 = stmt.executeQuery("select * from std_12");
                                                    while (std_12.next()) {

                                                %>

                                                <form action="admin_update_std12.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th style="width: 80px;">Sr. No.</th>
                                                            <th style="width: 150px;">Name</th>
                                                            <th style="width: 200px;">Email</th>
                                                            <th style="width: 150px;">Mobile</th>
                                                            <th style="width: 100px;">Gender</th>
                                                            <th style="width: 100px;">Standard</th>
                                                            <th style="width: 300px;">Address</th>
                                                            <th style="width: 80px">Edit INFO</th>
                                                        </tr>
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_12.getString("id")%>"><%=std_12.getString("id")%></td>
                                                            <td><%=std_12.getString("name")%></td>
                                                            <td><%=std_12.getString("email")%></td>
                                                            <td><%=std_12.getString("mobile")%></td>
                                                            <td><%=std_12.getString("gender")%></td>
                                                            <td><%=std_12.getString("standard")%></td>
                                                            <td><%=std_12.getString("adderess")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>

                                                <%

                                                    }

                                                %>

                                            </div>

                                            <div id="mcq_data_table" style="display:none">
                                                <hr></hr>

                                                <h2 class="fonts">MCQ questions Standard 8</h2>
                                                <%                                                    ResultSet q = stmt.executeQuery("select * from std_8_quiz");
                                                    while (q.next()) {
                                                %>

                                                <form action="admin_update_mcq.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Questions</th>
                                                            <th>Answer A</th>
                                                            <th>Answer B</th>
                                                            <th>Answer C</th>
                                                            <th>Answer D</th>
                                                            <th>Correct Answer</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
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
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>

                                            <!--standard 9-->

                                            <div id="mcq_data_table_for_9" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">MCQ questions Standard 9</h2>
                                                <%                                                    ResultSet std_9_q = stmt.executeQuery("select * from std_9_quiz");
                                                    while (std_9_q.next()) {
                                                %>

                                                <form action="admin_update_mcq_for_standard_9.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Questions</th>
                                                            <th>Answer A</th>
                                                            <th>Answer B</th>
                                                            <th>Answer C</th>
                                                            <th>Answer D</th>
                                                            <th>Correct Answer</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_9_q.getString("id")%>"><%=std_9_q.getString("id")%></td>
                                                            <td><%=std_9_q.getString("question")%></td>
                                                            <td><%=std_9_q.getString("answer_a")%></td>
                                                            <td><%=std_9_q.getString("answer_b")%></td>
                                                            <td><%=std_9_q.getString("answer_c")%></td>
                                                            <td><%=std_9_q.getString("answer_d")%></td>
                                                            <td><%=std_9_q.getString("correct_answer")%></td>
                                                            <td><%=std_9_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>

                                            <!--Standard 10 Mcq-->

                                            <div id="mcq_data_table_for_10" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">MCQ questions Standard 10</h2>
                                                <%                                                    ResultSet std_10_q = stmt.executeQuery("select * from std_10_quiz");
                                                    while (std_10_q.next()) {
                                                %>

                                                <form action="admin_update_mcq_for_standard_10.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Questions</th>
                                                            <th>Answer A</th>
                                                            <th>Answer B</th>
                                                            <th>Answer C</th>
                                                            <th>Answer D</th>
                                                            <th>Correct Answer</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_10_q.getString("id")%>"><%=std_10_q.getString("id")%></td>
                                                            <td><%=std_10_q.getString("question")%></td>
                                                            <td><%=std_10_q.getString("answer_a")%></td>
                                                            <td><%=std_10_q.getString("answer_b")%></td>
                                                            <td><%=std_10_q.getString("answer_c")%></td>
                                                            <td><%=std_10_q.getString("answer_d")%></td>
                                                            <td><%=std_10_q.getString("correct_answer")%></td>
                                                            <td><%=std_10_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>

                                            <!--Standard 11-->

                                            <div id="mcq_data_table_for_11" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">MCQ questions Standard 11</h2>
                                                <%                                                    ResultSet std_11_q = stmt.executeQuery("select * from std_11_quiz");
                                                    while (std_11_q.next()) {
                                                %>

                                                <form action="admin_update_mcq_for_standard_11.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Questions</th>
                                                            <th>Answer A</th>
                                                            <th>Answer B</th>
                                                            <th>Answer C</th>
                                                            <th>Answer D</th>
                                                            <th>Correct Answer</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_11_q.getString("id")%>"><%=std_11_q.getString("id")%></td>
                                                            <td><%=std_11_q.getString("question")%></td>
                                                            <td><%=std_11_q.getString("answer_a")%></td>
                                                            <td><%=std_11_q.getString("answer_b")%></td>
                                                            <td><%=std_11_q.getString("answer_c")%></td>
                                                            <td><%=std_11_q.getString("answer_d")%></td>
                                                            <td><%=std_11_q.getString("correct_answer")%></td>
                                                            <td><%=std_11_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>

                                            <!<!-- Standard 12 -->
                                            <div id="mcq_data_table_for_12" style="display:none">

                                                <hr></hr>

                                                <h2 class="fonts">MCQ questions Standard 12</h2>
                                                <%                                                    ResultSet std_12_q = stmt.executeQuery("select * from std_12_quiz");
                                                    while (std_12_q.next()) {
                                                %>

                                                <form action="admin_update_mcq_for_standard_12.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Questions</th>
                                                            <th>Answer A</th>
                                                            <th>Answer B</th>
                                                            <th>Answer C</th>
                                                            <th>Answer D</th>
                                                            <th>Correct Answer</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_12_q.getString("id")%>"><%=std_12_q.getString("id")%></td>
                                                            <td><%=std_12_q.getString("question")%></td>
                                                            <td><%=std_12_q.getString("answer_a")%></td>
                                                            <td><%=std_12_q.getString("answer_b")%></td>
                                                            <td><%=std_12_q.getString("answer_c")%></td>
                                                            <td><%=std_12_q.getString("answer_d")%></td>
                                                            <td><%=std_12_q.getString("correct_answer")%></td>
                                                            <td><%=std_12_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>
                                            <!-- Video data -->
                                            <!-- Standard 8 -->
                                            <div id="video_data_std_8" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Video Data Standard 8</h2>
                                                <%                   
                                                    
                                                    ResultSet std_8_video_q = stmt.executeQuery("select * from std_8_video_content");
                                                    while (std_8_video_q.next()) {
                                                %>

                                                <form action="admin_update_std_8_video.jsp" method="post">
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

                                                %>

                                            </div>

                                                <!-- Standard 9 -->
                                            <div id="video_data_std_9" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Video Data Standard 9</h2>
                                                <%                   
                                                    
                                                    ResultSet std_9_video_q = stmt.executeQuery("select * from std_9_video_content");
                                                    while (std_9_video_q.next()) {
                                                %>

                                                <form action="admin_update_std_9_video.jsp" method="post">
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

                                                %>

                                            </div>
                                                
                                                 <!-- Standard 10 -->
                                            <div id="video_data_std_10" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Video Data Standard 10</h2>
                                                <%                   
                                                    
                                                    ResultSet std_10_video_q = stmt.executeQuery("select * from std_10_video_content");
                                                    while (std_10_video_q.next()) {
                                                %>

                                                <form action="admin_update_std_10_video.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Video Title</th>
                                                            <th>Video URL</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_10_video_q.getString("id")%>"><%=std_10_video_q.getString("id")%></td>
                                                            <td><%=std_10_video_q.getString("video_title")%></td>
                                                            <td><%=std_10_video_q.getString("video_url")%></td>
                                                            <td><%=std_10_video_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>
                                                
                                                <!-- Standard 11 -->
                                            <div id="video_data_std_11" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Video Data Standard 11</h2>
                                                <%                   
                                                    
                                                    ResultSet std_11_video_q = stmt.executeQuery("select * from std_11_video_content");
                                                    while (std_11_video_q.next()) {
                                                %>

                                                <form action="admin_update_std_11_video.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Video Title</th>
                                                            <th>Video URL</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_11_video_q.getString("id")%>"><%=std_11_video_q.getString("id")%></td>
                                                            <td><%=std_11_video_q.getString("video_title")%></td>
                                                            <td><%=std_11_video_q.getString("video_url")%></td>
                                                            <td><%=std_11_video_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>
             
                                               <!-- Standard 12 -->
                                            <div id="video_data_std_12" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Video Data Standard 12</h2>
                                                <%                   
                                                    
                                                    ResultSet std_12_video_q = stmt.executeQuery("select * from std_12_video_content");
                                                    while (std_12_video_q.next()) {
                                                %>

                                                <form action="admin_update_std_12_video.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th>Number</th>
                                                            <th>Video Title</th>
                                                            <th>Video URL</th>
                                                            <th>Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=std_12_video_q.getString("id")%>"><%=std_12_video_q.getString("id")%></td>
                                                            <td><%=std_12_video_q.getString("video_title")%></td>
                                                            <td><%=std_12_video_q.getString("video_url")%></td>
                                                            <td><%=std_12_video_q.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>
                                                <%

                                                    }

                                                %>

                                            </div>

                                            <!--feedback-->
                                            <div id="show_feedback_data" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Feedback Data</h2>

                                                <%                ResultSet feedback_data = stmt.executeQuery("SELECT * FROM feedback");
                                                    while (feedback_data.next()) {

                                                %>
                                                <form action="admin_delete_feedback" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th style="width: 80px;">Number</th>
                                                            <th style="width: 200px;">Email</th>
                                                            <th style="width: 500px;">Feedback</th>
                                                            <th style="width: 100px;">Time</th>
                                                            <th style="width: 30px;">Edit Questions</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=feedback_data.getString("id")%>"><%=feedback_data.getString("id")%></td>
                                                            <td><%=feedback_data.getString("email")%></td>
                                                            <td><%=feedback_data.getString("user_feedback")%></td>
                                                            <td><%=feedback_data.getString("time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>

                                                <%

                                                    }

                                                %>

                                            </div>
                                            <div id="show_Q_and_A_data" style="display: none">

                                                <hr></hr>

                                                <h2 class="fonts">Q And A Data</h2>

                                                <%                                                    ResultSet Q_and_A_data = stmt.executeQuery("SELECT * FROM q_and_a_with_answer");
                                                    while (Q_and_A_data.next()) {

                                                %>
                                                <form action="admin_delete_Q_and_A_data" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th style="width: 80px;">Sr. No.</th>
                                                            <th style="width: 80px;">Number</th>
                                                            <th style="width: 200px;">Question BY</th>
                                                            <th style="width: 200px;">Question</th>
                                                            <th style="width: 100px;">Question Time</th>
                                                            <th style="width: 200px;">Answer BY</th>
                                                            <th style="width: 200px;">Answer</th>
                                                            <th style="width: 100px;">Answer Time</th>
                                                            <th style="width: 30px;">Delete Question</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=Q_and_A_data.getString("id")%>"><%=Q_and_A_data.getString("id")%></td>
                                                            <td><%=Q_and_A_data.getString("question_id")%></td>
                                                            <td><%=Q_and_A_data.getString("question_user_email")%></td>
                                                            <td><%=Q_and_A_data.getString("question")%></td>
                                                            <td><%=Q_and_A_data.getString("question_time")%></td>
                                                            <td><%=Q_and_A_data.getString("answer_user_email")%></td>
                                                            <td><%=Q_and_A_data.getString("answer")%></td>
                                                            <td><%=Q_and_A_data.getString("answer_time")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit Questions" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>

                                                <%

                                                    }

                                                %>

                                            </div>

                                            <div id="other_standard_data_table" style="display: none">
                                                <hr></hr>

                                                <h2 class="fonts">Other Standard</h2>

                                                <%                                                    ResultSet other_standard = stmt.executeQuery("SELECT * FROM other_standard");
                                                    while (other_standard.next()) {

                                                %>

                                                <form action="admin_update_other_standard.jsp" method="post">
                                                    <table border="1" class="staff_table">
                                                        <tr>
                                                            <th style="width: 80px;">Sr. No.</th>
                                                            <th style="width: 150px;">Name</th>
                                                            <th style="width: 200px;">Email</th>
                                                            <th style="width: 150px;">Mobile</th>
                                                            <th style="width: 100px;">Gender</th>
                                                            <th style="width: 100px;">Standard</th>
                                                            <th style="width: 300px;">Address</th>
                                                            <th style="width: 80px">Edit INFO</th>
                                                        </tr>  
                                                        <tr>
                                                            <td><input type="hidden" name="id" value="<%=other_standard.getString("id")%>"><%=other_standard.getString("id")%></td>
                                                            <td><%=other_standard.getString("name")%></td>
                                                            <td><%=other_standard.getString("email")%></td>
                                                            <td><%=other_standard.getString("mobile")%></td>
                                                            <td><%=other_standard.getString("gender")%></td>
                                                            <td><%=other_standard.getString("standard")%></td>
                                                            <td><%=other_standard.getString("address")%></td>
                                                            <td><input type="image" src="Images/Edit.svg" alt="Edit INFO" width="30px" height="30px"></td>
                                                        </tr>
                                                    </table>
                                                </form>

                                                <%

                                                    }

                                                %>

                                            </div>     


                                            <%//hs.setMaxInactiveInterval(10); for setting timing-inteval of session it only take value in seconds
                                                HttpSession hss = request.getSession(false);
                                                String new_email = (String) hss.getAttribute("email");
                                                String msg = request.getParameter("msg");

                                                if ("update".equals(msg)) {

                                            %>

                                            <hr></hr>

                                            <span id="u_msg">User <% out.print(new_email); %> Is Updated.</span>     
                                            <script>

                                                $(function () {
                                                    setTimeout(function () {
                                                        $("#u_msg").fadeOut(1500);
                                                    }, 5000);
                                                });
                                            </script>

                                            <%
                                            } else if ("delete".equals(msg)) {


                                            %>

                                            <span id="msg">User <% out.print(new_email); %> Is Deleted.</span>

                                            <script>

                                                $(function () {

                                                    setTimeout(function () {
                                                        $("#msg").fadeOut(1500);
                                                    }, 5000);
                                                });

                                            </script>

                                            <%
                                                }

                                            %>

                                            </body>
                                            </html>
