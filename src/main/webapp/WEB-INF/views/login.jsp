<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        background-color: #f0f0f0;
        font-family: Arial, sans-serif;
        text-align: center;
      
    }

    form {
        margin-top: 120px;
        display: inline-block;
        background-color: #ffffff;
        padding: 30px;
        border: 2px solid #ccc;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    label {
        display: block;
        margin: 10px 0 5px;
        font-weight: bold;
    }

    input[type="text"], input[type="password"] {
        width: 250px;
        padding: 8px;
        margin-bottom: 15px;
        border: 1px solid #aaa;
        border-radius: 4px;
    }

    input[type="submit"] {
        width: 266px;
        padding: 10px;
        background-color: #28a745;
        color: white;
        border: none;
        font-weight: bold;
        border-radius: 4px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }

    a {
        display: block;
        margin-top: 12px;
        color: #007bff;
        text-decoration: none;
        font-size: 14px;
    }

    a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<form action="log">
<h2>Login Page</h2>
<label>Username:</label><input type="text" name="username"><br><br>
<label>Password:</label><input type="text" name="password"><br><br>
<input type="submit" value="Login">
<a href="preregister">Click here to Register.....!</a>
</form>
</body>
</html>