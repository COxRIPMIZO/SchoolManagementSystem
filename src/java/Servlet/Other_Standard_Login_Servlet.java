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
import javax.servlet.http.HttpSession;

public class Other_Standard_Login_Servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        //getting email and Password from login jsp 
        String email = request.getParameter("student_login_email");
        String password = request.getParameter("student_login_password");
        String std = request.getParameter("student_login_std");

        //initializing databse variables
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;

        //database quries
        String cheking_q = "SELECT * FROM other_standard where email = ? and password = ? and standard= ?";

        //initializing database
        db_connection db = new db_connection();
        con = db.getCon();

        //cheking emails from database
        try {

            ps = con.prepareStatement(cheking_q);

            //giving user values
            ps.setString(1, email);
            ps.setString(2, password);
            ps.setString(3,std);

            //executing quries
            rs = ps.executeQuery();
            
            //cheking email
            while(rs.next()){
                
                count ++;
                
            }
            
            if(count == 1){
                
                HttpSession hs = request.getSession(true);
                hs.setAttribute("email", email);
                
                //redirecting the user
                response.sendRedirect("Other_Standard_Home_Page.jsp");
            }else{
                
                HttpSession hs = request.getSession(true);
                hs.setAttribute("email", email);
                
                //redirecting user
                response.sendRedirect("Others_Standard_SignUp.jsp");
                
            }

        } catch (SQLException ex) {
            Logger.getLogger(Other_Standard_Login_Servlet.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
