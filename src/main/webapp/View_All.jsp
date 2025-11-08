<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.servlet.emp.dto.Employee" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Employees</title>

<style>

body {
  margin: 0;
  font-family: "Poppins", sans-serif;
  background: #f0f7ff;
}

/* Page container */
.page-container {
  padding: 120px 40px 40px;  /* ✅ space for navbar */
}

/* Table styling */
table {
  width: 100%;
  border-collapse: collapse;
  background: #ffffff;
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

th {
  background: #0099cc;
  color: white;
  padding: 14px;
  font-size: 17px;
  font-weight: 600;
  text-align: center;
}

td {
  padding: 12px;
  font-size: 15px;
  color: #003366;
  text-align: center;
  border-bottom: 1px solid #e6e6e6;
}

tr:hover {
  background: #eefaff;
}

/* Buttons */
button {
  padding: 8px 16px;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 600;
  transition: 0.3s;
  color: white;
}

button:hover {
  transform: scale(1.07);
}

.edit-btn {
  background: #0099cc;
}

.edit-btn:hover {
  background: #007ba7;
}

.delete-btn {
  background: #d9534f;
}

.delete-btn:hover {
  background: #b52b27;
}

/* Empty list fallback */
.no-data {
  text-align: center;
  padding: 20px;
  color: #003366;
  font-size: 18px;
  font-weight: bold;
}

</style>

</head>
<body>

<%
Employee ev = (Employee)session.getAttribute("employee");

if(ev == null) {
%>
  <script>alert("Please login first")</script>
  <% request.getRequestDispatcher("Login.jsp").include(request, response); 
  return; 
} else {
%>
  <%@ include file="Navbar.jsp" %>
<% } %>

<div class="page-container">

<%
List<Employee> eList = (List<Employee>)request.getAttribute("emplist");

if(eList == null || eList.isEmpty()) {
%>
    <div class="no-data">No Employee Records Found</div>
<%
} else {
%>

<table>
  <tr>
    <th>Employee Id</th>
    <th>Name</th>
    <th>Department</th>
    <th>Salary</th>
    <th>Phone</th>
    <th>Email</th>
    <th>Actions</th>
  </tr>

  <% for(Employee emp : eList) { %>
    <tr>
      <td><%= emp.getEmpId() %></td>
      <td><%= emp.getEname() %></td>
      <td><%= emp.getDept() %></td>
      <td><%= emp.getSalary() %></td>
      <td><%= emp.getPhone() %></td>
      <td><%= emp.getEmail() %></td>

      <td>
        <a href="EditForm?eid=<%= emp.getEmpId() %>">
          <button class="edit-btn">Edit</button>
        </a>

        <a href="Delete?eid=<%= emp.getEmpId() %>">
          <button class="delete-btn">Delete</button>
        </a>
      </td>
    </tr>
  <% } %>

</table>

<% } %>

</div>

</body>
</html>
