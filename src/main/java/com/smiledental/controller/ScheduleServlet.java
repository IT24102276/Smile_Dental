package com.smiledental.controller;

import com.smiledental.dao.ScheduleDAO;
import com.smiledental.dao.UserDAO;
import com.smiledental.model.Schedule;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.Date;
import java.util.List;


public class ScheduleServlet extends HttpServlet {
    private ScheduleDAO scheduleDAO;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        scheduleDAO = new ScheduleDAO();
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        try {
            switch (action != null ? action : "list") {
                case "list":
                    listSchedules(request, response, currentUser);
                    break;
                case "view":
                    viewSchedule(request, response, currentUser);
                    break;
                case "create":
                    showCreateForm(request, response, currentUser);
                    break;
                case "edit":
                    showEditForm(request, response, currentUser);
                    break;
                case "delete":
                    deleteSchedule(request, response, currentUser);
                    break;
                default:
                    listSchedules(request, response, currentUser);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/schedule/list.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        try {
            switch (action) {
                case "create":
                    createSchedule(request, response, currentUser);
                    break;
                case "update":
                    updateSchedule(request, response, currentUser);
                    break;
                default:
                    response.sendRedirect("schedule");
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/schedule/list.jsp").forward(request, response);
        }
    }

    private void listSchedules(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<Schedule> schedules;
        
        // Role-based filtering
        switch (currentUser.getRole()) {
            case "DENTIST":
                schedules = scheduleDAO.getSchedulesByDentist(currentUser.getId());
                break;
            case "ADMIN":
            case "RECEPTIONIST":
            case "BILLING_ASSISTANT":
                schedules = scheduleDAO.getAllSchedules();
                break;
            default:
                schedules = scheduleDAO.getAllSchedules();
                break;
        }

        request.setAttribute("schedules", schedules);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/schedule/list.jsp").forward(request, response);
    }

    private void viewSchedule(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int scheduleId = Integer.parseInt(request.getParameter("id"));
        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
        
        if (schedule == null) {
            request.setAttribute("error", "Schedule not found");
            response.sendRedirect("schedule");
            return;
        }

        // Check access permissions
        if (!hasAccessToSchedule(currentUser, schedule)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("schedule");
            return;
        }

        request.setAttribute("schedule", schedule);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/schedule/view.jsp").forward(request, response);
    }

    private void showCreateForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<User> dentists = userDAO.getUsersByRole("DENTIST");
        
        request.setAttribute("dentists", dentists);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/schedule/create.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int scheduleId = Integer.parseInt(request.getParameter("id"));
        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
        
        if (schedule == null) {
            request.setAttribute("error", "Schedule not found");
            response.sendRedirect("schedule");
            return;
        }

        // Check access permissions
        if (!hasAccessToSchedule(currentUser, schedule)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("schedule");
            return;
        }

        List<User> dentists = userDAO.getUsersByRole("DENTIST");
        
        request.setAttribute("schedule", schedule);
        request.setAttribute("dentists", dentists);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/schedule/edit.jsp").forward(request, response);
    }

    private void createSchedule(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        // Validate required fields
        String dentistIdStr = request.getParameter("dentistId");
        String scheduleDate = request.getParameter("scheduleDate");
        String startTime = request.getParameter("startTime");
        String endTime = request.getParameter("endTime");
        String notes = request.getParameter("notes");

        if (dentistIdStr == null || scheduleDate == null || startTime == null || endTime == null) {
            request.setAttribute("error", "All required fields must be filled");
            showCreateForm(request, response, currentUser);
            return;
        }

        try {
            int dentistId = Integer.parseInt(dentistIdStr);
            
            Schedule schedule = new Schedule();
            schedule.setDentistId(dentistId);
            
            // Convert LocalDate to Date
            LocalDate localDate = LocalDate.parse(scheduleDate);
            Date date = java.sql.Date.valueOf(localDate);
            schedule.setScheduleDate(date);
            
            schedule.setStartTime(startTime);
            schedule.setEndTime(endTime);
            schedule.setNotes(notes);
            schedule.setAvailable(true);

            scheduleDAO.createSchedule(schedule);
            request.setAttribute("success", "Schedule created successfully");
            response.sendRedirect("schedule");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid dentist ID");
            showCreateForm(request, response, currentUser);
        }
    }

    private void updateSchedule(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int scheduleId = Integer.parseInt(request.getParameter("id"));
        Schedule existingSchedule = scheduleDAO.getScheduleById(scheduleId);
        
        if (existingSchedule == null) {
            request.setAttribute("error", "Schedule not found");
            response.sendRedirect("schedule");
            return;
        }

        // Check access permissions
        if (!hasAccessToSchedule(currentUser, existingSchedule)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("schedule");
            return;
        }

        // Update fields
        String dentistIdStr = request.getParameter("dentistId");
        String scheduleDate = request.getParameter("scheduleDate");
        String startTime = request.getParameter("startTime");
        String endTime = request.getParameter("endTime");
        String notes = request.getParameter("notes");
        String isAvailableStr = request.getParameter("isAvailable");

        if (dentistIdStr != null && !dentistIdStr.isEmpty()) {
            existingSchedule.setDentistId(Integer.parseInt(dentistIdStr));
        }
        if (scheduleDate != null && !scheduleDate.isEmpty()) {
            LocalDate localDate = LocalDate.parse(scheduleDate);
            Date date = java.sql.Date.valueOf(localDate);
            existingSchedule.setScheduleDate(date);
        }
        if (startTime != null && !startTime.isEmpty()) {
            existingSchedule.setStartTime(startTime);
        }
        if (endTime != null && !endTime.isEmpty()) {
            existingSchedule.setEndTime(endTime);
        }
        if (notes != null) {
            existingSchedule.setNotes(notes);
        }
        if (isAvailableStr != null && !isAvailableStr.isEmpty()) {
            existingSchedule.setAvailable(Boolean.parseBoolean(isAvailableStr));
        }

        scheduleDAO.updateSchedule(existingSchedule);
        request.setAttribute("success", "Schedule updated successfully");
        response.sendRedirect("schedule");
    }

    private void deleteSchedule(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int scheduleId = Integer.parseInt(request.getParameter("id"));
        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
        
        if (schedule == null) {
            request.setAttribute("error", "Schedule not found");
            response.sendRedirect("schedule");
            return;
        }

        // Check access permissions
        if (!hasAccessToSchedule(currentUser, schedule)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("schedule");
            return;
        }

        scheduleDAO.deleteSchedule(scheduleId);
        request.setAttribute("success", "Schedule deleted successfully");
        response.sendRedirect("schedule");
    }

    private boolean hasAccessToSchedule(User currentUser, Schedule schedule) {
        switch (currentUser.getRole()) {
            case "ADMIN":
            case "RECEPTIONIST":
            case "BILLING_ASSISTANT":
                return true;
            case "DENTIST":
                return schedule.getDentistId() == currentUser.getId();
            default:
                return false;
        }
    }
} 