package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class admin_update_std_9 extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();
        String id = request.getParameter("student_id");
        String name = request.getParameter("student_name");
        String email = request.getParameter("student_email");
        String mobile = request.getParameter("student_mobile");
        String gender = request.getParameter("student_gender");
        String std = request.getParameter("student_std");
        String add = request.getParameter("student_address");
        String btn = request.getParameter("student_btn");

        db_connection db = new db_connection();
        Connection con = db.getCon();

        try {

            if ("Update INFO".equals(btn)) {

                PreparedStatement ps = con.prepareStatement("update std_9 set name=?, email=?, mobile=?, gender=?, standard=?, adderess=?, time=CURRENT_TIMESTAMP where id=?");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, mobile);
                ps.setString(4, gender);
                ps.setString(5, std);
                ps.setString(6, add);
                ps.setString(7, id);

                ps.executeUpdate();

                out.print("Updated data of user " + "who's id " + id);
            } else if ("Delete INFO".equals(btn)) {

                PreparedStatement ps = con.prepareStatement("delete from std_9 where id =?");
                ps.setString(1, id);

                ps.executeUpdate();

                out.print("id no" + id + "Info is Deleted ");

            }

        } catch (SQLException ex) {
            Logger.getLogger(admin_update_std_9.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
