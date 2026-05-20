<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<style>

h1{
    font-size:40px;
}

body{
    font-family: Arial, sans-serif;
    text-align:center;
    background-image: url("https://img.freepik.com/premium-photo/students-studying-library-blurred-background_42691-589.jpg?w=996");
    background-repeat: no-repeat;
    background-size: cover;
}

.container{
    margin-top:120px;
}

h1{
    color:black;
}

a{
    display:inline-block;
    margin:15px;
    padding:12px 25px;
    text-decoration:none;
    background-color:#007BFF;
    color:white;
    border-radius:5px;
    font-size:18px;
}

a:hover{
    background-color:#0056b3;
}

</style>

</head>

<body>

<div class="container">

<h1>STUDENT MANAGEMENT SYSTEM</h1>

<a href="insert.jsp">Add Student</a>
<a href="viewBooks">View Students</a>
<a href="deleteAll">Delete All</a>
<a href="fetchById.jsp">Search Student</a>

</div>

</body>
</html>