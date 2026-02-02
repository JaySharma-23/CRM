<%-- 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>CRM Application</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            text-align: center;
            margin-top: 100px;
        }
        .container {
            width: 400px;
            margin: auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            margin-bottom: 20px;
        }
        a {
            display: block;
            margin: 15px 0;
            padding: 10px;
            text-decoration: none;
            background-color: #007bff;
            color: white;
            border-radius: 4px;
        }
        a:hover {
            background-color: #0056b3;
        }
        .footer {
            margin-top: 20px;
            font-size: 12px;
            color: gray;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>CRM Management System</h2>

    <a href="<%=request.getContextPath()%>/jsp/auth/admin-login.jsp">
        Admin Login
    </a>

    <a href="<%=request.getContextPath()%>/jsp/auth/counsellor-login.jsp">
        Counsellor Login
    </a>

    <div class="footer">
        © CRM Project | Hibernate + JSP + Servlet
    </div>
</div>

</body>
</html>
  --%>
  
  <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CRM Application</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            width: 380px;
            background: #ffffff;
            padding: 35px 30px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #333;
        }

        .login-link {
            display: block;
            margin: 15px 0;
            padding: 12px;
            text-decoration: none;
            background-color: #667eea;
            color: #ffffff;
            border-radius: 4px;
            font-size: 16px;
        }

        .login-link:hover {
            background-color: #5a67d8;
        }

        .footer {
            margin-top: 25px;
            font-size: 13px;
            color: #777;
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>CRM Management System</h2>

        <a class="login-link"
           href="<%=request.getContextPath()%>/jsp/auth/admin-login.jsp">
            Admin Login
        </a>

        <a class="login-link"
           href="<%=request.getContextPath()%>/jsp/auth/counsellor-login.jsp">
            Counsellor Login
        </a>

        <div class="footer">
            © CRM Project | Hibernate • JSP • Servlet
        </div>
    </div>

</body>
</html>
  