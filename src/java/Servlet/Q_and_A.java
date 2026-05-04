package Servlet;

//importing javax HttpSession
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

public class Q_and_A extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            //for displaying msg
            PrintWriter out = response.getWriter();
            
            //Database variables
            Connection con = null;
            PreparedStatement ps = null;
            
            //database querys
            String q_insert = "INSERT INTO q_and_a(question, question_user_email, question_time) values(?, ?, CURRENT_TIMESTAMP)";
            
            //getting user session
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            
            //Getting user vslues from jsp
            String question = request.getParameter("user_question");
            
            //Database connection 
            db_connection db = new db_connection();
            con = db.getCon();
            
        try {
            //excuting statement or loop
            ps = con.prepareStatement(q_insert);
            
            //giving input values of user
            ps.setString(1, question);
            ps.setString(2, email);
            
            //executing ps
            ps.executeUpdate();
            
           //redirecting user 
           response.sendRedirect("Q_and_A.jsp?msg=question_added");
            
        } catch (SQLException ex) {
            Logger.getLogger(Q_and_A.class.getName()).log(Level.SEVERE, null, ex);
        }
        finally{
                try {
                     con.close();
                     ps.close();
                } catch (SQLException ex) {
                    Logger.getLogger(Q_and_A.class.getName()).log(Level.SEVERE, null, ex);
                }
           
        }
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
