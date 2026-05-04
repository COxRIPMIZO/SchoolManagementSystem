package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class std_12_video_content_servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
     
        PrintWriter out = response.getWriter();
        
        //getting user value from jsp 
        String video_name = request.getParameter("video_name");
        String video_url = request.getParameter("video_url");
        
        //url String
        String base_url = "https://www.youtube.com/embed/";
        
        //converting user url 
        String new_url = video_url.replace("https://youtu.be/", "");
        
        //final url 
        String main_url = base_url + new_url;
        
         
        //database quries
        Connection con = null;
        PreparedStatement ps = null;

        //database quries
        String q = "INSERT INTO std_12_video_content(video_title , video_url , time) values(? , ? , CURRENT_TIMESTAMP)";

        //initializing databse
        db_connection db = new db_connection();
        con = db.getCon();

        //inserting data
        try {

            ps = con.prepareStatement(q);

            //giving user alue
            ps.setString(1, video_name);
            ps.setString(2, main_url);

            //excute query
            ps.executeUpdate();

            //cheking if data is inserted or not
            //out.print("inserted");
             //redierecting user to previous page
             response.sendRedirect("std_12_content.jsp");
            
        } catch (SQLException ex) {
            Logger.getLogger(std_12_video_content_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }finally{
            
            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(std_12_video_content_servlet.class.getName()).log(Level.SEVERE, null, ex);
            }
        }
       
        
    }

    
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
