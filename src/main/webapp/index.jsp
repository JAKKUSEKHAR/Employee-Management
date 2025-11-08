<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="Navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>

<style>
body {
  margin: 0;
  font-family: "Poppins", sans-serif;
  background: linear-gradient(135deg, #003366, #0099cc);
  color: white;
}

.hero {
  text-align: center;
  padding: 130px 20px 80px;
  animation: fadeIn 1.2s ease-in-out;
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to   { opacity: 1; transform: translateY(0); }
}

.hero h1 {
  font-size: 48px;
  font-weight: 600;
  text-shadow: 2px 2px 8px rgba(0,0,0,0.4);
}

.hero p {
  font-size: 20px;
  margin-top: 10px;
  opacity: 0.9;
}

.btn {
  display: inline-block;
  padding: 14px 32px;
  margin: 20px 10px;
  background: #0099cc;
  color: white;
  border-radius: 12px;
  text-decoration: none;
  font-size: 18px;
  transition: 0.3s;
  font-weight: 600;
}

.btn:hover {
  background: #007ba7;
  transform: scale(1.07);
}

.features {
  display: flex;
  justify-content: center;
  gap: 25px;
  margin-top: 40px;
  flex-wrap: wrap;
}

.card {
  width: 260px;
  padding: 25px;
  background: white;
  color: #003366;
  border-radius: 18px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.25);
  text-align: center;
  transition: transform 0.3s;
}

.card:hover {
  transform: translateY(-10px);
}

.card h3 {
  margin-bottom: 10px;
  font-size: 24px;
  font-weight: 600;
}
</style>
</head>

<body>

<div class="hero">
  <h1>Welcome to Employee Management System</h1>
  <p>Manage employees efficiently with a modern & easy-to-use platform.</p>

  <a href="Register.jsp" class="btn">Register Employee</a>
  <a href="View" class="btn">View Employees</a>
</div>

<div class="features">
  <div class="card">
    <h3>Register</h3>
    <p>Add new employee records</p>
  </div>

  <div class="card">
    <h3>Manage</h3>
    <p>Edit, update, or delete details</p>
  </div>

  <div class="card">
    <h3>Track</h3>
    <p>Monitor performance easily</p>
  </div>
</div>

</body>
</html>
