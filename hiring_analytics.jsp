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
    <title>Hiring Analytics - DANPSS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.html">DANPSS</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="dashboard.jsp">Dashboard</a>
            <a class="nav-link" href="hiring_analytics.jsp">Hiring Analytics</a>
            <a class="nav-link" href="view_jobs.jsp">View Jobs</a>
            <a class="nav-link" href="view_applications.jsp">Applications</a>
            <a class="nav-link" href="recommendations.jsp">Recommendations</a>
            <a class="nav-link" href="LogOutServlet">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5 fade-in">

    <div class="welcome-banner placement-banner p-4 mb-4">
        <h2 class="mb-2"><i class="bi bi-building-fill-check me-2"></i>Hiring Analytics</h2>
        <p class="mb-1">Welcome, <strong><%= user %></strong></p>
        <p class="mb-0">Analyze top hiring companies and application volume by job.</p>
    </div>

    <div class="row">
        <div class="col-md-6 mb-4">
            <div class="card p-4 shadow h-100">
                <h4 class="mb-3"><i class="bi bi-buildings me-2"></i>Top Companies Hiring</h4>
                <table class="table table-bordered table-striped">
                    <thead class="table-dark">
                        <tr>
                            <th>Company</th>
                            <th>Total Jobs</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection con = null;
                            Statement st1 = null;
                            ResultSet rs1 = null;
                            boolean hasCompanyData = false;

                            try{
                                con = DBConnection.getConnection();
                                st1 = con.createStatement();
                                rs1 = st1.executeQuery("SELECT company, COUNT(*) AS total_jobs FROM job GROUP BY company ORDER BY total_jobs DESC");

                                while(rs1.next()){
                                    hasCompanyData = true;
                        %>
                        <tr>
                            <td><%= rs1.getString("company") %></td>
                            <td><%= rs1.getInt("total_jobs") %></td>
                        </tr>
                        <%
                                }

                                if(!hasCompanyData){
                        %>
                        <tr>
                            <td colspan="2" class="text-center text-warning">No job data available</td>
                        </tr>
                        <%
                                }
                            } catch(Exception e){
                        %>
                        <tr>
                            <td colspan="2" class="text-center text-danger">Error: <%= e.getMessage() %></td>
                        </tr>
                        <%
                            } finally {
                                try { if(rs1 != null) rs1.close(); } catch(Exception e) {}
                                try { if(st1 != null) st1.close(); } catch(Exception e) {}
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="col-md-6 mb-4">
            <div class="card p-4 shadow h-100">
                <h4 class="mb-3"><i class="bi bi-bar-chart-line-fill me-2"></i>Applications per Job</h4>
                <table class="table table-bordered table-striped">
                    <thead class="table-dark">
                        <tr>
                            <th>Job Title</th>
                            <th>Company</th>
                            <th>Applications</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Statement st2 = null;
                            ResultSet rs2 = null;
                            boolean hasApplicationData = false;

                            try{
                                st2 = con.createStatement();
                                rs2 = st2.executeQuery(
                                    "SELECT j.title, j.company, COUNT(a.application_id) AS total_applications " +
                                    "FROM job j LEFT JOIN application a ON j.job_id = a.job_id " +
                                    "GROUP BY j.job_id, j.title, j.company " +
                                    "ORDER BY total_applications DESC"
                                );

                                while(rs2.next()){
                                    hasApplicationData = true;
                        %>
                        <tr>
                            <td><%= rs2.getString("title") %></td>
                            <td><%= rs2.getString("company") %></td>
                            <td><%= rs2.getInt("total_applications") %></td>
                        </tr>
                        <%
                                }

                                if(!hasApplicationData){
                        %>
                        <tr>
                            <td colspan="3" class="text-center text-warning">No application data available</td>
                        </tr>
                        <%
                                }
                            } catch(Exception e){
                        %>
                        <tr>
                            <td colspan="3" class="text-center text-danger">Error: <%= e.getMessage() %></td>
                        </tr>
                        <%
                            } finally {
                                try { if(rs2 != null) rs2.close(); } catch(Exception e) {}
                                try { if(st2 != null) st2.close(); } catch(Exception e) {}
                                try { if(con != null) con.close(); } catch(Exception e) {}
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div>

<footer class="footer">
    <p>© 2026 DANPSS | Hiring Analytics</p>
</footer>

</body>
</html>