<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>SMS Module</title>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f4f6fb;
}

.container {
	display: flex;
}

.main-content {
	margin-left: 240px;
	padding: 30px;
	width: 100%;
}

.sms-card {
	width: 70%;
	background: #ffffff;
	padding: 25px;
	border-radius: 10px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.sms-card h2 {
	margin-bottom: 20px;
}

label {
	font-weight: bold;
	display: block;
	margin-top: 15px;
}

select, textarea {
	width: 100%;
	padding: 10px;
	margin-top: 6px;
	border-radius: 5px;
	border: 1px solid #ccc;
	font-size: 14px;
}

textarea {
	resize: none;
}

.btn-group {
	margin-top: 20px;
	display: flex;
	gap: 10px;
}

.btn {
	padding: 10px 18px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 14px;
}

.btn-send {
	background-color: #4f6df5;
	color: white;
}

.btn-discard {
	background-color: #9e9e9e;
	color: white;
}

.btn-contacts {
	background-color: #5bc0de;
	color: white;
}

.btn:hover {
	opacity: 0.9;
}

.btn {
    display: inline-block;
    padding: 10px 16px;
    margin-right: 10px;
    border-radius: 6px;
    text-decoration: none;
    color: white;
    font-weight: 600;
}

.btn-contacts {
    background-color: #17a2b8;
}

.btn-logs {
    background-color: #6c757d;
}
</style>
</head>

<body>

	<div class="container">

		<%-- Sidebar --%>
		<jsp:include page="/jsp/common/sidebar-admin.jsp" />

		<div class="main-content">

			<div class="sms-card">
				<h2>Send SMS</h2>

				<form method="post" action="<%=request.getContextPath()%>/send-sms">

					<label>SMS Template</label> <select
						onchange="document.getElementById('message').value=this.value">
						<option value="">-- Select Template --</option>
						<c:forEach items="${templates}" var="t">
							<option value="${t.message}">${t.templateName}</option>
						</c:forEach>
					</select> <label>Message</label>
					<textarea id="message" name="message" rows="4"
						placeholder="Type SMS here..."></textarea>

					<div class="btn-group">
						<button type="submit" class="btn btn-send">Send</button>

						<button type="reset" class="btn btn-discard">Discard</button>

						<a href="<%=request.getContextPath()%>/LoadContactsServlet">
							<button type="button" class="btn btn-contacts">Contact
								List</button>
						</a> <a href="<%=request.getContextPath()%>/sms-logs"
							class="btn btn-logs"> SMS Logs </a>

					</div>

				</form>
			</div>

		</div>
	</div>

</body>
</html>
