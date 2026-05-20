<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Student Details</title>

<style>

body{
    font-family: Arial;
}

table{
    border-collapse: collapse;
    margin: auto;
    margin-top: 40px;
}

th,td{
    border:1px solid black;
    padding:10px 20px;
}

th{
    background-color:#f2f2f2;
}

h2{
    text-align:center;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:20px;
}

</style>

</head>

<body>

<h2>Student Details</h2>

<table>

<tr>
<th>ID</th>
<td>${book.id}</td>
</tr>

<tr>
<th>USN</th>
<td>${book.usn}</td>
</tr>

<tr>
<th>Branch</th>
<td>${book.branch}</td>
</tr>

<tr>
<th>Phone Number</th>
<td>${book.phoneno}</td>
</tr>

</table>

<div class="back-btn">
<a href="viewBooks">Back</a>
</div>

</body>
</html>