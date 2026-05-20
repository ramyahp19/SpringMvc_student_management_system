<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student</title>

<style>

body{
    font-family: Arial, sans-serif;
    background-color:#f2f2f2;
    text-align:center;
}

.container{
    margin-top:100px;
}

input{
    width:250px;
    height:30px;
    padding:8px;
    margin:10px 0;
    border-radius: 8px;
}

button{
    width:120px;
    height:35px;
    background-color:#007BFF;
    color:white;
    border:none;
    border-radius:5px;
}

button:hover{
    background-color:#0056b3;
}

.back-btn{
    margin-top:20px;
}

</style>
</head>

<body>

<div class="container">

<h2>Search Student By ID</h2>

<form action="fetchById" method="get">
    
    <input type="number" name="id" placeholder="Enter Student ID" required><br>
    
    <button type="submit">Search</button>

</form>

<div class="back-btn">
<a href="index.jsp">Back</a>
</div>

</div>

</body>
</html>