package Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class logout extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PrintWriter out = response.getWriter();

        response.sendRedirect("index.jsp");
        HttpSession hs = request.getSession(false);
        String name = (String) hs.getAttribute("email");
        hs.removeAttribute("email");
        out.print(name + " Logout Successfully");
        hs.invalidate();
        out.close();

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
