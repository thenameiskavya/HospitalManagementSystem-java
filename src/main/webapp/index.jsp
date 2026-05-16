<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Hospital Management System</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg,#667eea,#764ba2);
    min-height:100vh;
}

/* Navbar */

.navbar{
    background:#2c3e50;
    padding:15px 30px;
    display:flex;
    justify-content:center;
    gap:20px;
    box-shadow:0 2px 10px rgba(0,0,0,0.2);
}

.navbar a{
    color:white;
    text-decoration:none;
    padding:10px 18px;
    border-radius:5px;
    transition:0.3s;
    font-weight:bold;
}

.navbar a:hover{
    background:#3498db;
}

/* Main Container */

.container{
    width:90%;
    margin:auto;
    text-align:center;
    padding-top:60px;
}

.container h1{
    color:white;
    font-size:50px;
    margin-bottom:50px;
    text-shadow:2px 2px 5px rgba(0,0,0,0.3);
}

/* Cards */

.cards{
    display:flex;
    justify-content:center;
    flex-wrap:wrap;
    gap:30px;
}

.card{
    background:white;
    width:280px;
    padding:40px 25px;
    border-radius:15px;
    cursor:pointer;
    transition:0.4s;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.card:hover{
    transform:translateY(-10px);
    box-shadow:0 15px 35px rgba(0,0,0,0.3);
}

.card h2{
    font-size:55px;
    margin-bottom:15px;
}

.card h3{
    color:#2c3e50;
    margin-bottom:10px;
}

.card p{
    color:#555;
    font-size:16px;
}

/* Footer */

.footer{
    margin-top:60px;
    text-align:center;
    color:white;
    font-size:14px;
}

</style>

</head>

<body>

<!-- Navigation Bar -->

<div class="navbar">

    <a href="index.jsp">Home</a>

    <a href="AddPatientServlet">Add Patient</a>

    <a href="DisplayPatientsServlet">View Records</a>

    <a href="reports.jsp">Reports</a>

</div>

<!-- Main Content -->

<div class="container">

    <h1>Hospital Management System</h1>

    <div class="cards">

        <!-- Add Patient -->

        <div class="card"
             onclick="location.href='AddPatientServlet'">

            <h2>➕</h2>

            <h3>Add Patient</h3>

            <p>Register new patients into the system.</p>

        </div>

        <!-- View Records -->

        <div class="card"
             onclick="location.href='DisplayPatientsServlet'">

            <h2>📋</h2>

            <h3>View Records</h3>

            <p>View, update and delete patient records.</p>

        </div>

        <!-- Reports -->

        <div class="card"
             onclick="location.href='reports.jsp'">

            <h2>📊</h2>

            <h3>Reports</h3>

            <p>Generate hospital and patient reports.</p>

        </div>

    </div>

</div>

<!-- Footer -->

<div class="footer">

    <p>© 2026 Hospital Management System</p>

</div>

</body>
</html>