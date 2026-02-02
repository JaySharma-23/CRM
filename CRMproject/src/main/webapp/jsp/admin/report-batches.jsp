<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@ page import="java.util.*, com.company.crm.entity.Batch" %>
<%
    List<Batch> list = (List<Batch>) request.getAttribute("list");
%>

<h2>Batch Report</h2>

<table border="1">
<tr><th>Batch Name</th><th>Course</th><th>Strength</th></tr>
<% for(Batch b : list){ %>
<tr>
    <td><%= b.getName() %></td>
    <td><%= b.getCourse() %></td>
    <td><%= b.getStrength() %></td>
</tr>
<% } %>
</table>
