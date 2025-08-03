package com.smiledental.controller;

import com.smiledental.dao.BillingDAO;
import com.smiledental.dao.PatientDAO;
import com.smiledental.dao.AppointmentDAO;
import com.smiledental.model.Billing;
import com.smiledental.model.Patient;
import com.smiledental.model.Appointment;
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


public class BillingServlet extends HttpServlet {
    private BillingDAO billingDAO;
    private PatientDAO patientDAO;
    private AppointmentDAO appointmentDAO;

    @Override
    public void init() throws ServletException {
        billingDAO = new BillingDAO();
        patientDAO = new PatientDAO();
        appointmentDAO = new AppointmentDAO();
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
                    listBilling(request, response, currentUser);
                    break;
                case "view":
                    viewBilling(request, response, currentUser);
                    break;
                case "create":
                    showCreateForm(request, response, currentUser);
                    break;
                case "edit":
                    showEditForm(request, response, currentUser);
                    break;
                case "delete":
                    deleteBilling(request, response, currentUser);
                    break;
                case "pay":
                    showPaymentForm(request, response, currentUser);
                    break;
                default:
                    listBilling(request, response, currentUser);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/billing/list.jsp").forward(request, response);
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
                    createBilling(request, response, currentUser);
                    break;
                case "update":
                    updateBilling(request, response, currentUser);
                    break;
                case "processPayment":
                    processPayment(request, response, currentUser);
                    break;
                default:
                    response.sendRedirect("billing");
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/billing/list.jsp").forward(request, response);
        }
    }

    private void listBilling(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<Billing> billingRecords;
        
        // Role-based filtering
        switch (currentUser.getRole()) {
            case "PATIENT":
                billingRecords = billingDAO.getBillingByPatient(currentUser.getId());
                break;
            case "ADMIN":
            case "BILLING_ASSISTANT":
            case "RECEPTIONIST":
                billingRecords = billingDAO.getAllBilling();
                break;
            default:
                billingRecords = billingDAO.getAllBilling();
                break;
        }

        request.setAttribute("billingRecords", billingRecords);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/billing/list.jsp").forward(request, response);
    }

    private void viewBilling(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int billingId = Integer.parseInt(request.getParameter("id"));
        Billing billing = billingDAO.getBillingById(billingId);
        
        if (billing == null) {
            request.setAttribute("error", "Billing record not found");
            response.sendRedirect("billing");
            return;
        }

        // Check access permissions
        if (!hasAccessToBilling(currentUser, billing)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("billing");
            return;
        }

        request.setAttribute("billing", billing);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/billing/view.jsp").forward(request, response);
    }

    private void showCreateForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<Patient> patients = patientDAO.getAllPatients();
        List<Appointment> appointments = appointmentDAO.getAllAppointments();
        
        request.setAttribute("patients", patients);
        request.setAttribute("appointments", appointments);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/billing/create.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int billingId = Integer.parseInt(request.getParameter("id"));
        Billing billing = billingDAO.getBillingById(billingId);
        
        if (billing == null) {
            request.setAttribute("error", "Billing record not found");
            response.sendRedirect("billing");
            return;
        }

        // Check access permissions
        if (!hasAccessToBilling(currentUser, billing)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("billing");
            return;
        }

        List<Patient> patients = patientDAO.getAllPatients();
        List<Appointment> appointments = appointmentDAO.getAllAppointments();
        
        request.setAttribute("billing", billing);
        request.setAttribute("patients", patients);
        request.setAttribute("appointments", appointments);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/billing/edit.jsp").forward(request, response);
    }

    private void showPaymentForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int billingId = Integer.parseInt(request.getParameter("id"));
        Billing billing = billingDAO.getBillingById(billingId);
        
        if (billing == null) {
            request.setAttribute("error", "Billing record not found");
            response.sendRedirect("billing");
            return;
        }

        // Check access permissions
        if (!hasAccessToBilling(currentUser, billing)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("billing");
            return;
        }

        request.setAttribute("billing", billing);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/billing/payment.jsp").forward(request, response);
    }

    private void createBilling(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        // Validate required fields
        String patientIdStr = request.getParameter("patientId");
        String appointmentIdStr = request.getParameter("appointmentId");
        String totalAmountStr = request.getParameter("totalAmount");
        String description = request.getParameter("description");
        String dueDateStr = request.getParameter("dueDate");

        if (patientIdStr == null || totalAmountStr == null) {
            request.setAttribute("error", "Patient and total amount are required");
            showCreateForm(request, response, currentUser);
            return;
        }

        try {
            int patientId = Integer.parseInt(patientIdStr);
            double totalAmount = Double.parseDouble(totalAmountStr);
            
            Billing billing = new Billing();
            billing.setPatientId(patientId);
            
            if (appointmentIdStr != null && !appointmentIdStr.isEmpty()) {
                billing.setAppointmentId(Integer.parseInt(appointmentIdStr));
            }
            
            billing.setTotalAmount(totalAmount);
            billing.setPaidAmount(0.0);
            billing.setBalanceAmount(totalAmount);
            billing.setDescription(description);
            billing.setPaymentStatus("PENDING");
            
            if (dueDateStr != null && !dueDateStr.isEmpty()) {
                LocalDate localDate = LocalDate.parse(dueDateStr);
                Date dueDate = java.sql.Date.valueOf(localDate);
                billing.setDueDate(dueDate);
            }

            billingDAO.createBilling(billing);
            request.setAttribute("success", "Billing record created successfully");
            response.sendRedirect("billing");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid patient ID or amount");
            showCreateForm(request, response, currentUser);
        }
    }

    private void updateBilling(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int billingId = Integer.parseInt(request.getParameter("id"));
        Billing existingBilling = billingDAO.getBillingById(billingId);
        
        if (existingBilling == null) {
            request.setAttribute("error", "Billing record not found");
            response.sendRedirect("billing");
            return;
        }

        // Check access permissions
        if (!hasAccessToBilling(currentUser, existingBilling)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("billing");
            return;
        }

        // Update fields
        String patientIdStr = request.getParameter("patientId");
        String appointmentIdStr = request.getParameter("appointmentId");
        String totalAmountStr = request.getParameter("totalAmount");
        String description = request.getParameter("description");
        String dueDateStr = request.getParameter("dueDate");
        String notes = request.getParameter("notes");

        if (patientIdStr != null && !patientIdStr.isEmpty()) {
            existingBilling.setPatientId(Integer.parseInt(patientIdStr));
        }
        if (appointmentIdStr != null && !appointmentIdStr.isEmpty()) {
            existingBilling.setAppointmentId(Integer.parseInt(appointmentIdStr));
        }
        if (totalAmountStr != null && !totalAmountStr.isEmpty()) {
            double totalAmount = Double.parseDouble(totalAmountStr);
            existingBilling.setTotalAmount(totalAmount);
            existingBilling.setBalanceAmount(totalAmount - existingBilling.getPaidAmount());
        }
        if (description != null) {
            existingBilling.setDescription(description);
        }
        if (dueDateStr != null && !dueDateStr.isEmpty()) {
            LocalDate localDate = LocalDate.parse(dueDateStr);
            Date dueDate = java.sql.Date.valueOf(localDate);
            existingBilling.setDueDate(dueDate);
        }
        if (notes != null) {
            existingBilling.setNotes(notes);
        }

        billingDAO.updateBilling(existingBilling);
        request.setAttribute("success", "Billing record updated successfully");
        response.sendRedirect("billing");
    }

    private void processPayment(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int billingId = Integer.parseInt(request.getParameter("id"));
        Billing billing = billingDAO.getBillingById(billingId);
        
        if (billing == null) {
            request.setAttribute("error", "Billing record not found");
            response.sendRedirect("billing");
            return;
        }

        // Check access permissions
        if (!hasAccessToBilling(currentUser, billing)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("billing");
            return;
        }

        String paymentAmountStr = request.getParameter("paymentAmount");
        String paymentMethod = request.getParameter("paymentMethod");
        String paymentDateStr = request.getParameter("paymentDate");

        if (paymentAmountStr == null || paymentMethod == null) {
            request.setAttribute("error", "Payment amount and method are required");
            showPaymentForm(request, response, currentUser);
            return;
        }

        try {
            double paymentAmount = Double.parseDouble(paymentAmountStr);
            double newPaidAmount = billing.getPaidAmount() + paymentAmount;
            double newBalance = billing.getTotalAmount() - newPaidAmount;

            billing.setPaidAmount(newPaidAmount);
            billing.setBalanceAmount(newBalance);
            billing.setPaymentMethod(paymentMethod);

            if (paymentDateStr != null && !paymentDateStr.isEmpty()) {
                LocalDate localDate = LocalDate.parse(paymentDateStr);
                Date paymentDate = java.sql.Date.valueOf(localDate);
                billing.setPaymentDate(paymentDate);
            }

            // Update payment status
            if (newBalance <= 0) {
                billing.setPaymentStatus("PAID");
            } else if (newPaidAmount > 0) {
                billing.setPaymentStatus("PARTIAL");
            }

            billingDAO.updateBilling(billing);
            request.setAttribute("success", "Payment processed successfully");
            response.sendRedirect("billing");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid payment amount");
            showPaymentForm(request, response, currentUser);
        }
    }

    private void deleteBilling(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int billingId = Integer.parseInt(request.getParameter("id"));
        Billing billing = billingDAO.getBillingById(billingId);
        
        if (billing == null) {
            request.setAttribute("error", "Billing record not found");
            response.sendRedirect("billing");
            return;
        }

        // Check access permissions
        if (!hasAccessToBilling(currentUser, billing)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("billing");
            return;
        }

        billingDAO.deleteBilling(billingId);
        request.setAttribute("success", "Billing record deleted successfully");
        response.sendRedirect("billing");
    }

    private boolean hasAccessToBilling(User currentUser, Billing billing) {
        switch (currentUser.getRole()) {
            case "ADMIN":
            case "BILLING_ASSISTANT":
            case "RECEPTIONIST":
                return true;
            case "PATIENT":
                return billing.getPatientId() == currentUser.getId();
            default:
                return false;
        }
    }
} 