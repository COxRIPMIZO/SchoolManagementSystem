package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@MultipartConfig
public class std_8_pdf_view extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("pdf_id");
        String name = request.getParameter("pdf_name");
        String q = "select * from book where id = '" + id + "' and name = '" + name + "'";
        ServletOutputStream sos; //main factor efor displaying pdf or any type of data

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=" + name);
        

        sos = response.getOutputStream(); //for displaying data we use getoutputstream 

        //set content type of page
        //creating connection
        db_connection db = new db_connection();
        Connection con = db.getCon();
        try {

            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery(q);
            while (rs.next()) {

                sos.write(rs.getBytes("pdf"));

            }

            sos.flush();
            sos.close();
        } catch (SQLException ex) {
            Logger.getLogger(std_8_pdf_view.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
