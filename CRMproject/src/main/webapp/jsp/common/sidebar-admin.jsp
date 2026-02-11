<%-- 

<%@ page contentType="text/html; charset=UTF-8" %>

<style>
    .sidebar {
        width: 220px;
        height: 100vh;
        background: #2d3748;
        color: white;
        position: fixed;
        top: 0;
        left: 0;
        padding-top: 20px;
    }

    .sidebar h3 {
        text-align: center;
        margin-bottom: 30px;
        font-weight: normal;
    }

    .sidebar a {
        display: block;
        padding: 12px 20px;
        color: #cbd5e0;
        text-decoration: none;
        font-size: 15px;
    }

    .sidebar a:hover {
        background: #4a5568;
        color: white;
    }

    .logout {
        position: absolute;
        bottom: 20px;
        width: 100%;
    }
</style>

<div class="sidebar">
    <h3>ADMIN PANEL</h3>

    <a href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">Dashboard</a>
    <a href="<%=request.getContextPath()%>/jsp/admin/create-counsellor.jsp">Counsellor</a>
    <a href="<%=request.getContextPath()%>/jsp/admin/enquiry-list.jsp">Enquiries</a>
    <a href="<%=request.getContextPath()%>/jsp/admin/student-list.jsp">Students</a>
    <a href="<%=request.getContextPath()%>/admin/reports?type=students">Reports</a>

    <div class="logout">
        <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>
</div>
 --%>
 
 <%@ page contentType="text/html; charset=UTF-8" %>

<style>
    .sidebar {
        width: 220px;
        height: 100vh;
        background: #2d3748;
        color: white;
        position: fixed;
        top: 0;
        left: 0;

        display: flex;
        flex-direction: column;
    }

    /* Scrollable menu area */
    .sidebar-menu {
        flex: 1;
        overflow-y: auto;
        padding-top: 20px;
    }

    /* Minimal scrollbar */
    .sidebar-menu::-webkit-scrollbar {
        width: 4px;
    }

    .sidebar-menu::-webkit-scrollbar-thumb {
        background-color: rgba(255,255,255,0.25);
        border-radius: 10px;
    }

    .sidebar-menu {
        scrollbar-width: thin;
        scrollbar-color: rgba(255,255,255,0.25) transparent;
    }

    .sidebar h3 {
        text-align: center;
        margin-bottom: 25px;
        font-weight: normal;
        letter-spacing: 1px;
    }

    .sidebar a {
        display: block;
        padding: 14px 22px;
        color: #e2e8f0;
        text-decoration: none;
        font-size: 15px;
        transition: background 0.2s ease;
    }

    .sidebar a:hover {
        background: #4a5568;
        color: #ffffff;
    }

    /* Fixed logout */
    .logout {
        border-top: 1px solid #4a5568;
        padding: 12px 0;
    }

    .logout a {
        color: #f56565;
        font-weight: bold;
    }

    .logout a:hover {
        background: #742a2a;
        color: white;
    }
</style>

<div class="sidebar">

    <div class="sidebar-menu">
        <h3>ADMIN PANEL</h3>

        <a href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">Dashboard</a>
        <a href="<%=request.getContextPath()%>/jsp/admin/create-counsellor.jsp">Counsellor</a>
        <a href="<%=request.getContextPath()%>/admin/enquiries">Enquiries</a>
        <a href="<%=request.getContextPath()%>/admin/students">Students</a>
        <a href="<%=request.getContextPath()%>/admin/tasks">Tasks</a>
        <a href="<%=request.getContextPath()%>/admin/events">Events</a>
        <a href="<%=request.getContextPath()%>/admin/reports?type=students">Reports</a>
    	<a href="<%=request.getContextPath()%>/sms" >SMS</a>
		<a href="${pageContext.request.contextPath}/profile-settings">
    Profile Settings
</a>
		
    </div>

    <div class="logout">
        <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>

</div>
  