package Servlet;

import db_connection.db_connection;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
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
public class admission extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //for  printing on web pages 
        PrintWriter out = response.getWriter();

        //getting values from jsp page
        String admission_student_name = request.getParameter("admission_student_name");
        String admission_student_email = request.getParameter("admission_student_email");
        String admission_student_password = request.getParameter("admission_student_password");
        String admission_student_mobile = request.getParameter("admission_student_mobile");
        String admission_student_address = request.getParameter("admission_student_address");
        String admission_student_date = request.getParameter("admission_student_date");
        String admission_student_gender = request.getParameter("admission_student_gender");
        String admission_student_std = request.getParameter("admission_student_std");

        //getting pdf file from jsp page
        Part admission_result = request.getPart("admission_result");
        Part admission_image = request.getPart("admission_image_pdf");
        Part admission_sign = request.getPart("admission_sign_pdf");

        //getting name of submitted file
        String admission_result_filename = admission_result.getSubmittedFileName();
        String admission_image_pdf = admission_image.getSubmittedFileName();
        String admission_sign_pdf = admission_sign.getSubmittedFileName();
        String q = "insert into admission_form(name , email , password , phone , address , date , gender , std , student_img_name , student_img , student_result_name , student_result , student_sign_name , student_sign , time) values(?, ? , ? ,?, ? , ? ,?, ? , ?,?, ? , ?,?, ? , CURRENT_TIMESTAMP )";

        out.print(admission_result_filename);
        out.print(admission_image_pdf);
        out.print(admission_sign_pdf);

        //initializing inputstream for all pdf's
        InputStream result_ios = admission_result.getInputStream();
        InputStream img_ios = admission_image.getInputStream();
        InputStream sign_ios = admission_sign.getInputStream();

        // coverting inputstream into bytes
        byte[] result_bytes = new byte[result_ios.available()];
        byte[] img_bytes = new byte[img_ios.available()];
        byte[] sign_bytes = new byte[sign_ios.available()];

        //reading the bytes of ios
        result_ios.read(result_bytes);
        img_ios.read(img_bytes);
        sign_ios.read(sign_bytes);

        //making connection to database
        db_connection db = new db_connection();
        Connection con = db.getCon();

        try {

            //preparing statement
            PreparedStatement ps = con.prepareStatement(q);

            ps.setString(1, admission_student_name);
            ps.setString(2, admission_student_email);
            ps.setString(3, admission_student_password);
            ps.setString(4, admission_student_mobile);
            ps.setString(5, admission_student_address);
            ps.setString(6, admission_student_date);
            ps.setString(7, admission_student_gender);
            ps.setString(8, admission_student_std);
            ps.setString(9, admission_image_pdf);
            ps.setBytes(10, img_bytes);
            ps.setString(11, admission_result_filename);
            ps.setBytes(12, result_bytes);
            ps.setString(13, admission_sign_pdf);
            ps.setBytes(14, sign_bytes);

            //final queiry command
            ps.executeUpdate();

           //closing connection
           con.close();
           
           //making session of user using HttpSession
            HttpSession hs = request.getSession(true);
            hs.setAttribute("name", admission_student_name);
            hs.setAttribute("email", admission_student_email);
            hs.setAttribute("password", admission_student_password);
            
            //redirecting user to ending page of admission
            response.sendRedirect("admission_ending.jsp");

        } catch (SQLException ex) {
            Logger.getLogger(admission.class.getName()).log(Level.SEVERE, null, ex);
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
