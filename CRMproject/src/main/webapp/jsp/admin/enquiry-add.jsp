<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>


<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath()+"/jsp/auth/login.jsp");
        return;
    }
%>
<html>
<head><title>Add Enquiry</title></head>
<body>

<h2>Add Enquiry</h2>

<form action="<%=request.getContextPath()%>/admin/enquiries" method="post">
    Name: <input type="text" name="studentName" required><br><br>
    Phone: <input type="text" name="phone" required><br><br>
    Email: <input type="email" name="email"><br><br>
    Course: <input type="text" name="course"><br><br>

    <button type="submit">Save Enquiry</button>
</form>

<a href="<%=request.getContextPath()%>/admin/enquiries">View Enquiries</a>

</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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
    <title>Add Enquiry</title>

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

        .card {
            background: #ffffff;
            width: 450px;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #444;
        }

        input {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        button {
            margin-top: 20px;
            padding: 10px;
            width: 100%;
            background-color: #667eea;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background-color: #5563d1;
        }

        .links {
            margin-top: 15px;
        }

        .links a {
            text-decoration: none;
            color: #667eea;
            font-size: 14px;
        }

        .links a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="main">
    <h2>Add New Enquiry</h2>

    <div class="card">
        <form action="<%=request.getContextPath()%>/admin/enquiries" method="post">

            <label>Student Name</label>
            <input type="text" name="studentName" required>

            <label>Phone</label>
            <input type="text" name="phone" required>

            <label>Email</label>
            <input type="email" name="email">

            <label>Course</label>
            <input type="text" name="course">

            <button type="submit">Save Enquiry</button>
        </form>

        <div class="links">
            <a href="<%=request.getContextPath()%>/jsp/admin/enquiry-list.jsp">
                View Enquiries
            </a>
        </div>
    </div>
</div>

</body>
</html>
 