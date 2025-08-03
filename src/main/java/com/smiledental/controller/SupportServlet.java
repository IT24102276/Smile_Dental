package com.smiledental.controller;

import com.smiledental.dao.SupportMessageDAO;
import com.smiledental.dao.UserDAO;
import com.smiledental.model.SupportMessage;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;


public class SupportServlet extends HttpServlet {
    private SupportMessageDAO supportMessageDAO;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        supportMessageDAO = new SupportMessageDAO();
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
                    listSupportMessages(request, response, currentUser);
                    break;
                case "view":
                    viewSupportMessage(request, response, currentUser);
                    break;
                case "create":
                    showCreateForm(request, response, currentUser);
                    break;
                case "edit":
                    showEditForm(request, response, currentUser);
                    break;
                case "delete":
                    deleteSupportMessage(request, response, currentUser);
                    break;
                default:
                    listSupportMessages(request, response, currentUser);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/support/list.jsp").forward(request, response);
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
                    createSupportMessage(request, response, currentUser);
                    break;
                case "update":
                    updateSupportMessage(request, response, currentUser);
                    break;
                case "assign":
                    assignSupportMessage(request, response, currentUser);
                    break;
                default:
                    response.sendRedirect("support");
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/support/list.jsp").forward(request, response);
        }
    }

    private void listSupportMessages(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<SupportMessage> supportMessages;
        
        // Role-based filtering
        switch (currentUser.getRole()) {
            case "ADMIN":
            case "RECEPTIONIST":
            case "BILLING_ASSISTANT":
                supportMessages = supportMessageDAO.getAllSupportMessages();
                break;
            default:
                // For other roles, show only their own messages
                supportMessages = supportMessageDAO.getSupportMessagesByEmail(currentUser.getEmail());
                break;
        }

        request.setAttribute("supportMessages", supportMessages);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/support/list.jsp").forward(request, response);
    }

    private void viewSupportMessage(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int messageId = Integer.parseInt(request.getParameter("id"));
        SupportMessage supportMessage = supportMessageDAO.getSupportMessageById(messageId);
        
        if (supportMessage == null) {
            request.setAttribute("error", "Support message not found");
            response.sendRedirect("support");
            return;
        }

        // Check access permissions
        if (!hasAccessToSupportMessage(currentUser, supportMessage)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("support");
            return;
        }

        request.setAttribute("supportMessage", supportMessage);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/support/view.jsp").forward(request, response);
    }

    private void showCreateForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/support/create.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int messageId = Integer.parseInt(request.getParameter("id"));
        SupportMessage supportMessage = supportMessageDAO.getSupportMessageById(messageId);
        
        if (supportMessage == null) {
            request.setAttribute("error", "Support message not found");
            response.sendRedirect("support");
            return;
        }

        // Check access permissions
        if (!hasAccessToSupportMessage(currentUser, supportMessage)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("support");
            return;
        }

        List<User> staffUsers = userDAO.getUsersByRole("ADMIN");
        staffUsers.addAll(userDAO.getUsersByRole("RECEPTIONIST"));
        staffUsers.addAll(userDAO.getUsersByRole("BILLING_ASSISTANT"));
        
        request.setAttribute("supportMessage", supportMessage);
        request.setAttribute("staffUsers", staffUsers);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/support/edit.jsp").forward(request, response);
    }

    private void createSupportMessage(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        // Validate required fields
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");
        String priority = request.getParameter("priority");

        if (name == null || email == null || subject == null || message == null) {
            request.setAttribute("error", "All required fields must be filled");
            showCreateForm(request, response, currentUser);
            return;
        }

        SupportMessage supportMessage = new SupportMessage();
        supportMessage.setName(name);
        supportMessage.setEmail(email);
        supportMessage.setSubject(subject);
        supportMessage.setMessage(message);
        supportMessage.setPriority(priority != null ? priority : "MEDIUM");
        supportMessage.setStatus("NEW");

        supportMessageDAO.createSupportMessage(supportMessage);
        request.setAttribute("success", "Support message created successfully");
        response.sendRedirect("support");
    }

    private void updateSupportMessage(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int messageId = Integer.parseInt(request.getParameter("id"));
        SupportMessage existingMessage = supportMessageDAO.getSupportMessageById(messageId);
        
        if (existingMessage == null) {
            request.setAttribute("error", "Support message not found");
            response.sendRedirect("support");
            return;
        }

        // Check access permissions
        if (!hasAccessToSupportMessage(currentUser, existingMessage)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("support");
            return;
        }

        // Update fields
        String status = request.getParameter("status");
        String priority = request.getParameter("priority");
        String notes = request.getParameter("notes");

        if (status != null && !status.isEmpty()) {
            existingMessage.setStatus(status);
        }
        if (priority != null && !priority.isEmpty()) {
            existingMessage.setPriority(priority);
        }
        if (notes != null) {
            existingMessage.setNotes(notes);
        }

        supportMessageDAO.updateSupportMessage(existingMessage);
        request.setAttribute("success", "Support message updated successfully");
        response.sendRedirect("support");
    }

    private void assignSupportMessage(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int messageId = Integer.parseInt(request.getParameter("id"));
        String assignedToStr = request.getParameter("assignedTo");

        SupportMessage supportMessage = supportMessageDAO.getSupportMessageById(messageId);
        
        if (supportMessage == null) {
            request.setAttribute("error", "Support message not found");
            response.sendRedirect("support");
            return;
        }

        // Check access permissions
        if (!hasAccessToSupportMessage(currentUser, supportMessage)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("support");
            return;
        }

        if (assignedToStr != null && !assignedToStr.isEmpty()) {
            int assignedTo = Integer.parseInt(assignedToStr);
            supportMessage.setAssignedTo(assignedTo);
            supportMessage.setStatus("IN_PROGRESS");
            supportMessageDAO.updateSupportMessage(supportMessage);
            request.setAttribute("success", "Support message assigned successfully");
        } else {
            request.setAttribute("error", "Please select a staff member to assign");
        }
        
        response.sendRedirect("support");
    }

    private void deleteSupportMessage(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int messageId = Integer.parseInt(request.getParameter("id"));
        SupportMessage supportMessage = supportMessageDAO.getSupportMessageById(messageId);
        
        if (supportMessage == null) {
            request.setAttribute("error", "Support message not found");
            response.sendRedirect("support");
            return;
        }

        // Check access permissions
        if (!hasAccessToSupportMessage(currentUser, supportMessage)) {
            request.setAttribute("error", "Access denied");
            response.sendRedirect("support");
            return;
        }

        supportMessageDAO.deleteSupportMessage(messageId);
        request.setAttribute("success", "Support message deleted successfully");
        response.sendRedirect("support");
    }

    private boolean hasAccessToSupportMessage(User currentUser, SupportMessage supportMessage) {
        switch (currentUser.getRole()) {
            case "ADMIN":
            case "RECEPTIONIST":
            case "BILLING_ASSISTANT":
                return true;
            default:
                // Users can only access their own messages
                return supportMessage.getEmail().equals(currentUser.getEmail());
        }
    }
} 