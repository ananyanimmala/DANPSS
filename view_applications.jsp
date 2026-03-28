<%@ page import="java.sql.*" %>
<%@ page import="com.danpss.servlet.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Applications - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="navbar">
    <a href="index.html">DANPSS</a>
    <a href="dashboard.jsp">Dashboard</a>
    <a href="alumni_dashboard.jsp">Alumni Dashboard</a>
    <a href="student_profile.html">Student Profile</a>
    <a href="job_post.html">Post Job</a>
    <a href="view_jobs.jsp">View Jobs</a>
    <a href="search_jobs.jsp">Search Jobs</a>
    <a href="view_applications.jsp">Applications</a>
    <a href="recommendations.jsp">Recommendations</a>
    <a href="LogOutServlet">Logout</a>
</div>

    <div class="container mt-5 fade-in">
    <h2 class="text-center mb-4">Student Job Applications</h2>

    <table class="table table-bordered table-striped shadow">
        <thead class="table-dark">
            <tr>
                <th>Application ID</th>
                <th>Student Name</th>
                <th>Student Email</th>
                <th>Job ID</th>
                <th>Job Title</th>
                <th>Applied Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(
                    "SELECT a.application_id, a.student_name, a.student_email, a.job_id, a.applied_date, j.title " +
                    "FROM application a LEFT JOIN job j ON a.job_id = j.job_id " +
                    "ORDER BY a.application_id DESC"
                );

                while(rs.next()){
            %>
            <tr>
                <td><%= rs.getInt("application_id") %></td>
                <td><%= rs.getString("student_name") %></td>
                <td><%= rs.getString("student_email") %></td>
                <td><%= rs.getInt("job_id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getTimestamp("applied_date") %></td>
            </tr>
            <%
                }
                rs.close();
                st.close();
                con.close();
            %>
        </tbody>
    </table>
</div>

</body>
</html>