<%-- 
 <%
    // Counsellor session validation
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/counsellor-login.jsp");
        return;
    }
%>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-counsellor.jsp" />

<h2>Counsellor Dashboard</h2>

<p>Welcome, <strong><%= session.getAttribute("counsellorUser") %></strong></p>

<hr>

<h3>Counsellor Actions</h3>
<ul>
    <li>
        <a href="<%=request.getContextPath()%>/jsp/counsellor/enquiry.jsp">
            My Enquiries
        </a>
    </li> 

    <li>
        <a href="<%=request.getContextPath()%>/jsp/counsellor/task.jsp">
            My Tasks
        </a>
    </li>

    <li>
        <a href="<%=request.getContextPath()%>/counsellor/events">
            View Events
        </a>
    </li>
</ul>

<hr>

<a href="<%=request.getContextPath()%>/logout">Logout</a>

<a href="<%=request.getContextPath()%>/counsellor/enquiries">
    My Enquiries
</a>


<jsp:include page="/jsp/common/footer.jsp" /> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // Session protection
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/counsellor-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Counsellor Dashboard</title>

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

    .sidebar a:hover {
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
        margin-bottom: 25px;
    }

    .card h3 {
        margin-top: 0;
        color: #333;
    }

    .quick-links a {
        display: inline-block;
        margin: 10px 15px 0 0;
        padding: 10px 18px;
        background: linear-gradient(135deg, #6a7cff, #8e5fd6);
        color: white;
        text-decoration: none;
        border-radius: 5px;
        font-size: 14px;
    }

    .quick-links a:hover {
        opacity: 0.9;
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
        <a href="<%=request.getContextPath()%>/counsellor/tasks">My Tasks</a>
        <a href="<%=request.getContextPath()%>/counsellor/events">Events</a>
        <a href="${pageContext.request.contextPath}/profile-settings">profile settings</a>
        <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>

    <!-- CONTENT -->
    <div class="content">

        <div class="card">
            <h3>Counsellor Dashboard</h3>
            <p>
                Welcome back,
                <strong><%= session.getAttribute("counsellorUser") %></strong>.
                You can manage your enquiries, tasks, and events from here.
            </p>
        </div>

        <div class="card">
            <h3>Quick Actions</h3>
            <div class="quick-links">
                <a href="<%=request.getContextPath()%>/counsellor/enquiries">View My Enquiries</a>
                <a href="<%=request.getContextPath()%>/counsellor/tasks">View My Tasks</a>
                <a href="<%=request.getContextPath()%>/counsellor/events">View Events</a>
            </div>
        </div>

    </div>
</div>

</body>
</html>

 