package Servlet;

//importing java.sql;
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

public class admin_delete_Q_and_A_data extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();

        //database variables initialization
        Connection con = null;
        PreparedStatement ps = null;

        //delete quries
        String delete_question = "DELETE FROM q_and_a_with_answer where id = ?";

        //taking user input from jsp
        String id = request.getParameter("id");

        //conneting databaSe
        db_connection db = new db_connection();
        con = db.getCon();

        //executing statement or loop
        try {
            ps = con.prepareStatement(delete_question);

            //giving user input
            ps.setString(1, id);

            //executing statement
            ps.executeUpdate();

            response.sendRedirect("admin_page.jsp");

        } catch (SQLException ex) {
            Logger.getLogger(admin_delete_Q_and_A_data.class.getName()).log(Level.SEVERE, null, ex);
        } finally {
            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(admin_delete_Q_and_A_data.class.getName()).log(Level.SEVERE, null, ex);
            }

        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
