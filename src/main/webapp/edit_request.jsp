<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.User" %>
<%@ page import="com.majapahit.model.Reservation" %>
<%@ page import="com.majapahit.model.Room" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isStudent()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Reservation reservation = (Reservation) request.getAttribute("reservation");
    @SuppressWarnings("unchecked")
    List<Room> rooms = (List<Room>) request.getAttribute("rooms");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Reservation - Majapahit</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <nav class="bg-blue-800 text-white shadow-lg">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <h1 class="text-2xl font-bold">🌸 Majapahit Reservation</h1>
                <a href="student_dashboard.jsp" class="bg-gray-700 hover:bg-gray-600 px-4 py-2 rounded transition">
                    ← Back to Dashboard
                </a>
            </div>
        </div>
    </nav>
    
    <div class="container mx-auto px-4 py-8 max-w-2xl">
        <div class="bg-white rounded-lg shadow-lg p-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">✏️ Edit Reservation Request</h2>
            
            <% if (request.getParameter("error") != null) { %>
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    <%= request.getParameter("error") %>
                </div>
            <% } %>
            
            <% if (reservation != null) { %>
                <form action="reservations" method="post" class="space-y-6">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="reservationId" value="<%= reservation.getReservationId() %>">
                    
                    <div>
                        <label for="roomId" class="block text-sm font-medium text-gray-700 mb-2">
                            Select Room <span class="text-red-500">*</span>
                        </label>
                        <select id="roomId" name="roomId" required 
                                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                            <%
                                if (rooms != null) {
                                    for (Room room : rooms) {
                            %>
                                <option value="<%= room.getRoomId() %>" <%= room.getRoomId() == reservation.getRoomId() ? "selected" : "" %>>
                                    <%= room.getRoomName() %> (Capacity: <%= room.getCapacity() %>)
                                </option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    
                    <div>
                        <label for="reservationDate" class="block text-sm font-medium text-gray-700 mb-2">
                            Reservation Date <span class="text-red-500">*</span>
                        </label>
                        <input type="date" 
                               id="reservationDate" 
                               name="reservationDate" 
                               required 
                               value="<%= reservation.getReservationDate() %>"
                               min="<%= java.time.LocalDate.now() %>"
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label for="startTime" class="block text-sm font-medium text-gray-700 mb-2">
                                Start Time <span class="text-red-500">*</span>
                            </label>
                            <input type="time" 
                                   id="startTime" 
                                   name="startTime" 
                                   required 
                                   value="<%= reservation.getStartTime().toString().substring(0, 5) %>"
                                   class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                        </div>
                        
                        <div>
                            <label for="endTime" class="block text-sm font-medium text-gray-700 mb-2">
                                End Time <span class="text-red-500">*</span>
                            </label>
                            <input type="time" 
                                   id="endTime" 
                                   name="endTime" 
                                   required 
                                   value="<%= reservation.getEndTime().toString().substring(0, 5) %>"
                                   class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                        </div>
                    </div>
                    
                    <div>
                        <label for="purpose" class="block text-sm font-medium text-gray-700 mb-2">
                            Purpose <span class="text-red-500">*</span>
                        </label>
                        <textarea id="purpose" 
                                  name="purpose" 
                                  required 
                                  rows="4" 
                                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
                                  placeholder="Describe the purpose of your reservation..."><%= reservation.getPurpose() %></textarea>
                    </div>
                    
                    <div class="flex space-x-4">
                        <button type="submit" 
                                class="flex-1 bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-6 rounded-lg transition">
                            Update Request
                        </button>
                        <a href="student_dashboard.jsp" 
                           class="flex-1 bg-gray-300 hover:bg-gray-400 text-gray-800 font-semibold py-3 px-6 rounded-lg text-center transition">
                            Cancel
                        </a>
                    </div>
                </form>
            <% } else { %>
                <p class="text-red-500">Reservation not found.</p>
            <% } %>
        </div>
    </div>
</body>
</html>
