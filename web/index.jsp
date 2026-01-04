<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Profile Management</title>
<style>
    /* Keep all your existing CSS */
</style>
</head>
<body>

<div class="sidebar">
    <a href="index.jsp">Add Profile</a>
    <a href="ProfileServlet?action=view">View All Profiles</a>
    <a href="index.jsp#search">Search Profile</a>
    <a href="index.jsp#delete">Delete Profile</a>
</div>

<div class="main">
    <h2>Student Profile Management</h2>

    <!-- Display message if available -->
    <%
        String message = (String) request.getAttribute("message");
        if (message != null) {
    %>
        <p style="color:red; text-align:center;"><%= message %></p>
    <%
        }
    %>

    <!-- Add Profile Form -->
    <form action="ProfileServlet" method="post">
        <input type="hidden" name="action" value="save">
        <h3>Add New Profile</h3>
        <input type="text" name="studentId" placeholder="Student ID" required>
        <input type="text" name="name" placeholder="Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="programme" placeholder="Programme" required>
        <input type="text" name="hobby" placeholder="Hobby" required>
        <input type="submit" value="Save Profile">
    </form>

    <!-- Search Profile Form -->
    <form id="search" action="ProfileServlet" method="post">
        <input type="hidden" name="action" value="search">
        <h3>Search Profile</h3>
        <input type="text" name="searchTerm" placeholder="Student ID or Name" required>
        <input type="submit" value="Search">
    </form>

    <!-- Delete Profile Form -->
    <form id="delete" class="delete-form" action="ProfileServlet" method="post" 
          onsubmit="return confirm('Are you sure you want to delete this profile?');">
        <input type="hidden" name="action" value="delete">
        <h3>Delete Profile</h3>
        <input type="text" name="studentId" placeholder="Student ID" required>
        <input type="submit" value="Delete Profile" class="delete-submit">
    </form>
</div>

</body>
</html>
