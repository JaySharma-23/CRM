<%-- 
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.company.crm.entity.Enquiry" %>

<%
    // 🔐 Admin session check
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Enquiry> enquiries = (List<Enquiry>) request.getAttribute("enquiries");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin | Enquiry List</title>

    <style>
        .content {
            margin-left: 220px;
            padding: 20px;
            background: #f4f6f8;
            min-height: 100vh;
        }

        .card {
            background: #fff;
            padding: 20px;
            border-radius: 6px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
        }

        th {
            background: #343a40;
            color: #fff;
        }

        .btn {
            padding: 8px 14px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-right: 10px;
        }

        .btn:hover {
            background: #0056b3;
        }

        .center {
            text-align: center;
        }
    </style>
</head>

<body>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="content">
    <div class="card">

        <h2>Enquiry List</h2>

        <a class="btn" href="<%=request.getContextPath()%>/jsp/admin/enquiry-add.jsp">
            + Add Enquiry
        </a>

        <table>
            <tr>
                <th>ID</th>
                <th>Student Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Course</th>
                <th>Status</th>
            </tr>

            <%
                if (enquiries != null && !enquiries.isEmpty()) {
                    for (Enquiry e : enquiries) {
            %>
            <tr>
                <td><%= e.getId() %></td>
                <td><%= e.getStudentName() %></td>
                <td><%= e.getPhone() %></td>
                <td><%= e.getEmail() %></td>
                <td><%= e.getCourse() %></td>
                <td><%= e.getStatus() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="6" class="center">
                    No enquiries found
                </td>
            </tr>
            <%
                }
            %>
        </table>

    </div>
</div>

</body>
</html>
  --%>
  
  <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.company.crm.entity.Enquiry" %>

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }

    List<Enquiry> enquiries =
        (List<Enquiry>) request.getAttribute("enquiries");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin | Enquiries</title>

    <!-- COMMON ADMIN CSS -->
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/admin.css">

    <style>
        .content {
            margin-left: 220px;
            padding: 30px;
            font-family: Arial, sans-serif;
        }

        h2 {
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            font-size: 14px;
        }

        th {
            background-color: #2c3e50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .btn {
            padding: 6px 10px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .top-actions {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<!-- COMMON HEADER & SIDEBAR -->
<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="content">

    <h2>Enquiry List</h2>

    <div class="top-actions">
        <a class="btn" href="<%=request.getContextPath()%>/jsp/admin/enquiry-add.jsp">
            + Add Enquiry
        </a>

        <a class="btn" href="<%=request.getContextPath()%>/admin/enquiries">
            Refresh
        </a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Course</th>
            <th>Status</th>
        </tr>

        <%
            if (enquiries != null && !enquiries.isEmpty()) {
                for (Enquiry e : enquiries) {
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getStudentName() %></td>
            <td><%= e.getPhone() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= e.getCourse() %></td>
            <td><%= e.getStatus() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="6" style="text-align:center;">No enquiries found</td>
        </tr>
        <% } %>
    </table>

</div>

<jsp:include page="/jsp/common/footer.jsp" />

</body>
</html>
  