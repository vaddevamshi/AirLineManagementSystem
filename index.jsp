<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Airline Management System</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .back {
            background-image: url('https://www.programiz.com/sites/tutorial2program/files/css-background-size-cover-example.png');
            background-size: cover;
            background-position: center;
            height: 100vh;
            padding: 20px;
            color: white;
        }

        h1 {
            text-align: center;
            color: blue;
            background-color: green;
            padding: 10px;
            border-radius: 10px;
            width:1450px
        }

        img {
            display: block;
            margin: 20px auto;
            height: 400px;
            width: 800px;
            border-radius: 10px;
        }

        ul {
            list-style-type: none;
            padding: 0;
            text-align: center;
        }

        li {
            display: inline-block;
            margin: 10px;
        }

        a {
            text-decoration: none;
            color: white;
            background-color: blue;
            padding: 10px 20px;
            border-radius: 5px;
            transition: 0.3s;
        }

        a:hover {
            background-color: darkblue;
        }
    </style>
</head>
<body>
    <div class="back">
        <h1>Welcome to Airline Management System</h1>
        <img src="https://cdn.pngedits.com/uploads/preview/aeroplane-flying-air-transparent-png-11624929285qjufbmw8gq.png" alt="Airplane">
        <ul>
            <li><a href="addFlight.jsp">Add Flight</a></li>
            <li><a href="FlightServlet">View Flights</a></li>
            <li><a href="addPassenger.jsp">Add Passenger</a></li>
            <li><a href="PassengerServlet">View Passengers</a></li>
            <li><a href="bookFlight.jsp">Book Flight</a></li>
            <li><a href="ViewBookingServlet">View Bookings</a></li>
        </ul>
    </div>
</body>
</html>
