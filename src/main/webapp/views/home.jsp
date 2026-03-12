<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home - Student Enrollment App</title>

<style>

/* Full page gradient */
html, body{
    margin:0;
    padding:0;
    min-height:100vh;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg,#89f7fe,#66a6ff);
}

/* Navbar */
.navbar{
    background:#2c3e50;
    padding:15px;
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

/* Hero Section */
.hero{
    text-align:center;
    color:white;
    padding:120px 20px 80px 20px;
}

.hero h1{
    font-size:42px;
    margin-bottom:20px;
}

.hero p{
    font-size:18px;
    margin-bottom:30px;
}

.btn{
    background:#ffd700;
    color:black;
    padding:12px 25px;
    text-decoration:none;
    font-size:18px;
    border-radius:6px;
    font-weight:bold;
}

.btn:hover{
    background:white;
}

/* Features */
.features{
    display:flex;
    justify-content:center;
    gap:30px;
    padding:40px;
    flex-wrap:wrap;
}

.card{
    background:white;
    width:260px;
    padding:25px;
    border-radius:10px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.card h3{
    margin-bottom:10px;
}

</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <a href="/">Home</a>
    <a href="about">About</a>
    <a href="/enrollment-form">Enroll Student</a>
    <a href="/student-list">Student List</a>
</div>

<!-- Hero Section -->
<div class="hero">

<h1>Welcome to Student Enrollment System</h1>

<p>Manage student registrations, courses and details easily using this Spring MVC Application.</p>

<a href="/enrollment-form" class="btn">Enroll New Student</a>

</div>

<!-- Features -->
<div class="features">

<div class="card">
<h3>Enroll Students</h3>
<p>Add new students with course, timing and qualification details.</p>
</div>

<div class="card">
<h3>Manage Records</h3>
<p>View all student records in a structured table.</p>
</div>

<div class="card">
<h3>Easy System</h3>
<p>Simple and user-friendly interface built with Spring MVC.</p>
</div>

</div>

</body>
</html>