<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.majapahit.model.User" %>
<%@ page import="com.majapahit.model.Reservation" %>
<%@ page import="com.majapahit.dao.ReservationDAO" %>
<%@ page import="java.util.List" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null || !user.isStudent()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get all reservations for this user
    ReservationDAO reservationDAO = new ReservationDAO();
    List<Reservation> reservations = reservationDAO.getReservationsByUserId(user.getUserId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Reservations - Majapahit</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-blue-800 text-white shadow-lg">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <div>
                    <h1 class="text-2xl font-bold">🌸 Majapahit Reservation</h1>
                    <p class="text-sm text-blue-200">My Reservations</p>
                </div>
                <div class="flex items-center space-x-4">
                    <span class="text-sm">Welcome, <%= user.getFullName() %></span>
                    <a href="student_dashboard.jsp" class="bg-gray-700 hover:bg-gray-600 px-4 py-2 rounded transition">
                        ← Dashboard
                    </a>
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
        
        <!-- Page Header -->
        <div class="bg-white rounded-lg shadow p-6 mb-6">
            <div class="flex justify-between items-center">
                <div>
                    <h2 class="text-3xl font-bold text-gray-800 mb-2">📋 My Reservations</h2>
                    <p class="text-gray-600">View and manage all your room reservation requests</p>
                </div>
                <a href="reservations?action=new" 
                   class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-6 rounded-lg transition">
                    ➕ New Reservation
                </a>
            </div>
        </div>
        
        <!-- Statistics Summary -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
            <%
                int totalReservations = reservations.size();
                int pendingCount = 0;
                int approvedCount = 0;
                int rejectedCount = 0;
                
                for (Reservation r : reservations) {
                    if (r.isPending()) pendingCount++;
                    else if (r.isApproved()) approvedCount++;
                    else if (r.isRejected()) rejectedCount++;
                }
            %>
            <div class="bg-white rounded-lg shadow p-4">
                <p class="text-gray-500 text-sm">Total Requests</p>
                <p class="text-3xl font-bold text-blue-600"><%= totalReservations %></p>
            </div>
            <div class="bg-white rounded-lg shadow p-4">
                <p class="text-gray-500 text-sm">Pending</p>
                <p class="text-3xl font-bold text-yellow-600"><%= pendingCount %></p>
            </div>
            <div class="bg-white rounded-lg shadow p-4">
                <p class="text-gray-500 text-sm">Approved</p>
                <p class="text-3xl font-bold text-green-600"><%= approvedCount %></p>
            </div>
            <div class="bg-white rounded-lg shadow p-4">
                <p class="text-gray-500 text-sm">Rejected</p>
                <p class="text-3xl font-bold text-red-600"><%= rejectedCount %></p>
            </div>
        </div>
        
        <!-- Filter Tabs -->
        <div class="bg-white rounded-lg shadow mb-6">
            <div class="flex border-b">
                <button onclick="filterReservations('all')" 
                        id="tab-all"
                        class="px-6 py-3 font-semibold border-b-2 border-blue-600 text-blue-600">
                    All (<%= totalReservations %>)
                </button>
                <button onclick="filterReservations('pending')" 
                        id="tab-pending"
                        class="px-6 py-3 font-semibold text-gray-600 hover:text-blue-600 border-b-2 border-transparent">
                    Pending (<%= pendingCount %>)
                </button>
                <button onclick="filterReservations('approved')" 
                        id="tab-approved"
                        class="px-6 py-3 font-semibold text-gray-600 hover:text-blue-600 border-b-2 border-transparent">
                    Approved (<%= approvedCount %>)
                </button>
                <button onclick="filterReservations('rejected')" 
                        id="tab-rejected"
                        class="px-6 py-3 font-semibold text-gray-600 hover:text-blue-600 border-b-2 border-transparent">
                    Rejected (<%= rejectedCount %>)
                </button>
            </div>
        </div>
        
        <!-- Reservations List -->
        <div class="bg-white rounded-lg shadow">
            <% if (reservations.isEmpty()) { %>
                <div class="p-12 text-center">
                    <div class="text-6xl mb-4">📭</div>
                    <h3 class="text-xl font-semibold text-gray-800 mb-2">No Reservations Yet</h3>
                    <p class="text-gray-600 mb-6">You haven't made any room reservation requests.</p>
                    <a href="reservations?action=new" 
                       class="inline-block bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-6 rounded-lg transition">
                        Create Your First Reservation
                    </a>
                </div>
            <% } else { %>
                <div class="overflow-x-auto">
                    <table class="min-w-full">
                        <thead class="bg-gray-100">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">ID</th>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Room</th>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Date</th>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Time</th>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Purpose</th>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Status</th>
                                <th class="px-6 py-3 text-left text-xs font-semibold text-gray-600 uppercase">Actions</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200">
                            <%
                                for (Reservation r : reservations) {
                                    String statusClass = r.getStatus().toLowerCase();
                            %>
                            <tr class="hover:bg-gray-50 reservation-row" data-status="<%= statusClass %>">
                                <td class="px-6 py-4 text-sm font-medium text-gray-900">#<%= r.getReservationId() %></td>
                                <td class="px-6 py-4">
                                    <div class="text-sm font-semibold text-gray-900"><%= r.getRoomName() %></div>
                                    <div class="text-xs text-gray-500">Room ID: <%= r.getRoomId() %></div>
                                </td>
                                <td class="px-6 py-4 text-sm text-gray-900">
                                    <%= r.getReservationDate() %>
                                </td>
                                <td class="px-6 py-4">
                                    <div class="text-sm text-gray-900"><%= r.getFormattedTimeRange() %></div>
                                    <div class="text-xs text-gray-500">
                                        <%= java.time.Duration.between(
                                            r.getStartTime().toLocalTime(), 
                                            r.getEndTime().toLocalTime()
                                        ).toHours() %> hours
                                    </div>
                                </td>
                                <td class="px-6 py-4">
                                    <div class="text-sm text-gray-900 max-w-xs">
                                        <%= r.getPurpose().length() > 50 ? 
                                            r.getPurpose().substring(0, 50) + "..." : 
                                            r.getPurpose() %>
                                    </div>
                                </td>
                                <td class="px-6 py-4">
                                    <span class="px-3 py-1 rounded-full text-xs font-semibold <%= r.getStatusBadgeClass() %>">
                                        <%= r.getStatus().toUpperCase() %>
                                    </span>
                                    <% if (r.getAdminNotes() != null && !r.getAdminNotes().isEmpty()) { %>
                                        <div class="text-xs text-gray-500 mt-1">
                                            <strong>Note:</strong> <%= r.getAdminNotes() %>
                                        </div>
                                    <% } %>
                                </td>
                                <td class="px-6 py-4">
                                    <div class="flex space-x-2">
                                        <% if (r.isPending()) { %>
                                            <a href="reservations?action=edit&id=<%= r.getReservationId() %>" 
                                               class="bg-yellow-500 hover:bg-yellow-600 text-white text-xs px-3 py-1 rounded transition"
                                               title="Edit this reservation">
                                                ✏️ Edit
                                            </a>
                                            <a href="reservations?action=delete&id=<%= r.getReservationId() %>" 
                                               onclick="return confirm('Are you sure you want to cancel this reservation?')"
                                               class="bg-red-500 hover:bg-red-600 text-white text-xs px-3 py-1 rounded transition"
                                               title="Cancel this reservation">
                                                ❌ Cancel
                                            </a>
                                        <% } else { %>
                                            <span class="text-xs text-gray-400">
                                                <%= r.isApproved() ? "✅ Confirmed" : "❌ Cancelled" %>
                                            </span>
                                        <% } %>
                                    </div>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
                
                <!-- Pagination Info -->
                <div class="px-6 py-4 bg-gray-50 border-t">
                    <p class="text-sm text-gray-600">
                        Showing <strong><%= reservations.size() %></strong> reservation(s)
                    </p>
                </div>
            <% } %>
        </div>
        
        <!-- Help Section -->
        <div class="mt-8 bg-blue-50 border border-blue-200 rounded-lg p-6">
            <h3 class="text-lg font-semibold text-blue-900 mb-3">💡 Need Help?</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm text-blue-800">
                <div>
                    <strong>✏️ Editing:</strong> You can only edit reservations with "Pending" status.
                </div>
                <div>
                    <strong>❌ Canceling:</strong> Deleting a reservation cannot be undone.
                </div>
                <div>
                    <strong>⏳ Pending:</strong> Your request is waiting for admin approval.
                </div>
                <div>
                    <strong>✅ Approved:</strong> Your reservation has been confirmed!
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function filterReservations(status) {
            // Update tab styles
            const tabs = ['all', 'pending', 'approved', 'rejected'];
            tabs.forEach(tab => {
                const tabElement = document.getElementById('tab-' + tab);
                if (tab === status) {
                    tabElement.className = 'px-6 py-3 font-semibold border-b-2 border-blue-600 text-blue-600';
                } else {
                    tabElement.className = 'px-6 py-3 font-semibold text-gray-600 hover:text-blue-600 border-b-2 border-transparent';
                }
            });
            
            // Filter rows
            const rows = document.querySelectorAll('.reservation-row');
            rows.forEach(row => {
                const rowStatus = row.getAttribute('data-status');
                if (status === 'all' || rowStatus === status) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        }
    </script>
</body>
</html>
