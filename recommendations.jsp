<%@ page import="java.sql.*" %>
<%@ page import="com.danpss.servlet.DBConnection" %>
<%@ page import="com.danpss.servlet.RecommendationEngine" %>
<%@ page session="true" %>
<%
String user = (String) session.getAttribute("username");
String role = (String) session.getAttribute("role");

if(user == null){
    response.sendRedirect("login.html");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Recommended Jobs - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.html">DANPSS</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="dashboard.jsp">Dashboard</a>
            <a class="nav-link" href="student_dashboard.jsp">Student Dashboard</a>
            <a class="nav-link" href="view_jobs.jsp">View Jobs</a>
            <a class="nav-link" href="search_jobs.jsp">Search Jobs</a>
            <a class="nav-link" href="recommendations.jsp">Recommendations</a>
            <a class="nav-link" href="LogOutServlet">Logout</a>
        </div>
    </div>
</nav>

    <div class="container mt-5 fade-in">
    <h2 class="text-center mb-3">Recommended Jobs</h2>
    <h5 class="text-end text-primary">Welcome, <%= user %></h5>

    <div class="card p-4 shadow">
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Student Name</th>
                    <th>Department</th>
                    <th>Skills</th>
                    <th>CGPA</th>
                    <th>Recommended Job</th>
                    <th>Company</th>
                    <th>Description</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection con = null;
                    Statement studentStmt = null;
                    Statement jobStmt = null;
                    ResultSet studentRs = null;
                    ResultSet jobRs = null;

                    boolean hasData = false;

                    try {
                        con = DBConnection.getConnection();

                        if(con == null){
                %>
                            <tr>
                                <td colspan="7" class="text-center text-danger">Database connection failed</td>
                            </tr>
                <%
                        } else {
                            studentStmt = con.createStatement();
                            studentRs = studentStmt.executeQuery("SELECT * FROM student");

                            while(studentRs.next()) {
                                String studentName = studentRs.getString("name");
                                String department = studentRs.getString("department");
                                int graduationYear = studentRs.getInt("graduation_year");
                                String skills = studentRs.getString("skills");
                                double cgpa = 0.0;

                                try {
                                    cgpa = studentRs.getDouble("cgpa");
                                } catch(Exception ex) {
                                    cgpa = 0.0;
                                }

                                jobStmt = con.createStatement();
                                jobRs = jobStmt.executeQuery("SELECT * FROM job");

                                while(jobRs.next()) {
                                    String jobTitle = jobRs.getString("title");
                                    String company = jobRs.getString("company");
                                    String description = jobRs.getString("description");

                                    boolean recommended = RecommendationEngine.isRecommended(
                                        department,
                                        graduationYear,
                                        skills,
                                        cgpa,
                                        jobTitle,
                                        description
                                    );

                                    if(recommended){
                                        hasData = true;
                %>
                                        <tr>
                                            <td><%= studentName %></td>
                                            <td><%= department %></td>
                                            <td><%= skills %></td>
                                            <td><%= cgpa %></td>
                                            <td><%= jobTitle %></td>
                                            <td><%= company %></td>
                                            <td><%= description %></td>
                                        </tr>
                <%
                                    }
                                }

                                if(jobRs != null) jobRs.close();
                                if(jobStmt != null) jobStmt.close();
                            }

                            if(!hasData){
                %>
                                <tr>
                                    <td colspan="7" class="text-center text-warning">
                                        No recommendations found. Add matching student skills, CGPA, and job data.
                                    </td>
                                </tr>
                <%
                            }
                        }
                    } catch(Exception e){
                %>
                        <tr>
                            <td colspan="7" class="text-center text-danger">
                                Error: <%= e.getMessage() %>
                            </td>
                        </tr>
                <%
                    } finally {
                        try { if(studentRs != null) studentRs.close(); } catch(Exception e) {}
                        try { if(studentStmt != null) studentStmt.close(); } catch(Exception e) {}
                        try { if(con != null) con.close(); } catch(Exception e) {}
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

<footer class="footer">
    <p>© 2026 DANPSS | Recommendations</p>
</footer>

</body>
</html>