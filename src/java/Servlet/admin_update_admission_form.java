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

public class admin_update_admission_form extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();
        //------------------------

        //initiallizing variables of database
        Connection con;
        PreparedStatement ps;

        //database quries 
        String std_8 = "INSERT INTO std_8(name,email,password,mobile,date,gender,standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)";
        String std_9 = "INSERT INTO std_9(name,email,password,mobile,date,gender,standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)";
        String std_10 = "INSERT INTO std_10(name,email,password,mobile,date,gender,standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)";
        String std_11 = "INSERT INTO std_11(name,email,password,mobile,date,gender,standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)";
        String std_12 = "INSERT INTO std_12(name,email,password,mobile,date,gender,standard,adderess,time) values(?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)";

        //delete quries
        String delete = "DELETE FROM admission_form where id = ?";

        //taking parameters from jsp 
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String date = request.getParameter("date");
        String gender = request.getParameter("gender");
        String std = request.getParameter("std");
        String edit_btn = request.getParameter("edit_btn");

        //initiallizing database
        db_connection db = new db_connection();
        con = db.getCon();

        //storing data according to std
        if (("Insert INFO").equals(edit_btn)) {

          
            switch (std) {
              //for std 8
                case "Std 8":
                    try {

                    //creating stamement for storing data in database
                    ps = con.prepareStatement(std_8);

                    //giving input value to respected fileds
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, password);
                    ps.setString(4, mobile);
                    ps.setString(5, date);
                    ps.setString(6, gender);
                    ps.setString(7, std);
                    ps.setString(8, address);

                    //executing quriey
                    ps.executeUpdate();

                    response.sendRedirect("admin_page.jsp");

                } catch (SQLException ex) {
                    Logger.getLogger(admin_update_admission_form.class.getName()).log(Level.SEVERE, null, ex);
                    out.print("error In Std 8");
                }
                break;
                //for std 9
                case "Std 9":
                    try {

                    //creating statement for storing data in database
                    ps = con.prepareStatement(std_9);

                    //giving input values to fileds
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, password);
                    ps.setString(4, mobile);
                    ps.setString(5, date);
                    ps.setString(6, gender);
                    ps.setString(7, std);
                    ps.setString(8, address);

                    //executing quriey
                    ps.executeUpdate();

                    response.sendRedirect("admin_page.jsp");

                } catch (SQLException ex) {
                    Logger.getLogger(admin_update_admission_form.class.getName()).log(Level.SEVERE, null, ex);
                    out.print("error In Std 9");
                }
                break;
                //for std 10
                case "Std 10":
                    try {

                    //creating statement for storing data in database
                    ps = con.prepareStatement(std_10);

                    //giving input values to fileds
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, password);
                    ps.setString(4, mobile);
                    ps.setString(5, date);
                    ps.setString(6, gender);
                    ps.setString(7, std);
                    ps.setString(8, address);

                    //executing quriey
                    ps.executeUpdate();

                    response.sendRedirect("admin_page.jsp");

                } catch (SQLException ex) {
                    Logger.getLogger(admin_update_admission_form.class.getName()).log(Level.SEVERE, null, ex);
                    out.print("error In Std 10");
                }
                break;
                //for std 11
                case "Std 11":
                    try {

                    //creating statement for storing data in database
                    ps = con.prepareStatement(std_11);

                    //giving input values to fileds
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, password);
                    ps.setString(4, mobile);
                    ps.setString(5, date);
                    ps.setString(6, gender);
                    ps.setString(7, std);
                    ps.setString(8, address);

                    //executing quriey
                    ps.executeUpdate();

                    response.sendRedirect("admin_page.jsp");

                } catch (SQLException ex) {
                    Logger.getLogger(admin_update_admission_form.class.getName()).log(Level.SEVERE, null, ex);
                    out.print("error In Std 11");
                }
                break;
                //for 12
                case "Std 12":
                    try {

                    //creating statement for storing data in database
                    ps = con.prepareStatement(std_12);

                    //giving input values to fileds
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, password);
                    ps.setString(4, mobile);
                    ps.setString(5, date);
                    ps.setString(6, gender);
                    ps.setString(7, std);
                    ps.setString(8, address);

                    //executing quriey
                    ps.executeUpdate();

                    response.sendRedirect("admin_page.jsp");

                } catch (SQLException ex) {
                    Logger.getLogger(admin_update_admission_form.class.getName()).log(Level.SEVERE, null, ex);
                    out.print("error In Std 12");
                }
                break;
                default:
                    out.print("Data is out of range");
                    break;
            }

        } //for deleting data from admission_form database
        else if (edit_btn.equals("Delete INFO")) {

            try {

                ps = con.prepareStatement(delete);

                //giving argument
                ps.setString(1, id);

                //executing 
                ps.executeUpdate();

                 response.sendRedirect("admin_page.jsp");

            } catch (SQLException ex) {
                Logger.getLogger(admin_update_admission_form.class.getName()).log(Level.SEVERE, null, ex);
            }

        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
