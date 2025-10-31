<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Passengers</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #00b4db, #0083b0);
            color: #333;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 900px;
            background-color: white;
            margin: 50px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        h2, h3 {
            text-align: center;
            color: #0077cc;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #0077cc;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #e0f3ff;
        }

        .no-data {
            text-align: center;
            color: #888;
            font-style: italic;
        }

        form {
            margin-top: 30px;
            text-align: center;
        }

        label {
            font-weight: bold;
            margin-right: 5px;
        }

        input[type="text"], input[type="email"] {
            padding: 8px;
            margin: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        input[type="text"]:focus, input[type="email"]:focus {
            border-color: #0077cc;
            outline: none;
        }

        .btn {
            background-color: #0077cc;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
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
        <h2>Passengers List</h2>

        <c:if test="${empty passengers}">
            <p class="no-data">No passengers found.</p>
        </c:if>

        <c:if test="${not empty passengers}">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                </tr>
                <c:forEach var="p" items="${passengers}">
                    <tr>
                        <td>${p.id}</td>
                        <td>${p.name}</td>
                        <td>${p.email}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>

        <h3>Add New Passenger</h3>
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
            <a href="index.jsp">Home</a>
        </div>
    </div>
</body>
</html>
