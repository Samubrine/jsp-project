package com.majapahit.servlet;

import com.majapahit.dao.RoomDAO;
import com.majapahit.model.Room;
import com.majapahit.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for handling room operations
 */
@WebServlet("/rooms")
public class RoomServlet extends HttpServlet {
    private RoomDAO roomDAO;
    
    @Override
    public void init() {
        roomDAO = new RoomDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                listRooms(request, response);
                break;
            case "available":
                listAvailableRooms(request, response);
                break;
            case "view":
                viewRoom(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteRoom(request, response);
                break;
            default:
                listRooms(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect("rooms?action=list");
            return;
        }
        
        switch (action) {
            case "create":
                createRoom(request, response);
                break;
            case "update":
                updateRoom(request, response);
                break;
            case "updateStatus":
                updateRoomStatus(request, response);
                break;
            default:
                response.sendRedirect("rooms?action=list");
        }
    }
    
    private void listRooms(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Room> rooms = roomDAO.getAllRooms();
        request.setAttribute("rooms", rooms);
        request.getRequestDispatcher("room_list.jsp").forward(request, response);
    }
    
    private void listAvailableRooms(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Room> rooms = roomDAO.getAvailableRooms();
        request.setAttribute("rooms", rooms);
        request.getRequestDispatcher("room_list.jsp").forward(request, response);
    }
    
    private void viewRoom(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int roomId = Integer.parseInt(request.getParameter("id"));
        Room room = roomDAO.getRoomById(roomId);
        
        if (room != null) {
            request.setAttribute("room", room);
            request.getRequestDispatcher("room_detail.jsp").forward(request, response);
        } else {
            response.sendRedirect("rooms?action=list&error=Room not found");
        }
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!user.isAdmin()) {
            response.sendRedirect("student_dashboard.jsp");
            return;
        }
        
        int roomId = Integer.parseInt(request.getParameter("id"));
        Room room = roomDAO.getRoomById(roomId);
        
        if (room != null) {
            request.setAttribute("room", room);
            request.getRequestDispatcher("edit_room.jsp").forward(request, response);
        } else {
            response.sendRedirect("manage_rooms.jsp?error=Room not found");
        }
    }
    
    private void createRoom(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!user.isAdmin()) {
            response.sendRedirect("student_dashboard.jsp");
            return;
        }
        
        String roomName = request.getParameter("roomName");
        int capacity = Integer.parseInt(request.getParameter("capacity"));
        String status = request.getParameter("status");
        String description = request.getParameter("description");
        
        Room room = new Room(roomName, capacity, status, description);
        
        if (roomDAO.createRoom(room)) {
            response.sendRedirect("manage_rooms.jsp?success=Room created successfully");
        } else {
            response.sendRedirect("manage_rooms.jsp?error=Failed to create room");
        }
    }
    
    private void updateRoom(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!user.isAdmin()) {
            response.sendRedirect("student_dashboard.jsp");
            return;
        }
        
        int roomId = Integer.parseInt(request.getParameter("roomId"));
        String roomName = request.getParameter("roomName");
        int capacity = Integer.parseInt(request.getParameter("capacity"));
        String status = request.getParameter("status");
        String description = request.getParameter("description");
        
        Room room = new Room();
        room.setRoomId(roomId);
        room.setRoomName(roomName);
        room.setCapacity(capacity);
        room.setStatus(status);
        room.setDescription(description);
        
        if (roomDAO.updateRoom(room)) {
            response.sendRedirect("manage_rooms.jsp?success=Room updated successfully");
        } else {
            response.sendRedirect("manage_rooms.jsp?error=Failed to update room");
        }
    }
    
    private void updateRoomStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!user.isAdmin()) {
            response.sendRedirect("student_dashboard.jsp");
            return;
        }
        
        int roomId = Integer.parseInt(request.getParameter("roomId"));
        String status = request.getParameter("status");
        
        if (roomDAO.updateRoomStatus(roomId, status)) {
            response.sendRedirect("manage_rooms.jsp?success=Room status updated successfully");
        } else {
            response.sendRedirect("manage_rooms.jsp?error=Failed to update room status");
        }
    }
    
    private void deleteRoom(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!user.isAdmin()) {
            response.sendRedirect("student_dashboard.jsp");
            return;
        }
        
        int roomId = Integer.parseInt(request.getParameter("id"));
        
        if (roomDAO.deleteRoom(roomId)) {
            response.sendRedirect("manage_rooms.jsp?success=Room deleted successfully");
        } else {
            response.sendRedirect("manage_rooms.jsp?error=Failed to delete room");
        }
    }
}
