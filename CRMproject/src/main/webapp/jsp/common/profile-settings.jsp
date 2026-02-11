<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Settings | CRM</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, Helvetica, sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .profile-box {
        background: #ffffff;
        width: 700px;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    }

    .profile-box h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    .row {
        display: flex;
        gap: 15px;
    }

    .form-group {
        margin-bottom: 15px;
        width: 100%;
    }

    label {
        font-weight: bold;
        color: #555;
        display: block;
        margin-bottom: 5px;
    }

    input, select, textarea {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }

    textarea {
        resize: none;
    }

    button {
        width: 100%;
        padding: 12px;
        background: #667eea;
        color: #fff;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 10px;
    }

    button:hover {
        background: #5a67d8;
    }

    .error-box {
        background: #f8d7da;
        color: #842029;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 15px;
        font-size: 14px;
    }

    .back-link {
        display: block;
        margin-top: 15px;
        text-align: center;
        text-decoration: none;
        color: #667eea;
        font-size: 14px;
    }

    .back-link:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="profile-box">

    <h2>Profile Settings</h2>

    <!-- Validation Errors -->
    <c:if test="${not empty errors}">
        <div class="error-box">
            <ul>
                <c:forEach items="${errors}" var="e">
                    <li>${e}</li>
                </c:forEach>
            </ul>
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/profile-settings">

        <div class="row">
            <div class="form-group">
                <label>Name *</label>
                <input type="text" name="name" value="${profile.name}">
            </div>

            <div class="form-group">
                <label>Contact *</label>
                <input type="text" name="contact" value="${profile.contact}">
            </div>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Email *</label>
                <input type="email" name="email" value="${profile.email}">
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <input type="date" name="dob" value="${profile.dob}">
            </div>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Gender</label>
                <select name="gender">
                    <option value="">Select</option>
                    <option value="Male" ${profile.gender == 'Male' ? 'selected' : ''}>Male</option>
                    <option value="Female" ${profile.gender == 'Female' ? 'selected' : ''}>Female</option>
                </select>
            </div>

            <div class="form-group">
                <label>City</label>
                <input type="text" name="city" value="${profile.city}">
            </div>
        </div>

        <div class="form-group">
            <label>State</label>
            <input type="text" name="state" value="${profile.state}">
        </div>

        <div class="form-group">
            <label>Address</label>
            <textarea name="address" rows="3">${profile.address}</textarea>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Aadhaar</label>
                <input type="text" name="aadhaar" value="${profile.aadhaar}">
            </div>

            <div class="form-group">
                <label>PAN</label>
                <input type="text" name="pan" value="${profile.pan}">
            </div>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Bank Name</label>
                <input type="text" name="bankName" value="${profile.bankName}">
            </div>

            <div class="form-group">
                <label>Account No</label>
                <input type="text" name="accountNo" value="${profile.accountNo}">
            </div>
        </div>

        <div class="row">
            <div class="form-group">
                <label>IFSC Code</label>
                <input type="text" name="ifscCode" value="${profile.ifscCode}">
            </div>

            <div class="form-group">
                <label>Branch</label>
                <input type="text" name="branch" value="${profile.branch}">
            </div>
        </div>

        <button type="submit">Save Profile</button>
    </form>

    <a class="back-link" href="<%=request.getContextPath()%>/jsp/admin/dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
