package com.smiledental.controller;

import com.smiledental.dao.AppointmentDAO;
import com.smiledental.dao.BillingDAO;
import com.smiledental.dao.PatientDAO;
import com.smiledental.dao.UserDAO;
import com.smiledental.model.Appointment;
import com.smiledental.model.Billing;
import com.smiledental.model.Patient;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;


public class DashboardServlet extends HttpServlet {
    private UserDAO userDAO;
    private PatientDAO patientDAO;
    private AppointmentDAO appointmentDAO;
    private BillingDAO billingDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        patientDAO = new PatientDAO();
        appointmentDAO = new AppointmentDAO();
        billingDAO = new BillingDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String userRole = user.getRole();
        
        try {
            // Load dashboard data based on user role
            loadDashboardData(request, user, userRole);
            
            // Forward to dashboard JSP
            request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.err.println("Dashboard error: " + e.getMessage());
            request.setAttribute("error", "An error occurred while loading the dashboard.");
            request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    private void loadDashboardData(HttpServletRequest request, User user, String userRole) {
        try {
            switch (userRole) {
                case "ADMIN":
                    loadAdminDashboard(request);
                    break;
                case "RECEPTIONIST":
                    loadReceptionistDashboard(request);
                    break;
                case "DENTIST":
                    loadDentistDashboard(request, user.getId());
                    break;
                case "PATIENT":
                    loadPatientDashboard(request, user.getId());
                    break;
                case "BILLING_ASSISTANT":
                    loadBillingAssistantDashboard(request);
                    break;
                default:
                    loadDefaultDashboard(request);
                    break;
            }
        } catch (Exception e) {
            System.err.println("Error loading dashboard data: " + e.getMessage());
        }
    }
    
    private void loadAdminDashboard(HttpServletRequest request) {
        // Load statistics for admin
        List<User> allUsers = userDAO.getAllUsers();
        List<Patient> allPatients = patientDAO.getAllPatients();
        List<Appointment> allAppointments = appointmentDAO.getAllAppointments();
        List<Billing> allBilling = billingDAO.getAllBilling();
        
        // Calculate statistics
        long totalUsers = allUsers.size();
        long totalPatients = allPatients.size();
        long totalAppointments = allAppointments.size();
        long totalBilling = allBilling.size();
        
        // Get recent data
        List<Appointment> recentAppointments = appointmentDAO.getUpcomingAppointments();
        List<Billing> overdueBilling = billingDAO.getOverdueBilling();
        
        // Set attributes
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalPatients", totalPatients);
        request.setAttribute("totalAppointments", totalAppointments);
        request.setAttribute("totalBilling", totalBilling);
        request.setAttribute("recentAppointments", recentAppointments);
        request.setAttribute("overdueBilling", overdueBilling);
        request.setAttribute("allUsers", allUsers);
    }
    
    private void loadReceptionistDashboard(HttpServletRequest request) {
        // Load data for receptionist
        List<Patient> allPatients = patientDAO.getAllPatients();
        List<Appointment> upcomingAppointments = appointmentDAO.getUpcomingAppointments();
        List<Appointment> todayAppointments = appointmentDAO.getAppointmentsByDate(new java.util.Date());
        
        // Calculate statistics
        long totalPatients = allPatients.size();
        long upcomingAppointmentsCount = upcomingAppointments.size();
        long todayAppointmentsCount = todayAppointments.size();
        
        // Set attributes
        request.setAttribute("totalPatients", totalPatients);
        request.setAttribute("upcomingAppointmentsCount", upcomingAppointmentsCount);
        request.setAttribute("todayAppointmentsCount", todayAppointmentsCount);
        request.setAttribute("upcomingAppointments", upcomingAppointments);
        request.setAttribute("todayAppointments", todayAppointments);
        request.setAttribute("allPatients", allPatients);
    }
    
    private void loadDentistDashboard(HttpServletRequest request, int dentistId) {
        // Load data for dentist
        List<Appointment> dentistAppointments = appointmentDAO.getAppointmentsByDentist(dentistId);
        List<Appointment> todayAppointments = appointmentDAO.getAppointmentsByDate(new java.util.Date());
        List<Appointment> upcomingAppointments = appointmentDAO.getUpcomingAppointments();
        
        // Filter appointments for this dentist
        List<Appointment> myTodayAppointments = todayAppointments.stream()
                .filter(apt -> apt.getDentistId() == dentistId)
                .collect(java.util.stream.Collectors.toList());
        
        List<Appointment> myUpcomingAppointments = upcomingAppointments.stream()
                .filter(apt -> apt.getDentistId() == dentistId)
                .collect(java.util.stream.Collectors.toList());
        
        // Calculate statistics
        long totalAppointments = dentistAppointments.size();
        long todayAppointmentsCount = myTodayAppointments.size();
        long upcomingAppointmentsCount = myUpcomingAppointments.size();
        
        // Set attributes
        request.setAttribute("totalAppointments", totalAppointments);
        request.setAttribute("todayAppointmentsCount", todayAppointmentsCount);
        request.setAttribute("upcomingAppointmentsCount", upcomingAppointmentsCount);
        request.setAttribute("myTodayAppointments", myTodayAppointments);
        request.setAttribute("myUpcomingAppointments", myUpcomingAppointments);
        request.setAttribute("dentistAppointments", dentistAppointments);
    }
    
    private void loadPatientDashboard(HttpServletRequest request, int userId) {
        // For patients, we need to find their patient record first
        // This is a simplified version - in a real system, you'd have a relationship between users and patients
        List<Appointment> myAppointments = appointmentDAO.getAppointmentsByPatient(userId);
        List<Billing> myBilling = billingDAO.getBillingByPatient(userId);
        
        // Calculate statistics
        long totalAppointments = myAppointments.size();
        long totalBilling = myBilling.size();
        
        // Get upcoming appointments for this patient
        List<Appointment> myUpcomingAppointments = myAppointments.stream()
                .filter(apt -> apt.isUpcoming())
                .collect(java.util.stream.Collectors.toList());
        
        // Set attributes
        request.setAttribute("totalAppointments", totalAppointments);
        request.setAttribute("totalBilling", totalBilling);
        request.setAttribute("myAppointments", myAppointments);
        request.setAttribute("myBilling", myBilling);
        request.setAttribute("myUpcomingAppointments", myUpcomingAppointments);
    }
    
    private void loadBillingAssistantDashboard(HttpServletRequest request) {
        // Load data for billing assistant
        List<Billing> allBilling = billingDAO.getAllBilling();
        List<Billing> overdueBilling = billingDAO.getOverdueBilling();
        List<Billing> pendingBilling = billingDAO.getBillingByStatus("PENDING");
        
        // Calculate statistics
        double totalRevenue = billingDAO.getTotalRevenue();
        double outstandingAmount = billingDAO.getOutstandingAmount();
        long totalBilling = allBilling.size();
        long overdueCount = overdueBilling.size();
        long pendingCount = pendingBilling.size();
        
        // Set attributes
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("outstandingAmount", outstandingAmount);
        request.setAttribute("totalBilling", totalBilling);
        request.setAttribute("overdueCount", overdueCount);
        request.setAttribute("pendingCount", pendingCount);
        request.setAttribute("allBilling", allBilling);
        request.setAttribute("overdueBilling", overdueBilling);
        request.setAttribute("pendingBilling", pendingBilling);
    }
    
    private void loadDefaultDashboard(HttpServletRequest request) {
        // Default dashboard with basic information
        List<Appointment> upcomingAppointments = appointmentDAO.getUpcomingAppointments();
        List<Patient> activePatients = patientDAO.getActivePatients();
        
        request.setAttribute("upcomingAppointments", upcomingAppointments);
        request.setAttribute("activePatients", activePatients);
    }
} 