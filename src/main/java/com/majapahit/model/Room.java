package com.majapahit.model;

import java.sql.Timestamp;

/**
 * Room model class representing classroom/laboratory rooms
 */
public class Room {
    private int roomId;
    private String roomName;
    private int capacity;
    private String status; // "available", "booked", "maintenance"
    private String description;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Constructors
    public Room() {}
    
    public Room(int roomId, String roomName, int capacity, String status) {
        this.roomId = roomId;
        this.roomName = roomName;
        this.capacity = capacity;
        this.status = status;
    }
    
    public Room(String roomName, int capacity, String status, String description) {
        this.roomName = roomName;
        this.capacity = capacity;
        this.status = status;
        this.description = description;
    }
    
    // Getters and Setters
    public int getRoomId() {
        return roomId;
    }
    
    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }
    
    public String getRoomName() {
        return roomName;
    }
    
    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }
    
    public int getCapacity() {
        return capacity;
    }
    
    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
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
    
    // Helper methods
    public boolean isAvailable() {
        return "available".equalsIgnoreCase(status);
    }
    
    public boolean isBooked() {
        return "booked".equalsIgnoreCase(status);
    }
    
    public boolean isUnderMaintenance() {
        return "maintenance".equalsIgnoreCase(status);
    }
    
    public String getStatusBadgeClass() {
        switch (status.toLowerCase()) {
            case "available":
                return "bg-green-100 text-green-800";
            case "booked":
                return "bg-red-100 text-red-800";
            case "maintenance":
                return "bg-yellow-100 text-yellow-800";
            default:
                return "bg-gray-100 text-gray-800";
        }
    }
    
    @Override
    public String toString() {
        return "Room{" +
                "roomId=" + roomId +
                ", roomName='" + roomName + '\'' +
                ", capacity=" + capacity +
                ", status='" + status + '\'' +
                '}';
    }
}
