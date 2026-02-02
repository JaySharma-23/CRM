<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@ page import="java.util.*, com.company.crm.entity.Task" %>
<%
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath()+"/jsp/auth/login.jsp");
        return;
    }

    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>
<html>
<head><title>My Tasks</title></head>
<body>

<h2>Assigned Tasks</h2>

<table border="1" cellpadding="8">
<tr>
    <th>Title</th>
    <th>Description</th>
    <th>Status</th>
</tr>

<% for (Task t : tasks) { %>
<tr>
    <td><%= t.getTitle() %></td>
    <td><%= t.getDescription() %></td>
    <td><%= t.getStatus() %></td>
</tr>
<% } %>

</table>

</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Task" %>

<%
    // Session protection
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/counsellor-login.jsp");
        return;
    }

    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Assigned Tasks</title>

<style>
    body {
        margin: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f8;
    }

    /* Header */
    .header {
        background: linear-gradient(135deg, #6a7cff, #8e5fd6);
        color: white;
        padding: 15px 25px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .header h2 {
        margin: 0;
        font-size: 20px;
    }

    .header a {
        color: white;
        text-decoration: none;
        font-weight: 600;
        margin-left: 20px;
    }

    /* Layout */
    .container {
        display: flex;
    }

    /* Sidebar */
    .sidebar {
        width: 220px;
        background-color: #ffffff;
        min-height: calc(100vh - 60px);
        border-right: 1px solid #ddd;
    }

    .sidebar h3 {
        text-align: center;
        padding: 15px 0;
        margin: 0;
        background-color: #eef1f7;
        border-bottom: 1px solid #ddd;
    }

    .sidebar a {
        display: block;
        padding: 12px 18px;
        color: #333;
        text-decoration: none;
        border-bottom: 1px solid #f0f0f0;
        font-weight: 500;
    }

    .sidebar a:hover,
    .sidebar a.active {
        background-color: #6a7cff;
        color: white;
    }

    /* Content */
    .content {
        flex: 1;
        padding: 30px;
    }

    .card {
        background: white;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    h3 {
        margin-top: 0;
        color: #333;
    }

    /* Table */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    table th, table td {
        padding: 12px;
        border: 1px solid #ddd;
        text-align: left;
    }

    table th {
        background-color: #6a7cff;
        color: white;
    }

    table tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    .status {
        font-weight: bold;
    }

    .status.Pending {
        color: orange;
    }

    .status.Completed {
        color: green;
    }

    .status.InProgress {
        color: #6a7cff;
    }

    .back-link {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        color: #6a7cff;
        font-weight: 600;
    }
</style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <h2>CRM Counsellor Panel</h2>
    <div>
        Welcome, <strong><%= session.getAttribute("counsellorUser") %></strong>
        <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>
</div>

<!-- MAIN LAYOUT -->
<div class="container">

    <!-- SIDEBAR -->
    <div class="sidebar">
        <h3>Counsellor Menu</h3>
        <a href="<%=request.getContextPath()%>/jsp/counsellor/dashboard.jsp">Dashboard</a>
        <a href="<%=request.getContextPath()%>/counsellor/enquiries">My Enquiries</a>
        <a href="<%=request.getContextPath()%>/counsellor/tasks" class="active">My Tasks</a>
        <a href="<%=request.getContextPath()%>/counsellor/events">Events</a>
        <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>

    <!-- CONTENT -->
    <div class="content">

        <div class="card">
            <h3>Assigned Tasks</h3>

            <%
                if (tasks == null || tasks.isEmpty()) {
            %>
                <p>No tasks assigned.</p>
            <%
                } else {
            %>

            <table>
                <tr>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Status</th>
                </tr>

                <%
                    for (Task t : tasks) {
                %>
                <tr>
                    <td><%= t.getTitle() %></td>
                    <td><%= t.getDescription() %></td>
                    <td class="status <%= t.getStatus() %>">
                        <%= t.getStatus() %>
                    </td>
                </tr>
                <%
                    }
                %>
            </table>

            <%
                }
            %>

            <a class="back-link"
               href="<%=request.getContextPath()%>/jsp/counsellor/dashboard.jsp">
                ← Back to Dashboard
            </a>
        </div>

    </div>
</div>

</body>
</html>
 