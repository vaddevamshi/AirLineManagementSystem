<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book a Flight</title>
    <style>
        body { font-family: Arial; background: linear-gradient(to right,#00b4db,#0083b0); color: #333; margin:0; padding:0; }
        .container { max-width: 600px; background:white; margin:60px auto; padding:30px 40px; border-radius:12px; box-shadow:0 4px 15px rgba(0,0,0,0.2); }
        h2 { text-align:center; color:#0077cc; margin-bottom:20px; }
        label { display:block; margin-bottom:6px; font-weight:bold; }
        select { width:100%; padding:10px; border-radius:6px; border:1px solid #ccc; margin-bottom:20px; box-sizing:border-box; }
        select:focus { border-color:#0077cc; outline:none; }
        .btn { width:100%; background:#0077cc; color:white; border:none; padding:12px; font-size:16px; border-radius:6px; cursor:pointer; transition:0.3s; }
        .btn:hover { background:#005fa3; }
        .links { text-align:center; margin-top:20px; }
        .links a { color:#0077cc; text-decoration:none; margin:0 10px; font-weight:bold; }
        .links a:hover { text-decoration:underline; }
        .no-data { text-align:center; color:#888; font-style:italic; margin:15px 0; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Book a Flight</h2>

        <form action="BookingServlet" method="post">
            <!-- Passenger Selection -->
            <label for="passengerId">Passenger:</label>
            <c:choose>
                <c:when test="${not empty passengers}">
                    <select id="passengerId" name="passengerId" required>
                        <option value="" disabled selected>Select Passenger</option>
                        <c:forEach var="p" items="${passengers}">
                            <option value="${p.id}">${p.name} (${p.email})</option>
                        </c:forEach>
                    </select>
                </c:when>
                <c:otherwise>
                    <p class="no-data">No passengers available. Please add a passenger first.</p>
                </c:otherwise>
            </c:choose>

            <!-- Flight Selection -->
            <label for="flightId">Flight:</label>
            <c:choose>
                <c:when test="${not empty flights}">
                    <select id="flightId" name="flightId" required>
                        <option value="" disabled selected>Select Flight</option>
                        <c:forEach var="f" items="${flights}">
                            <c:if test="${f.availableSeats > 0}">
                                <option value="${f.id}">
                                    ${f.flightNumber} - ${f.source} to ${f.destination} 
                                    (Departure: ${f.formattedDeparture}, 
                                     Arrival: ${f.formattedArrival}, 
                                     Seats: ${f.availableSeats})
                                </option>
                            </c:if>
                        </c:forEach>
                    </select>
                </c:when>
                <c:otherwise>
                    <p class="no-data">No flights available. Please add a flight first.</p>
                </c:otherwise>
            </c:choose>

            <!-- Book Button -->
            <c:if test="${not empty passengers and not empty flights}">
                <button type="submit" class="btn">Book Flight</button>
            </c:if>
        </form>

        <div class="links">
            <a href="ViewBookingServlet">View All Bookings</a> |
            <a href="index.jsp">Home</a>
        </div>
    </div>
</body>
</html>
