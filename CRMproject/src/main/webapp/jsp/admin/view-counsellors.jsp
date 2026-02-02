<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Counsellor" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Counsellors</title>
    <style>
        table {
            border-collapse: collapse;
            width: 70%;
        }
        th, td {
            border: 1px solid #333;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>

<h2>All Counsellors</h2>

<%
    List<Counsellor> counsellors =
            (List<Counsellor>) request.getAttribute("counsellors");

    if (counsellors == null || counsellors.isEmpty()) {
%>
        <p>No counsellors found.</p>
<%
    } else {
%>

<table>
    <tr>
        <th>ID</th>
        <th>Username</th>
    </tr>

<%
    for (Counsellor c : counsellors) {
%>
    <tr>
        <td><%= c.getId() %></td>
        <td><%= c.getUsername() %></td>
    </tr>
<%
    }
%>

</table>

<%
    }
%>

<br>
<a href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
    Back to Dashboard
</a>

</body>
</html>
 --%>
 
 
 <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Counsellor" %>

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Counsellors</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f4f6f8;
        }

        .main {
            margin-left: 240px;
            padding: 30px;
        }

        h2 {
            margin-top: 0;
            color: #333;
        }

        table {
            width: 70%;
            border-collapse: collapse;
            background: #ffffff;
            margin-top: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #667eea;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .empty {
            background: white;
            padding: 20px;
            border-radius: 6px;
            width: 400px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            margin-top: 20px;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #667eea;
        }

        .back:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="main">
    <h2>All Counsellors</h2>

    <%
        List<Counsellor> counsellors =
                (List<Counsellor>) request.getAttribute("counsellors");

        if (counsellors == null || counsellors.isEmpty()) {
    %>
        <div class="empty">
            No counsellors found.
        </div>
    <%
        } else {
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Username</th>
        </tr>

        <%
            for (Counsellor c : counsellors) {
        %>
        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getUsername() %></td>
        </tr>
        <%
            }
        %>
    </table>

    <%
        }
    %>

    <a class="back" href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ⬅ Back to Dashboard
    </a>
</div>

</body>
</html>
 