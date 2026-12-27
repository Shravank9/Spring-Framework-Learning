
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .success-container {
            background-color: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h1 {
            color: #16a34a;
            font-size: 26px;
            margin-bottom: 20px;
        }

        p {
            color: #666;
            font-size: 16px;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 25px;
            background-color: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: 0.3s;
        }

        a:hover {
            background-color: #1e40af;
        }
    </style>
</head>

<body>

    <div class="success-container">

        <h1>✓ Student Added Successfully!</h1>

        <p>Student details have been saved successfully.</p>

        <a href="${pageContext.request.contextPath}/">
            Back to Student Portal
        </a>

    </div>

</body>
</html>
