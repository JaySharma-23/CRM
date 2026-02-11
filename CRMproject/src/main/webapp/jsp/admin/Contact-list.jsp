<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>Select Contacts</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6fb;
    margin: 0;
}

.container {
    padding: 30px;
}

.card {
    width: 60%;
    margin: auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}

.card h2 {
    margin-bottom: 20px;
}

.student-list {
    max-height: 300px;
    overflow-y: auto;
    border: 1px solid #ddd;
    padding: 10px;
}

.student-item {
    padding: 6px 0;
    border-bottom: 1px solid #eee;
}

.actions {
    margin-top: 20px;
    display: flex;
    gap: 10px;
}

button {
    padding: 10px 18px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.btn-send {
    background: #4f6df5;
    color: white;
}

.btn-back {
    background: #9e9e9e;
    color: white;
}
</style>
</head>

<body>

<div class="container">

    <div class="card">
        <h2>Select Students</h2>

        <form method="post" action="<%=request.getContextPath()%>/send-sms">

            <div class="student-list">
                <c:forEach items="${students}" var="s">
                    <div class="student-item">
                        <input type="checkbox" name="studentId" value="${s.id}">
                        <strong>${s.name}</strong> (${s.phone})
                    </div>
                </c:forEach>
            </div>

            <div class="actions">
                <button type="submit" class="btn-send">
                    Confirm & Send SMS
                </button>

                <a href="<%=request.getContextPath()%>/sms">
                    <button type="button" class="btn-back">Back</button>
                </a>
            </div>

        </form>
    </div>

</div>

</body>
</html>
