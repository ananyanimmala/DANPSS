package com.danpss.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AlumniRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String graduationYear = request.getParameter("graduation_year");
        String company = request.getParameter("company");
        String jobRole = request.getParameter("job_role");

        try {
            Connection conn = DBConnection.getConnection();

            if (conn == null) {
                out.println("<h2>Database connection failed</h2>");
                return;
            }

            String sql = "INSERT INTO alumni(name,email,graduation_year,company,job_role) VALUES (?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setInt(3, Integer.parseInt(graduationYear));
            ps.setString(4, company);
            ps.setString(5, jobRole);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("alumni_dashboard.html");
            } else {
                out.println("<h2>Registration failed</h2>");
            }

            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
        }
    }
}