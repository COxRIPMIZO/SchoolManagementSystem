package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class std_8_content_servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        PrintWriter out = response.getWriter();
        String question = request.getParameter("question");
        String answer_a = request.getParameter("answer_a");
        String answer_b = request.getParameter("answer_b");
        String answer_c = request.getParameter("answer_c");
        String answer_d = request.getParameter("answer_d");
        String correct_answer = request.getParameter("correct_answer");
        try {
            
            
            db_connection db = new db_connection();
            Connection con = db.getCon();
            
            PreparedStatement ps = con.prepareStatement("insert into std_8_quiz(question, answer_a, answer_b, answer_c, answer_d, correct_answer, time) values(?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)");
            
            ps.setString(1, question);
            ps.setString(2, answer_a);
            ps.setString(3, answer_b);
            ps.setString(4, answer_c);
            ps.setString(5, answer_d);
            ps.setString(6, correct_answer);
            
            ps.executeUpdate();
             
           RequestDispatcher rs = request.getRequestDispatcher("std_8_content.jsp?msg=okk");
            rs.forward(request, response);
            
            
            
        } catch (SQLException ex) {
            Logger.getLogger(std_8_content_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
