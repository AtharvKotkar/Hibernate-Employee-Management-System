<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>
</head>
<body>
<h2>Add Employee</h2>

<form action="addEmployee" method="post">

    Employee ID:
    <input type="number" name="id" required><br><br>

    First Name:
    <input type="text" name="fname"><br><br>

    Last Name:
    <input type="text" name="lname" required><br><br>

    Email:
    <input type="text" name="email" required><br><br>

    Job ID:
<select name="job" required>
    <option value="">-- Select Job --</option>
    <option value="IT_PROG">IT_PROG</option>
    <option value="HR_REP">HR_REP</option>
    <option value="SA_REP">SA_REP</option>
    <option value="FI_ACCOUNT">FI_ACCOUNT</option>
    <option value="AD_VP">AD_VP</option>
    <option value="ST_CLERK">ST_CLERK</option>
</select>
<br><br>


    Salary:
    <input type="number" step="0.01" name="salary" required><br><br>

    <input type="submit" value="Add Employee">

</form>
</body>
</html>