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
public class pdf_std_11 extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
      
        PrintWriter out = response.getWriter();
        Part part = request.getPart("file");
        String name =part.getSubmittedFileName(); // it will retrive name of user submitted file name
        String q ="INSERT INTO std_11_pdf (name, pdf,time) values(?, ?, CURRENT_TIMESTAMP)";
        
        InputStream is = part.getInputStream();
        
        //converting binary data in bytes
        byte[] bytes = new byte[is.available()];
        
        //rsding data of bytes
        is.read(bytes);
        
        //initiallize database or connection
        
        db_connection db = new db_connection();
        Connection con = db.getCon();
        
        try {
            PreparedStatement ps = con.prepareStatement(q);
            ps.setString(1, name);
            ps.setBytes(2, bytes);//blob field get data in the form of bytes
            
            ps.executeUpdate();
            
            out.print("Inserted into STD 11 pdf");
            
            response.sendRedirect("std_11_content.jsp?msg=inserted");
            
        } catch (SQLException ex) {
            Logger.getLogger(pdf_std_11.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
