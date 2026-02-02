<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@ page import="java.util.*, com.company.crm.entity.Student" %>
<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect(request.getContextPath()+"/jsp/auth/admin-login.jsp");
        return;
    }
    List<Student> list = (List<Student>) request.getAttribute("list");
%>

<h2>Student Report</h2>

<table border="1">
<tr><th>Name</th><th>Email</th><th>Course</th></tr>
<% for(Student s : list){ %>
<tr>
    <td><%= s.getName() %></td>
    <td><%= s.getEmail() %></td>
    <td><%= s.getCourse() %></td>
</tr>
<% } %>
</table>
