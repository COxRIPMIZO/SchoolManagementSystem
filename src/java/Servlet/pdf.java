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
public class pdf extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        //geting data of upload file
        final Part filepart = request.getPart("file");
        String name= filepart.getSubmittedFileName();

        //intiallizing input stream for converting pdf in byets
        InputStream pdfFileBytes = null;

        //get the body of pdf
        pdfFileBytes = filepart.getInputStream();

        //converting pdf data in bytes
        final byte[] bytes = new byte[pdfFileBytes.available()];

        pdfFileBytes.read(bytes); //Storing binary data in bytes
        
        //creating database connection
        
        out.print(name);
        
        db_connection db = new db_connection();

        Connection con = db.getCon();
        
        try {
//            Statement stmt = con.createStatement();
            PreparedStatement ps = con.prepareStatement("insert into book(pdf,time,name) values(?,CURRENT_TIMESTAMP,?)");
            ps.setBytes(1, bytes); // storing bytes data in blob filed
            ps.setString(2, name);
            ps.executeUpdate();
            
            out.print("Inserted");
            
        } catch (SQLException ex) {
            Logger.getLogger(pdf.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
