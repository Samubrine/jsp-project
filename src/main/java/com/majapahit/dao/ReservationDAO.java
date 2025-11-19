package com.majapahit.dao;

import com.majapahit.model.Reservation;
import com.majapahit.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Reservation operations
 */
public class ReservationDAO {
    
    /**
     * Get all reservations with user and room information
     */
    public List<Reservation> getAllReservations() {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT r.*, u.username, u.full_name, ro.room_name " +
                     "FROM reservations r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "JOIN rooms ro ON r.room_id = ro.room_id " +
                     "ORDER BY r.reservation_date DESC, r.start_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                reservations.add(extractReservationFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }
    
    /**
     * Get reservations by user ID
     */
    public List<Reservation> getReservationsByUserId(int userId) {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT r.*, u.username, u.full_name, ro.room_name " +
                     "FROM reservations r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "JOIN rooms ro ON r.room_id = ro.room_id " +
                     "WHERE r.user_id = ? " +
                     "ORDER BY r.reservation_date DESC, r.start_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    reservations.add(extractReservationFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }
    
    /**
     * Get reservations by status
     */
    public List<Reservation> getReservationsByStatus(String status) {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT r.*, u.username, u.full_name, ro.room_name " +
                     "FROM reservations r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "JOIN rooms ro ON r.room_id = ro.room_id " +
                     "WHERE r.status = ? " +
                     "ORDER BY r.reservation_date DESC, r.start_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    reservations.add(extractReservationFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }
    
    /**
     * Get reservation by ID
     */
    public Reservation getReservationById(int reservationId) {
        String sql = "SELECT r.*, u.username, u.full_name, ro.room_name " +
                     "FROM reservations r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "JOIN rooms ro ON r.room_id = ro.room_id " +
                     "WHERE r.reservation_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, reservationId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return extractReservationFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * Create a new reservation
     */
    public boolean createReservation(Reservation reservation) {
        String sql = "INSERT INTO reservations (user_id, room_id, reservation_date, start_time, end_time, purpose, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, reservation.getUserId());
            stmt.setInt(2, reservation.getRoomId());
            stmt.setDate(3, reservation.getReservationDate());
            stmt.setTime(4, reservation.getStartTime());
            stmt.setTime(5, reservation.getEndTime());
            stmt.setString(6, reservation.getPurpose());
            stmt.setString(7, reservation.getStatus());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Update reservation
     */
    public boolean updateReservation(Reservation reservation) {
        String sql = "UPDATE reservations SET room_id = ?, reservation_date = ?, start_time = ?, " +
                     "end_time = ?, purpose = ?, updated_at = CURRENT_TIMESTAMP WHERE reservation_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, reservation.getRoomId());
            stmt.setDate(2, reservation.getReservationDate());
            stmt.setTime(3, reservation.getStartTime());
            stmt.setTime(4, reservation.getEndTime());
            stmt.setString(5, reservation.getPurpose());
            stmt.setInt(6, reservation.getReservationId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Update reservation status (for admin approval/rejection)
     */
    public boolean updateReservationStatus(int reservationId, String status, String adminNotes) {
        String sql = "UPDATE reservations SET status = ?, admin_notes = ?, updated_at = CURRENT_TIMESTAMP " +
                     "WHERE reservation_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setString(2, adminNotes);
            stmt.setInt(3, reservationId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Delete reservation
     */
    public boolean deleteReservation(int reservationId) {
        String sql = "DELETE FROM reservations WHERE reservation_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, reservationId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Check if room is available for a specific date and time
     */
    public boolean isRoomAvailable(int roomId, Date date, Time startTime, Time endTime, Integer excludeReservationId) {
        String sql = "SELECT COUNT(*) as count FROM reservations " +
                     "WHERE room_id = ? AND reservation_date = ? AND status != 'rejected' " +
                     "AND ((start_time < ? AND end_time > ?) OR (start_time < ? AND end_time > ?) " +
                     "OR (start_time >= ? AND end_time <= ?))";
        
        if (excludeReservationId != null) {
            sql += " AND reservation_id != ?";
        }
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, roomId);
            stmt.setDate(2, date);
            stmt.setTime(3, endTime);
            stmt.setTime(4, startTime);
            stmt.setTime(5, startTime);
            stmt.setTime(6, startTime);
            stmt.setTime(7, startTime);
            stmt.setTime(8, endTime);
            
            if (excludeReservationId != null) {
                stmt.setInt(9, excludeReservationId);
            }
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count") == 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Get reservation count by status
     */
    public int getReservationCountByStatus(String status) {
        String sql = "SELECT COUNT(*) as count FROM reservations WHERE status = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * Get conflicting pending reservations for the same room, date, and overlapping time
     * Excludes the specified reservation ID
     */
    public List<Reservation> getConflictingReservations(int reservationId) {
        List<Reservation> conflictingReservations = new ArrayList<>();
        
        // First get the approved reservation details
        Reservation approvedReservation = getReservationById(reservationId);
        if (approvedReservation == null) {
            return conflictingReservations;
        }
        
        // Check for time overlap: two ranges overlap if start1 < end2 AND end1 > start2
        String sql = "SELECT r.*, u.username, u.full_name, ro.room_name " +
                     "FROM reservations r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "JOIN rooms ro ON r.room_id = ro.room_id " +
                     "WHERE r.room_id = ? AND r.reservation_date = ? AND r.status = 'pending' " +
                     "AND r.reservation_id != ? " +
                     "AND r.start_time < ? AND r.end_time > ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, approvedReservation.getRoomId());
            stmt.setDate(2, approvedReservation.getReservationDate());
            stmt.setInt(3, reservationId);
            stmt.setTime(4, approvedReservation.getEndTime());
            stmt.setTime(5, approvedReservation.getStartTime());
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    conflictingReservations.add(extractReservationFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return conflictingReservations;
    }
    
    /**
     * Automatically reject conflicting reservations when one is approved
     * Returns the number of reservations rejected
     */
    public int rejectConflictingReservations(int approvedReservationId) {
        List<Reservation> conflicting = getConflictingReservations(approvedReservationId);
        int rejectedCount = 0;
        
        for (Reservation reservation : conflicting) {
            String autoRejectNote = "Automatically rejected due to conflicting approved reservation #" + approvedReservationId;
            if (updateReservationStatus(reservation.getReservationId(), "rejected", autoRejectNote)) {
                rejectedCount++;
            }
        }
        
        return rejectedCount;
    }
    
    /**
     * Helper method to extract Reservation object from ResultSet
     */
    private Reservation extractReservationFromResultSet(ResultSet rs) throws SQLException {
        Reservation reservation = new Reservation();
        reservation.setReservationId(rs.getInt("reservation_id"));
        reservation.setUserId(rs.getInt("user_id"));
        reservation.setRoomId(rs.getInt("room_id"));
        reservation.setReservationDate(rs.getDate("reservation_date"));
        reservation.setStartTime(rs.getTime("start_time"));
        reservation.setEndTime(rs.getTime("end_time"));
        reservation.setPurpose(rs.getString("purpose"));
        reservation.setStatus(rs.getString("status"));
        reservation.setAdminNotes(rs.getString("admin_notes"));
        reservation.setCreatedAt(rs.getTimestamp("created_at"));
        reservation.setUpdatedAt(rs.getTimestamp("updated_at"));
        
        // Set joined fields if available
        try {
            reservation.setUserName(rs.getString("username"));
            reservation.setUserFullName(rs.getString("full_name"));
            reservation.setRoomName(rs.getString("room_name"));
        } catch (SQLException e) {
            // Fields not available in this query
        }
        
        return reservation;
    }
}
