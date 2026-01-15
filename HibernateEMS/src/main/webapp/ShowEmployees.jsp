<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="java.util.List, com.ems.entity.Employee" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Employees</title>
</head>
<body>
<h2>Employee List</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Salary</th>
    </tr>

<%
    List<Employee> list = (List<Employee>) request.getAttribute("empList");
    for (Employee e : list) {
%>
    <tr>
        <td><%= e.getEmployeeId() %></td>
        <td><%= e.getFirstName() %></td>
        <td><%= e.getSalary() %></td>
    </tr>
<%
    }
%>

</table>

</body>
</html>