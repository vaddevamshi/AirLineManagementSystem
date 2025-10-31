<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Passenger</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #00b4db, #0083b0);
            color: #333;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 500px;
            background-color: white;
            margin: 60px auto;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #0077cc;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        input:focus {
            border-color: #0077cc;
            outline: none;
        }

        .btn {
            display: inline-block;
            width: 100%;
            background-color: #0077cc;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 15px;
            transition: background-color 0.3s;
        }

        .btn:hover {
            background-color: #005fa3;
        }

        .links {
            text-align: center;
            margin-top: 20px;
        }

        .links a {
            color: #0077cc;
            text-decoration: none;
            font-weight: bold;
            margin: 0 10px;
        }

        .links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add Passenger</h2>
        <form action="PassengerServlet" method="post">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" 
                   placeholder="e.g. John Doe" 
                   pattern="[A-Za-z ]{2,50}" 
                   title="Name should only contain letters and spaces (2–50 characters)" 
                   required>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" 
                   placeholder="e.g. john.doe@example.com" 
                   required>

            <button type="submit" class="btn">Add Passenger</button>
        </form>

        <div class="links">
            <a href="PassengerServlet">View Passengers</a> | 
            <a href="index.jsp">Home</a>
        </div>
    </div>
</body>
</html>
