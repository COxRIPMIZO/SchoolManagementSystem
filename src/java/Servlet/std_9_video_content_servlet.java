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

public class std_9_video_content_servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();

        //teking user value
        String video_name = request.getParameter("video_name");
        String video_url = request.getParameter("video_url");

        //url string
        String base_url = "https://www.youtube.com/embed/";

        //converting video url
        String new_url = video_url.replace("https://youtu.be/", "");

        //Final url
        String main_url = base_url + new_url;
        
        
        //database quries
        Connection con = null;
        PreparedStatement ps = null;

        //database quries
        String q = "INSERT INTO std_9_video_content(video_title , video_url , time) values(? , ? , CURRENT_TIMESTAMP)";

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
             //redierecting user to previous page
             response.sendRedirect("std_9_content.jsp");
            
        } catch (SQLException ex) {
            Logger.getLogger(std_9_video_content_servlet.class.getName()).log(Level.SEVERE, null, ex);
        }finally{
            
            try {
                con.close();
                ps.close();
            } catch (SQLException ex) {
                Logger.getLogger(std_9_video_content_servlet.class.getName()).log(Level.SEVERE, null, ex);
            }
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
