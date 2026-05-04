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
import javax.servlet.http.HttpSession;

public class staff_update_std_8 extends HttpServlet {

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

        String q_update = "UPDATE std_8 SET name=?, email=?, mobile=?, gender=?, standard=?, adderess=?, time=CURRENT_TIMESTAMP WHERE id=?";
        String q_delete = "DELETE FROM std_8 WHERE id=?";

        db_connection db = new db_connection();
        Connection con = db.getCon();

        try {

            if ("Update".equals(student_btn)) {

                PreparedStatement ps = con.prepareStatement(q_update);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, mobile);
                ps.setString(4, gender);
                ps.setString(5, standard);
                ps.setString(6, adderess);
                ps.setString(7, id);

                ps.executeUpdate();

                HttpSession hss = request.getSession(true);
                hss.setAttribute("email", email);

                response.sendRedirect("student_list_std_8.jsp?msg=updated");

            }
            else if("Delete".equals(student_btn)){
                
                PreparedStatement ps = con.prepareStatement(q_delete);
                ps.setString(1, id);
                
                ps.executeUpdate();
                
                HttpSession hss = request.getSession(true);
                hss.setAttribute("email", email);
                response.sendRedirect("student_list_std_8.jsp?msg=deleted");
                
            }

        } catch (SQLException ex) {
            Logger.getLogger(staff_update_std_8.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
