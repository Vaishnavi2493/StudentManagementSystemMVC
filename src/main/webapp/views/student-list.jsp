<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<script type="text/javascript">

function deleteConfirm()
{
	return confirm("Are You Sure...Want To Delete It")
}

</script>

<style>

body{
margin:0;
font-family:Arial;
background:#f2f2f2;
}

/* Navbar */
.navbar{
background:#2c3e50;
padding:15px;
color:white;
display:flex;
justify-content:space-between;
align-items:center;
}

.navbar a{
color:white;
text-decoration:none;
margin-left:20px;
font-weight:bold;
}

.navbar a:hover{
color:#f1c40f;
}

/* Container */

.container{
width:90%;
margin:40px auto;
overflow-x:auto;   /* added */
}

/* Table Style */

table{
width:100%;
border-collapse:collapse;
background:white;
}

th{
background:#3498db;
color:white;
padding:10px;
}

td{
padding:10px;
text-align:center;
}

tr:nth-child(even){
background:#f9f9f9;
}

/* Action buttons */

.action-buttons{
display:flex;
justify-content:center;
gap:10px;
}

.update{
background:#2ecc71;
color:white;
text-decoration:none;
border-radius:20px;
padding:8px 15px;
}

.delete{
background:#e74c3c;
color:white;
text-decoration:none;
border-radius:20px;
padding:8px 15px;
}

</style>

</head>

<body>

<div class="navbar">
<h2>Student Management</h2>

<div>
<a href="/">Home</a>
<a href="about">About</a>
<a href="/enrollment-form">Enroll Student</a>
<a href="/student-list">Student List</a>
</div>

</div>

<div class="container">

<table border="2">

<tr>
<th>Id</th>
<th>Name</th>
<th>Email</th>
<th>Qualification</th>
<th>Gender</th>
<th>Cource</th>
<th>Timings</th>
<th>Address</th>
<th>MobileNumber</th>
<th>CourceDuration</th>
<th>Action</th>
</tr>

<c:forEach var="student" items="${students}">
<tr>
<td>${student.id}</td>
<td>${student.name}</td>
<td>${student.email}</td>
<td>${student.qualification}</td>
<td>${student.gender}</td>
<td>${student.cource}</td>
<td>${student.timings}</td>
<td>${student.address}</td>
<td>${student.mobileno}</td>
<td>${student.courceDuration}</td>

<td>
<div class="action-buttons">
<a href="edit?id=${student.id}" class="update">Update</a>
<a href="delete?id=${student.id}" class="delete" onclick="return deleteConfirm()">Delete</a>
</div>
</td>

</tr>
</c:forEach>

<tr>
<c:if test="${students==null or students.isEmpty()}">
<td style='text-align:center' colspan="11">No Student Found</td>
</c:if>
</tr>

</table>

</div>

</body>
</html>