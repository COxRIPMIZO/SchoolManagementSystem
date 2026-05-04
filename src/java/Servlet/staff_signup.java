package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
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

public class staff_signup extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        int count = 0;
        String name = request.getParameter("staff_name");
        String email = request.getParameter("staff_email");
        String password = request.getParameter("staff_password");
        String mobile = request.getParameter("staff_mobile");
        String date = request.getParameter("staff_date");
        String gender = request.getParameter("staff_gender");
        String standard = request.getParameter("staff_std");
        String subject = request.getParameter("staff_subject");
        String adderess = "";

        try {

            db_connection db = new db_connection();
            Connection con = db.getCon();
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("select * from staff where email = '" + email + "' ");

            while (rs.next()) {

                count++;
            }
            if (count > 0) {

                out.print("<font color=red>Error:- Email Already Exist!!.</font> ");

            } else {

                PreparedStatement ps = con.prepareStatement("insert into staff (name, email, password, mobile, date, gender, standard, subject, adderess, time) values(?, ?, ?, ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP) ");

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, mobile);
                ps.setString(5, date);
                ps.setString(6, gender);
                ps.setString(7, standard);
                ps.setString(8, subject);
                ps.setString(9, adderess);

                ps.executeUpdate();

                out.print("Inserted");

                //redirecting user with thier std choise
                if ("Std 8".equals(standard)) {

                    //redirecting user according to theirs choice with their email accout
                    HttpSession hs = request.getSession(true);
                    hs.setAttribute("email", email);
                    hs.setAttribute("password", password);
                    response.sendRedirect("std_8_content.jsp");

                } else if ("Std 9".equals(standard)) {
                    HttpSession hs = request.getSession(true);
                    hs.setAttribute("email", email);
                    hs.setAttribute("password", password);
                    response.sendRedirect("std_9_content.jsp");

                } else if ("Std 10".equals(standard)) {
                    HttpSession hs = request.getSession(true);
                    hs.setAttribute("email", email);
                    hs.setAttribute("password", password);
                    response.sendRedirect("std_10_content.jsp");

                } else if ("Std 11".equals(standard)) {
                    HttpSession hs = request.getSession(true);
                    hs.setAttribute("email", email);
                    hs.setAttribute("password", password);
                    response.sendRedirect("std_11_content.jsp");
                } else if ("Std 12".equals(standard)) {
                    HttpSession hs = request.getSession(true);
                    hs.setAttribute("email", email);
                    hs.setAttribute("password", password);
                    response.sendRedirect("std_12_content.jsp");

                } else {

                    out.print("<font color=red>Something Went Wrong!!!...");
                }

            }

        } catch (SQLException ex) {
            Logger.getLogger(staff_signup.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
