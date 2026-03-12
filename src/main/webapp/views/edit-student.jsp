<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Enrollment</title>

<style>

/* Navbar */
.navbar{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    background:#2c3e50;
    padding:15px 0;
    text-align:center;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin:0 20px;
    font-size:18px;
    font-weight:bold;
}

.navbar a:hover{
    color:#ffd700;
}

body{
    margin:0;
    padding:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(120deg,#89f7fe,#66a6ff);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    background:white;
    padding:30px;
    border-radius:10px;
    width:420px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
    margin-top:80px;
}

h2{
    text-align:center;
    color:#333;
    margin-bottom:20px;
}

table{
    width:100%;
}

td{
    padding:8px;
}

input[type="text"],
select{
    width:100%;
    padding:6px;
    border:1px solid #ccc;
    border-radius:5px;
}

input[type="submit"]{
    width:100%;
    padding:10px;
    background:#4facfe;
    border:none;
    color:white;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
    margin-top:10px;
}

input[type="submit"]:hover{
    background:#0077ff;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <a href="home">Home</a>
    <a href="about">About</a>
    <a href="/enrollment-form">Enroll Student</a>
    <a href="/student-list">Student List</a>
</div>

<div class="container">

<h3 style="color:green;font-weight:bold;text-align:center">${msg}</h3>

<h2>Edit Student Form</h2>

<form:form action="update" modelAttribute="student" method="post">

<table>

<tr>
<td>Enter ID:</td>
<td><form:input path="id"/></td>
</tr>

<tr>
<td>Enter Name:</td>
<td><form:input path="name"/></td>
</tr>

<tr>
<td>Enter Email:</td>
<td><form:input path="email"/></td>
</tr>

<tr>
<td>Enter Qualification:</td>
<td>
<form:select path="qualification">
<form:option value="BCA">BCA</form:option>
<form:option value="BCS">BCS</form:option>
<form:option value="MCA">MCA</form:option>
<form:option value="MCS">MCS</form:option>
<form:option value="BTECH">BTECH</form:option>
<form:option value="BSC">BSC</form:option>
<form:option value="BE">BE</form:option>
<form:option value="DIPLOMA ENGINEERING">DIPLOMA ENGINEERING</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Select Gender:</td>
<td>
<form:radiobutton path="gender" value="Male"/>Male
<form:radiobutton path="gender" value="Female"/>Female
</td>
</tr>

<tr>
<td>Choose Course:</td>
<td>
<form:select path="cource">
<form:option value="Full Stack Java">Full Stack Java</form:option>
<form:option value="Full Stack Python">Full Stack Python</form:option>
<form:option value="Spring Boot Microservices">Spring Boot Microservices</form:option>
<form:option value="Core Java">Core Java</form:option>
<form:option value="Core Python">Core Python</form:option>
<form:option value="Web Development">Web Development</form:option>
<form:option value="Python With SQL">Python With SQL</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Select Timing:</td>
<td>
<form:checkbox path="timings" value="Morning"/>Morning
<form:checkbox path="timings" value="Afternoon"/>Afternoon
<form:checkbox path="timings" value="Evening"/>Evening
</td>
</tr>

<tr>
<td>Enter Address:</td>
<td><form:input path="address"/></td>
</tr>

<tr>
<td>Enter Mobile No:</td>
<td><form:input path="mobileno"/></td>
</tr>

</table>

<input type="submit" value="Update Student">

</form:form>

</div>

</body>
</html>