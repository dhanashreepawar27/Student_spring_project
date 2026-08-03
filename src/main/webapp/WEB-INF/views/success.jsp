<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 20px;
}

h1 {
	text-align: center;
	color: #333;
}

table {
	width: 90%;
	margin: 20px auto;
	border-collapse: collapse;
	background-color: #fff;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

th, td {
	padding: 12px;
	text-align: center;
	border: 1px solid #ddd;
}

th {
	background-color: #4CAF50;
	color: white;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

a {
	color: #007bff;
	text-decoration: none;
}

a:hover {
	text-decoration: underline;
}
</style>
</head>
<body>
	<h2>Students Information</h2>
	<form action="/search" method="get">
    <input type="text" name="name" placeholder="Search by name" required>
    <button type="submit">Search</button>
</form>
<br><br>

<form action="/insert">

<a href="preregister"><input type="submit"  value="Add new Student"></a>
</form>


	<table border="1">
		<tr>
			<th>Roll_no.</th>
			<th>Student Name</th>
			<th>Email</th>
			<th>Address</th>
			<th>Username</th>
			<th>Password</th>
			<th>Edit +</th>
			<th>Delete -</th>
		</tr>
		<c:forEach items="${stulist}" var="stu">
			<tr>
				<td>${stu.rollno}</td>
				<td>${stu.name}</td>
				<td>${stu.email}</td>
				<td>${stu.addr}</td>
				<td>${stu.username}</td>
				<td>${stu.password}</td>
				<td><a href="edit/${stu.rollno}">Edit +</a></td>
				<td><a href="/delete/${stu.rollno}">Delete -</a></td>

			</tr>
		</c:forEach>


	</table>
</body>
</html>