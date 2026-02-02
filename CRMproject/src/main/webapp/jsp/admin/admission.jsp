<%@ page language="java" contentType="text/html; charset=UTF-8"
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

    int enquiryId = Integer.parseInt(request.getParameter("enquiryId"));
    String studentName = request.getParameter("studentName");
    String course = request.getParameter("course");
%>
<html>
<head><title>Admission</title></head>
<body>

<h2>Convert Enquiry to Admission</h2>

<form action="<%=request.getContextPath()%>/admin/admission" method="post">
    <input type="hidden" name="enquiryId" value="<%= enquiryId %>">

    Name: <input type="text" name="studentName" value="<%= studentName %>" required><br><br>
    Course: <input type="text" name="course" value="<%= course %>" required><br><br>
    Fees: <input type="number" name="fees" required><br><br>

    <button type="submit">Confirm Admission</button>
</form>

</body>
</html>
