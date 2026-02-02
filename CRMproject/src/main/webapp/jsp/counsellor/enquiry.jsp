<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.company.crm.entity.counsellor.Enquiry" %>

<%
    if (session.getAttribute("counsellorUser") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/auth/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Enquiries</title>
</head>
<body>

<h2>My Enquiries</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Mobile</th>
        <th>Course</th>
    </tr>

<%
    List<Enquiry> enquiries =
        (List<Enquiry>) request.getAttribute("enquiryList");

    if (enquiries != null) {
        for (Enquiry e : enquiries) {
%>
    <tr>
        <td><%= e.getId() %></td>
        <td><%= e.getName() %></td>
        <td><%= e.getMobile() %></td>
        <td><%= e.getCourse() %></td>
    </tr>
<%
        }
    }
%>

</table>

</body>
</html>
 --%>