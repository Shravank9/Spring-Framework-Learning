
<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background: white;
            width: 420px;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #888;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            color: #444;
            font-weight: bold;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        input:focus {
            border-color: #667eea;
            box-shadow: 0 0 5px rgba(102, 126, 234, 0.3);
        }

        button {
            width: 100%;
            padding: 13px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }
    </style>
</head>

<body>

    <div class="container">

        <h2>Add Student</h2>
        <p class="subtitle">Enter student details below</p>

        <form action="addStudents" method="get">

            <div class="form-group">
                <label>Student ID</label>
                <input type="number" name="sid"
                       placeholder="Enter student ID" required>
            </div>

            <div class="form-group">
                <label>Student Name</label>
                <input type="text" name="name"
                       placeholder="Enter student name" required>
            </div>

            <div class="form-group">
                <label>Address</label>
                <input type="text" name="address"
                       placeholder="Enter student address" required>
            </div>

            <div class="form-group">
                <label>Marks</label>
                <input type="number" step="any" name="marks"
                       placeholder="Enter student marks" required>
            </div>

            <button type="submit">Add Student</button>

        </form>

    </div>

</body>
</html>
