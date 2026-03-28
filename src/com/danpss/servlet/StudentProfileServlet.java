package com.danpss.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class StudentProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String department = request.getParameter("department");
        String year = request.getParameter("year");
        String skills = request.getParameter("skills");
        String cgpa = request.getParameter("cgpa");

        try {
            Connection conn = DBConnection.getConnection();

            if (conn == null) {
                out.println("<h2>Database connection failed</h2>");
                return;
            }

            String sql = "INSERT INTO student(name, email, department, graduation_year, skills, cgpa) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, department);
            ps.setInt(4, Integer.parseInt(year));
            ps.setString(5, skills);
            ps.setDouble(6, Double.parseDouble(cgpa));

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("student_success.html");
            } else {
                out.println("<h2>Student profile creation failed</h2>");
            }

            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
        }
    }
}