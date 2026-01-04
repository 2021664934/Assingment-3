<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Profile Details</title>
</head>
<body>
    <h2>Profile Details</h2>

    <c:choose>
        <!-- If profile exists, show details -->
        <c:when test="${not empty studentId}">
            <p><b>Student ID:</b> ${studentId}</p>
            <p><b>Name:</b> ${name}</p>
            <p><b>Email:</b> ${email}</p>
            <p><b>Programme:</b> ${programme}</p>
            <p><b>Hobby:</b> ${hobby}</p>
        </c:when>

        <!-- If no profile found, show message -->
        <c:otherwise>
            <p style="color:red;"><b>${message}</b></p>
        </c:otherwise>
    </c:choose>

    <br>
    <a href="index.html">Back to Form</a>
    <a href="ProfileServlet?action=view">View All Profiles</a>
    
    

</body>
</html>
