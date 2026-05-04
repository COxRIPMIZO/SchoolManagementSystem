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

public class SignUp_For_Other_Standard extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        PrintWriter out = response.getWriter();

        //getting value from user
        String student_name = request.getParameter("student_name");
        String student_email = request.getParameter("student_email");
        String student_password = request.getParameter("student_password");
        String student_mobile = request.getParameter("student_mobile");
        String student_date = request.getParameter("student_date");
        String student_gender = request.getParameter("student_gender");
        String student_std = request.getParameter("student_std");
        String student_address = null;

        //database qureies 
        String main_q = "INSERT INTO other_standard(name , email , password , mobile , date , gender , standard , address , time) values(? , ? , ? , ? ,? , ? , ? , ? , CURRENT_TIMESTAMP)";
        String cheking_q = "SELECT email FROM other_standard where email = ?";

        //database variables 
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        //while loop integer
        int count = 0;

        //db Connection 
        db_connection db = new db_connection();
        con = db.getCon();

        //cheking whether eamail is present in databse or not
        try {

            //for cheking the email in db
            ps = con.prepareStatement(cheking_q);
            
            ps.setString(1, student_email);
            
            rs = ps.executeQuery();
            
            while (rs.next()) {
                
                count++;
                
            }
            if (count > 0) {
                
                out.print(student_email + " is already Present...");
                
            } else {

                //for inserting values
                ps = con.prepareStatement(main_q);

                //inserting user value
                ps.setString(1, student_name);
                ps.setString(2, student_email);
                ps.setString(3, student_password);
                ps.setString(4, student_mobile);
                ps.setString(5, student_date);
                ps.setString(6, student_gender);
                ps.setString(7, student_std);
                ps.setString(8, student_address);

                //executing quries
                ps.executeUpdate();

//                //print msg 
//                out.print("Inserted Succesfully...");
//                out.print("Inserted Succesfully...");
                response.sendRedirect("Other_Standrd_Home_Page.jsp");
                
            }
            
        } catch (SQLException ex) {
            Logger.getLogger(SignUp_For_Other_Standard.class.getName()).log(Level.SEVERE, null, ex);
        } finally {
            
            try {

                //closing databse
                con.close();
                ps.close();
                rs.close();
            } catch (SQLException ex) {
                Logger.getLogger(SignUp_For_Other_Standard.class.getName()).log(Level.SEVERE, null, ex);
            }
            
        }
        
    }
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }
    
}
