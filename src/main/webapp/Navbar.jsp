<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.servlet.emp.dto.Employee"%>

<style>
/* NAVBAR STYLE */
.navbar {
  width: 100%;
  background: #0099cc;
  padding: 22px 45px;   
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 4px 14px rgba(0,0,0,0.25);
  position: fixed;
  top: 0;
  left: 0;
  z-index: 1000;
  border-bottom-left-radius: 0px;
  border-bottom-right-radius: 0px;
}

.navbar a {
  color: #fff;
  font-size: 18px;       /* ✅ Larger text */
  margin: 0 15px;
  text-decoration: none;
  font-weight: 600;
  transition: 0.3s ease;
}

.navbar a:hover {
  color: #003366;
  transform: scale(1.08);
}

/* ✅ Prevent page content from hiding behind navbar */
.page-space {
  height: 110px;   /* ✅ Adjusted height space for bigger navbar */
}
</style>

<div class="navbar">
  <div class="links">
      <a href="index.jsp">Home</a>
      <a href="Dashboard.jsp">Dashboard</a>
      <a href="View">View Employees</a>

      <% Employee e = (Employee)session.getAttribute("employee"); 
         if(e != null){ %>
          <a href="Logout">Logout</a>
      <% }else{ %>
         <a href="Register.jsp">Register</a>
      <a href="Login.jsp">Login</a>
      <% } %>
  </div>
</div>

<!-- ✅  Extra spacing under navbar so content never overlaps -->
<div class="page-space"></div>
