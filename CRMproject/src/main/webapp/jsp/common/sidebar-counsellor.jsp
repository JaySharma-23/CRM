<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>
    .sidebar {
        position: fixed;
        top: 60px;
        left: 0;
        width: 220px;
        height: calc(100vh - 60px);
        background: #ffffff;
        border-right: 1px solid #e5e7eb;
        padding-top: 20px;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    .sidebar h3 {
        margin: 0 20px 15px;
        font-size: 16px;
        color: #555;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .sidebar ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .sidebar ul li {
        margin-bottom: 5px;
    }

    .sidebar ul li a {
        display: block;
        padding: 12px 20px;
        color: #333;
        text-decoration: none;
        font-size: 15px;
        border-left: 4px solid transparent;
        transition: all 0.2s ease;
    }

    .sidebar ul li a:hover {
        background-color: #eef1ff;
        color: #6c7cff;
        border-left-color: #6c7cff;
    }

    .sidebar ul li a.active {
        background-color: #eef1ff;
        color: #6c7cff;
        font-weight: 600;
        border-left-color: #6c7cff;
    }

    .sidebar .logout {
        margin-top: 30px;
        border-top: 1px solid #eee;
        padding-top: 10px;
    }
</style>

<div class="sidebar">
    <h3>Counsellor Menu</h3>

    <ul>
        <li>
            <a href="<%=request.getContextPath()%>/jsp/counsellor/dashboard.jsp">
                Dashboard
            </a>
        </li>

        <li>
            <a href="<%=request.getContextPath()%>/jsp/counsellor/enquiry.jsp">
                My Enquiries
            </a>
        </li>

        <li>
            <a href="<%=request.getContextPath()%>/counsellor/tasks">
                My Tasks
            </a>
        </li>

        <li>
            <a href="<%=request.getContextPath()%>/counsellor/events">
                Events
            </a>
        </li>
<li><a href="${pageContext.request.contextPath}/profile-settings">
    Profile Settings
</a>
</li>
        <li class="logout">
            <%-- <a href="<%=request.getContextPath()%>/logout"> --%>
            <a href="<%=request.getContextPath()%>/logout">Logout</a>
            
                Logout
            </a>
        </li>
    </ul>
</div>
