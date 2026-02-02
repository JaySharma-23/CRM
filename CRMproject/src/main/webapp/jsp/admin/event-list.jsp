<%-- 
 <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Event" %>

<%
    // Admin session check
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Event> events = (List<Event>) request.getAttribute("events");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Event Management</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            padding: 30px;
        }

        h2 {
            margin-bottom: 20px;
            color: #333;
        }

        .top-actions {
            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;
            padding: 10px 16px;
            background-color: #4f6bed;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
        }

        .btn:hover {
            background-color: #3b53c7;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #eef1f7;
            font-weight: bold;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        .back-link {
            margin-top: 20px;
            display: inline-block;
            color: #4f6bed;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .empty {
            padding: 20px;
            background-color: #fff3cd;
            border-radius: 5px;
            color: #856404;
        }
    </style>
</head>

<body>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="container">

    <h2>Event Management</h2>

    <div class="top-actions">
        <a class="btn" href="<%=request.getContextPath()%>/jsp/admin/event-add.jsp">
            + Create New Event
        </a>
    </div>

    <%
        if (events == null || events.isEmpty()) {
    %>
        <div class="empty">No events available.</div>
    <%
        } else {
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Location</th>
            <th>Date</th>
        </tr>

        <%
            for (Event e : events) {
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getTitle() %></td>
            <td><%= e.getLocation() %></td>
            <td><%= e.getEventDate() %></td>
        </tr>
        <%
            }
        %>
    </table>

    <%
        }
    %>

    <a class="back-link" href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

<jsp:include page="/jsp/common/footer.jsp" />

</body>
</html>
  --%>
  
  <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Event" %>

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Event> events = (List<Event>) request.getAttribute("events");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Event Management</title>

<style>
body {
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background-color: #f4f6f8;
}

.main {
    margin-left: 240px; /* SAME AS ADMIN DASHBOARD */
    padding: 30px;
}

h2 {
    margin-top: 0;
    color: #333;
}

.top-actions {
    margin-bottom: 20px;
}

.btn {
    display: inline-block;
    padding: 10px 16px;
    background: #667eea;
    color: white;
    text-decoration: none;
    border-radius: 4px;
    font-size: 14px;
}

.btn:hover {
    background: #5a67d8;
}

.card {
    background: white;
    border-radius: 6px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    overflow: hidden;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 14px 16px;
    border-bottom: 1px solid #e0e0e0;
    text-align: left;
}

th {
    background-color: #eef1f7;
    color: #333;
    font-weight: bold;
}

tr:hover {
    background-color: #f9f9f9;
}

.empty {
    padding: 20px;
    background: #fff3cd;
    color: #856404;
    border-radius: 4px;
}

.back-link {
    margin-top: 20px;
    display: inline-block;
    color: #667eea;
    text-decoration: none;
    font-weight: bold;
}

.back-link:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="main">

    <h2>Event Management</h2>

    <div class="top-actions">
        <a class="btn" href="<%=request.getContextPath()%>/jsp/admin/event-add.jsp">
            + Create Event
        </a>
    </div>

    <%
        if (events == null || events.isEmpty()) {
    %>
        <div class="empty">No events available.</div>
    <%
        } else {
    %>

    <div class="card">
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Location</th>
                <th>Date</th>
            </tr>

            <%
                for (Event e : events) {
            %>
            <tr>
                <td><%= e.getId() %></td>
                <td><%= e.getTitle() %></td>
                <td><%= e.getLocation() %></td>
                <td><%= e.getEventDate() %></td>
            </tr>
            <%
                }
            %>
        </table>
    </div>

    <%
        }
    %>

    <a class="back-link" href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
  