package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;



@MultipartConfig
public class pdf_std_9 extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
   
        PrintWriter out = response.getWriter();
        
        Part pdf = request.getPart("file");
        String name = pdf.getSubmittedFileName();
        String q ="insert into std_9_pdf (name, pdf, time) values(?, ?, CURRENT_TIMESTAMP)";
        //initializing inputStream
        
        InputStream ios = pdf.getInputStream();
        
        //converting inputstream to bytes
        
        byte[] bytes = new byte[ios.available()];
        
        //storing binary data into bytes
        
        ios.read(bytes);
        
        db_connection db = new db_connection();
        Connection con = db.getCon();
        
        try {
            PreparedStatement ps = con.prepareStatement(q);
            ps.setString(1, name); 
            ps.setBytes(2, bytes);//blob field get dtata in form of bytes
            
            ps.executeUpdate();
            
            out.print("inserted");
            
        } catch (SQLException ex) {
            Logger.getLogger(pdf_std_9.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
