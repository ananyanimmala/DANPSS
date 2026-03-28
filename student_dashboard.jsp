<%@ page session="true" %>
<%
String user = (String) session.getAttribute("username");
String role = (String) session.getAttribute("role");

if(user == null || role == null || !role.equals("student")){
    response.sendRedirect("login.html");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.html">DANPSS</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="student_dashboard.jsp">Student Dashboard</a>
            <a class="nav-link" href="student_profile.html">My Profile</a>
            <a class="nav-link" href="view_jobs.jsp">View Jobs</a>
            <a class="nav-link" href="search_jobs.jsp">Search Jobs</a>
            <a class="nav-link" href="recommendations.jsp">Recommendations</a>
            <a class="nav-link" href="LogOutServlet">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5 fade-in">
    <div class="welcome-banner student-banner p-4 mb-4">
        <h2 class="mb-2"><i class="bi bi-mortarboard-fill me-2"></i>Student Dashboard</h2>
        <p class="mb-1">Welcome, <strong><%= user %></strong></p>
        <p class="mb-0">Explore jobs, recommendations, and placement opportunities.</p>
    </div>

    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-green text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-person-lines-fill"></i></div>
                <h4>My Profile</h4>
                <p>Create or update your student profile.</p>
                <a href="student_profile.html" class="btn btn-success">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-blue text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-briefcase-fill"></i></div>
                <h4>View Jobs</h4>
                <p>See all posted jobs and internships.</p>
                <a href="view_jobs.jsp" class="btn btn-primary">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-yellow text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-stars"></i></div>
                <h4>Recommendations</h4>
                <p>Check rule-based recommended jobs.</p>
                <a href="recommendations.jsp" class="btn btn-warning">Open</a>
            </div>
        </div>
    </div>
</div>

<footer class="footer">
    <p>© 2026 DANPSS | Student Dashboard</p>
</footer>

</body>
</html>