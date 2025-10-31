<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Bookings</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #00b4db, #0083b0);
            color: #333;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 1000px;
            background-color: white;
            margin: 50px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #0077cc;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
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
            margin: 20px 0;
        }

        .links {
            text-align: center;
            margin-top: 25px;
        }

        .links a {
            color: #0077cc;
            text-decoration: none;
            font-weight: bold;
            margin: 0 10px;
            border: 1px solid #0077cc;
            padding: 8px 15px;
            border-radius: 6px;
            transition: background-color 0.3s;
        }

        .links a:hover {
            background-color: #0077cc;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Bookings List</h2>

        <c:if test="${empty bookings}">
            <p class="no-data">No bookings have been made yet.</p>
        </c:if>

        <c:if test="${not empty bookings}">
            <table>
                <tr>
                    <th>Booking ID</th>
                    <th>Booking Time</th>
                    <th>Passenger</th>
                    <th>Flight</th>
                    <th>Route</th>
                    <th>Departure</th>
                    <th>Arrival</th>
                </tr>
                <c:forEach var="b" items="${bookings}">
                    <tr>
                        <td>${b.booking_id}</td>
                        <td><fmt:formatDate value="${b.booking_time}" pattern="yyyy-MM-dd HH:mm"/></td>
                        <td>${b.passenger_name}</td>
                        <td>${b.flight_number}</td>
                        <td>${b.source} → ${b.destination}</td>
                        <td><fmt:formatDate value="${b.departure}" pattern="yyyy-MM-dd HH:mm"/></td>
                        <td><fmt:formatDate value="${b.arrival}" pattern="yyyy-MM-dd HH:mm"/></td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>

        <div class="links">
            <a href="BookingServlet">Book Another Flight</a>
            <a href="index.jsp">Home</a>
        </div>
    </div>
</body>
</html>
