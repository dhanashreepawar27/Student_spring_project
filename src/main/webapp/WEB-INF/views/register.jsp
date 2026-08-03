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
        margin: 0;
        padding: 0;
    }

    form {
        margin-top: 80px;
        display: inline-block;
        background-color: #ffffff;
        padding: 30px 50px;
        border: 2px solid #ccc;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        text-align: left;
        width: 400px;
    }

    h1 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #aaa;
        border-radius: 4px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #28a745; /* green */
        color: white;
        border: none;
        font-weight: bold;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }

    a {
        display: block;
        margin-top: 15px;
        text-align: center;
        text-decoration: none;
        color: #007bff;
        font-size: 14px;
    }

    a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>
<form action="/register">
<h1>Register Page</h1>
<label>Name: </label><input type="text" name="name"><br><br>
<label>Email: </label><input type="text" name="email"><br><br>
<label>Address: </label><input type="text" name="addr"><br><br>
<label>Username: </label><input type="text" name="username"><br><br>
<label>Password: </label><input type="text" name="password"><br><br>
<input type="submit" value="Register">
<a href="login">Click To Login here.....!</a>
</form>
</body>
</html>