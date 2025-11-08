package com.hospital.hospitalmanagement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;



@WebServlet("/register")  // URL mapping for the servlet
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Read data from registration form
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            // Basic validation (can add more)
            if (name == null || email == null || password == null ||
                    name.isEmpty() || email.isEmpty() || password.isEmpty()) {
                out.println("<h2>All fields are required!</h2>");
                out.println("<a href='register.jsp'>Go Back</a>");
                return;
            }

            // For now, just display the registration info (later connect to MySQL)
            out.println("<h2>Registration Successful!</h2>");
            out.println("<p>Name: " + name + "</p>");
            out.println("<p>Email: " + email + "</p>");
            out.println("<a href='login.jsp'>Go to Login</a>");

        } finally {
            out.close();
        }
    }

    // Optional: handle GET requests (redirect to register page)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}

