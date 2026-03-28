<%@ page import="java.sql.*" %>
<%@ page import="com.danpss.servlet.DBConnection" %>
<%@ page session="true" %>
<%
String user = (String) session.getAttribute("username");
String role = (String) session.getAttribute("role");

if(user == null || role == null || !role.equals("placement")){
    response.sendRedirect("login.html");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Placement Officer Dashboard - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.html">DANPSS</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="placement_dashboard.jsp">Placement Dashboard</a>
            <a class="nav-link" href="dashboard.jsp">Analytics</a>
            <a class="nav-link" href="view_jobs.jsp">Jobs</a>
            <a class="nav-link" href="view_applications.jsp">Applications</a>
            <a class="nav-link" href="recommendations.jsp">Recommendations</a>
            <a class="nav-link" href="hiring_analytics.jsp">Hiring Analytics</a>
            <a class="nav-link" href="LogOutServlet">Logout</a>
        </div>
    </div>
</nav>

    <div class="container mt-5 fade-in">
    <div class="welcome-banner placement-banner p-4 mb-4">
        <h2 class="mb-2"><i class="bi bi-bar-chart-fill me-2"></i>Placement Officer Dashboard</h2>
        <p class="mb-1">Welcome, <strong><%= user %></strong></p>
        <p class="mb-0">Monitor analytics, jobs, recommendations, and applications.</p>
    </div>

    <div class="row text-center mb-4">
        <%
            Connection con = DBConnection.getConnection();

            Statement st1 = con.createStatement();
            ResultSet rs1 = st1.executeQuery("SELECT COUNT(*) AS total_students FROM student");
            rs1.next();

            Statement st2 = con.createStatement();
            ResultSet rs2 = st2.executeQuery("SELECT COUNT(*) AS total_jobs FROM job");
            rs2.next();

            Statement st3 = con.createStatement();
            ResultSet rs3 = st3.executeQuery("SELECT COUNT(*) AS total_applications FROM application");
            rs3.next();
        %>

        <div class="col-md-4 mb-4">
            <div class="card dashboard-card bg-success text-white">
                <h4><i class="bi bi-person-badge-fill me-2"></i>Total Students</h4>
                <h2><%= rs1.getInt("total_students") %></h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card dashboard-card bg-warning text-dark">
                <h4><i class="bi bi-briefcase-fill me-2"></i>Total Jobs</h4>
                <h2><%= rs2.getInt("total_jobs") %></h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card dashboard-card bg-primary text-white">
                <h4><i class="bi bi-file-earmark-check-fill me-2"></i>Total Applications</h4>
                <h2><%= rs3.getInt("total_applications") %></h2>
            </div>
        </div>

        <%
            rs1.close();
            rs2.close();
            rs3.close();
            st1.close();
            st2.close();
            st3.close();
            con.close();
        %>
    </div>

    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-dark text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-graph-up-arrow"></i></div>
                <h4>Analytics Dashboard</h4>
                <p>View placement analytics and charts.</p>
                <a href="dashboard.jsp" class="btn btn-dark">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-blue text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-journal-text"></i></div>
                <h4>Applications</h4>
                <p>Monitor all student job applications.</p>
                <a href="view_applications.jsp" class="btn btn-primary">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-green text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-stars"></i></div>
                <h4>Recommendations</h4>
                <p>Review rule-based job recommendations.</p>
                <a href="recommendations.jsp" class="btn btn-success">Open</a>
            </div>
        </div>
    </div>
</div>

<footer class="footer">
    <p>© 2026 DANPSS | Placement Officer Dashboard</p>
</footer>

</body>
</html>