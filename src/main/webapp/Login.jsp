<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 <%@ include file="Navbar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employee Login | Pentagon Space</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Poppins", sans-serif;
    }

    body {
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #003366, #0099cc);
    }

    .login-container {
      width: 400px;
      background: #ffffff;
      border-radius: 15px;
      padding: 40px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      animation: fadeIn 1s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      text-align: center;
      color: #003366;
      margin-bottom: 25px;
      font-weight: 600;
    }

    label {
      display: block;
      margin-bottom: 6px;
      color: #003366;
      font-weight: 500;
      font-size: 14px;
    }

    input {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #cfd8dc;
      border-radius: 8px;
      outline: none;
      transition: border-color 0.3s;
      font-size: 14px;
    }

    input:focus {
      border-color: #0099cc;
    }

    input[type="submit"] {
      width: 100%;
      background: #0099cc;
      color: white;
      border: none;
      padding: 12px;
      font-size: 16px;
      font-weight: 600;
      border-radius: 10px;
      cursor: pointer;
      transition: background 0.3s;
    }

    input[type="submit"]:hover {
      background: #007ba7;
    }

    .footer {
      text-align: center;
      font-size: 14px;
      color: #003366;
      margin-top: 10px;
    }

    .footer a {
      color: #0099cc;
      font-weight: 600;
      text-decoration: none;
    }

    .footer a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="login-container">
    <h2>Employee Login</h2>
    <form action="LoginServlet" method="post">
      <label for="email">Email</label>
      <input type="email" id="email" name="email" placeholder="Enter Email Address" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Enter Password" required>

      <input type="submit" value="Login">
    </form>

    <div class="footer">
      New employee? <a href="Register.jsp">Create an account</a>
    </div>
  </div>
</body>
</html>
