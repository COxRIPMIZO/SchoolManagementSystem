package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class std_10_content_servlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String q = request.getParameter("question");
        String a = request.getParameter("answer_a");
        String b = request.getParameter("answer_b");
        String c = request.getParameter("answer_c");
        String d = request.getParameter("answer_d");
        String correct_answer = request.getParameter("correct_answer");
        String query ="insert into std_10_quiz(question,answer_a,answer_b,answer_c,answer_d,correct_answer,time) values(?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP) ";
        
        db_connection db = new db_connection();
        Connection con = db.getCon();
        
        try {
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1,q);
            ps.setString(2, a);
            ps.setString(3, b);
            ps.setString(4,c);
            ps.setString(5, d);
            ps.setString(6, correct_answer);
            ps.executeUpdate();
            
            response.sendRedirect("std_10_content.jsp?msg=okk");
            
        } catch (SQLException ex) {
            Logger.getLogger(std_10_content_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
