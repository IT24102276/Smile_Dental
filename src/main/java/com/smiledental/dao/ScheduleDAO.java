package com.smiledental.dao;

import com.smiledental.model.Schedule;
import com.smiledental.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class ScheduleDAO {
    
    public boolean createSchedule(Schedule schedule) {
        String sql = "INSERT INTO schedules (dentist_id, schedule_date, start_time, end_time, day_of_week, is_available, notes, created_at, updated_at, clinic_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, schedule.getDentistId());
            pstmt.setDate(2, new java.sql.Date(schedule.getScheduleDate().getTime()));
            pstmt.setString(3, schedule.getStartTime());
            pstmt.setString(4, schedule.getEndTime());
            pstmt.setString(5, schedule.getDayOfWeek());
            pstmt.setBoolean(6, schedule.isAvailable());
            pstmt.setString(7, schedule.getNotes());
            pstmt.setTimestamp(8, new Timestamp(schedule.getCreatedAt().getTime()));
            pstmt.setTimestamp(9, new Timestamp(schedule.getUpdatedAt().getTime()));
            pstmt.setInt(10, schedule.getClinicId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error creating schedule: " + e.getMessage());
            return false;
        }
    }
    
    public Schedule getScheduleById(int id) {
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE s.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToSchedule(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting schedule by ID: " + e.getMessage());
        }
        
        return null;
    }
    
    public List<Schedule> getAllSchedules() {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "ORDER BY s.schedule_date DESC, s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting all schedules: " + e.getMessage());
        }
        
        return schedules;
    }
    
    public List<Schedule> getSchedulesByDentist(int dentistId) {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE s.dentist_id = ? " +
                     "ORDER BY s.schedule_date, s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, dentistId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting schedules by dentist: " + e.getMessage());
        }
        
        return schedules;
    }
    
    public List<Schedule> getSchedulesByDate(Date date) {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE DATE(s.schedule_date) = ? " +
                     "ORDER BY s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(date.getTime()));
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting schedules by date: " + e.getMessage());
        }
        
        return schedules;
    }
    
    public List<Schedule> getAvailableSchedules() {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE s.is_available = true AND s.schedule_date >= CURDATE() " +
                     "ORDER BY s.schedule_date, s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting available schedules: " + e.getMessage());
        }
        
        return schedules;
    }
    
    public List<Schedule> getSchedulesByDentistAndDate(int dentistId, Date date) {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE s.dentist_id = ? AND DATE(s.schedule_date) = ? " +
                     "ORDER BY s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, dentistId);
            pstmt.setDate(2, new java.sql.Date(date.getTime()));
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting schedules by dentist and date: " + e.getMessage());
        }
        
        return schedules;
    }
    
    public boolean updateSchedule(Schedule schedule) {
        String sql = "UPDATE schedules SET dentist_id = ?, schedule_date = ?, start_time = ?, end_time = ?, day_of_week = ?, is_available = ?, notes = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, schedule.getDentistId());
            pstmt.setDate(2, new java.sql.Date(schedule.getScheduleDate().getTime()));
            pstmt.setString(3, schedule.getStartTime());
            pstmt.setString(4, schedule.getEndTime());
            pstmt.setString(5, schedule.getDayOfWeek());
            pstmt.setBoolean(6, schedule.isAvailable());
            pstmt.setString(7, schedule.getNotes());
            pstmt.setTimestamp(8, new Timestamp(new Date().getTime()));
            pstmt.setInt(9, schedule.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating schedule: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deleteSchedule(int id) {
        String sql = "DELETE FROM schedules WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error deleting schedule: " + e.getMessage());
            return false;
        }
    }
    
    public boolean setScheduleAvailability(int id, boolean isAvailable) {
        String sql = "UPDATE schedules SET is_available = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setBoolean(1, isAvailable);
            pstmt.setTimestamp(2, new Timestamp(new Date().getTime()));
            pstmt.setInt(3, id);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error updating schedule availability: " + e.getMessage());
            return false;
        }
    }
    
    public boolean isTimeSlotAvailable(int dentistId, Date scheduleDate, String startTime, String endTime, int excludeScheduleId) {
        String sql = "SELECT COUNT(*) FROM schedules WHERE dentist_id = ? AND schedule_date = ? AND ((start_time BETWEEN ? AND ?) OR (end_time BETWEEN ? AND ?) OR (start_time <= ? AND end_time >= ?)) AND id != ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, dentistId);
            pstmt.setDate(2, new java.sql.Date(scheduleDate.getTime()));
            pstmt.setString(3, startTime);
            pstmt.setString(4, endTime);
            pstmt.setString(5, startTime);
            pstmt.setString(6, endTime);
            pstmt.setString(7, startTime);
            pstmt.setString(8, endTime);
            pstmt.setInt(9, excludeScheduleId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) == 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error checking time slot availability: " + e.getMessage());
        }
        
        return false;
    }
    
    public List<Schedule> getTodaySchedules() {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE DATE(s.schedule_date) = CURDATE() " +
                     "ORDER BY s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting today's schedules: " + e.getMessage());
        }
        
        return schedules;
    }
    
    public List<Schedule> getUpcomingSchedules() {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, u.first_name as dentist_first_name, u.last_name as dentist_last_name, u.email as dentist_email, u.phone as dentist_phone " +
                     "FROM schedules s " +
                     "LEFT JOIN users u ON s.dentist_id = u.id " +
                     "WHERE s.schedule_date >= CURDATE() AND s.is_available = true " +
                     "ORDER BY s.schedule_date, s.start_time";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                schedules.add(mapResultSetToSchedule(rs));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting upcoming schedules: " + e.getMessage());
        }
        
        return schedules;
    }
    
    private Schedule mapResultSetToSchedule(ResultSet rs) throws SQLException {
        Schedule schedule = new Schedule();
        schedule.setId(rs.getInt("id"));
        schedule.setDentistId(rs.getInt("dentist_id"));
        
        Date scheduleDate = rs.getDate("schedule_date");
        if (scheduleDate != null) {
            schedule.setScheduleDate(new java.util.Date(scheduleDate.getTime()));
        }
        
        schedule.setStartTime(rs.getString("start_time"));
        schedule.setEndTime(rs.getString("end_time"));
        schedule.setDayOfWeek(rs.getString("day_of_week"));
        schedule.setAvailable(rs.getBoolean("is_available"));
        schedule.setNotes(rs.getString("notes"));
        
        Timestamp createdAt = rs.getTimestamp("created_at");
        if (createdAt != null) {
            schedule.setCreatedAt(new java.util.Date(createdAt.getTime()));
        }
        
        Timestamp updatedAt = rs.getTimestamp("updated_at");
        if (updatedAt != null) {
            schedule.setUpdatedAt(new java.util.Date(updatedAt.getTime()));
        }
        
        schedule.setClinicId(rs.getInt("clinic_id"));
        
        // Set display fields
        String dentistFirstName = rs.getString("dentist_first_name");
        String dentistLastName = rs.getString("dentist_last_name");
        if (dentistFirstName != null && dentistLastName != null) {
            schedule.setDentistName(dentistFirstName + " " + dentistLastName);
        }
        
        schedule.setDentistEmail(rs.getString("dentist_email"));
        schedule.setDentistPhone(rs.getString("dentist_phone"));
        
        return schedule;
    }
} 