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

public class staff_login_servlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();
        int count = 0;
        String email = request.getParameter("staff_login_email");
        String password = request.getParameter("staff_login_password");
        String std = request.getParameter("staff_login_std");
//creating connection of database

        db_connection db = new db_connection();
        Connection con = db.getCon();
      

        try {  
            Statement stmt = con.createStatement();

            ResultSet rs = stmt.executeQuery("select * from staff where email ='" + email + "' and password = '" + password + "' and standard = '"+ std +"'");
            out.print(rs);
            //redirecting  user according to their std
            if ("Std 8".equals(std)) {

                while (rs.next()) {

                    count++;
                }
                if (count == 1) {
//creating session for login and logout.
                    HttpSession hs = request.getSession();
                    hs.setAttribute("email", email);
                    response.sendRedirect("std_8_content.jsp");
                } else {

                    response.sendRedirect("staff_signup_page.jsp?msg=error");
                }
            } else if ("Std 9".equals(std)) {

                while (rs.next()) {

                    count++;
                }
                if (count == 1) {

                    HttpSession hs = request.getSession();
                    hs.setAttribute("email", email);
                    response.sendRedirect("std_9_content.jsp");
                } else {

                    response.sendRedirect("staff_signup_page.jsp?msg=error");
                }
            } else if ("Std 10".equals(std)) {

                while (rs.next()) {

                    count++;
                }
                if (count == 1) {

                    HttpSession hs = request.getSession();
                    hs.setAttribute("email", email);
                    response.sendRedirect("std_10_content.jsp");
                } else {

                    response.sendRedirect("staff_signup_page.jsp?msg=error");
                }
            } else if ("Std 11".equals(std)) {

                while (rs.next()) {

                    count++;
                }
                if (count == 1) {

                    HttpSession hs = request.getSession();
                    hs.setAttribute("email", email);
                    response.sendRedirect("std_11_content.jsp");
                } else {

                    response.sendRedirect("staff_signup_page.jsp?msg=error");
                }
            } else if ("Std 12".equals(std)) {

                while (rs.next()) {

                    count++;
                }
                if (count == 1) {

                    HttpSession hs = request.getSession();
                    hs.setAttribute("email", email);
                    response.sendRedirect("std_12_content.jsp");
                } else {

                    response.sendRedirect("staff_signup_page.jsp?msg=error");
                }
            }

        } catch (SQLException ex) {
            Logger.getLogger(staff_login_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
