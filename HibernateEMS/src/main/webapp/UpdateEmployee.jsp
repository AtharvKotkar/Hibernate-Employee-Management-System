<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="com.ems.entity.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>
</head>
<body>
<h2>Update Employee</h2>

<%
    Employee e = (Employee) request.getAttribute("emp");
    if (e != null) {
%>

<form action="updateEmployee" method="post">

    Employee ID:
    <input type="number" name="id" value="<%= e.getEmployeeId() %>" readonly>
    <br><br>

    First Name:
    <input type="text" name="fname" value="<%= e.getFirstName() %>">
    <br><br>

    Last Name:
    <input type="text" name="lname" value="<%= e.getLastName() %>" required>
    <br><br>

    Salary:
    <input type="number" step="0.01" name="salary" value="<%= e.getSalary() %>" required>
    <br><br>

    <input type="submit" value="Update Employee">

</form>

<%
    } else {
%>
    <p>Employee not found</p>
<%
    }
%>
</body>
</html>