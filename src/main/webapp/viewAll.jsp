<%@page import="student_manage_crud.dto.Book"%>
<%@page import="java.util.List"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<style>

body{
    font-family: Arial, sans-serif;
    background-color:#f2f2f2;
}

h2{
    text-align:center;
}

table{
    border-collapse: collapse;
    width:80%;
    margin:30px auto;
    background:white;
}

th, td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}

th{
    background-color:#007BFF;
    color:white;
}

a{
    padding:6px 12px;
    text-decoration:none;
    border-radius:4px;
}

.edit{
    background-color:#28a745;
    color:white;
}

.delete{
    background-color:#dc3545;
    color:white;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:20px;
}

</style>

</head>

<body>

<h2>STUDENT LIST</h2>

<table>

<tr>
<th>SI.No</th>
<th>ID</th>
<th>USN</th>
<th>Branch</th>
<th>Phone No</th>
<th>UPDATE</th>
<th>DELETE</th>
</tr>

<%
List<Book> list = (List<Book>)request.getAttribute("data");
if(list != null && !list.isEmpty()){
    int i = 1;
    for(Book b : list){
%>

<tr>
<td><%=i++ %></td>
<td><%=b.getId() %></td>
<td><%=b.getUsn() %></td>
<td><%=b.getBranch() %></td>
<td><%=b.getPhoneno() %></td>

<td>
<a class="edit" href="edit.jsp?id=<%=b.getId()%>&&usn=<%=b.getUsn()%>&&branch=<%=b.getBranch()%>&&phoneno=<%=b.getPhoneno()%>">
Update
</a>
</td>

<td>
<a class="delete" href="delete?id=<%=b.getId()%>">Delete</a>
</td>

</tr>

<%
    }
} else {
%>

<div align="center">
<h1>Data not found</h1>
</div>

<%
}
%>

</table>

<div class="back-btn">
<a href="index.jsp">Back</a>
</div>

</body>
</html>