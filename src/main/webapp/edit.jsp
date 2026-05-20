<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<style>

body{
    font-family: Arial, sans-serif;
    background-color:#f2f2f2;
}

.container{
    width:400px;
    margin:80px auto;
    padding:25px;
    background:#d9d9d9;
    border-radius:8px;
    box-shadow:0px 0px 10px gray;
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

<h2>Update Student</h2>

<form action="update" method="post">

<!-- Hidden ID -->
<input type="hidden" name="id" value="<%=request.getParameter("id")%>">

<label>USN</label>
<input type="text" name="usn" value="<%=request.getParameter("usn")%>" required>

<label>Branch</label>
<input type="text" name="branch" value="<%=request.getParameter("branch")%>" required>

<label>Phone Number</label>
<input type="number" name="phoneno" value="<%=request.getParameter("phoneno")%>" required>

<center>
<button type="submit">Update</button>
</center>

</form>

</div>

<div class="back-btn">
<a href="viewBooks">Back</a>
</div>

</body>
</html>