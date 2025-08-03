package com.smiledental.dao;

import com.smiledental.model.Appointment;
import com.smiledental.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class AppointmentDAO {
    
    public boolean createAppointment(Appointment appointment) {
        String sql = "INSERT INTO appointments (appointment_id, patient_id, dentist_id, appointment_date, appointment_time, appointment_type, status, notes, treatment_notes, cost, payment_status, created_at, updated_at, clinic_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, appointment.getAppointmentId());
            pstmt.setInt(2, appointment.getPatientId());
            pstmt.setInt(3, appointment.getDentistId());
            pstmt.setDate(4, new java.sql.Date(appointment.getAppointmentDate().getTime()));
            pstmt.setString(5, appointment.getAppointmentTime());
            pstmt.setString(6, appointment.getAppointmentType());
            pstmt.setString(7, appointment.getStatus());
            pstmt.setString(8, appointment.getNotes());
            pstmt.setString(9, appointment.getTreatmentNotes());
            pstmt.setDouble(10, appointment.getCost());
            pstmt.setString(11, appointment.getPaymentStatus());
            pstmt.setTimestamp(12, new Timestamp(appointment.getCreatedAt().getTime()));
            pstmt.setTimestamp(13, new Timestamp(appointment.getUpdatedAt().getTime()));
            pstmt.setInt(14, appointment.getClinicId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error creating appointment: " + e.getMessage());
            return false;
        }
    }
    
    public Appointment getAppointmentById(int id) {
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "WHERE a.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToAppointment(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting appointment by ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public Appointment getAppointmentByAppointmentId(String appointmentId) {
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "WHERE a.appointment_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, appointmentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToAppointment(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting appointment by appointment ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public List<Appointment> getAllAppointments() {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "ORDER BY a.appointment_date DESC, a.appointment_time DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                appointments.add(mapResultSetToAppointment(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting all appointments: " + e.getMessage());
        }
        
        return appointments;
    }
    
    public List<Appointment> getAppointmentsByPatient(int patientId) {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "WHERE a.patient_id = ? " +
                     "ORDER BY a.appointment_date DESC, a.appointment_time DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, patientId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                appointments.add(mapResultSetToAppointment(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting appointments by patient: " + e.getMessage());
        }
        
        return appointments;
    }
    
    public List<Appointment> getAppointmentsByDentist(int dentistId) {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "WHERE a.dentist_id = ? " +
                     "ORDER BY a.appointment_date DESC, a.appointment_time DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, dentistId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                appointments.add(mapResultSetToAppointment(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting appointments by dentist: " + e.getMessage());
        }
        
        return appointments;
    }
    
    public List<Appointment> getAppointmentsByDate(Date date) {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "WHERE DATE(a.appointment_date) = ? " +
                     "ORDER BY a.appointment_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(date.getTime()));
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                appointments.add(mapResultSetToAppointment(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting appointments by date: " + e.getMessage());
        }
        
        return appointments;
    }
    
    public List<Appointment> getUpcomingAppointments() {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT a.*, p.first_name as patient_first_name, p.last_name as patient_last_name, p.phone as patient_phone, p.email as patient_email, " +
                     "u.first_name as dentist_first_name, u.last_name as dentist_last_name " +
                     "FROM appointments a " +
                     "LEFT JOIN patients p ON a.patient_id = p.id " +
                     "LEFT JOIN users u ON a.dentist_id = u.id " +
                     "WHERE a.appointment_date >= CURDATE() AND a.status != 'CANCELLED' " +
                     "ORDER BY a.appointment_date, a.appointment_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                appointments.add(mapResultSetToAppointment(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting upcoming appointments: " + e.getMessage());
        }
        
        return appointments;
    }
    
    public boolean updateAppointment(Appointment appointment) {
        String sql = "UPDATE appointments SET patient_id = ?, dentist_id = ?, appointment_date = ?, appointment_time = ?, appointment_type = ?, status = ?, notes = ?, treatment_notes = ?, cost = ?, payment_status = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, appointment.getPatientId());
            pstmt.setInt(2, appointment.getDentistId());
            pstmt.setDate(3, new java.sql.Date(appointment.getAppointmentDate().getTime()));
            pstmt.setString(4, appointment.getAppointmentTime());
            pstmt.setString(5, appointment.getAppointmentType());
            pstmt.setString(6, appointment.getStatus());
            pstmt.setString(7, appointment.getNotes());
            pstmt.setString(8, appointment.getTreatmentNotes());
            pstmt.setDouble(9, appointment.getCost());
            pstmt.setString(10, appointment.getPaymentStatus());
            pstmt.setTimestamp(11, new Timestamp(new Date().getTime()));
            pstmt.setInt(12, appointment.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating appointment: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deleteAppointment(int id) {
        String sql = "DELETE FROM appointments WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error deleting appointment: " + e.getMessage());
            return false;
        }
    }
    
    public boolean cancelAppointment(int id) {
        String sql = "UPDATE appointments SET status = 'CANCELLED', updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setTimestamp(1, new Timestamp(new Date().getTime()));
            pstmt.setInt(2, id);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error cancelling appointment: " + e.getMessage());
            return false;
        }
    }
    
    public boolean completeAppointment(int id) {
        String sql = "UPDATE appointments SET status = 'COMPLETED', updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setTimestamp(1, new Timestamp(new Date().getTime()));
            pstmt.setInt(2, id);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error completing appointment: " + e.getMessage());
            return false;
        }
    }
    
    public boolean isTimeSlotAvailable(int dentistId, Date appointmentDate, String appointmentTime, int excludeAppointmentId) {
        String sql = "SELECT COUNT(*) FROM appointments WHERE dentist_id = ? AND appointment_date = ? AND appointment_time = ? AND status != 'CANCELLED' AND id != ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, dentistId);
            pstmt.setDate(2, new java.sql.Date(appointmentDate.getTime()));
            pstmt.setString(3, appointmentTime);
            pstmt.setInt(4, excludeAppointmentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) == 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error checking time slot availability: " + e.getMessage());
        }
        
        return false;
    }
    
    public String generateAppointmentId() {
        String sql = "SELECT COUNT(*) FROM appointments";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                int count = rs.getInt(1) + 1;
                return String.format("APT%06d", count);
            }
            
        } catch (SQLException e) {
            System.err.println("Error generating appointment ID: " + e.getMessage());
        }
        
        return "APT000001";
    }
    
    private Appointment mapResultSetToAppointment(ResultSet rs) throws SQLException {
        Appointment appointment = new Appointment();
        appointment.setId(rs.getInt("id"));
        appointment.setAppointmentId(rs.getString("appointment_id"));
        appointment.setPatientId(rs.getInt("patient_id"));
        appointment.setDentistId(rs.getInt("dentist_id"));
        
        Date appointmentDate = rs.getDate("appointment_date");
        if (appointmentDate != null) {
            appointment.setAppointmentDate(new java.util.Date(appointmentDate.getTime()));
        }
        
        appointment.setAppointmentTime(rs.getString("appointment_time"));
        appointment.setAppointmentType(rs.getString("appointment_type"));
        appointment.setStatus(rs.getString("status"));
        appointment.setNotes(rs.getString("notes"));
        appointment.setTreatmentNotes(rs.getString("treatment_notes"));
        appointment.setCost(rs.getDouble("cost"));
        appointment.setPaymentStatus(rs.getString("payment_status"));
        
        Timestamp createdAt = rs.getTimestamp("created_at");
        if (createdAt != null) {
            appointment.setCreatedAt(new java.util.Date(createdAt.getTime()));
        }
        
        Timestamp updatedAt = rs.getTimestamp("updated_at");
        if (updatedAt != null) {
            appointment.setUpdatedAt(new java.util.Date(updatedAt.getTime()));
        }
        
        appointment.setClinicId(rs.getInt("clinic_id"));
        
        // Set display fields
        String patientFirstName = rs.getString("patient_first_name");
        String patientLastName = rs.getString("patient_last_name");
        if (patientFirstName != null && patientLastName != null) {
            appointment.setPatientName(patientFirstName + " " + patientLastName);
        }
        
        String dentistFirstName = rs.getString("dentist_first_name");
        String dentistLastName = rs.getString("dentist_last_name");
        if (dentistFirstName != null && dentistLastName != null) {
            appointment.setDentistName(dentistFirstName + " " + dentistLastName);
        }
        
        appointment.setPatientPhone(rs.getString("patient_phone"));
        appointment.setPatientEmail(rs.getString("patient_email"));
        
        return appointment;
    }
} 