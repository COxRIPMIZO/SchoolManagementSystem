package Servlet;

//importing database class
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

public class admin_delete_feedback extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        //Using PrinWriter class for displaying things on web page
        PrintWriter out = response.getWriter();

        // define database variables
        Connection con = null;
        PreparedStatement ps = null;

        //delete queiry
        String feedback_delete_q = "DELETE FROM feedback where id = ?";

        //taking user response
        String id = request.getParameter("id");

        //initializing database
        db_connection db = new db_connection();
        con = db.getCon();

        try {

            //excuting command
            ps = con.prepareStatement(feedback_delete_q);

            //giving user value
            ps.setString(1, id);

            //executing the command
            ps.executeUpdate();

            //redirecting admin to same page
            response.sendRedirect("admin_page.jsp");
        } catch (SQLException ex) {
            Logger.getLogger(admin_delete_feedback.class.getName()).log(Level.SEVERE, null, ex);
        } finally {

            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(admin_delete_feedback.class.getName()).log(Level.SEVERE, null, ex);
            }

        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
