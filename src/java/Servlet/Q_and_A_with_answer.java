package Servlet;

//importing javax.servlet.http.httpSession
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

public class Q_and_A_with_answer extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
     
        //Displaying msg
        PrintWriter out = response.getWriter();
        
        //Getting Session of User
        HttpSession hs = request.getSession(false);
        String email = (String)hs.getAttribute("email");
        
        //getting user input from jsp
        String id = request.getParameter("Q_and_A_id");
        String question_user_email = request.getParameter("question_user_email");
        String question_time = request.getParameter("question_time");
        String user_question = request.getParameter("user_question");
        String answer = request.getParameter("user_answer");
        
        //initializing database variables
        Connection con = null;
        PreparedStatement ps = null;
        
        //Database querys
        String update_question = "INSERT INTO q_and_a_with_answer(question, question_user_email, question_time, answer, answer_user_email, answer_time, question_id) values(?, ?, ?, ?, ?, CURRENT_TIMESTAMP, ?)";
        
        //DataBase Connection
        db_connection db = new db_connection();
        con = db.getCon();
        
        //executing loop or statement
        try {
            //database query
            ps = con.prepareStatement(update_question);
            
            //giving user input
            ps.setString(1, user_question);
            ps.setString(2, question_user_email);
            ps.setString(3, question_time);
            ps.setString(4, answer);
            ps.setString(5, email);
            ps.setString(6, id);
            
            //executing update or statement
            ps.executeUpdate();
            
            //redirecting user 
            response.sendRedirect("Q_and_A.jsp?answer_msg=answer_added");
            
        } catch (SQLException ex) {
            Logger.getLogger(Q_and_A_with_answer.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
