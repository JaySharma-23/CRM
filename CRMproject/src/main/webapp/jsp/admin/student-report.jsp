<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.company.crm.entity.Student" %>

<%
    // Session protection
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Student> students =
            (List<Student>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Report</title>

    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            margin-left: 220px; /* sidebar space */
            padding: 30px;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        table {
            border-collapse: collapse;
            width: 90%;
            background-color: #fff;
        }

        th {
            background-color: #007bff;
            color: white;
            padding: 10px;
            text-align: left;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .no-data {
            padding: 15px;
            background: #fff;
            border: 1px solid #ccc;
            width: 50%;
        }

        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 16px;
            background-color: #007bff;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
        }

        .back-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>

<body>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="container">

    <h2>📊 Student Report</h2>

    <% if (students == null || students.isEmpty()) { %>

        <div class="no-data">
            No students found.
        </div>

    <% } else { %>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Course</th>
                <th>Status</th>
            </tr>

            <% for (Student s : students) { %>
                <tr>
                    <td><%= s.getId() %></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getPhone() %></td>
                    <td><%= s.getCourse() %></td>
                    <td><%= s.getStatus() %></td>
                </tr>
            <% } %>

        </table>

    <% } %>

    <a class="back-btn"
       href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ⬅ Back to Dashboard
    </a>

</div>

<jsp:include page="/jsp/common/footer.jsp" />

</body>
</html>
