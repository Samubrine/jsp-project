package com.majapahit.model;

import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

/**
 * Reservation model class representing room reservation requests
 */
public class Reservation {
    private int reservationId;
    private int userId;
    private int roomId;
    private Date reservationDate;
    private Time startTime;
    private Time endTime;
    private String purpose;
    private String status; // "pending", "approved", "rejected"
    private String adminNotes;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Additional fields for joined data
    private String userName;
    private String roomName;
    private String userFullName;
    
    // Constructors
    public Reservation() {}
    
    public Reservation(int userId, int roomId, Date reservationDate, Time startTime, Time endTime, String purpose) {
        this.userId = userId;
        this.roomId = roomId;
        this.reservationDate = reservationDate;
        this.startTime = startTime;
        this.endTime = endTime;
        this.purpose = purpose;
        this.status = "pending";
    }
    
    // Getters and Setters
    public int getReservationId() {
        return reservationId;
    }
    
    public void setReservationId(int reservationId) {
        this.reservationId = reservationId;
    }
    
    public int getUserId() {
        return userId;
    }
    
    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    public int getRoomId() {
        return roomId;
    }
    
    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }
    
    public Date getReservationDate() {
        return reservationDate;
    }
    
    public void setReservationDate(Date reservationDate) {
        this.reservationDate = reservationDate;
    }
    
    public Time getStartTime() {
        return startTime;
    }
    
    public void setStartTime(Time startTime) {
        this.startTime = startTime;
    }
    
    public Time getEndTime() {
        return endTime;
    }
    
    public void setEndTime(Time endTime) {
        this.endTime = endTime;
    }
    
    public String getPurpose() {
        return purpose;
    }
    
    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getAdminNotes() {
        return adminNotes;
    }
    
    public void setAdminNotes(String adminNotes) {
        this.adminNotes = adminNotes;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public Timestamp getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    public String getUserName() {
        return userName;
    }
    
    public void setUserName(String userName) {
        this.userName = userName;
    }
    
    public String getRoomName() {
        return roomName;
    }
    
    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }
    
    public String getUserFullName() {
        return userFullName;
    }
    
    public void setUserFullName(String userFullName) {
        this.userFullName = userFullName;
    }
    
    // Helper methods
    public boolean isPending() {
        return "pending".equalsIgnoreCase(status);
    }
    
    public boolean isApproved() {
        return "approved".equalsIgnoreCase(status);
    }
    
    public boolean isRejected() {
        return "rejected".equalsIgnoreCase(status);
    }
    
    public String getStatusBadgeClass() {
        switch (status.toLowerCase()) {
            case "pending":
                return "bg-yellow-100 text-yellow-800";
            case "approved":
                return "bg-green-100 text-green-800";
            case "rejected":
                return "bg-red-100 text-red-800";
            default:
                return "bg-gray-100 text-gray-800";
        }
    }
    
    public String getFormattedTimeRange() {
        return startTime.toString().substring(0, 5) + " - " + endTime.toString().substring(0, 5);
    }
    
    @Override
    public String toString() {
        return "Reservation{" +
                "reservationId=" + reservationId +
                ", userId=" + userId +
                ", roomId=" + roomId +
                ", reservationDate=" + reservationDate +
                ", status='" + status + '\'' +
                '}';
    }
}
