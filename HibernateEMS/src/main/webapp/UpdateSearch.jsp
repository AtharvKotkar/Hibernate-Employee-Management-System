<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>
</head>
<body>
	<h2>Enter Employee ID to Update</h2>

<form action="loadEmployee" method="get">
    Employee ID:
    <input type="number" name="id" required>
    <br><br>
    <input type="submit" value="Load Employee">
</form>
</body>
</html>