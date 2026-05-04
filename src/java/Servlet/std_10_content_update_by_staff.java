package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class std_10_content_update_by_staff extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();
        String btn = request.getParameter("quiz_btn");
        String id = request.getParameter("id");
        String q = request.getParameter("question");
        String a = request.getParameter("answer_a");
        String b = request.getParameter("answer_b");
        String c = request.getParameter("answer_c");
        String d = request.getParameter("answer_d");
        String correct_answer = request.getParameter("correct_answer");

        //update and delete queries
        String update_q = "update std_10_quiz set question=?, answer_a=?, answer_b=?, answer_c=?, answer_d=?, correct_answer=?, time=CURRENT_TIMESTAMP where id=?";
        String delete_q = "delete from std_10_quiz where id=?";

        db_connection db = new db_connection();
        Connection con = db.getCon();

        try {

            if ("Update".equals(btn)) {
                PreparedStatement ps = con.prepareStatement(update_q);
                ps.setString(1, q);
                ps.setString(2, a);
                ps.setString(3, b);
                ps.setString(4, c);
                ps.setString(5, d);
                ps.setString(6, correct_answer);
                ps.setString(7, id);

                ps.executeUpdate();

                HttpSession hss = request.getSession(true);
                hss.setAttribute("id", id);

                response.sendRedirect("student_list_std_10.jsp?msg=mcq_updated");
            } else if ("Delete".equals(btn)) {

                PreparedStatement ps = con.prepareStatement(delete_q);
                ps.setString(1, id);

                ps.executeUpdate();

                HttpSession hss = request.getSession(true);
                hss.setAttribute("id", id);
                response.sendRedirect("student_list_std_10.jsp?msg=mcq_deleted");

            }

        } catch (SQLException ex) {
            Logger.getLogger(std_10_content_update_by_staff.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
