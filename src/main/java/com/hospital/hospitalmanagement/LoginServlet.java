package com.hospital.hospitalmanagement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;



@WebServlet("/login")  // URL mapping for the servlet
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Get login form data
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            // Simple hardcoded validation for now (later, connect to database)
            if ("admin".equals(username) && "admin123".equals(password)) {
                out.println("<h2>Login successful! Welcome, " + username + ".</h2>");
                out.println("<a href='index.jsp'>Go to Home</a>");
            } else {
                out.println("<h2>Invalid username or password. Try again!</h2>");
                out.println("<a href='login.jsp'>Go Back</a>");
            }

        } finally {
            out.close();
        }
    }

    // Optional: handle GET requests (redirect to login page)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}
