package Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import java.sql.*;
import db_connection.db_connection;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class contact_msg_servlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
     
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String msg = request.getParameter("msg");
        
        ///qurey
        String q = "INSERT INTO contact_msg(name ,email ,msg ,time) values(?, ? , ?, CURRENT_TIMESTAMP)";
        
        //dbconnetion variables
        Connection con =null;
        PreparedStatement ps = null ;
        
        //connection
        db_connection db = new db_connection();
        con = db.getCon();
        
        try {
            ps = con.prepareStatement(q);
            
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, msg);
            
            ps.executeUpdate();
            
            //redirecting user to conatct page
            response.sendRedirect("contact.jsp");
            
        } catch (SQLException ex) {
            Logger.getLogger(contact_msg_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }finally{
            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(contact_msg_servlet.class.getName()).log(Level.SEVERE, null, ex);
            }
        }
    }

    
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
