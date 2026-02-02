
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
<title>Admin Dashboard</title>

<style>
/* body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background-color: #f4f6f8;
}

.main {
	margin-left: 240px;
	padding: 30px;
}

h2 {
	margin-top: 0;
	color: #333;
	text-align: center;
	text-decoration: underline;
}

.cards {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 20px;
	margin-top: 30px;
}

.card {
	background: white;
	padding: 25px 20px;
	border-radius: 10px;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
	text-align: center;
	display: flex;
	flex-direction: column;
	justify-content: center;
}

.card h3 {
	margin-top: 0;
	margin-bottom: 20px;
	color: #444;
}

/* BUTTON CONTAINER 
.card-actions {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 12px;
}

/* UNIFORM BUTTON STYLE 
.card-actions a {
	display: inline-block;
	width: 180px;
	padding: 10px 0;
	text-decoration: none;
	color: white;
	background: #667eea;
	border-radius: 10px;
	font-size: 14px;
	font-weight: 500;
	text-align: center;
	transition: background 0.2s ease;
}

.card-actions a:hover {
	background: #5a67d8;
} */
body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background-color: #f4f6f8;
}

.main {
	margin-left: 240px;
	padding: 30px;
}

h2 {
	margin-top: 0;
	color: #333;
}

.cards {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 20px;
	margin-top: 30px;
}

.card {
	background: white;
	padding: 25px 20px;
	border-radius: 10px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
	text-align: center;
	display: flex;
	flex-direction: column;
	justify-content: center;
	position: relative;
	transition: all 0.25s ease;
	cursor: pointer;
}

/* CARD HOVER EFFECT */
.card:hover {
	transform: translateY(-6px) scale(1.01);
	box-shadow: 0 12px 25px rgba(102, 126, 234, 0.25);
}

/* ICON */
.card-icon {
	font-size: 34px;
	margin-bottom: 12px;
	color: #667eea;
	opacity: 0.85;
}

/* TITLE */
.card h3 {
	margin: 10px 0 20px;
	color: #444;
}

/* BUTTON CONTAINER */
.card-actions {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 12px;
}

/* BUTTON STYLE */
.card-actions a {
	display: inline-block;
	width: 180px;
	padding: 10px 0;
	text-decoration: none;
	color: white;
	background: #667eea;
	border-radius: 6px;
	font-size: 14px;
	font-weight: 500;
	text-align: center;
	transition: all 0.2s ease;
}

/* BUTTON HOVER */
.card-actions a:hover {
	background: #5a67d8;
	transform: scale(1.05);
}
</style>
</head>
<body>

	<jsp:include page="/jsp/common/sidebar-admin.jsp" />

	<div class="main">
		<h2>Admin Dashboard</h2>
		<p style="text-align: center;">
			Welcome, <strong><%=session.getAttribute("adminUser")%></strong>
		</p>

		<div class="cards">

			<div class="card">
				<div class="card-icon">👨‍💼</div>
				<h3>Counsellor</h3>
				<div class="card-actions">
					<a
						href="<%=request.getContextPath()%>/jsp/admin/create-counsellor.jsp">
						Create Counsellor </a> <a
						href="<%=request.getContextPath()%>/admin/counsellors"> View
						Counsellors </a>
				</div>
			</div>

			<div class="card">
				<div class="card-icon">📩</div>
				<h3>Enquiries</h3>

				<div class="card-actions">
					<a href="<%=request.getContextPath()%>/jsp/admin/enquiry-add.jsp">
						Add Enquiry </a> <a
						href="<%=request.getContextPath()%>/admin/enquiries"> View
						Enquiries </a>
				</div>
			</div>

			<div class="card">
				<div class="card-icon">🎓</div>
				<h3>Students</h3>

				<div class="card-actions">
					<a href="<%=request.getContextPath()%>/jsp/admin/student-add.jsp">
						Add New Student </a> <a
						href="<%=request.getContextPath()%>/admin/students"> Manage
						Students </a>
				</div>
			</div>


			<div class="card">
				<div class="card-icon">📊</div>
				<h3>Reports</h3>

				<div class="card-actions">
					<a href="<%=request.getContextPath()%>/admin/reports?type=students">
						Student Report </a> <a
						href="<%=request.getContextPath()%>/admin/reports?type=enquiries">
						Enquiry Report </a>
				</div>
			</div>

			<div class="card">
				<div class="card-icon">📝</div>
				<h3>Tasks</h3>

				<div class="card-actions">
					<a href="<%=request.getContextPath()%>/admin/tasks/add"> Assign
						Task </a> <a href="<%=request.getContextPath()%>/admin/tasks">
						View Tasks </a>
				</div>
			</div>

			<div class="card">
				<div class="card-icon">📅</div>
				<h3>Events</h3>

				<div class="card-actions">
					<a href="<%=request.getContextPath()%>/jsp/admin/event-add.jsp">
						Add Event </a> <a href="<%=request.getContextPath()%>/admin/events">
						View Events </a>
				</div>
			</div>


		</div>
	</div>

</body>
</html>
