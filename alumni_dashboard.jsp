<%@ page session="true" %>
<%
String user = (String) session.getAttribute("username");
String role = (String) session.getAttribute("role");

if(user == null || role == null || !role.equals("alumni")){
    response.sendRedirect("login.html");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Alumni Dashboard - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.html">DANPSS</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="alumni_dashboard.jsp">Alumni Dashboard</a>
            <a class="nav-link" href="alumni_register.html">My Registration</a>
            <a class="nav-link" href="job_post.html">Post Job</a>
            <a class="nav-link" href="view_jobs.jsp">View Jobs</a>
            <a class="nav-link" href="view_applications.jsp">Applications</a>
            <a class="nav-link" href="LogOutServlet">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5 fade-in">
    <div class="welcome-banner alumni-banner p-4 mb-4">
        <h2 class="mb-2"><i class="bi bi-people-fill me-2"></i>Alumni Dashboard</h2>
        <p class="mb-1">Welcome, <strong><%= user %></strong></p>
        <p class="mb-0">Post opportunities and support students through placements.</p>
    </div>

    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-blue text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-briefcase-fill"></i></div>
                <h4>Post Job</h4>
                <p>Share jobs and internships with students.</p>
                <a href="job_post.html" class="btn btn-primary">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-green text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-file-earmark-text-fill"></i></div>
                <h4>View Applications</h4>
                <p>Check all student job applications.</p>
                <a href="view_applications.jsp" class="btn btn-success">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-yellow text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-search"></i></div>
                <h4>View Jobs</h4>
                <p>Browse all jobs currently available on the platform.</p>
                <a href="view_jobs.jsp" class="btn btn-warning">Open</a>
            </div>
        </div>
    </div>
</div>

<footer class="footer">
    <p>© 2026 DANPSS | Alumni Dashboard</p>
</footer>

</body>
</html>