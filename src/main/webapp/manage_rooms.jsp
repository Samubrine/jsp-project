<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.User" %>
<%@ page import="com.majapahit.model.Room" %>
<%@ page import="com.majapahit.dao.RoomDAO" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isAdmin()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    RoomDAO roomDAO = new RoomDAO();
    List<Room> rooms = roomDAO.getAllRooms();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Rooms - Majapahit</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <nav class="bg-blue-900 text-white shadow-lg">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <h1 class="text-2xl font-bold">🌸 Majapahit Reservation</h1>
                <a href="admin_dashboard.jsp" class="bg-gray-700 hover:bg-gray-600 px-4 py-2 rounded transition">
                    ← Back to Dashboard
                </a>
            </div>
        </div>
    </nav>
    
    <div class="container mx-auto px-4 py-8">
        <div class="bg-white rounded-lg shadow-lg p-6 mb-6">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">🏢 Manage Rooms</h2>
            
            <% if (request.getParameter("success") != null) { %>
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                    <%= request.getParameter("success") %>
                </div>
            <% } %>
            
            <% if (request.getParameter("error") != null) { %>
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    <%= request.getParameter("error") %>
                </div>
            <% } %>
            
            <!-- Add New Room Form -->
            <div class="bg-gray-50 p-6 rounded-lg mb-6">
                <h3 class="text-lg font-semibold text-gray-800 mb-4">➕ Add New Room</h3>
                <form action="rooms" method="post" class="grid grid-cols-1 md:grid-cols-5 gap-4">
                    <input type="hidden" name="action" value="create">
                    
                    <div>
                        <input type="text" 
                               name="roomName" 
                               required 
                               placeholder="Room Name"
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <input type="number" 
                               name="capacity" 
                               required 
                               min="1"
                               placeholder="Capacity"
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <select name="status" 
                                required 
                                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                            <option value="available">Available</option>
                            <option value="maintenance">Maintenance</option>
                        </select>
                    </div>
                    
                    <div>
                        <input type="text" 
                               name="description" 
                               placeholder="Description"
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <button type="submit" 
                                class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded-lg transition">
                            Add Room
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Rooms List -->
        <div class="bg-white rounded-lg shadow-lg overflow-hidden">
            <div class="overflow-x-auto">
                <table class="min-w-full">
                    <thead class="bg-gray-100">
                        <tr>
                            <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Room Name</th>
                            <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Capacity</th>
                            <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Status</th>
                            <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Description</th>
                            <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <%
                            for (Room room : rooms) {
                        %>
                        <tr class="hover:bg-gray-50">
                            <td class="px-6 py-4 font-medium text-gray-900"><%= room.getRoomName() %></td>
                            <td class="px-6 py-4 text-gray-600"><%= room.getCapacity() %></td>
                            <td class="px-6 py-4">
                                <form method="post" action="rooms" class="inline">
                                    <input type="hidden" name="action" value="updateStatus">
                                    <input type="hidden" name="roomId" value="<%= room.getRoomId() %>">
                                    <select name="status" 
                                            onchange="this.form.submit()"
                                            class="px-3 py-1 rounded-full text-xs font-semibold <%= room.getStatusBadgeClass() %> border-0">
                                        <option value="available" <%= room.getStatus().equals("available") ? "selected" : "" %>>Available</option>
                                        <option value="booked" <%= room.getStatus().equals("booked") ? "selected" : "" %>>Booked</option>
                                        <option value="maintenance" <%= room.getStatus().equals("maintenance") ? "selected" : "" %>>Maintenance</option>
                                    </select>
                                </form>
                            </td>
                            <td class="px-6 py-4 text-gray-600"><%= room.getDescription() != null ? room.getDescription() : "-" %></td>
                            <td class="px-6 py-4">
                                <div class="flex space-x-2">
                                    <a href="rooms?action=edit&id=<%= room.getRoomId() %>" 
                                       class="bg-yellow-500 hover:bg-yellow-600 text-white text-xs px-3 py-1 rounded">
                                        Edit
                                    </a>
                                    <a href="rooms?action=delete&id=<%= room.getRoomId() %>" 
                                       onclick="return confirm('Are you sure you want to delete this room?')"
                                       class="bg-red-500 hover:bg-red-600 text-white text-xs px-3 py-1 rounded">
                                        Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
