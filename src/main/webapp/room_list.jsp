<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.Room" %>
<%@ page import="java.util.List" %>
<%
    @SuppressWarnings("unchecked")
    List<Room> rooms = (List<Room>) request.getAttribute("rooms");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Rooms - Majapahit</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <nav class="bg-blue-800 text-white shadow-lg">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <h1 class="text-2xl font-bold">🌸 Majapahit Reservation</h1>
                <a href="index.jsp" class="bg-gray-700 hover:bg-gray-600 px-4 py-2 rounded transition">
                    ← Back to Home
                </a>
            </div>
        </div>
    </nav>
    
    <div class="container mx-auto px-4 py-8">
        <div class="mb-6">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">🏢 Available Rooms</h2>
            <p class="text-gray-600">Browse our available rooms for your events and activities</p>
        </div>
        
        <% if (rooms == null || rooms.isEmpty()) { %>
            <div class="bg-white rounded-lg shadow p-8 text-center">
                <p class="text-gray-500 text-lg">No rooms available at the moment.</p>
            </div>
        <% } else { %>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <%
                    for (Room room : rooms) {
                %>
                <div class="bg-white rounded-lg shadow-lg overflow-hidden hover:shadow-xl transition">
                    <div class="bg-gradient-to-r from-blue-500 to-blue-600 p-4">
                        <h3 class="text-xl font-bold text-white"><%= room.getRoomName() %></h3>
                        <span class="inline-block mt-2 px-3 py-1 rounded-full text-xs font-semibold <%= room.getStatusBadgeClass() %>">
                            <%= room.getStatus().toUpperCase() %>
                        </span>
                    </div>
                    
                    <div class="p-6">
                        <div class="space-y-3">
                            <div class="flex items-center text-gray-700">
                                <span class="text-2xl mr-3">👥</span>
                                <div>
                                    <p class="text-sm text-gray-500">Capacity</p>
                                    <p class="font-semibold"><%= room.getCapacity() %> people</p>
                                </div>
                            </div>
                            
                            <% if (room.getDescription() != null && !room.getDescription().isEmpty()) { %>
                            <div class="flex items-start text-gray-700">
                                <span class="text-2xl mr-3">📝</span>
                                <div>
                                    <p class="text-sm text-gray-500">Description</p>
                                    <p class="text-sm"><%= room.getDescription() %></p>
                                </div>
                            </div>
                            <% } %>
                        </div>
                        
                        <% if (room.isAvailable()) { %>
                        <div class="mt-6">
                            <a href="login.jsp" 
                               class="block w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-4 rounded-lg text-center transition">
                                Book This Room
                            </a>
                        </div>
                        <% } else { %>
                        <div class="mt-6">
                            <button disabled 
                                    class="block w-full bg-gray-300 text-gray-600 font-semibold py-3 px-4 rounded-lg text-center cursor-not-allowed">
                                Not Available
                            </button>
                        </div>
                        <% } %>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        <% } %>
    </div>
</body>
</html>
