<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="Navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employee Registration | Pentagon Space</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Poppins", sans-serif; }

    body {
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #003366, #0099cc);
      padding: 20px;
    }

    .container {
      width: 100%;
      height:90%;
      max-width: 520px;
      background: #ffffff;
      border-radius: 22px;
      padding: 25px 45px 30px 45px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.25);
      animation: slideUp 0.8s ease-out;
      margin-top: 60px;
    }

    @keyframes slideUp {
      from { opacity: 0; transform: translateY(50px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    h2 {
      text-align: center;
      color: #003366;
      margin-bottom: 25px;
      font-weight: 600;
    }

    .row { display: flex; gap: 15px; margin-bottom: 15px; }
    .col { flex: 1; display: flex; flex-direction: column; }
    .row.single { flex-direction: column; }

    label {
      color: #003366;
      margin-bottom: 6px;
      font-size: 14px;
      font-weight: 500;
    }

    input {
      padding: 10px;
      border: 1px solid #cfd8dc;
      border-radius: 10px;
      transition: 0.3s;
      font-size: 14px;
    }

    input:focus {
      border-color: #0099cc;
      box-shadow: 0 0 8px rgba(0,153,204,0.4);
    }

    input[type="submit"] {
      width: 100%;
      background: #0099cc;
      color: white;
      padding: 14px;
      border-radius: 12px;
      font-size: 17px;
      font-weight: 600;
      cursor: pointer;
      transition: 0.3s;
      border: none;
      margin-top: 10px;
    }

    input[type="submit"]:hover {
      background: #007ba7;
      transform: scale(1.03);
    }

    .footer {
      text-align: center;
      margin-top: 15px;
      color: #003366;
      font-size: 14px;
    }

    .footer a {
      color: #0099cc;
      font-weight: 600;
      text-decoration: none;
    }

    @media (max-width: 600px) {
      .row { flex-direction: column; }
    }
  </style>
</head>

<body>

  <div class="container">
    <h2>Employee Registration</h2>

    <form action="RegisterServlet" method="post">

      <div class="row">
        <div class="col">
          <label for="empId">Employee ID</label>
          <input type="number" name="empId" required>
        </div>

        <div class="col">
          <label for="ename">Full Name</label>
          <input type="text" name="ename" required>
        </div>
      </div>

      <div class="row">
        <div class="col">
          <label for="dept">Department</label>
          <input type="text" name="dept" required>
        </div>

        <div class="col">
          <label for="salary">Salary</label>
          <input type="number" name="salary" required>
        </div>
      </div>

      <div class="row single">
        <label for="phone">Phone Number</label>
        <input type="tel" name="phone" pattern="[0-9]{10}" required>
      </div>

      <div class="row single">
        <label for="email">Email</label>
        <input type="email" name="email" required>
      </div>

      <div class="row single">
        <label for="password">Password</label>
        <input type="password" name="password" required>
      </div>

      <input type="submit" value="Register">
    </form>

    <div class="footer">
      Already registered? <a href="Login.jsp">Login here</a>
    </div>
  </div>

</body>
</html>
