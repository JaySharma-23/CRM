<%-- <%@ page import="java.util.*, com.company.crm.entity.Student" %>
<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/login.jsp");
        return;
    }

    List<Student> students = (List<Student>) request.getAttribute("students");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>
</head>
<body>

<h2>Students</h2>

<a href="<%=request.getContextPath()%>/jsp/admin/student-add.jsp">Add New Student</a>
<br><br>

<table border="1" cellpadding="10">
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

</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.company.crm.entity.Student" %>

<%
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
    <title>Admin | Students</title>

    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/admin.css">

    <style>
        .content {
            margin-left: 220px;
            padding: 30px;
            font-family: Arial, sans-serif;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
        }

        th {
            background-color: #2c3e50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="content">
    <h2>Student List</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Course</th>
            <th>Phone</th>
            <th>Status</th>
        </tr>

        <%
            if (students != null && !students.isEmpty()) {
                for (Student s : students) {
        %>
        <tr>
            <td><%= s.getId() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getCourse() %></td>
            <td><%= s.getPhone() %></td>
            <td><%= s.getStatus() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5" style="text-align:center;">
                No students found
            </td>
        </tr>
        <% } %>
    </table>

</div>

<jsp:include page="/jsp/common/footer.jsp" />

</body>
</html>
 