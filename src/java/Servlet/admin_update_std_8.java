package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.logging.Level;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class admin_update_std_8 extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();

        String student_btn = request.getParameter("student_btn");
        String id = request.getParameter("student_id");
        String name = request.getParameter("student_name");
        String email = request.getParameter("student_email");
        String mobile = request.getParameter("student_mobile");
        String gender = request.getParameter("student_gender");
        String standard = request.getParameter("student_std");
        String adderess = request.getParameter("student_address");

        try {

            db_connection db = new db_connection();
            Connection con = db.getCon();

            if ("Update INFO".equals(student_btn)) {
                PreparedStatement ps = con.prepareStatement("update std_8 set name=?, email=?, mobile=?, gender=?, standard=?, adderess=?, time=CURRENT_TIMESTAMP where id=?");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, mobile);
                ps.setString(4, gender);
                ps.setString(5, standard);
                ps.setString(6, adderess);
                ps.setString(7, id);

                ps.executeUpdate();

                HttpSession hss = request.getSession();
                hss.setAttribute("email", email);
                response.sendRedirect("admin_page.jsp?msg=update");

            } else if ("Delete INFO".equals(student_btn)) {

                PreparedStatement ps = con.prepareStatement("delete from std_8 where id = ?");
                ps.setString(1, id);
                ps.executeUpdate();
                HttpSession hss = request.getSession();
                hss.setAttribute("email", email);
                response.sendRedirect("admin_page.jsp?msg=delete");

            }

        } catch (SQLException ex) {
            java.util.logging.Logger.getLogger(admin_update_std_8.class.getName()).log(Level.SEVERE, null, ex);
            out.print(ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
