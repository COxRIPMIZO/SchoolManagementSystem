<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <!--//------------>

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

                                            </body>
                                            </html>
