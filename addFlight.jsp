<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Flight</title>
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

        form label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="number"],
        input[type="datetime-local"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            margin-bottom: 15px;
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
            margin-top: 10px;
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
            margin: 0 10px;
            font-weight: bold;
        }

        .links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add Flight</h2>

        <form action="FlightServlet" method="post">
            <label for="flightNumber">Flight Number:</label>
            <input type="text" id="flightNumber" name="flightNumber"
                   placeholder="e.g. AI202" pattern="[A-Z0-9]{2,10}"
                   title="Use uppercase letters and numbers only" required>

            <label for="source">Source:</label>
            <input type="text" id="source" name="source" placeholder="e.g. New York" required>

            <label for="destination">Destination:</label>
            <input type="text" id="destination" name="destination" placeholder="e.g. London" required>

            <label for="departure">Departure Time:</label>
            <input type="datetime-local" id="departure" name="departure" required>

            <label for="arrival">Arrival Time:</label>
            <input type="datetime-local" id="arrival" name="arrival" required>

            <label for="totalSeats">Total Seats:</label>
            <input type="number" id="totalSeats" name="totalSeats" min="1" max="1000" required>

            <button type="submit" class="btn">Add Flight</button>
        </form>

        <div class="links">
            <a href="FlightServlet">View Flights</a> | 
            <a href="index.jsp">Home</a>
        </div>
    </div>
</body>
</html>
