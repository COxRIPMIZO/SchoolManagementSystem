package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.MultipartConfig;
import java.io.OutputStream;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;

@MultipartConfig
public class std_10_pdf_view extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("pdf_id");
        String name = request.getParameter("pdf_name");

        //quires
        String q = "select * from std_10_pdf where id=? and name=?";

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename =" + name + "");

        OutputStream os = response.getOutputStream();

        db_connection db = new db_connection();
        Connection con = db.getCon();

        try {
            PreparedStatement ps = con.prepareStatement(q);
            ps.setString(1, id);
            ps.setString(2, name);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {

                os.write(rs.getBytes("pdf"));

            }

            os.flush();
            os.close();

        } catch (SQLException ex) {
            Logger.getLogger(std_10_pdf_view.class.getName()).log(Level.SEVERE, null, ex);
        } finally {

            try {
                con.close();
            } catch (SQLException ex) {
                Logger.getLogger(std_10_pdf_view.class.getName()).log(Level.SEVERE, null, ex);
            }

        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
