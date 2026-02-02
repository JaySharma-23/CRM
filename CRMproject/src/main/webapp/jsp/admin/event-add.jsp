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
<title>Create Event</title>

<style>
body {
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background-color: #f4f6f8;
}

.main {
    margin-left: 240px;
    padding: 30px;
}

.card {
    background: #fff;
    padding: 25px;
    border-radius: 6px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    max-width: 600px;
}

h2 {
    margin-top: 0;
    color: #333;
}

label {
    display: block;
    margin-top: 15px;
    font-weight: bold;
    color: #555;
}

input[type="text"],
input[type="date"],
textarea {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

textarea {
    resize: vertical;
    height: 80px;
}

button {
    margin-top: 20px;
    padding: 10px 16px;
    background: #667eea;
    border: none;
    color: white;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
}

button:hover {
    background: #5a67d8;
}

.actions {
    margin-top: 15px;
}

.actions a {
    text-decoration: none;
    color: #667eea;
    font-size: 14px;
}

.actions a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

    <jsp:include page="/jsp/common/sidebar-admin.jsp" />

    <div class="main">
        <div class="card">
            <h2>Create Event</h2>

            <form action="<%=request.getContextPath()%>/admin/events" method="post">

                <label>Title</label>
                <input type="text" name="title" required>

                <label>Description</label>
                <textarea name="description"></textarea>

                <label>Location</label>
                <input type="text" name="location">

                <label>Event Date</label>
                <input type="date" name="eventDate" required>

                <button type="submit">Create Event</button>
            </form>

            <div class="actions">
                <a href="<%=request.getContextPath()%>/admin/events">
                    ← View Events
                </a>
            </div>
        </div>
    </div>

</body>
</html>
