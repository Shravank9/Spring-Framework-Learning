
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 0;
}

.container {
	width: 400px;
	margin: 70px auto;
	padding: 30px;
	background-color: white;
	border-radius: 10px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #333;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-bottom: 7px;
	color: #444;
	font-weight: bold;
}

input {
	width: 100%;
	padding: 10px;
	margin-bottom: 18px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
	font-size: 15px;
}

input:focus {
	outline: none;
	border-color: #007bff;
}

input[readonly] {
	background-color: #eee;
	cursor: not-allowed;
}

button {
	width: 100%;
	padding: 12px;
	background-color: #007bff;
	color: white;
	border: none;
	border-radius: 5px;
	font-size: 16px;
	cursor: pointer;
}

button:hover {
	background-color: #0056b3;
}
</style>

</head>
<body>

	<div class="container">

		<h2>Edit Student</h2>

		<form action="../updateStudent/${student.sid}" method="post">

			<label>Student ID:</label> <input type="text" name="sid"
				value="${student.sid}" readonly> <label>Name:</label> <input
				type="text" name="name" value="${student.name}"> <label>Course:</label>
			<input type="text" name="course" value="${student.course}"> <label>Fee:</label>
			<input type="text" name="fee" value="${student.fee}">

			<button type="submit">Update Student</button>

		</form>

	</div>

</body>
</html>

