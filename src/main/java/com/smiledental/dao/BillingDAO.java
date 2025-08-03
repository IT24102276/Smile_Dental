package com.smiledental.dao;

import com.smiledental.model.Billing;
import com.smiledental.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class BillingDAO {
    
    public boolean createBilling(Billing billing) {
        String sql = "INSERT INTO billing (invoice_number, patient_id, appointment_id, total_amount, paid_amount, balance_amount, payment_method, payment_status, due_date, payment_date, description, notes, created_at, updated_at, clinic_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, billing.getInvoiceNumber());
            pstmt.setInt(2, billing.getPatientId());
            pstmt.setInt(3, billing.getAppointmentId());
            pstmt.setDouble(4, billing.getTotalAmount());
            pstmt.setDouble(5, billing.getPaidAmount());
            pstmt.setDouble(6, billing.getBalanceAmount());
            pstmt.setString(7, billing.getPaymentMethod());
            pstmt.setString(8, billing.getPaymentStatus());
            pstmt.setDate(9, billing.getDueDate() != null ? new java.sql.Date(billing.getDueDate().getTime()) : null);
            pstmt.setDate(10, billing.getPaymentDate() != null ? new java.sql.Date(billing.getPaymentDate().getTime()) : null);
            pstmt.setString(11, billing.getDescription());
            pstmt.setString(12, billing.getNotes());
            pstmt.setTimestamp(13, new Timestamp(billing.getCreatedAt().getTime()));
            pstmt.setTimestamp(14, new Timestamp(billing.getUpdatedAt().getTime()));
            pstmt.setInt(15, billing.getClinicId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error creating billing: " + e.getMessage());
            return false;
        }
    }
    
    public Billing getBillingById(int id) {
        String sql = "SELECT b.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.email as patient_email, p.phone as patient_phone, " +
                     "a.appointment_type, a.appointment_date " +
                     "FROM billing b " +
                     "LEFT JOIN patients p ON b.patient_id = p.id " +
                     "LEFT JOIN appointments a ON b.appointment_id = a.id " +
                     "WHERE b.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToBilling(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting billing by ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public Billing getBillingByInvoiceNumber(String invoiceNumber) {
        String sql = "SELECT b.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.email as patient_email, p.phone as patient_phone, " +
                     "a.appointment_type, a.appointment_date " +
                     "FROM billing b " +
                     "LEFT JOIN patients p ON b.patient_id = p.id " +
                     "LEFT JOIN appointments a ON b.appointment_id = a.id " +
                     "WHERE b.invoice_number = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, invoiceNumber);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToBilling(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting billing by invoice number: " + e.getMessage());
        }
        
        return null;
    }
    
    public List<Billing> getAllBilling() {
        List<Billing> billingList = new ArrayList<>();
        String sql = "SELECT b.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.email as patient_email, p.phone as patient_phone, " +
                     "a.appointment_type, a.appointment_date " +
                     "FROM billing b " +
                     "LEFT JOIN patients p ON b.patient_id = p.id " +
                     "LEFT JOIN appointments a ON b.appointment_id = a.id " +
                     "ORDER BY b.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                billingList.add(mapResultSetToBilling(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting all billing: " + e.getMessage());
        }
        
        return billingList;
    }
    
    public List<Billing> getBillingByPatient(int patientId) {
        List<Billing> billingList = new ArrayList<>();
        String sql = "SELECT b.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.email as patient_email, p.phone as patient_phone, " +
                     "a.appointment_type, a.appointment_date " +
                     "FROM billing b " +
                     "LEFT JOIN patients p ON b.patient_id = p.id " +
                     "LEFT JOIN appointments a ON b.appointment_id = a.id " +
                     "WHERE b.patient_id = ? " +
                     "ORDER BY b.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, patientId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                billingList.add(mapResultSetToBilling(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting billing by patient: " + e.getMessage());
        }
        
        return billingList;
    }
    
    public List<Billing> getBillingByStatus(String paymentStatus) {
        List<Billing> billingList = new ArrayList<>();
        String sql = "SELECT b.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.email as patient_email, p.phone as patient_phone, " +
                     "a.appointment_type, a.appointment_date " +
                     "FROM billing b " +
                     "LEFT JOIN patients p ON b.patient_id = p.id " +
                     "LEFT JOIN appointments a ON b.appointment_id = a.id " +
                     "WHERE b.payment_status = ? " +
                     "ORDER BY b.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, paymentStatus);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                billingList.add(mapResultSetToBilling(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting billing by status: " + e.getMessage());
        }
        
        return billingList;
    }
    
    public List<Billing> getOverdueBilling() {
        List<Billing> billingList = new ArrayList<>();
        String sql = "SELECT b.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.email as patient_email, p.phone as patient_phone, " +
                     "a.appointment_type, a.appointment_date " +
                     "FROM billing b " +
                     "LEFT JOIN patients p ON b.patient_id = p.id " +
                     "LEFT JOIN appointments a ON b.appointment_id = a.id " +
                     "WHERE b.due_date < CURDATE() AND b.payment_status != 'PAID' " +
                     "ORDER BY b.due_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                billingList.add(mapResultSetToBilling(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting overdue billing: " + e.getMessage());
        }
        
        return billingList;
    }
    
    public boolean updateBilling(Billing billing) {
        String sql = "UPDATE billing SET patient_id = ?, appointment_id = ?, total_amount = ?, paid_amount = ?, balance_amount = ?, payment_method = ?, payment_status = ?, due_date = ?, payment_date = ?, description = ?, notes = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, billing.getPatientId());
            pstmt.setInt(2, billing.getAppointmentId());
            pstmt.setDouble(3, billing.getTotalAmount());
            pstmt.setDouble(4, billing.getPaidAmount());
            pstmt.setDouble(5, billing.getBalanceAmount());
            pstmt.setString(6, billing.getPaymentMethod());
            pstmt.setString(7, billing.getPaymentStatus());
            pstmt.setDate(8, billing.getDueDate() != null ? new java.sql.Date(billing.getDueDate().getTime()) : null);
            pstmt.setDate(9, billing.getPaymentDate() != null ? new java.sql.Date(billing.getPaymentDate().getTime()) : null);
            pstmt.setString(10, billing.getDescription());
            pstmt.setString(11, billing.getNotes());
            pstmt.setTimestamp(12, new Timestamp(new Date().getTime()));
            pstmt.setInt(13, billing.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating billing: " + e.getMessage());
            return false;
        }
    }
    
    public boolean updatePayment(int billingId, double paidAmount, String paymentMethod) {
        String sql = "UPDATE billing SET paid_amount = ?, balance_amount = total_amount - ?, payment_method = ?, payment_status = CASE WHEN (total_amount - ?) <= 0 THEN 'PAID' ELSE 'PARTIAL' END, payment_date = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDouble(1, paidAmount);
            pstmt.setDouble(2, paidAmount);
            pstmt.setString(3, paymentMethod);
            pstmt.setDouble(4, paidAmount);
            pstmt.setDate(5, new java.sql.Date(new Date().getTime()));
            pstmt.setTimestamp(6, new Timestamp(new Date().getTime()));
            pstmt.setInt(7, billingId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating payment: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deleteBilling(int id) {
        String sql = "DELETE FROM billing WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error deleting billing: " + e.getMessage());
            return false;
        }
    }
    
    public boolean isInvoiceNumberExists(String invoiceNumber) {
        String sql = "SELECT COUNT(*) FROM billing WHERE invoice_number = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, invoiceNumber);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error checking invoice number existence: " + e.getMessage());
        }
        
        return false;
    }
    
    public String generateInvoiceNumber() {
        String sql = "SELECT COUNT(*) FROM billing";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                int count = rs.getInt(1) + 1;
                return String.format("INV%06d", count);
            }
            
        } catch (SQLException e) {
            System.err.println("Error generating invoice number: " + e.getMessage());
        }
        
        return "INV000001";
    }
    
    public double getTotalRevenue() {
        String sql = "SELECT SUM(paid_amount) FROM billing WHERE payment_status IN ('PAID', 'PARTIAL')";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getDouble(1);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting total revenue: " + e.getMessage());
        }
        
        return 0.0;
    }
    
    public double getOutstandingAmount() {
        String sql = "SELECT SUM(balance_amount) FROM billing WHERE payment_status IN ('PENDING', 'PARTIAL')";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getDouble(1);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting outstanding amount: " + e.getMessage());
        }
        
        return 0.0;
    }
    
    private Billing mapResultSetToBilling(ResultSet rs) throws SQLException {
        Billing billing = new Billing();
        billing.setId(rs.getInt("id"));
        billing.setInvoiceNumber(rs.getString("invoice_number"));
        billing.setPatientId(rs.getInt("patient_id"));
        billing.setAppointmentId(rs.getInt("appointment_id"));
        billing.setTotalAmount(rs.getDouble("total_amount"));
        billing.setPaidAmount(rs.getDouble("paid_amount"));
        billing.setBalanceAmount(rs.getDouble("balance_amount"));
        billing.setPaymentMethod(rs.getString("payment_method"));
        billing.setPaymentStatus(rs.getString("payment_status"));
        
        Date dueDate = rs.getDate("due_date");
        if (dueDate != null) {
            billing.setDueDate(new java.util.Date(dueDate.getTime()));
        }
        
        Date paymentDate = rs.getDate("payment_date");
        if (paymentDate != null) {
            billing.setPaymentDate(new java.util.Date(paymentDate.getTime()));
        }
        
        billing.setDescription(rs.getString("description"));
        billing.setNotes(rs.getString("notes"));
        
        Timestamp createdAt = rs.getTimestamp("created_at");
        if (createdAt != null) {
            billing.setCreatedAt(new java.util.Date(createdAt.getTime()));
        }
        
        Timestamp updatedAt = rs.getTimestamp("updated_at");
        if (updatedAt != null) {
            billing.setUpdatedAt(new java.util.Date(updatedAt.getTime()));
        }
        
        billing.setClinicId(rs.getInt("clinic_id"));
        
        // Set display fields
        String patientFirstName = rs.getString("patient_first_name");
        String patientLastName = rs.getString("patient_last_name");
        if (patientFirstName != null && patientLastName != null) {
            billing.setPatientName(patientFirstName + " " + patientLastName);
        }
        
        billing.setPatientEmail(rs.getString("patient_email"));
        billing.setPatientPhone(rs.getString("patient_phone"));
        billing.setAppointmentType(rs.getString("appointment_type"));
        
        Date appointmentDate = rs.getDate("appointment_date");
        if (appointmentDate != null) {
            billing.setAppointmentDate(new java.util.Date(appointmentDate.getTime()));
        }
        
        return billing;
    }
} 