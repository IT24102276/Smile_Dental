package com.smiledental.controller;

import com.smiledental.dao.AppointmentDAO;
import com.smiledental.dao.PatientDAO;
import com.smiledental.dao.UserDAO;
import com.smiledental.model.Appointment;
import com.smiledental.model.Patient;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Date;
import java.text.SimpleDateFormat;


public class AppointmentServlet extends HttpServlet {
    private AppointmentDAO appointmentDAO;
    private PatientDAO patientDAO;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        appointmentDAO = new AppointmentDAO();
        patientDAO = new PatientDAO();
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
                    listAppointments(request, response, currentUser);
                    break;
                case "view":
                    viewAppointment(request, response, currentUser);
                    break;
                case "create":
                    showCreateForm(request, response, currentUser);
                    break;
                case "edit":
                    showEditForm(request, response, currentUser);
                    break;
                case "delete":
                    deleteAppointment(request, response, currentUser);
                    break;
                default:
                    listAppointments(request, response, currentUser);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/appointments/list.jsp").forward(request, response);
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
                    createAppointment(request, response, currentUser);
                    break;
                case "update":
                    updateAppointment(request, response, currentUser);
                    break;
                case "cancel":
                    cancelAppointment(request, response, currentUser);
                    break;
                default:
                    response.sendRedirect("appointments");
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/appointments/list.jsp").forward(request, response);
        }
    }

    private void listAppointments(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<Appointment> appointments;
        
        // Role-based filtering
        switch (currentUser.getRole()) {
            case "PATIENT":
                appointments = appointmentDAO.getAppointmentsByPatient(currentUser.getId());
                break;
            case "DENTIST":
                appointments = appointmentDAO.getAppointmentsByDentist(currentUser.getId());
                break;
            case "ADMIN":
            case "RECEPTIONIST":
            case "BILLING_ASSISTANT":
                appointments = appointmentDAO.getAllAppointments();
                break;
            default:
                appointments = appointmentDAO.getAllAppointments();
                break;
        }

        request.setAttribute("appointments", appointments);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/appointments/list.jsp").forward(request, response);
    }

    private void viewAppointment(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int appointmentId = Integer.parseInt(request.getParameter("id"));
        Appointment appointment = appointmentDAO.getAppointmentById(appointmentId);
        
        if (appointment == null) {
            request.setAttribute("error", "Appointment not found");
            response.sendRedirect("appointments");
            return;
        }

        // Check access permissions
        if (!hasAccessToAppointment(currentUser, appointment)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("appointments");
            return;
        }

        request.setAttribute("appointment", appointment);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/appointments/view.jsp").forward(request, response);
    }

    private void showCreateForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<Patient> patients = patientDAO.getAllPatients();
        List<User> dentists = userDAO.getUsersByRole("DENTIST");
        
        request.setAttribute("patients", patients);
        request.setAttribute("dentists", dentists);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/appointments/create.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int appointmentId = Integer.parseInt(request.getParameter("id"));
        Appointment appointment = appointmentDAO.getAppointmentById(appointmentId);
        
        if (appointment == null) {
            request.setAttribute("error", "Appointment not found");
            response.sendRedirect("appointments");
            return;
        }

        // Check access permissions
        if (!hasAccessToAppointment(currentUser, appointment)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("appointments");
            return;
        }

        List<Patient> patients = patientDAO.getAllPatients();
        List<User> dentists = userDAO.getUsersByRole("DENTIST");
        
        request.setAttribute("appointment", appointment);
        request.setAttribute("patients", patients);
        request.setAttribute("dentists", dentists);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/appointments/edit.jsp").forward(request, response);
    }

    private void createAppointment(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        // Validate required fields
        String patientIdStr = request.getParameter("patientId");
        String dentistIdStr = request.getParameter("dentistId");
        String appointmentDate = request.getParameter("appointmentDate");
        String appointmentTime = request.getParameter("appointmentTime");
        String appointmentType = request.getParameter("appointmentType");
        String notes = request.getParameter("notes");

        if (patientIdStr == null || dentistIdStr == null || appointmentDate == null || 
            appointmentTime == null || appointmentType == null) {
            request.setAttribute("error", "All required fields must be filled");
            showCreateForm(request, response, currentUser);
            return;
        }

        try {
            int patientId = Integer.parseInt(patientIdStr);
            int dentistId = Integer.parseInt(dentistIdStr);
            
            Appointment appointment = new Appointment();
            appointment.setPatientId(patientId);
            appointment.setDentistId(dentistId);
            
            // Convert LocalDate to Date
            LocalDate localDate = LocalDate.parse(appointmentDate);
            Date date = java.sql.Date.valueOf(localDate);
            appointment.setAppointmentDate(date);
            
            // Convert LocalTime to String
            LocalTime localTime = LocalTime.parse(appointmentTime);
            appointment.setAppointmentTime(localTime.toString());
            
            appointment.setAppointmentType(appointmentType);
            appointment.setNotes(notes);
            appointment.setStatus("SCHEDULED");
            appointment.setPaymentStatus("PENDING");

            appointmentDAO.createAppointment(appointment);
            request.setAttribute("success", "Appointment created successfully");
            response.sendRedirect("appointments");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid patient or dentist ID");
            showCreateForm(request, response, currentUser);
        }
    }

    private void updateAppointment(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int appointmentId = Integer.parseInt(request.getParameter("id"));
        Appointment existingAppointment = appointmentDAO.getAppointmentById(appointmentId);
        
        if (existingAppointment == null) {
            request.setAttribute("error", "Appointment not found");
            response.sendRedirect("appointments");
            return;
        }

        // Check access permissions
        if (!hasAccessToAppointment(currentUser, existingAppointment)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("appointments");
            return;
        }

        // Update fields
        String patientIdStr = request.getParameter("patientId");
        String dentistIdStr = request.getParameter("dentistId");
        String appointmentDate = request.getParameter("appointmentDate");
        String appointmentTime = request.getParameter("appointmentTime");
        String appointmentType = request.getParameter("appointmentType");
        String status = request.getParameter("status");
        String notes = request.getParameter("notes");
        String treatmentNotes = request.getParameter("treatmentNotes");

        if (patientIdStr != null && !patientIdStr.isEmpty()) {
            existingAppointment.setPatientId(Integer.parseInt(patientIdStr));
        }
        if (dentistIdStr != null && !dentistIdStr.isEmpty()) {
            existingAppointment.setDentistId(Integer.parseInt(dentistIdStr));
        }
        if (appointmentDate != null && !appointmentDate.isEmpty()) {
            LocalDate localDate = LocalDate.parse(appointmentDate);
            Date date = java.sql.Date.valueOf(localDate);
            existingAppointment.setAppointmentDate(date);
        }
        if (appointmentTime != null && !appointmentTime.isEmpty()) {
            LocalTime localTime = LocalTime.parse(appointmentTime);
            existingAppointment.setAppointmentTime(localTime.toString());
        }
        if (appointmentType != null && !appointmentType.isEmpty()) {
            existingAppointment.setAppointmentType(appointmentType);
        }
        if (status != null && !status.isEmpty()) {
            existingAppointment.setStatus(status);
        }
        if (notes != null) {
            existingAppointment.setNotes(notes);
        }
        if (treatmentNotes != null) {
            existingAppointment.setTreatmentNotes(treatmentNotes);
        }

        appointmentDAO.updateAppointment(existingAppointment);
        request.setAttribute("success", "Appointment updated successfully");
        response.sendRedirect("appointments");
    }

    private void deleteAppointment(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int appointmentId = Integer.parseInt(request.getParameter("id"));
        Appointment appointment = appointmentDAO.getAppointmentById(appointmentId);
        
        if (appointment == null) {
            request.setAttribute("error", "Appointment not found");
            response.sendRedirect("appointments");
            return;
        }

        // Check access permissions
        if (!hasAccessToAppointment(currentUser, appointment)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("appointments");
            return;
        }

        appointmentDAO.deleteAppointment(appointmentId);
        request.setAttribute("success", "Appointment deleted successfully");
        response.sendRedirect("appointments");
    }

    private void cancelAppointment(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int appointmentId = Integer.parseInt(request.getParameter("id"));
        Appointment appointment = appointmentDAO.getAppointmentById(appointmentId);
        
        if (appointment == null) {
            request.setAttribute("error", "Appointment not found");
            response.sendRedirect("appointments");
            return;
        }

        // Check access permissions
        if (!hasAccessToAppointment(currentUser, appointment)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("appointments");
            return;
        }

        appointment.setStatus("CANCELLED");
        appointmentDAO.updateAppointment(appointment);
        request.setAttribute("success", "Appointment cancelled successfully");
        response.sendRedirect("appointments");
    }

    private boolean hasAccessToAppointment(User currentUser, Appointment appointment) {
        switch (currentUser.getRole()) {
            case "ADMIN":
            case "RECEPTIONIST":
            case "BILLING_ASSISTANT":
                return true;
            case "DENTIST":
                return appointment.getDentistId() == currentUser.getId();
            case "PATIENT":
                return appointment.getPatientId() == currentUser.getId();
            default:
                return false;
        }
    }
} 