<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>SMS Logs</title>

<style>
body {
    font-family: Arial;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 8px;
    border: 1px solid #ccc;
    text-align: left;
}

th {
    background-color: #343a40;
    color: white;
}
</style>
</head>

<body>

<h2>SMS Logs</h2>

<table>
<tr>
    <th>Student ID</th>
    <th>Phone</th>
    <th>Message</th>
    <th>Sent On</th>
    <th>Status</th>
</tr>

<c:forEach items="${logs}" var="l">
<tr>
    <td>${l.studentId}</td>
    <td>${l.phone}</td>
    <td>${l.message}</td>
    <td>${l.sentOn}</td>
    <td>${l.status}</td>
</tr>
</c:forEach>

</table>

</body>
</html>
