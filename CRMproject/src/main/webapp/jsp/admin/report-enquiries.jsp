<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@ page import="java.util.*, com.company.crm.entity.Enquiry" %>
<%
    List<Enquiry> list = (List<Enquiry>) request.getAttribute("list");
%>

<h2>Enquiry Report</h2>

<table border="1">
<tr><th>Name</th><th>Course</th><th>Status</th></tr>
<% for(Enquiry e : list){ %>
<tr>
    <td><%= e.getStudentName() %></td>
    <td><%= e.getCourse() %></td>
    <td><%= e.getStatus() %></td>
</tr>
<% } %>
</table>
