package com.majapahit.servlet;

import com.majapahit.dao.ReservationDAO;
import com.majapahit.model.Reservation;
import com.majapahit.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for handling admin operations
 */
@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private ReservationDAO reservationDAO;
    
    @Override
    public void init() {
        reservationDAO = new ReservationDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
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
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "listRequests";
        }
        
        switch (action) {
            case "listRequests":
                listAllRequests(request, response);
                break;
            case "viewRequest":
                viewRequest(request, response);
                break;
            default:
                listAllRequests(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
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
        
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect("admin_dashboard.jsp");
            return;
        }
        
        switch (action) {
            case "updateStatus":
                updateReservationStatus(request, response);
                break;
            default:
                response.sendRedirect("admin_dashboard.jsp");
        }
    }
    
    private void listAllRequests(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String statusFilter = request.getParameter("status");
        List<Reservation> reservations;
        
        if (statusFilter != null && !statusFilter.isEmpty()) {
            reservations = reservationDAO.getReservationsByStatus(statusFilter);
        } else {
            reservations = reservationDAO.getAllReservations();
        }
        
        request.setAttribute("reservations", reservations);
        request.setAttribute("statusFilter", statusFilter);
        request.getRequestDispatcher("admin_request_list.jsp").forward(request, response);
    }
    
    private void viewRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int reservationId = Integer.parseInt(request.getParameter("id"));
        Reservation reservation = reservationDAO.getReservationById(reservationId);
        
        if (reservation != null) {
            request.setAttribute("reservation", reservation);
            request.getRequestDispatcher("admin_request_detail.jsp").forward(request, response);
        } else {
            response.sendRedirect("admin?action=listRequests&error=Reservation not found");
        }
    }
    
    private void updateReservationStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int reservationId = Integer.parseInt(request.getParameter("reservationId"));
            String status = request.getParameter("status");
            String adminNotes = request.getParameter("adminNotes");
            
            if (!status.equals("approved") && !status.equals("rejected") && !status.equals("pending")) {
                response.sendRedirect("admin_dashboard.jsp?error=Invalid status");
                return;
            }
            
            if (reservationDAO.updateReservationStatus(reservationId, status, adminNotes)) {
                String message;
                
                // If approving, automatically reject conflicting reservations
                if (status.equals("approved")) {
                    int rejectedCount = reservationDAO.rejectConflictingReservations(reservationId);
                    if (rejectedCount > 0) {
                        message = "Reservation approved successfully. " + rejectedCount + " conflicting reservation(s) automatically rejected.";
                    } else {
                        message = "Reservation approved successfully";
                    }
                } else {
                    message = "Reservation rejected";
                }
                
                response.sendRedirect("admin_dashboard.jsp?success=" + message);
            } else {
                response.sendRedirect("admin_dashboard.jsp?error=Failed to update reservation status");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Invalid input data");
        }
    }
}
