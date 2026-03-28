package com.danpss.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class RoleRedirectServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String role = request.getParameter("role");

        HttpSession session = request.getSession();
        session.setAttribute("username", username);
        session.setAttribute("role", role);

        if ("student".equals(role)) {
            response.sendRedirect("student_dashboard.jsp");
        } else if ("alumni".equals(role)) {
            response.sendRedirect("alumni_dashboard.jsp");
        } else if ("placement".equals(role)) {
            response.sendRedirect("placement_dashboard.jsp");
        } else {
            response.sendRedirect("login.html");
        }
    }
}