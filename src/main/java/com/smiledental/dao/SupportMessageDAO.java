package com.smiledental.dao;

import com.smiledental.model.SupportMessage;
import com.smiledental.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SupportMessageDAO {
    
    public boolean createSupportMessage(SupportMessage supportMessage) {
        String sql = "INSERT INTO support_messages (name, email, subject, message, status, priority, assigned_to, created_at, updated_at, clinic_id, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, supportMessage.getName());
            pstmt.setString(2, supportMessage.getEmail());
            pstmt.setString(3, supportMessage.getSubject());
            pstmt.setString(4, supportMessage.getMessage());
            pstmt.setString(5, supportMessage.getStatus());
            pstmt.setString(6, supportMessage.getPriority());
            
            if (supportMessage.getAssignedTo() != null) {
                pstmt.setInt(7, supportMessage.getAssignedTo());
            } else {
                pstmt.setNull(7, Types.INTEGER);
            }
            
            pstmt.setTimestamp(8, new Timestamp(supportMessage.getCreatedAt().getTime()));
            pstmt.setTimestamp(9, new Timestamp(supportMessage.getUpdatedAt().getTime()));
            pstmt.setInt(10, supportMessage.getClinicId());
            pstmt.setString(11, supportMessage.getNotes());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error creating support message: " + e.getMessage());
            return false;
        }
    }
    
    public SupportMessage getSupportMessageById(int id) {
        String sql = "SELECT sm.*, u.first_name as assigned_to_name " +
                     "FROM support_messages sm " +
                     "LEFT JOIN users u ON sm.assigned_to = u.id " +
                     "WHERE sm.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToSupportMessage(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting support message by ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public List<SupportMessage> getAllSupportMessages() {
        List<SupportMessage> supportMessages = new ArrayList<>();
        String sql = "SELECT sm.*, u.first_name as assigned_to_name " +
                     "FROM support_messages sm " +
                     "LEFT JOIN users u ON sm.assigned_to = u.id " +
                     "ORDER BY sm.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                supportMessages.add(mapResultSetToSupportMessage(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting all support messages: " + e.getMessage());
        }
        
        return supportMessages;
    }
    
    public List<SupportMessage> getSupportMessagesByEmail(String email) {
        List<SupportMessage> supportMessages = new ArrayList<>();
        String sql = "SELECT sm.*, u.first_name as assigned_to_name " +
                     "FROM support_messages sm " +
                     "LEFT JOIN users u ON sm.assigned_to = u.id " +
                     "WHERE sm.email = ? " +
                     "ORDER BY sm.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                supportMessages.add(mapResultSetToSupportMessage(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting support messages by email: " + e.getMessage());
        }
        
        return supportMessages;
    }
    
    public List<SupportMessage> getSupportMessagesByStatus(String status) {
        List<SupportMessage> supportMessages = new ArrayList<>();
        String sql = "SELECT sm.*, u.first_name as assigned_to_name " +
                     "FROM support_messages sm " +
                     "LEFT JOIN users u ON sm.assigned_to = u.id " +
                     "WHERE sm.status = ? " +
                     "ORDER BY sm.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                supportMessages.add(mapResultSetToSupportMessage(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting support messages by status: " + e.getMessage());
        }
        
        return supportMessages;
    }
    
    public List<SupportMessage> getSupportMessagesByPriority(String priority) {
        List<SupportMessage> supportMessages = new ArrayList<>();
        String sql = "SELECT sm.*, u.first_name as assigned_to_name " +
                     "FROM support_messages sm " +
                     "LEFT JOIN users u ON sm.assigned_to = u.id " +
                     "WHERE sm.priority = ? " +
                     "ORDER BY sm.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, priority);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                supportMessages.add(mapResultSetToSupportMessage(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting support messages by priority: " + e.getMessage());
        }
        
        return supportMessages;
    }
    
    public List<SupportMessage> getSupportMessagesByAssignedTo(int assignedTo) {
        List<SupportMessage> supportMessages = new ArrayList<>();
        String sql = "SELECT sm.*, u.first_name as assigned_to_name " +
                     "FROM support_messages sm " +
                     "LEFT JOIN users u ON sm.assigned_to = u.id " +
                     "WHERE sm.assigned_to = ? " +
                     "ORDER BY sm.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, assignedTo);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                supportMessages.add(mapResultSetToSupportMessage(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting support messages by assigned to: " + e.getMessage());
        }
        
        return supportMessages;
    }
    
    public boolean updateSupportMessage(SupportMessage supportMessage) {
        String sql = "UPDATE support_messages SET name = ?, email = ?, subject = ?, message = ?, status = ?, priority = ?, assigned_to = ?, updated_at = ?, notes = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, supportMessage.getName());
            pstmt.setString(2, supportMessage.getEmail());
            pstmt.setString(3, supportMessage.getSubject());
            pstmt.setString(4, supportMessage.getMessage());
            pstmt.setString(5, supportMessage.getStatus());
            pstmt.setString(6, supportMessage.getPriority());
            
            if (supportMessage.getAssignedTo() != null) {
                pstmt.setInt(7, supportMessage.getAssignedTo());
            } else {
                pstmt.setNull(7, Types.INTEGER);
            }
            
            pstmt.setTimestamp(8, new Timestamp(supportMessage.getUpdatedAt().getTime()));
            pstmt.setString(9, supportMessage.getNotes());
            pstmt.setInt(10, supportMessage.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating support message: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deleteSupportMessage(int id) {
        String sql = "DELETE FROM support_messages WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error deleting support message: " + e.getMessage());
            return false;
        }
    }
    
    public int getNewMessageCount() {
        String sql = "SELECT COUNT(*) FROM support_messages WHERE status = 'NEW'";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting new message count: " + e.getMessage());
        }
        
        return 0;
    }
    
    public int getUrgentMessageCount() {
        String sql = "SELECT COUNT(*) FROM support_messages WHERE priority = 'URGENT' AND status != 'CLOSED'";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting urgent message count: " + e.getMessage());
        }
        
        return 0;
    }
    
    private SupportMessage mapResultSetToSupportMessage(ResultSet rs) throws SQLException {
        SupportMessage supportMessage = new SupportMessage();
        supportMessage.setId(rs.getInt("id"));
        supportMessage.setName(rs.getString("name"));
        supportMessage.setEmail(rs.getString("email"));
        supportMessage.setSubject(rs.getString("subject"));
        supportMessage.setMessage(rs.getString("message"));
        supportMessage.setStatus(rs.getString("status"));
        supportMessage.setPriority(rs.getString("priority"));
        
        int assignedTo = rs.getInt("assigned_to");
        if (!rs.wasNull()) {
            supportMessage.setAssignedTo(assignedTo);
        }
        
        supportMessage.setCreatedAt(rs.getTimestamp("created_at"));
        supportMessage.setUpdatedAt(rs.getTimestamp("updated_at"));
        supportMessage.setClinicId(rs.getInt("clinic_id"));
        supportMessage.setNotes(rs.getString("notes"));
        supportMessage.setAssignedToName(rs.getString("assigned_to_name"));
        
        return supportMessage;
    }
} 