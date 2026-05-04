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

public class admin_update_staff extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        String edit_btn = request.getParameter("edit_btn");
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String date = request.getParameter("date");
        String gender = request.getParameter("gender");
        String standard = request.getParameter("standard");
        String subject = request.getParameter("subject");
        String adderess = request.getParameter("adderess");

        try {

            db_connection db = new db_connection();
            Connection con = db.getCon();
//            Statement stmt = con.createStatement(); //mostly used when we use Statement method for inserting data
//            stmt.executeQuery("update staff set gender='"+ gender +"' where id='"+ id +"' ");

            if ("Update INFO".equals(edit_btn)) {

//              Update Quries for updating database
                PreparedStatement ps = con.prepareStatement("update staff set name=?, email=? , mobile=? , date=? , gender=?, standard=?, subject=?, adderess=?, time=CURRENT_TIMESTAMP where id=?");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, mobile);
                ps.setString(4, date);
                ps.setString(5, gender);
                ps.setString(6, standard);
                ps.setString(7, subject);
                ps.setString(8, adderess);
                ps.setString(9, id);
                ps.executeUpdate();

                out.print("info is Updated");
            } else if ("Delet INFO".equals(edit_btn)) {

                // Delete quries for deleting user info from database
                PreparedStatement ps = con.prepareStatement("delete from staff where id=?");
                ps.setString(1, id);
                ps.executeUpdate();

                out.print("Info is Deleted");

            }

        } catch (SQLException ex) {
            Logger.getLogger(admin_update_staff.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
