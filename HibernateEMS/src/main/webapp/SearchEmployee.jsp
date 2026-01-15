<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.ems.entity.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Employee</title>
</head>
<body>
<h2>Employee Details</h2>

<%
    Employee e = (Employee) request.getAttribute("emp");

    if (e != null) {
%>
    <p>ID: <%= e.getEmployeeId() %></p>
    <p>Name: <%= e.getFirstName() %></p>
    <p>Salary: <%= e.getSalary() %></p>
<%
    } else {
%>
    <p>Employee not found</p>
<%
    }
%>
</body>
</html>