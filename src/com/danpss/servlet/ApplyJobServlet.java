package com.danpss.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class ApplyJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String studentName = request.getParameter("student_name");
        String studentEmail = request.getParameter("student_email");
        String jobId = request.getParameter("job_id");

        try {
            Connection conn = DBConnection.getConnection();

            if (conn == null) {
                out.println("<h2>Database connection failed</h2>");
                return;
            }

            if (studentName == null || studentName.trim().equals("") ||
                studentEmail == null || studentEmail.trim().equals("") ||
                jobId == null || jobId.trim().equals("")) {
                out.println("<h2>All fields are required</h2>");
                return;
            }

            String sql = "INSERT INTO application(student_name, student_email, job_id) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, studentName);
            ps.setString(2, studentEmail);
            ps.setInt(3, Integer.parseInt(jobId));

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("apply_success.html");
            } else {
                out.println("<h2>Application failed</h2>");
            }

            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
        }
    }
}