<%-- 
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Create Counsellor</title>
</head>
<body>

<h2>Create Counsellor</h2>

<form method="post" action="<%=request.getContextPath()%>/admin/createCounsellor">

    Username:
    <input type="text" name="username" required>
    <br><br>

    Password:
    <input type="password" name="password" required>
    <br><br>

    <input type="submit" value="Create Counsellor">
</form>

<br>

<%
    if ("exists".equals(request.getParameter("error"))) {
%>
    <p style="color:red;">Counsellor already exists!</p>
<%
    }
%>

<a href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">Back to Dashboard</a>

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
    <title>Create Counsellor</title>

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

        .card {
            background: #ffffff;
            width: 400px;
            padding: 25px;
            border-radius: 6px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            
        }

        h2 {
            margin-top: 0;
            color: #333;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        button {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #5a67d8;
        }

        .error {
            margin-top: 15px;
            color: red;
            font-weight: bold;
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
    <h2>Create Counsellor</h2>

    <div class="card">
        <form method="post" action="<%=request.getContextPath()%>/admin/createCounsellor">

            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Create Counsellor</button>
        </form>

        <% if ("exists".equals(request.getParameter("error"))) { %>
            <div class="error">Counsellor already exists!</div>
        <% } %>
    </div>

    <a class="back" href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ⬅ Back to Dashboard
    </a>
</div>

</body>
</html>
  