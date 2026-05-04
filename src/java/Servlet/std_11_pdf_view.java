package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.OutputStream;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@MultipartConfig
public class std_11_pdf_view extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("pdf_id");
        String name = request.getParameter("pdf_name");
        String q = "SELECT pdf FROM std_11_pdf where id=? and name=?";

        //set content type of page 
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=" + name + " ");

        OutputStream os = response.getOutputStream();

        db_connection db = new db_connection();
        Connection con = db.getCon();
        
        try {
            PreparedStatement ps = con.prepareStatement(q);
            ps.setString(1, id);
            ps.setString(2, name);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                
                os.write(rs.getBytes("pdf"));
                
            }
            
            os.flush();
            os.close();
            
        } catch (SQLException ex) {
            Logger.getLogger(std_11_pdf_view.class.getName()).log(Level.SEVERE, null, ex);
        }
        finally{
            
            try {
                con.close();
            } catch (SQLException ex) {
                Logger.getLogger(std_11_pdf_view.class.getName()).log(Level.SEVERE, null, ex);
            }
            
        }
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
