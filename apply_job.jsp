<!DOCTYPE html>
<html>
<head>
    <title>Apply for Job - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="navbar">
    <a href="index.html">DANPSS</a>
    <a href="dashboard.jsp">Dashboard</a>
    <a href="student_profile.html">Student Profile</a>
    <a href="view_jobs.jsp">View Jobs</a>
    <a href="search_jobs.jsp">Search Jobs</a>
    <a href="view_applications.jsp">Applications</a>
    <a href="recommendations.jsp">Recommendations</a>
    <a href="LogOutServlet">Logout</a>
</div>

    <div class="container mt-5 fade-in">
    <div class="card p-4 shadow">
        <h2 class="text-center mb-4">Apply for Job</h2>

        <form action="ApplyJobServlet" method="post">

            <div class="mb-3">
                <label>Student Name</label>
                <input type="text" name="student_name" class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Student Email</label>
                <input type="email" name="student_email" class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Job ID</label>
                <input type="number" name="job_id" class="form-control" value="<%= request.getParameter("job_id") != null ? request.getParameter("job_id") : "" %>" readonly required>
            </div>

            <button type="submit" class="btn btn-primary">Apply Now</button>

        </form>
    </div>
</div>

</body>
</html>