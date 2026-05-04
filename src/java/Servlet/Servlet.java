package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


public class Servlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        PrintWriter out = response.getWriter();
        String name = request.getParameter("student_name");
        String email = request.getParameter("student_email");
        String password = request.getParameter("student_password");
        String mobile = request.getParameter("student_mobile");
        String date = request.getParameter("student_date");
        String gender = request.getParameter("student_gender");
        String standard = request.getParameter("student_std");
          
        String adderess = "";
        int count = 0;

        if (standard == null) {
            
            out.print("Please Fill The Fields Proparly........!!.");
            
        } else switch (standard) {
            case "Std 8":
                try {
                    
                    db_connection db = new db_connection();
                    Connection con = db.getCon();
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("select * from std_8 where email = '" + email + "'");
                    while (rs.next()) {
                        
                        count++;
                    }
                    
                    if (count > 0) {
                        
                        request.setAttribute("email", email);
                        response.sendRedirect("student_signup.jsp?msg=Error");
                        
                    } else {
                        PreparedStatement ps = con.prepareStatement("insert into std_8(name, email, password, mobile, date, gender, standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)");
                        
                        ps.setString(1, name);
                        ps.setString(2, email);
                        ps.setString(3, password);
                        ps.setString(4, mobile);
                        ps.setString(5, date);
                        ps.setString(6, gender);
                        ps.setString(7, standard);
                        ps.setString(8, adderess);
                        
                        ps.executeUpdate();
                        
                        HttpSession hs = request.getSession(true);
                        hs.setAttribute("name", name);
                        hs.setAttribute("email", email);
                        
                        response.sendRedirect("std_8_home_page.jsp");
                        
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(Servlet.class.getName()).log(Level.SEVERE, null, ex);
                }   break;
            case "Std 9":
                try {
                    
                    db_connection db = new db_connection();
                    Connection con = db.getCon();
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("select * from std_9 where email = '" + email + "'");
                    while (rs.next()) {
                        
                        count++;
                    }
                    
                    if (count > 0) {
                        
                        request.setAttribute("email", email);
                        response.sendRedirect("student_signup.jsp?msg=Error");
                        
                    } else {
                        PreparedStatement ps = con.prepareStatement("insert into std_9(name, email, password, mobile, date, gender, standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)");
                        
                        ps.setString(1, name);
                        ps.setString(2, email);
                        ps.setString(3, password);
                        ps.setString(4, mobile);
                        ps.setString(5, date);
                        ps.setString(6, gender);
                        ps.setString(7, standard);
                        ps.setString(8, adderess);
                        
                        ps.executeUpdate();
                        
                        HttpSession hs = request.getSession();
                        hs.setAttribute("name", name);
                        hs.setAttribute("email", email);
                        
                        response.sendRedirect("std_9_home_page.jsp");
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(Servlet.class.getName()).log(Level.SEVERE, null, ex);
                }   break;
            case "Std 10":
                try {
                    
                    db_connection db = new db_connection();
                    Connection con = db.getCon();
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("select * from std_10 where email = '" + email + "'");
                    while (rs.next()) {
                        
                        count++;
                    }
                    
                    if (count > 0) {
                        
                        request.setAttribute("email", email);
                        response.sendRedirect("student_signup.jsp?msg=Error");
                        
                    } else {
                        PreparedStatement ps = con.prepareStatement("insert into std_10(name, email, password, mobile, date, gender, standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)");
                        
                        ps.setString(1, name);
                        ps.setString(2, email);
                        ps.setString(3, password);
                        ps.setString(4, mobile);
                        ps.setString(5, date);
                        ps.setString(6, gender);
                        ps.setString(7, standard);
                        ps.setString(8, adderess);
                        
                        ps.executeUpdate();
                        
                        HttpSession hs = request.getSession();
                        hs.setAttribute("name", name);
                        hs.setAttribute("email", email);
                        response.sendRedirect("std_10_home_page.jsp");
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(Servlet.class.getName()).log(Level.SEVERE, null, ex);
                }   break;
            case "Std 11":
                try {
                    
                    db_connection db = new db_connection();
                    Connection con = db.getCon();
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("select * from std_11 where email = '" + email + "'");
                    while (rs.next()) {
                        
                        count++;
                    }
                    
                    if (count > 0) {
                        
                        request.setAttribute("email", email);
                        response.sendRedirect("student_signup.jsp?msg=Error");
                        
                    } else {
                        PreparedStatement ps = con.prepareStatement("insert into std_11(name, email, password, mobile, date, gender, standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)");
                        
                        ps.setString(1, name);
                        ps.setString(2, email);
                        ps.setString(3, password);
                        ps.setString(4, mobile);
                        ps.setString(5, date);
                        ps.setString(6, gender);
                        ps.setString(7, standard);
                        ps.setString(8, adderess);
                        
                        ps.executeUpdate();
                        
                        HttpSession hs = request.getSession(true);
                        hs.setAttribute("name", name);
                        hs.setAttribute("email", email);
                        response.sendRedirect("std_11_home_page.jsp");
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(Servlet.class.getName()).log(Level.SEVERE, null, ex);
                }   break;
            case "Std 12":
                try {
                    
                    db_connection db = new db_connection();
                    Connection con = db.getCon();
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("select * from std_12 where email = '" + email + "'");
                    while (rs.next()) {
                        
                        count++;
                    }
                    
                    if (count > 0) {
                        
                        request.setAttribute("email", email);
                        response.sendRedirect("student_signup.jsp?msg=Error");
                        
                    } else {
                        PreparedStatement ps = con.prepareStatement("insert into std_12(name, email, password, mobile, date, gender, standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)");
                        
                        ps.setString(1, name);
                        ps.setString(2, email);
                        ps.setString(3, password);
                        ps.setString(4, mobile);
                        ps.setString(5, date);
                        ps.setString(6, gender);
                        ps.setString(7, standard);
                        ps.setString(8, adderess);
                        
                        ps.executeUpdate();
                        
                        HttpSession hs = request.getSession();
                        hs.setAttribute("name",name);
                        hs.setAttribute("email",email);
                        response.sendRedirect("std_12_home_page.jsp");
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(Servlet.class.getName()).log(Level.SEVERE, null, ex);
                }   break;
            default:
                out.print("Please Fill The Fields Proparly!!.");
                break;
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
