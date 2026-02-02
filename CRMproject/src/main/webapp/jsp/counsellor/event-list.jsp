
  <%-- 
  <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Event" %>

<%
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/counsellor-login.jsp");
        return;
    }

    List<Event> events = (List<Event>) request.getAttribute("events");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Events</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f4f6f9;
        }

        .main-content {
            margin-left: 240px;
            padding: 30px;
        }

        .card {
            background: #ffffff;
            border-radius: 10px;
            padding: 25px 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            max-width: 900px;
        }

        .card h2 {
            margin-top: 0;
            color: #222;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 12px 14px;
            border-bottom: 1px solid #e0e0e0;
            text-align: left;
        }

        th {
            background-color: #f0f3ff;
            font-weight: 600;
        }

        tr:hover {
            background-color: #f9faff;
        }

        .empty {
            margin-top: 15px;
            padding: 15px;
            background: #f8f9fc;
            border-left: 4px solid #6c7cff;
            border-radius: 6px;
            color: #444;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            color: #6c7cff;
            font-weight: 500;
            text-decoration: none;
        }

        .back:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<!-- TOP HEADER -->
<jsp:include page="/jsp/common/header.jsp" />

<!-- SIDEBAR -->
<jsp:include page="/jsp/common/sidebar-counsellor.jsp" />

<!-- MAIN CONTENT -->
<div class="main-content">

    <div class="card">
        <h2>Upcoming Events</h2>

        <%
            if (events == null || events.isEmpty()) {
        %>
            <div class="empty">No upcoming events.</div>
        <%
            } else {
        %>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Location</th>
                    <th>Date</th>
                </tr>

                <%
                    for (Event e : events) {
                %>
                <tr>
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

        <a class="back" href="<%=request.getContextPath()%>/jsp/counsellor/dashboard.jsp">
            ← Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>
   --%>
   
   <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Event" %>

<%
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/counsellor-login.jsp");
        return;
    }

    List<Event> events = (List<Event>) request.getAttribute("events");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Events</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f4f6f9;
        }

        .main-content {
            margin-left: 240px;
            padding: 30px;
        }

        .card {
            background: #ffffff;
            border-radius: 12px;
            padding: 25px 30px;
            box-shadow: 0 6px 16px rgba(0,0,0,0.08);
            max-width: 1000px;
        }

        .card h2 {
            margin-top: 0;
            margin-bottom: 20px;
            font-size: 22px;
            color: #222;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            padding: 12px;
            background-color: #eef1ff;
            color: #333;
            font-weight: 600;
            border-bottom: 1px solid #ddd;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            color: #444;
        }

        tr:hover {
            background-color: #f9faff;
        }

        .empty {
            padding: 15px;
            background-color: #f8f9fc;
            border-left: 4px solid #6c7cff;
            border-radius: 6px;
            color: #444;
        }

        .back-link {
            display: inline-block;
            margin-top: 18px;
            color: #6c7cff;
            font-weight: 500;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<!-- SAME HEADER AS TASK PAGE -->
<jsp:include page="/jsp/common/header.jsp" />

<!-- SAME SIDEBAR AS TASK PAGE -->
<jsp:include page="/jsp/common/sidebar-counsellor.jsp" />

<div class="main-content">
    <div class="card">
        <h2>Upcoming Events</h2>

        <%
            if (events == null || events.isEmpty()) {
        %>
            <div class="empty">No upcoming events.</div>
        <%
            } else {
        %>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Location</th>
                    <th>Date</th>
                </tr>

                <%
                    for (Event e : events) {
                %>
                <tr>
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

        <a class="back-link"
           href="<%=request.getContextPath()%>/jsp/counsellor/dashboard.jsp">
            ← Back to Dashboard
        </a>
    </div>
</div>

</body>
</html>
   