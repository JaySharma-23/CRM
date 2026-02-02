
 <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.company.crm.entity.Task" %>

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<style>
    .content {
        margin-left: 240px;
        padding: 30px;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    .card {
        background: #fff;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th, td {
        padding: 12px;
        border-bottom: 1px solid #ddd;
        text-align: left;
    }

    th {
        background: #f5f7ff;
    }
</style>

<div class="content">
    <div class="card">
        <h2>Assigned Tasks</h2>

        <table>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Counsellor</th>
                <th>Status</th>
            </tr>

            <%
                if (tasks != null && !tasks.isEmpty()) {
                    for (Task t : tasks) {
            %>
           <tr>
    <td><%= t.getTitle() %></td>
    <td><%= t.getDescription() %></td>
    <td><%= t.getCounsellor() %></td>
    <td><%= t.getStatus() %></td>
</tr>
           
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="4" style="text-align:center;">No tasks assigned</td>
            </tr>
            <% } %>
        </table>
    </div>
</div>

<jsp:include page="/jsp/common/footer.jsp" />

  
<%--   <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Task" %>

<%
    // Session protection
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Task List</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
        }

        .container {
            width: 90%;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #343a40;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .btn {
            display: inline-block;
            padding: 8px 14px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 15px;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .back {
            margin-top: 20px;
            display: inline-block;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Task List</h2>

    <a class="btn" href="<%=request.getContextPath()%>/jsp/admin/task-add.jsp">
        + Add New Task
    </a>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Assigned Counsellor</th>
            <th>Status</th>
        </tr>

        <%
            if (tasks != null && !tasks.isEmpty()) {
                for (Task t : tasks) {
        %>
        <tr>
            <td><%= t.getId() %></td>
            <td><%= t.getTitle() %></td>
            <td><%= t.getDescription() %></td>

            <!-- ✅ SAFE FIELD (NO ENTITY RELATION) -->
            <td><%= t.getCounsellor() %></td>

            <td><%= t.getStatus() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5" style="text-align:center;">No tasks found</td>
        </tr>
        <%
            }
        %>
    </table>

    <br>

    <a class="back" href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

</body>
</html> --%>
  