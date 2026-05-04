package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class staff_update_std_10_pdf extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        //database string
        String delete_q = "DELETE FROM std_10_pdf WHERE id = ?";
        String update_q = "UPDATE std_10_pdf set name=? , time=? WHERE id = ?";

        // database variables
        Connection con = null;
        PreparedStatement ps = null;

        //user input
        String name = request.getParameter("pdf_name");
        String time = request.getParameter("pdf_time");
        String id = request.getParameter("id");
        String btns = request.getParameter("btns");

        //db connection
        db_connection db = new db_connection();
        con = db.getCon();

        try {
            if ("Update".equals(btns)) {
                ps = con.prepareStatement(update_q);

                ps.setString(1, name);
                ps.setString(2, time);
                ps.setString(3, id);

                //executing 
                ps.executeUpdate();

                //redirecting
                response.sendRedirect("student_list_std_10.jsp");
                
            } else if ("Delete".equals(btns)) {

                ps = con.prepareStatement(delete_q);

                ps.setString(1, id);

                //executing
                ps.executeUpdate();

                //redirecting
                response.sendRedirect("student_list_std_10.jsp");
                
            }
        } catch (SQLException ex) {
            Logger.getLogger(staff_update_std_10_pdf.class.getName()).log(Level.SEVERE, null, ex);
        } finally {
            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(staff_update_std_10_pdf.class.getName()).log(Level.SEVERE, null, ex);
            }
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
