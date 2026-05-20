<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>

<style>

body{
    font-family: Arial, sans-serif;
    background-color:#f2f2f2;
}

.container{
    width:400px;
    margin:80px auto;
    padding:25px;
    background:white;
    border-radius:8px;
    box-shadow:0px 0px 10px gray;
    background-color: #d9d9d9;
}

h2{
    text-align:center;
}

input{
    width:100%;
    padding:8px;
    margin:8px 0;
    border-radius: 8px;
    border:none;
}

button{
    width:50%;
    padding:10px;
    background-color:blue;
    color:white;
    border:none;
    border-radius:4px;
    font-size:16px;
}

button:hover{
    background-color:#218838;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:20px;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Student</h2>

<form action="saveBook" method="post">

<label>ID</label>
<input type="number" name="id" required>

<label>USN</label>
<input type="text" name="usn" required>

<label>Branch</label>
<input type="text" name="branch" required>

<label>Phone Number</label>
<input type="number" name="phoneno" required>

<center>
<button type="submit">Save Student</button>
</center>

</form>

</div>

<div class="back-btn">
<a href="index.jsp">Back</a>
</div>

</body>
</html>