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

public class std_8_content_update_servlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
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
        String update_q = "update std_8_quiz set question=?, answer_a=?, answer_b=?, answer_c=?, answer_d=?, correct_answer=?, time=CURRENT_TIMESTAMP where id=?";
        String delete_q = "delete from std_8_quiz where id=?";
        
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
                
//                out.print("MCQ " + id + " updated Successfully.");
                
                 response.sendRedirect("admin_page.jsp");
            } else if ("Delete".equals(btn)) {
                
                PreparedStatement ps = con.prepareStatement(delete_q);
                ps.setString(1, id);
                
                ps.executeUpdate();

//                out.print("MCQ " + id + " is Deleted Successfully.");
                response.sendRedirect("admin_page.jsp");
                
            }
            
        } catch (SQLException ex) {
            Logger.getLogger(std_8_content_update_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }
    
}
