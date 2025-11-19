<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.User" %>
<%@ page import="com.majapahit.model.Reservation" %>
<%@ page import="com.majapahit.dao.ReservationDAO" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isAdmin()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    ReservationDAO reservationDAO = new ReservationDAO();
    String statusFilter = request.getParameter("status");
    List<Reservation> reservations;
    
    if (statusFilter != null && !statusFilter.isEmpty()) {
        reservations = reservationDAO.getReservationsByStatus(statusFilter);
    } else {
        reservations = reservationDAO.getAllReservations();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Requests - Majapahit</title>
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
        <div class="bg-white rounded-lg shadow-lg p-6">
            <div class="flex justify-between items-center mb-6">
                <h2 class="text-2xl font-bold text-gray-800">📋 All Reservation Requests</h2>
                
                <!-- Filter by Status -->
                <div class="flex space-x-2">
                    <a href="admin_request_list.jsp" 
                       class="px-4 py-2 rounded <%= statusFilter == null ? "bg-blue-600 text-white" : "bg-gray-200 text-gray-700" %>">
                        All
                    </a>
                    <a href="admin_request_list.jsp?status=pending" 
                       class="px-4 py-2 rounded <%= "pending".equals(statusFilter) ? "bg-yellow-600 text-white" : "bg-gray-200 text-gray-700" %>">
                        Pending
                    </a>
                    <a href="admin_request_list.jsp?status=approved" 
                       class="px-4 py-2 rounded <%= "approved".equals(statusFilter) ? "bg-green-600 text-white" : "bg-gray-200 text-gray-700" %>">
                        Approved
                    </a>
                    <a href="admin_request_list.jsp?status=rejected" 
                       class="px-4 py-2 rounded <%= "rejected".equals(statusFilter) ? "bg-red-600 text-white" : "bg-gray-200 text-gray-700" %>">
                        Rejected
                    </a>
                </div>
            </div>
            
            <% if (reservations.isEmpty()) { %>
                <p class="text-gray-500 text-center py-8">No requests found.</p>
            <% } else { %>
                <div class="overflow-x-auto">
                    <table class="min-w-full">
                        <thead class="bg-gray-100">
                            <tr>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">ID</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Student</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Room</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Date & Time</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Purpose</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Status</th>
                                <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Actions</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200">
                            <%
                                for (Reservation r : reservations) {
                            %>
                            <tr class="hover:bg-gray-50">
                                <td class="px-4 py-3 text-sm text-gray-900">#<%= r.getReservationId() %></td>
                                <td class="px-4 py-3">
                                    <div class="text-sm font-medium text-gray-900"><%= r.getUserFullName() %></div>
                                    <div class="text-xs text-gray-500"><%= r.getUserName() %></div>
                                </td>
                                <td class="px-4 py-3 text-sm text-gray-900"><%= r.getRoomName() %></td>
                                <td class="px-4 py-3">
                                    <div class="text-sm text-gray-900"><%= r.getReservationDate() %></div>
                                    <div class="text-xs text-gray-500"><%= r.getFormattedTimeRange() %></div>
                                </td>
                                <td class="px-4 py-3 text-sm text-gray-600 max-w-xs truncate"><%= r.getPurpose() %></td>
                                <td class="px-4 py-3">
                                    <span class="px-3 py-1 rounded-full text-xs font-semibold <%= r.getStatusBadgeClass() %>">
                                        <%= r.getStatus().toUpperCase() %>
                                    </span>
                                </td>
                                <td class="px-4 py-3">
                                    <% if (r.isPending()) { %>
                                        <form method="post" action="admin" class="flex space-x-2">
                                            <input type="hidden" name="action" value="updateStatus">
                                            <input type="hidden" name="reservationId" value="<%= r.getReservationId() %>">
                                            <input type="hidden" name="adminNotes" value="">
                                            <button type="submit" name="status" value="approved" 
                                                    class="bg-green-500 hover:bg-green-600 text-white text-xs px-3 py-1 rounded">
                                                ✓ Approve
                                            </button>
                                            <button type="submit" name="status" value="rejected" 
                                                    class="bg-red-500 hover:bg-red-600 text-white text-xs px-3 py-1 rounded">
                                                ✗ Reject
                                            </button>
                                        </form>
                                    <% } else { %>
                                        <span class="text-xs text-gray-500">
                                            <%= r.isApproved() ? "Approved" : "Rejected" %>
                                        </span>
                                    <% } %>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
