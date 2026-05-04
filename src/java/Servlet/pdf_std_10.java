package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;


@MultipartConfig
public class pdf_std_10 extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
     
        
        
        PrintWriter out = response.getWriter();
        
        Part part = request.getPart("file");
        String name = part.getSubmittedFileName();
        String q ="insert into std_10_pdf (name, pdf, time) values(?, ?, CURRENT_TIMESTAMP)";
        
        //initialize inputstream
        InputStream ios = part.getInputStream();
        
        //converting binary data into bytes
        
        byte[] bytes = new byte[ios.available()];
        
        ios.read(bytes);
        
        db_connection db = new db_connection();
        Connection con = db.getCon();
        
        try {
            PreparedStatement ps = con.prepareStatement(q);
            ps.setString(1, name);
            ps.setBytes(2, bytes);
            
            ps.executeUpdate();
            
            out.print("inserted into std 10 pdf");
            
        } catch (SQLException ex) {
            Logger.getLogger(pdf_std_10.class.getName()).log(Level.SEVERE, null, ex);
        }
        finally{
            
            try {
                con.close();
            } catch (SQLException ex) {
                Logger.getLogger(pdf_std_10.class.getName()).log(Level.SEVERE, null, ex);
            }
            
        }
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
