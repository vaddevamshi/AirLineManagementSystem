<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Flights</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background-color: #0077cc; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
    </style>
</head>
<body>
<h2>All Flights</h2>
<c:choose>
    <c:when test="${not empty flights}">
        <table>
            <tr>
                <th>ID</th>
                <th>Flight Number</th>
                <th>Source</th>
                <th>Destination</th>
                <th>Departure</th>
                <th>Arrival</th>
                <th>Total Seats</th>
                <th>Available Seats</th>
            </tr>
            <c:forEach var="f" items="${flights}">
                <tr>
                    <td>${f.id}</td>
                    <td>${f.flightNumber}</td>
                    <td>${f.source}</td>
                    <td>${f.destination}</td>
                    <td>${f.formattedDeparture}</td>
                    <td>${f.formattedArrival}</td>
                    <td>${f.totalSeats}</td>
                    <td>${f.availableSeats}</td>
                </tr>
            </c:forEach>
        </table>
    </c:when>
    <c:otherwise>
        <p>No flights available.</p>
    </c:otherwise>
</c:choose>
</body>
</html>
