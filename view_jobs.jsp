<%@ page import="java.sql.*" %>
<%@ page import="com.danpss.servlet.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Jobs</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="navbar">
    <a href="index.html">DANPSS</a>
    <a href="dashboard.jsp">Dashboard</a>
    <a href="alumni_dashboard.jsp">Alumni Dashboard</a>
    <a href="job_post.html">Post Job</a>
    <a href="view_jobs.jsp">View Jobs</a>
    <a href="search_jobs.jsp">Search Jobs</a>
    <a href="view_applications.jsp">Applications</a>
    <a href="LogOutServlet">Logout</a>
</div>

    <div class="container mt-5 fade-in">
    <h2 class="text-center mb-4">Job Listings Report</h2>

    <table class="table table-bordered table-striped shadow">
        <thead class="table-dark">
            <tr>
                <th>Job ID</th>
                <th>Title</th>
                <th>Company</th>
                <th>Location</th>
                <th>Salary</th>
                
                <th>Description</th>
            </tr>
        </thead>
       <tbody>
    <%
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM job");

        while(rs.next()){
    %>
    <tr>
        <td><%= rs.getInt("job_id") %></td>
        <td><%= rs.getString("title") %></td>
        <td><%= rs.getString("company") %></td>
        <td><%= rs.getString("location") %></td>
        <td><%= rs.getString("salary") %></td>
        <td><%= rs.getString("description") %></td>
        <td>
            <a href="apply_job.jsp?job_id=<%= rs.getInt("job_id") %>" class="btn btn-sm btn-primary">Apply</a>
        </td>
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