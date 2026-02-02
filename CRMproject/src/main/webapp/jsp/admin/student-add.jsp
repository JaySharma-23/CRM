<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
</head>
<body>

<h2>Add Student</h2>

<form action="<%=request.getContextPath()%>/admin/students" method="post">
    Name: <input type="text" name="name" required /><br><br>
    Email: <input type="email" name="email" required /><br><br>
    Phone: <input type="text" name="phone" required /><br><br>
    Course: <input type="text" name="course" /><br><br>

    <button type="submit">Save Student</button>
</form>

<a href="<%=request.getContextPath()%>/admin/students">View Students</a>

</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>

    <!-- Common Admin CSS -->
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/admin.css">

    <style>
        .form-container {
            background: #ffffff;
            width: 500px;
            padding: 25px;
            border-radius: 6px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        label {
            font-weight: 600;
            display: block;
            margin-top: 15px;
        }

        input {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .btn-group {
            margin-top: 20px;
        }

        .btn-secondary {
            background-color: #6c757d;
        }

        .btn-secondary:hover {
            background-color: #545b62;
        }
    </style>
</head>

<body>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<div class="content">

    <h2>Add New Student</h2>
    <p>Enter student details below</p>

    <div class="form-container">

        <%-- <form action="<%=request.getContextPath()%>/admin/students" method="post"> --%>
        <form action="<%=request.getContextPath()%>/admin/students" method="post">
        

            <label>Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Phone</label>
            <input type="text" name="phone" required>

            <label>Course</label>
            <input type="text" name="course">

            <div class="btn-group">
                <button type="submit" class="btn">Save Student</button>
                <a class="btn btn-secondary"
                   href="<%=request.getContextPath()%>/admin/students">
                    Cancel
                </a>
            </div>

        </form>

    </div>

</div>

<jsp:include page="/jsp/common/footer.jsp" />

</body>
</html>
 