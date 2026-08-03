<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Update Page:</h1>
<form action="/update" method="post">
<input type="hidden" name="rollno" value="${stu.rollno}">
<label>Name:- </label><input type="text" name="name" value="${stu.name}"><br><br>
<label>Email:- </label><input type="text" name="email" value="${stu.email}"><br><br>
<label>Address:- </label><input type="text" name="addr" value="${stu.addr}"><br><br> 
<label>Username:- </label><input type="text" name="username" value="${stu.username}"><br><br>
<label>Password:- </label><input type="text" name="password" value="${stu.password}"><br><br>
<input type="submit" value="update">
</form>
</body>
</html>