package com.smiledental.dao;

import com.smiledental.model.Patient;
import com.smiledental.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class PatientDAO {
    
    public boolean createPatient(Patient patient) {
        String sql = "INSERT INTO patients (patient_id, first_name, last_name, email, phone, address, date_of_birth, gender, blood_group, emergency_contact, emergency_phone, medical_history, allergies, insurance_provider, insurance_number, registration_date, is_active, created_at, updated_at, clinic_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, patient.getPatientId());
            pstmt.setString(2, patient.getFirstName());
            pstmt.setString(3, patient.getLastName());
            pstmt.setString(4, patient.getEmail());
            pstmt.setString(5, patient.getPhone());
            pstmt.setString(6, patient.getAddress());
            pstmt.setDate(7, patient.getDateOfBirth() != null ? new java.sql.Date(patient.getDateOfBirth().getTime()) : null);
            pstmt.setString(8, patient.getGender());
            pstmt.setString(9, patient.getBloodGroup());
            pstmt.setString(10, patient.getEmergencyContact());
            pstmt.setString(11, patient.getEmergencyPhone());
            pstmt.setString(12, patient.getMedicalHistory());
            pstmt.setString(13, patient.getAllergies());
            pstmt.setString(14, patient.getInsuranceProvider());
            pstmt.setString(15, patient.getInsuranceNumber());
            pstmt.setTimestamp(16, new Timestamp(patient.getRegistrationDate().getTime()));
            pstmt.setBoolean(17, patient.isActive());
            pstmt.setTimestamp(18, new Timestamp(patient.getCreatedAt().getTime()));
            pstmt.setTimestamp(19, new Timestamp(patient.getUpdatedAt().getTime()));
            pstmt.setInt(20, patient.getClinicId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error creating patient: " + e.getMessage());
            return false;
        }
    }
    
    public Patient getPatientById(int id) {
        String sql = "SELECT * FROM patients WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToPatient(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting patient by ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public Patient getPatientByPatientId(String patientId) {
        String sql = "SELECT * FROM patients WHERE patient_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, patientId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToPatient(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting patient by patient ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public Patient getPatientByEmail(String email) {
        String sql = "SELECT * FROM patients WHERE email = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToPatient(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting patient by email: " + e.getMessage());
        }
        
        return null;
    }
    
    public List<Patient> getAllPatients() {
        List<Patient> patients = new ArrayList<>();
        String sql = "SELECT * FROM patients ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                patients.add(mapResultSetToPatient(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting all patients: " + e.getMessage());
        }
        
        return patients;
    }
    
    public List<Patient> getActivePatients() {
        List<Patient> patients = new ArrayList<>();
        String sql = "SELECT * FROM patients WHERE is_active = true ORDER BY first_name, last_name";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                patients.add(mapResultSetToPatient(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting active patients: " + e.getMessage());
        }
        
        return patients;
    }
    
    public List<Patient> searchPatients(String searchTerm) {
        List<Patient> patients = new ArrayList<>();
        String sql = "SELECT * FROM patients WHERE (first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR phone LIKE ? OR patient_id LIKE ?) AND is_active = true ORDER BY first_name, last_name";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + searchTerm + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);
            pstmt.setString(4, searchPattern);
            pstmt.setString(5, searchPattern);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                patients.add(mapResultSetToPatient(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error searching patients: " + e.getMessage());
        }
        
        return patients;
    }
    
    public boolean updatePatient(Patient patient) {
        String sql = "UPDATE patients SET patient_id = ?, first_name = ?, last_name = ?, email = ?, phone = ?, address = ?, date_of_birth = ?, gender = ?, blood_group = ?, emergency_contact = ?, emergency_phone = ?, medical_history = ?, allergies = ?, insurance_provider = ?, insurance_number = ?, is_active = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, patient.getPatientId());
            pstmt.setString(2, patient.getFirstName());
            pstmt.setString(3, patient.getLastName());
            pstmt.setString(4, patient.getEmail());
            pstmt.setString(5, patient.getPhone());
            pstmt.setString(6, patient.getAddress());
            pstmt.setDate(7, patient.getDateOfBirth() != null ? new java.sql.Date(patient.getDateOfBirth().getTime()) : null);
            pstmt.setString(8, patient.getGender());
            pstmt.setString(9, patient.getBloodGroup());
            pstmt.setString(10, patient.getEmergencyContact());
            pstmt.setString(11, patient.getEmergencyPhone());
            pstmt.setString(12, patient.getMedicalHistory());
            pstmt.setString(13, patient.getAllergies());
            pstmt.setString(14, patient.getInsuranceProvider());
            pstmt.setString(15, patient.getInsuranceNumber());
            pstmt.setBoolean(16, patient.isActive());
            pstmt.setTimestamp(17, new Timestamp(new Date().getTime()));
            pstmt.setInt(18, patient.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating patient: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deletePatient(int id) {
        String sql = "DELETE FROM patients WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error deleting patient: " + e.getMessage());
            return false;
        }
    }
    
    public boolean isPatientIdExists(String patientId) {
        String sql = "SELECT COUNT(*) FROM patients WHERE patient_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, patientId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error checking patient ID existence: " + e.getMessage());
        }
        
        return false;
    }
    
    public boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) FROM patients WHERE email = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error checking email existence: " + e.getMessage());
        }
        
        return false;
    }
    
    public String generatePatientId() {
        String sql = "SELECT COUNT(*) FROM patients";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                int count = rs.getInt(1) + 1;
                return String.format("P%06d", count);
            }
            
        } catch (SQLException e) {
            System.err.println("Error generating patient ID: " + e.getMessage());
        }
        
        return "P000001";
    }
    
    private Patient mapResultSetToPatient(ResultSet rs) throws SQLException {
        Patient patient = new Patient();
        patient.setId(rs.getInt("id"));
        patient.setPatientId(rs.getString("patient_id"));
        patient.setFirstName(rs.getString("first_name"));
        patient.setLastName(rs.getString("last_name"));
        patient.setEmail(rs.getString("email"));
        patient.setPhone(rs.getString("phone"));
        patient.setAddress(rs.getString("address"));
        
        Date dateOfBirth = rs.getDate("date_of_birth");
        if (dateOfBirth != null) {
            patient.setDateOfBirth(new java.util.Date(dateOfBirth.getTime()));
        }
        
        patient.setGender(rs.getString("gender"));
        patient.setBloodGroup(rs.getString("blood_group"));
        patient.setEmergencyContact(rs.getString("emergency_contact"));
        patient.setEmergencyPhone(rs.getString("emergency_phone"));
        patient.setMedicalHistory(rs.getString("medical_history"));
        patient.setAllergies(rs.getString("allergies"));
        patient.setInsuranceProvider(rs.getString("insurance_provider"));
        patient.setInsuranceNumber(rs.getString("insurance_number"));
        
        Timestamp registrationDate = rs.getTimestamp("registration_date");
        if (registrationDate != null) {
            patient.setRegistrationDate(new java.util.Date(registrationDate.getTime()));
        }
        
        patient.setActive(rs.getBoolean("is_active"));
        
        Timestamp createdAt = rs.getTimestamp("created_at");
        if (createdAt != null) {
            patient.setCreatedAt(new java.util.Date(createdAt.getTime()));
        }
        
        Timestamp updatedAt = rs.getTimestamp("updated_at");
        if (updatedAt != null) {
            patient.setUpdatedAt(new java.util.Date(updatedAt.getTime()));
        }
        
        patient.setClinicId(rs.getInt("clinic_id"));
        
        return patient;
    }
} 