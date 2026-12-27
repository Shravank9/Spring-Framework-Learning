
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Portal</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f7fc;
	margin: 0;
	padding: 30px;
	color: #333;
}

h1 {
	text-align: center;
	color: #2563eb;
	margin-bottom: 10px;
}

p {
	text-align: center;
	color: #666;
}

h2 {
	color: #1e40af;
	margin-top: 30px;
}

form {
	text-align: center;
	margin: 20px 0;
}

button {
	background-color: #2563eb;
	color: white;
	padding: 12px 25px;
	border: none;
	border-radius: 6px;
	font-size: 16px;
	cursor: pointer;
	transition: 0.3s;
}

button:hover {
	background-color: #1e40af;
}

table {
	width: 100%;
	border-collapse: collapse;
	background-color: white;
	margin-top: 20px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

th {
	background-color: #2563eb;
	color: white;
	padding: 15px;
	text-align: center;
}

td {
	padding: 12px;
	text-align: center;
	border: 1px solid #ddd;
}

tbody tr:nth-child(even) {
	background-color: #f1f5f9;
}

tbody tr:hover {
	background-color: #dbeafe;
}
</style>

</head>

<body>

	<h1>Welcome to Student Portal</h1>

	<p>Manage your student details easily.</p>

	<h2>Student Management</h2>

	<p>Click below to add a new student.</p>

	<form action="${pageContext.request.contextPath}/addStudentsForm"
		method="get">

		<button type="submit">Add Students</button>

	</form>

	<h2>Student Details</h2>

	<table>

		<thead>
			<tr>
				<th>Student ID</th>
				<th>Student Name</th>
				<th>Course</th>
				<th>Fee</th>
				<th colspan="2">Action</th>
			</tr>
		</thead>

		<tbody>

			<c:forEach var="student" items="${students}">

				<tr>
					<td>${student.sid}</td>
					<td><c:out value="${student.name}" /></td>
					<td><c:out value="${student.course}" /></td>
					<td>${student.fee}</td>
					<td><a href="editStudent/${student.sid}"
						class="btn btn-warning"
						onclick="return confirm('Are you sure you want to Edit the Details?')">Edit</a></td>
				</td>
				<td><a href="deleteStudent/${student.sid}"
					class="btn btn-primary"
					onclick="return confirm('Are you sure you want to Delete the Details?')">Delete</a></td>
				</tr>

			</c:forEach>

		</tbody>

	</table>

</body>
</html>
