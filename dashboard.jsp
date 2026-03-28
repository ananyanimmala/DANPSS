<%@ page import="java.sql.*" %>
<%@ page import="com.danpss.servlet.DBConnection" %>
<%@ page session="true" %>
<%
String user = (String) session.getAttribute("username");
if(user == null){
    response.sendRedirect("login.html");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>DANPSS Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.html">DANPSS</a>

        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="dashboard.jsp">Dashboard</a>
            <a class="nav-link" href="alumni_dashboard.jsp">Alumni Dashboard</a>
            <a class="nav-link" href="student_dashboard.jsp">Student Dashboard</a>
            <a class="nav-link" href="student_profile.html">Student Profile</a>
            <a class="nav-link" href="job_post.html">Post Job</a>
            <a class="nav-link" href="view_jobs.jsp">View Jobs</a>
            <a class="nav-link" href="search_jobs.jsp">Search Jobs</a>
            <a class="nav-link" href="view_applications.jsp">Applications</a>
            <a class="nav-link" href="recommendations.jsp">Recommendations</a>
            <a class="nav-link" href="hiring_analytics.jsp">Hiring Analytics</a>
            <a class="nav-link" href="LogOSutServlet">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5 fade-in">

    <div class="welcome-banner placement-banner p-4 mb-4">
        <h2 class="mb-2"><i class="bi bi-bar-chart-fill me-2"></i>Placement Analytics Dashboard</h2>
        <p class="mb-1">Welcome, <strong><%= user %></strong></p>
        <p class="mb-0">Monitor alumni, students, jobs, reports, and recommendations in one place.</p>
    </div>

    <%
        Connection con = DBConnection.getConnection();

        Statement st1 = con.createStatement();
        ResultSet rs1 = st1.executeQuery("SELECT COUNT(*) AS total_alumni FROM alumni");
        rs1.next();
        int totalAlumni = rs1.getInt("total_alumni");

        Statement st2 = con.createStatement();
        ResultSet rs2 = st2.executeQuery("SELECT COUNT(*) AS total_students FROM student");
        rs2.next();
        int totalStudents = rs2.getInt("total_students");

        Statement st3 = con.createStatement();
        ResultSet rs3 = st3.executeQuery("SELECT COUNT(*) AS total_jobs FROM job");
        rs3.next();
        int totalJobs = rs3.getInt("total_jobs");
    %>

    <div class="row text-center mb-4">
        <div class="col-md-4 mb-4">
            <div class="card dashboard-card bg-primary text-white">
                <h4><i class="bi bi-people-fill me-2"></i>Total Alumni</h4>
                <h2><%= totalAlumni %></h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card dashboard-card bg-success text-white">
                <h4><i class="bi bi-mortarboard-fill me-2"></i>Total Students</h4>
                <h2><%= totalStudents %></h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card dashboard-card bg-warning text-dark">
                <h4><i class="bi bi-briefcase-fill me-2"></i>Total Jobs</h4>
                <h2><%= totalJobs %></h2>
            </div>
        </div>
    </div>

    <div class="card p-4 shadow mb-5">
        <h4 class="text-center mb-4">Placement Statistics Overview</h4>
        <canvas id="placementChart"></canvas>
    </div>

    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-blue text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-briefcase-fill"></i></div>
                <h4>View Jobs</h4>
                <p>See all jobs and internships available in the system.</p>
                <a href="view_jobs.jsp" class="btn btn-primary">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-green text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-file-earmark-text-fill"></i></div>
                <h4>Applications</h4>
                <p>Monitor student job applications and placement flow.</p>
                <a href="view_applications.jsp" class="btn btn-success">Open</a>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="quick-card quick-card-yellow text-center p-4 h-100">
                <div class="dashboard-icon"><i class="bi bi-stars"></i></div>
                <h4>Recommendations</h4>
                <p>View rule-based recommended jobs for students.</p>
                <a href="recommendations.jsp" class="btn btn-warning">Open</a>
            </div>
        </div>
        
        <div class="col-md-4 mb-4">
    <div class="quick-card quick-card-dark text-center p-4 h-100">
        <div class="dashboard-icon"><i class="bi bi-building-fill-check"></i></div>
        <h4>Hiring Analytics</h4>
        <p>View top companies hiring and applications per job.</p>
        <a href="hiring_analytics.jsp" class="btn btn-dark">Open</a>
    </div>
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

<footer class="footer">
    <p>© 2026 DANPSS | Placement Analytics Dashboard</p>
</footer>

<script>
const ctx = document.getElementById('placementChart').getContext('2d');

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: ['Alumni', 'Students', 'Jobs'],
        datasets: [{
            label: 'Count',
            data: [<%= totalAlumni %>, <%= totalStudents %>, <%= totalJobs %>],
            borderWidth: 1
        }]
    },
    options: {
        responsive: true,
        plugins: {
            legend: {
                display: true
            }
        },
        scales: {
            y: {
                beginAtZero: true
            }
        }
    }
});
</script>

</body>
</html>