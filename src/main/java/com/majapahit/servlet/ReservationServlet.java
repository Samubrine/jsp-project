package com.majapahit.servlet;

import com.majapahit.dao.ReservationDAO;
import com.majapahit.dao.RoomDAO;
import com.majapahit.model.Reservation;
import com.majapahit.model.Room;
import com.majapahit.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

/**
 * Servlet for handling reservation requests
 */
@WebServlet("/reservations")
public class ReservationServlet extends HttpServlet {
    private ReservationDAO reservationDAO;
    private RoomDAO roomDAO;
    
    @Override
    public void init() {
        reservationDAO = new ReservationDAO();
        roomDAO = new RoomDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                listReservations(request, response);
                break;
            case "new":
                showReservationForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteReservation(request, response);
                break;
            default:
                listReservations(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect("student_dashboard.jsp");
            return;
        }
        
        switch (action) {
            case "create":
                createReservation(request, response);
                break;
            case "update":
                updateReservation(request, response);
                break;
            default:
                response.sendRedirect("student_dashboard.jsp");
        }
    }
    
    private void listReservations(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        List<Reservation> reservations = reservationDAO.getReservationsByUserId(user.getUserId());
        request.setAttribute("reservations", reservations);
        request.getRequestDispatcher("my_reservations.jsp").forward(request, response);
    }
    
    private void showReservationForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Room> availableRooms = roomDAO.getAvailableRooms();
        request.setAttribute("rooms", availableRooms);
        request.getRequestDispatcher("request_form.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int reservationId = Integer.parseInt(request.getParameter("id"));
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        Reservation reservation = reservationDAO.getReservationById(reservationId);
        
        // Check if reservation belongs to the user
        if (reservation != null && reservation.getUserId() == user.getUserId()) {
            // Only allow editing if status is pending
            if (!reservation.isPending()) {
                response.sendRedirect("reservations?action=list&error=Cannot edit approved or rejected reservations");
                return;
            }
            
            List<Room> availableRooms = roomDAO.getAvailableRooms();
            request.setAttribute("reservation", reservation);
            request.setAttribute("rooms", availableRooms);
            request.getRequestDispatcher("edit_request.jsp").forward(request, response);
        } else {
            response.sendRedirect("reservations?action=list&error=Reservation not found");
        }
    }
    
    private void createReservation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        try {
            int roomId = Integer.parseInt(request.getParameter("roomId"));
            Date reservationDate = Date.valueOf(request.getParameter("reservationDate"));
            Time startTime = Time.valueOf(request.getParameter("startTime") + ":00");
            Time endTime = Time.valueOf(request.getParameter("endTime") + ":00");
            String purpose = request.getParameter("purpose");
            
            // Validate that end time is after start time
            if (endTime.before(startTime) || endTime.equals(startTime)) {
                response.sendRedirect("reservations?action=new&error=End time must be after start time");
                return;
            }
            
            // Check if room is available for the selected time
            if (!reservationDAO.isRoomAvailable(roomId, reservationDate, startTime, endTime, null)) {
                response.sendRedirect("reservations?action=new&error=Room is not available for the selected time");
                return;
            }
            
            Reservation reservation = new Reservation(
                user.getUserId(),
                roomId,
                reservationDate,
                startTime,
                endTime,
                purpose
            );
            
            if (reservationDAO.createReservation(reservation)) {
                response.sendRedirect("student_dashboard.jsp?success=Reservation request submitted successfully");
            } else {
                response.sendRedirect("reservations?action=new&error=Failed to create reservation");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("reservations?action=new&error=Invalid input data");
        }
    }
    
    private void updateReservation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        try {
            int reservationId = Integer.parseInt(request.getParameter("reservationId"));
            int roomId = Integer.parseInt(request.getParameter("roomId"));
            Date reservationDate = Date.valueOf(request.getParameter("reservationDate"));
            Time startTime = Time.valueOf(request.getParameter("startTime") + ":00");
            Time endTime = Time.valueOf(request.getParameter("endTime") + ":00");
            String purpose = request.getParameter("purpose");
            
            // Get existing reservation to verify ownership
            Reservation existingReservation = reservationDAO.getReservationById(reservationId);
            
            if (existingReservation == null || existingReservation.getUserId() != user.getUserId()) {
                response.sendRedirect("reservations?action=list&error=Unauthorized");
                return;
            }
            
            if (!existingReservation.isPending()) {
                response.sendRedirect("reservations?action=list&error=Cannot edit approved or rejected reservations");
                return;
            }
            
            // Validate that end time is after start time
            if (endTime.before(startTime) || endTime.equals(startTime)) {
                response.sendRedirect("reservations?action=edit&id=" + reservationId + "&error=End time must be after start time");
                return;
            }
            
            // Check if room is available (excluding current reservation)
            if (!reservationDAO.isRoomAvailable(roomId, reservationDate, startTime, endTime, reservationId)) {
                response.sendRedirect("reservations?action=edit&id=" + reservationId + "&error=Room is not available for the selected time");
                return;
            }
            
            Reservation reservation = new Reservation();
            reservation.setReservationId(reservationId);
            reservation.setRoomId(roomId);
            reservation.setReservationDate(reservationDate);
            reservation.setStartTime(startTime);
            reservation.setEndTime(endTime);
            reservation.setPurpose(purpose);
            
            if (reservationDAO.updateReservation(reservation)) {
                response.sendRedirect("student_dashboard.jsp?success=Reservation updated successfully");
            } else {
                response.sendRedirect("reservations?action=edit&id=" + reservationId + "&error=Failed to update reservation");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student_dashboard.jsp?error=Invalid input data");
        }
    }
    
    private void deleteReservation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        int reservationId = Integer.parseInt(request.getParameter("id"));
        
        // Get existing reservation to verify ownership
        Reservation reservation = reservationDAO.getReservationById(reservationId);
        
        if (reservation != null && reservation.getUserId() == user.getUserId()) {
            if (reservationDAO.deleteReservation(reservationId)) {
                response.sendRedirect("student_dashboard.jsp?success=Reservation deleted successfully");
            } else {
                response.sendRedirect("student_dashboard.jsp?error=Failed to delete reservation");
            }
        } else {
            response.sendRedirect("student_dashboard.jsp?error=Unauthorized");
        }
    }
}
