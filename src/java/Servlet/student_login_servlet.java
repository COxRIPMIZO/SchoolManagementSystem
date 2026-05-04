package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class student_login_servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        int count = 0;
        String email = request.getParameter("student_login_email");
        String password = request.getParameter("student_login_password");
        String standard = request.getParameter("student_login_std");

        if ("staffsignup@school.com".equals(email) && "school@12345".equals(password)) {

            HttpSession hs = request.getSession(true);
            hs.setAttribute("email", email);
            hs.setAttribute("password", password);
            response.sendRedirect("staff_signup_page.jsp");

        } else if ("schooladmin@school.com".equals(email) && "schooladmin@12345".equals(password)) {
            HttpSession hs = request.getSession(true);
            hs.setAttribute("email", email);
            hs.setAttribute("password", password);
            response.sendRedirect("admin_page.jsp");

        } else {

            try {
                db_connection db = new db_connection();
                Connection con = db.getCon();
                Statement stmt = con.createStatement();

                if (null == standard) {
                    out.print("Something Wrong!!.");

                } else {
                    switch (standard) {
                        case "Std 8": {
                            ResultSet rs = stmt.executeQuery("select * from std_8 where email = '" + email + "' and password = '" + password + "' ");
                            while (rs.next()) {

                                count++;

                            }
                            if (count == 1) {
                                HttpSession hs = request.getSession(true);
                                hs.setAttribute("email", email);
                                response.sendRedirect("std_8_home_page.jsp");

                            } else {
//                        request.setAttribute("email", email);
//this only use for when only redirecting the user to next URL
//                        response.sendRedirect("student_signup.jsp");//for giving value to send jsp use session or ?mark with value in redirect route
//   If try to redirect user with some value like their email and all so its better to use requsetDispatcher method

//           RequestDispatcher rd = request.getRequestDispatcher("student_signup.jsp");
//                   rd.forward(request, response);
                                HttpSession hs = request.getSession();
                                hs.setAttribute("email", email);
                                response.sendRedirect("student_signup.jsp");

                            }
                            break;
                        }
                        case "Std 9": {
                            ResultSet rs = stmt.executeQuery("select * from std_9 where email = '" + email + "' and password = '" + password + "'");
                            while (rs.next()) {

                                count++;
                            }
                            if (count == 1) {

                                HttpSession hs = request.getSession(true);
                                hs.setAttribute("email", email);

                                response.sendRedirect("std_9_home_page.jsp");

                            } else {

                                HttpSession hs = request.getSession();
                                hs.setAttribute("email", email);
                                response.sendRedirect("student_signup.jsp");
                            }
                            break;
                        }
                        case "Std 10": {
                            ResultSet rs = stmt.executeQuery("select * from std_10 where email = '" + email + "' and password='" + password + "' ");
                            while (rs.next()) {

                                count++;
                            }
                            if (count == 1) {
                                HttpSession hs = request.getSession(true);
                                hs.setAttribute("email", email);
                                response.sendRedirect("std_10_home_page.jsp");
                            } else {

                                HttpSession hs = request.getSession();
                                hs.setAttribute("email", email);
                                response.sendRedirect("student_signup.jsp");

                            }
                            break;
                        }
                        case "Std 11": {
                            ResultSet rs = stmt.executeQuery("select * from std_11 where email = '" + email + "' and password='" + password + "'");
                            while (rs.next()) {
                                count++;

                            }
                            if (count == 1) {

                                HttpSession hs = request.getSession(true);
                                hs.setAttribute("email", email);
                                response.sendRedirect("std_11_home_page.jsp");
                            } else {
                                HttpSession hs = request.getSession();
                                hs.setAttribute("email", email);
                                response.sendRedirect("student_signup.jsp");

                            }
                            break;
                        }
                        case "Std 12": {
                            ResultSet rs = stmt.executeQuery("select *from std_12 where email='" + email + "' and password='" + password + "'  ");
                            while (rs.next()) {

                                count++;
                            }
                            if (count == 1) {
                                HttpSession hs = request.getSession(true);
                                hs.setAttribute("email", email);
                                response.sendRedirect("std_12_home_page.jsp");
                            } else {
                                HttpSession hs = request.getSession();
                                hs.setAttribute("email", email);
                                response.sendRedirect("student_signup.jsp");
                            }
                            break;
                        }
                        default:
                            out.print("Something Wrong!!.");
                            break;
                    }
                }

            } catch (SQLException ex) {
                Logger.getLogger(student_login_servlet.class.getName()).log(Level.SEVERE, null, ex);
            }

        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
