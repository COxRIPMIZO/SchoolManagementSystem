package Servlet;

//imporrting database connectinon class 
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

public class feedback_form extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        //database variables
        Connection con = null;
        PreparedStatement ps = null;

        //getting user session 
        HttpSession hs = request.getSession(false);
        String email = (String) hs.getAttribute("email");

        //getting user input from feedback.jsp
        String user_feedback = request.getParameter("user_feedback");

        //database quries
        String feedback_quiery = "INSERT INTO feedback(email , user_feedback , time) values(? , ? , CURRENT_TIMESTAMP)";

        //Connecting database
        db_connection db = new db_connection();
        con = db.getCon();

        //surrounding statememnt with try catch
        try {
            //preparing database for storing data
            ps = con.prepareStatement(feedback_quiery);

            //getting user input of user
            ps.setString(1, email);
            ps.setString(2, user_feedback);

            //excuting quries
            ps.executeUpdate();

            //cheking response
            out.print("Succefully Reported");
            
            //redirecting user to feedback.jsp page
            response.sendRedirect("feedback.jsp?msg=report");

        } catch (SQLException ex) {
            Logger.getLogger(feedback_form.class.getName()).log(Level.SEVERE, null, ex);
        } finally {
            try {
                con.close();
                ps.close();
                
            } catch (SQLException ex) {
                Logger.getLogger(feedback_form.class.getName()).log(Level.SEVERE, null, ex);
            }
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
