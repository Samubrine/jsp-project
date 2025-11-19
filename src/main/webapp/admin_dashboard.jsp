<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.User" %>
<%@ page import="com.majapahit.dao.ReservationDAO" %>
<%@ page import="com.majapahit.dao.RoomDAO" %>
<%
    // Check if user is logged in and is admin
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isAdmin()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get statistics
    ReservationDAO reservationDAO = new ReservationDAO();
    int pendingCount = reservationDAO.getReservationCountByStatus("pending");
    int approvedCount = reservationDAO.getReservationCountByStatus("approved");
    int rejectedCount = reservationDAO.getReservationCountByStatus("rejected");
    
    RoomDAO roomDAO = new RoomDAO();
    int totalRooms = roomDAO.getAllRooms().size();
    int availableRooms = roomDAO.getRoomCountByStatus("available");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Majapahit Reservation</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-blue-900 text-white shadow-lg">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <div>
                    <h1 class="text-2xl font-bold">🌸 Majapahit Reservation</h1>
                    <p class="text-sm text-blue-200">Admin Dashboard</p>
                </div>
                <div class="flex items-center space-x-4">
                    <span class="text-sm">Welcome, <%= user.getFullName() %> (Admin)</span>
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
        <div class="grid grid-cols-1 md:grid-cols-5 gap-6 mb-8">
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Pending</p>
                        <p class="text-3xl font-bold text-yellow-600"><%= pendingCount %></p>
                    </div>
                    <div class="text-3xl">⏳</div>
                </div>
            </div>
            
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Approved</p>
                        <p class="text-3xl font-bold text-green-600"><%= approvedCount %></p>
                    </div>
                    <div class="text-3xl">✅</div>
                </div>
            </div>
            
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Rejected</p>
                        <p class="text-3xl font-bold text-red-600"><%= rejectedCount %></p>
                    </div>
                    <div class="text-3xl">❌</div>
                </div>
            </div>
            
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Total Rooms</p>
                        <p class="text-3xl font-bold text-blue-600"><%= totalRooms %></p>
                    </div>
                    <div class="text-3xl">🏢</div>
                </div>
            </div>
            
            <div class="bg-white rounded-lg shadow p-6">
                <div class="flex items-center">
                    <div class="flex-1">
                        <p class="text-gray-500 text-sm">Available</p>
                        <p class="text-3xl font-bold text-green-600"><%= availableRooms %></p>
                    </div>
                    <div class="text-3xl">🟢</div>
                </div>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <div class="bg-white rounded-lg shadow p-6 mb-8">
            <h2 class="text-xl font-bold text-gray-800 mb-4">Quick Actions</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <a href="admin_request_list.jsp" class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-4 px-6 rounded-lg text-center transition">
                    📋 View All Requests
                </a>
                <a href="manage_rooms.jsp" class="bg-green-600 hover:bg-green-700 text-white font-semibold py-4 px-6 rounded-lg text-center transition">
                    🏢 Manage Rooms
                </a>
            </div>
        </div>
        
        <!-- Pending Requests -->
        <div class="bg-white rounded-lg shadow p-6">
            <div class="flex justify-between items-center mb-4">
                <h2 class="text-xl font-bold text-gray-800">Pending Requests</h2>
                <a href="admin_request_list.jsp?status=pending" class="text-blue-600 hover:text-blue-800 font-semibold">
                    View All →
                </a>
            </div>
            
            <%@ page import="com.majapahit.model.Reservation" %>
            <%@ page import="java.util.List" %>
            <%
                List<Reservation> pendingReservations = reservationDAO.getReservationsByStatus("pending");
                if (pendingReservations.isEmpty()) {
            %>
                <p class="text-gray-500 text-center py-8">No pending requests at the moment.</p>
            <%
                } else {
            %>
                <div class="overflow-x-auto">
                    <table class="min-w-full">
                        <thead class="bg-gray-100">
                            <tr>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Student</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Room</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Date & Time</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Purpose</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Actions</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200">
                            <%
                                int limit = Math.min(10, pendingReservations.size());
                                for (int i = 0; i < limit; i++) {
                                    Reservation r = pendingReservations.get(i);
                            %>
                            <tr class="hover:bg-gray-50">
                                <td class="px-4 py-3">
                                    <div class="text-sm font-medium text-gray-900"><%= r.getUserFullName() %></div>
                                    <div class="text-xs text-gray-500"><%= r.getUserName() %></div>
                                </td>
                                <td class="px-4 py-3 text-sm text-gray-900"><%= r.getRoomName() %></td>
                                <td class="px-4 py-3">
                                    <div class="text-sm text-gray-900"><%= r.getReservationDate() %></div>
                                    <div class="text-xs text-gray-500"><%= r.getFormattedTimeRange() %></div>
                                </td>
                                <td class="px-4 py-3 text-sm text-gray-600"><%= r.getPurpose().substring(0, Math.min(r.getPurpose().length(), 50)) %>...</td>
                                <td class="px-4 py-3">
                                    <form method="post" action="admin" class="flex space-x-2">
                                        <input type="hidden" name="action" value="updateStatus">
                                        <input type="hidden" name="reservationId" value="<%= r.getReservationId() %>">
                                        <input type="hidden" name="adminNotes" value="">
                                        <button type="submit" name="status" value="approved" 
                                                class="bg-green-500 hover:bg-green-600 text-white text-xs px-3 py-1 rounded">
                                            Approve
                                        </button>
                                        <button type="submit" name="status" value="rejected" 
                                                class="bg-red-500 hover:bg-red-600 text-white text-xs px-3 py-1 rounded">
                                            Reject
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
