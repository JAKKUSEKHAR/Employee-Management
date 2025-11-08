<%@ page import="com.servlet.emp.dto.Employee" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="Navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>

body {
  margin: 0;
  font-family: "Poppins", sans-serif;
  background: #f0f7ff;
}

.dashboard-container {
  padding: 120px 40px;  /* ✅ space below navbar */
}

/* Greeting Section */
.greeting {
  text-align: left;
  margin-bottom: 25px;
  animation: fadeIn 0.7s ease-in-out;
}

.greeting h1 {
  color: #003366;
  font-size: 34px;
  margin-bottom: 5px;
}

.greeting h2 {
  color: #0099cc;
  font-weight: 600;
  margin-bottom: 15px;
}

/* Cards Section */
.cards {
  display: flex;
  gap: 25px;
  margin-top: 30px;
  flex-wrap: wrap;
}

.card {
  background: white;
  width: 260px;
  padding: 25px;
  border-radius: 18px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.12);
  transition: 0.3s ease;
  animation: slideUp 0.8s ease-out;
}

.card:hover {
  transform: translateY(-10px);
}

.card h3 {
  color: #003366;
  font-size: 22px;
  margin-bottom: 10px;
}

.card p {
  color: #333;
  font-size: 15px;
}

/* Animations */
@keyframes slideUp {
  from { opacity: 0; transform: translateY(40px); }
  to { opacity: 1; transform: translateY(0); }
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}
</style>

</head>
<body>

<%
Employee emp = (Employee)session.getAttribute("employee");

if(emp == null) {
%>
  <script>alert("Please login first");</script>
  <% request.getRequestDispatcher("Login.jsp").include(request,response);
  return;
  }%>


<div class="dashboard-container">

  <div class="greeting">
    <h1>Hello, <%= emp.getEname() %> 👋</h1>
    <h2>Welcome to Your Employee Dashboard</h2>
  </div>

  <div class="cards">

    <a href="View" style="text-decoration:none;">
      <div class="card">
        <h3>View Employees</h3>
        <p>Check all employee records in the system.</p>
      </div>
    </a>

    <a href="Register.jsp" style="text-decoration:none;">
      <div class="card">
        <h3>Add Employee</h3>
        <p>Register a new employee to the database.</p>
      </div>
    </a>

    <a href="Dashboard.jsp" style="text-decoration:none;">
      <div class="card">
        <h3>My Profile</h3>
        <p>View and manage your personal account details.</p>
      </div>
    </a>

    <a href="Logout" style="text-decoration:none;">
      <div class="card">
        <h3>Logout</h3>
        <p>Securely exit your dashboard.</p>
      </div>
    </a>

  </div>

</div>

</body>
</html>
