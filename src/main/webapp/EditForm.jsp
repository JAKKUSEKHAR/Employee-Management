<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.servlet.emp.dto.Employee" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background: linear-gradient(135deg, #003366, #0099cc);
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 20px;
}

/* ✅ Same container style as Register page */
.container {
  width: 100%;
  max-width: 520px;
  background: #ffffff;
  padding: 45px;
  border-radius: 22px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.25);
  animation: slideUp 0.8s ease-out;
  margin-top: 40px; /* ✅ prevents navbar overlap */
}

@keyframes slideUp {
  from { opacity: 0; transform: translateY(40px); }
  to { opacity: 1; transform: translateY(0); }
}

h2 {
  text-align: center;
  color: #003366;
  margin-bottom: 25px;
  font-weight: 600;
}

/* Form rows */
.row {
  display: flex;
  gap: 15px;
  margin-bottom: 15px;
}

.col {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.row.single {
  flex-direction: column;
}

/* Labels */
label {
  font-size: 14px;
  color: #003366;
  margin-bottom: 5px;
  font-weight: 500;
}

/* Inputs */
input {
  padding: 10px;
  border-radius: 10px;
  border: 1px solid #cfd8dc;
  font-size: 14px;
  transition: 0.3s;
}

input:focus {
  border-color: #0099cc;
  box-shadow: 0 0 8px rgba(0,153,204,0.4);
}

/* Submit button */
input[type="submit"] {
  width: 100%;
  background: #0099cc;
  color: white;
  border: none;
  padding: 14px;
  font-size: 17px;
  border-radius: 12px;
  cursor: pointer;
  font-weight: 600;
  transition: 0.3s;
  margin-top: 10px;
}

input[type="submit"]:hover {
  background: #007ba7;
  transform: scale(1.03);
}

/* Responsive */
@media (max-width: 600px) {
  .row { flex-direction: column; }
}
</style>

</head>

<body>

<%@ include file="Navbar.jsp" %>

<%
Employee emp = (Employee) request.getAttribute("employee");
%>

<div class="container">
  <h2>Edit Employee</h2>

  <form action="Update" method="post">

    <input type="hidden" name="empId" value="<%= emp.getEmpId() %>">

    <div class="row">
      <div class="col">
        <label for="ename">Full Name</label>
        <input type="text" id="ename" name="ename" required 
               value="<%= emp.getEname() %>">
      </div>
    </div>

    <div class="row">
      <div class="col">
        <label for="dept">Department</label>
        <input type="text" id="dept" name="dept" required 
               value="<%= emp.getDept() %>">
      </div>

      <div class="col">
        <label for="salary">Salary</label>
        <input type="number" id="salary" name="salary" required 
               value="<%= emp.getSalary() %>">
      </div>
    </div>

    <div class="row single">
      <label for="phone">Phone Number</label>
      <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" required 
             value="<%= emp.getPhone() %>">
    </div>

    <div class="row single">
      <label for="email">Email</label>
      <input type="email" id="email" name="email" required 
             value="<%= emp.getEmail() %>">
    </div>

    <div class="row single">
      <label for="password">Password</label>
      <input type="password" id="password" name="password" required 
             value="<%= emp.getPassword() %>">
    </div>

    <input type="submit" value="Update">

  </form>
</div>

</body>
</html>
