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
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;


@MultipartConfig
public class pdf_std_12 extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();
        Part part = request.getPart("file");
        String name = part.getSubmittedFileName();
        String q = "INSERT INTO std_12_pdf (name, pdf, time) values(?, ?, CURRENT_TIMESTAMP)";
        
        //getting inputstream of part or uploaded file
        InputStream is = part.getInputStream();
        
        //converting input stream into byte
        byte[] bytes = new byte[is.available()];
        
        //reading binary data
        is.read(bytes);
        
        //initilizing database
        
        db_connection db = new db_connection();
        Connection con = db.getCon();
        
        try {
            PreparedStatement ps =con.prepareStatement(q);
            ps.setString(1, name);
            ps.setBytes(2, bytes);
            
            ps.executeUpdate();
            
          HttpSession hs = request.getSession();
          hs.setAttribute("name", name);
            response.sendRedirect("std_12_content.jsp?msg=inserted");
            
        } catch (SQLException ex) {
            Logger.getLogger(pdf_std_12.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
