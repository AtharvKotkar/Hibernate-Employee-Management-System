<!-- EMS Project -->

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f4f4;
            text-align: center;
        }
        .menu {
            margin-top: 50px;
        }
        a {
            display: block;
            margin: 15px auto;
            width: 250px;
            padding: 10px;
            text-decoration: none;
            background-color: #2c3e50;
            color: white;
            border-radius: 5px;
        }
        a:hover {
            background-color: #34495e;
        }
    </style>
</head>
<body>

<h1>Employee Management System</h1>

<div class="menu">
    <a href="fetchAll">View All Employees</a>
    <a href="SearchForm.jsp">Get Employee By ID</a>
    <a href="AddEmployee.jsp">Add Employee</a>
    <a href="UpdateSearch.jsp">Update Employee</a>
    <a href="DeleteEmployee.jsp">Delete Employee</a>
</div>

</body>
</html>
