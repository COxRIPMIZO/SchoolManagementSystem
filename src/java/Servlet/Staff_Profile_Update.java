package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class Staff_Profile_Update extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
     
        PrintWriter out = response.getWriter();
       
        //user input from jsp
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");
        String gender = request.getParameter("gender");
        String std = request.getParameter("std");
        String subject = request.getParameter("subject");
        String address = request.getParameter("address");
        
        //Database quries
        String q = "UPDATE staff SET name=? , email=? , password=? , mobile=? , gender=? ,standard=? , subject=?, adderess=? WHERE id=?";
        
        //database variable
        Connection con = null;
        PreparedStatement ps = null;
        
        //db connection
        db_connection db =new db_connection();
        con = db.getCon();
           
        
        //try catch block
        try {
            
            ps = con.prepareStatement(q);
            
            //giving use rvalue to query
            ps.setString(1, name);
            ps.setString(2,email);
            ps.setString(3, password);
            ps.setString(4, mobile);
            ps.setString(5, gender);
            ps.setString(6, std);
            ps.setString(7, subject);
            ps.setString(8,address);
            ps.setString(9, id);
            
            //executing 
            ps.executeUpdate();
            
            //redirecting user
            response.sendRedirect("Staff_Profile.jsp");
            
        } catch (SQLException ex) {
            Logger.getLogger(Staff_Profile_Update.class.getName()).log(Level.SEVERE, null, ex);
        }finally{
            
            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(Staff_Profile_Update.class.getName()).log(Level.SEVERE, null, ex);
            }
            
        }
        
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
