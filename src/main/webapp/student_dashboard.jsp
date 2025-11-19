<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.User" %>
<%@ page import="com.majapahit.dao.ReservationDAO" %>
<%@ page import="com.majapahit.dao.RoomDAO" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isStudent()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get statistics
    ReservationDAO reservationDAO = new ReservationDAO();
    int pendingCount = reservationDAO.getReservationCountByStatus("pending");
    int approvedCount = reservationDAO.getReservationCountByStatus("approved");
    
    RoomDAO roomDAO = new RoomDAO();
    int availableRooms = roomDAO.getRoomCountByStatus("available");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - Majapahit Reservation</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-blue-800 text-white shadow-lg">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <div>
                    <h1 class="text-2xl font-bold">🌸 Majapahit Reservation</h1>
                    <p class="text-sm text-blue-200">Student Dashboard</p>
                </div>
                <div class="flex items-center space-x-4">
                    <span class="text-sm">Welcome, <%= user.getFullName() %></span>
                    <a href="logout" class="bg-red-600 hover:bg-red-700 px-4 py-2 rounded transition">Logout</a>
                </div>
            </div>
        </div>
    </nav>
    
    <div class="container mx-auto px-4 py-8">
        <!-- Success/Error Messages -->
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
        
        <!-- Statistics Cards -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Available Rooms</p>
                        <p class="text-3xl font-bold text-green-600"><%= availableRooms %></p>
                    </div>
                    <div class="text-4xl">🏢</div>
                </div>
            </div>
            
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Pending Requests</p>
                        <p class="text-3xl font-bold text-yellow-600"><%= pendingCount %></p>
                    </div>
                    <div class="text-4xl">⏳</div>
                </div>
            </div>
            
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Approved Requests</p>
                        <p class="text-3xl font-bold text-blue-600"><%= approvedCount %></p>
                    </div>
                    <div class="text-4xl">✅</div>
                </div>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <div class="bg-white rounded-lg shadow p-6 mb-8">
            <h2 class="text-xl font-bold text-gray-800 mb-4">Quick Actions</h2>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <a href="reservations?action=new" class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-4 px-6 rounded-lg text-center transition">
                    ➕ New Reservation Request
                </a>
                <a href="rooms?action=available" class="bg-green-600 hover:bg-green-700 text-white font-semibold py-4 px-6 rounded-lg text-center transition">
                    🏢 View Available Rooms
                </a>
                <a href="reservations?action=list" class="bg-purple-600 hover:bg-purple-700 text-white font-semibold py-4 px-6 rounded-lg text-center transition">
                    📋 My Reservations
                </a>
            </div>
        </div>
        
        <!-- Recent Reservations -->
        <div class="bg-white rounded-lg shadow p-6">
            <h2 class="text-xl font-bold text-gray-800 mb-4">My Recent Reservations</h2>
            <%@ page import="com.majapahit.model.Reservation" %>
            <%@ page import="java.util.List" %>
            <%
                List<Reservation> reservations = reservationDAO.getReservationsByUserId(user.getUserId());
                if (reservations.isEmpty()) {
            %>
                <p class="text-gray-500 text-center py-8">No reservations yet. Create your first reservation!</p>
            <%
                } else {
                    int limit = Math.min(5, reservations.size());
                    for (int i = 0; i < limit; i++) {
                        Reservation r = reservations.get(i);
            %>
                <div class="border-b border-gray-200 py-4 flex justify-between items-center">
                    <div class="flex-1">
                        <p class="font-semibold text-gray-800"><%= r.getRoomName() %></p>
                        <p class="text-sm text-gray-600"><%= r.getReservationDate() %> | <%= r.getFormattedTimeRange() %></p>
                        <p class="text-sm text-gray-500"><%= r.getPurpose() %></p>
                    </div>
                    <div>
                        <span class="px-3 py-1 rounded-full text-xs font-semibold <%= r.getStatusBadgeClass() %>">
                            <%= r.getStatus().toUpperCase() %>
                        </span>
                    </div>
                </div>
            <%
                    }
                }
            %>
            
            <% if (reservations.size() > 5) { %>
                <div class="mt-4 text-center">
                    <a href="reservations?action=list" class="text-blue-600 hover:text-blue-800 font-semibold">
                        View All Reservations →
                    </a>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
