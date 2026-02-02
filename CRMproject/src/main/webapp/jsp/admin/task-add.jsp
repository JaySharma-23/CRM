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
<head><title>Assign Task</title></head>
<body>

<h2>Assign Task</h2>

<form action="<%=request.getContextPath()%>/admin/tasks" method="post">
    Title: <input type="text" name="title" required><br><br>
    Description:<br>
    <textarea name="description" required></textarea><br><br>
    Assign To (Counsellor Username):
    <input type="text" name="assignedTo" required><br><br>

    <button type="submit">Assign Task</button>
</form>

<a href="<%=request.getContextPath()%>/admin/tasks">View Tasks</a>

</body>
</html>
 --%>

<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<%
if (session.getAttribute("adminUser") == null) {
	response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
	return;
}
%>

<jsp:include page="/jsp/common/header.jsp" />
<jsp:include page="/jsp/common/sidebar-admin.jsp" />

<style>
.content {
	margin-left: 240px;
	padding: 30px;
	font-family: "Segoe UI", Arial, sans-serif;
}

.card {
	background: #fff;
	padding: 25px;
	border-radius: 8px;
	max-width: 600px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.card h2 {
	margin-bottom: 20px;
}

label {
	font-weight: 600;
	display: block;
	margin-top: 15px;
}

input, textarea, select {
	width: 100%;
	padding: 10px;
	margin-top: 6px;
	border-radius: 5px;
	border: 1px solid #ccc;
}

button {
	margin-top: 20px;
	background: #6c7cff;
	color: white;
	padding: 10px 20px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

button:hover {
	background: #5a6cf0;
}
</style>

<div class="content">
	<div class="card">
		<h2>Assign Task to Counsellor</h2>

		<form action="<%=request.getContextPath()%>/admin/tasks" method="post">

			<label>Task Title</label> <input type="text" name="title" required>

			<label>Description</label>
			<textarea name="description" rows="4" required></textarea>

			<!-- <label>Assign to Counsellor</label>
            <select name="counsellorUsername" required>
                <option value="">-- Select Counsellor --</option>
                Populate via servlet -->
			<%@ page import="java.util.List"%>
			<%@ page import="com.company.crm.entity.Counsellor"%>

			<%-- <label>Assign to Counsellor</label> <select name="counsellorUsername"
				required>
				<option value="">-- Select Counsellor --</option>

				<%
				List<Counsellor> counsellors = (List<Counsellor>) request.getAttribute("counsellors");

				if (counsellors != null) {
					for (Counsellor c : counsellors) {
				%>
				<option value="<%=c.getUsername()%>">
					<%=c.getUsername()%>
				</option>
				<%
				}
				}
				%>
			</select> </select> --%>
			<label>Assign to Counsellor</label>
<select name="counsellorUsername" required>
    <option value="">-- Select Counsellor --</option>

    <%
        List<com.company.crm.entity.Counsellor> counsellors =
            (List<com.company.crm.entity.Counsellor>) request.getAttribute("counsellors");

        if (counsellors != null) {
            for (com.company.crm.entity.Counsellor c : counsellors) {
    %>
        <option value="<%= c.getUsername() %>">
            <%= c.getUsername() %>
        </option>
    <%
            }
        }
    %>
</select>
			

			<button type="submit">Assign Task</button>
		</form>
	</div>
</div>

<jsp:include page="/jsp/common/footer.jsp" />
