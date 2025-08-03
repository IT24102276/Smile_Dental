package com.smiledental.controller;

import com.smiledental.dao.UserDAO;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Date;


public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String gender = request.getParameter("gender");
        
        // Validate input
        if (!validateInput(request, username, email, password, confirmPassword, firstName, lastName, role)) {
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        try {
            // Check if username already exists
            if (userDAO.isUsernameExists(username)) {
                request.setAttribute("error", "Username already exists. Please choose a different username.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }
            
            // Check if email already exists
            if (userDAO.isEmailExists(email)) {
                request.setAttribute("error", "Email already exists. Please use a different email address.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }
            
            // Create new user
            User newUser = new User(username, email, password, firstName, lastName, role);
            newUser.setPhone(phone);
            newUser.setAddress(address);
            newUser.setGender(gender);
            newUser.setClinicId(1); // Default clinic ID
            
            if (userDAO.createUser(newUser)) {
                request.setAttribute("success", "Registration successful! Please login with your credentials.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Registration failed. Please try again.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.err.println("Registration error: " + e.getMessage());
            request.setAttribute("error", "An error occurred during registration. Please try again.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
    
    private boolean validateInput(HttpServletRequest request, String username, String email, 
                                String password, String confirmPassword, String firstName, 
                                String lastName, String role) {
        
        // Check for empty fields
        if (username == null || username.trim().isEmpty()) {
            request.setAttribute("error", "Username is required");
            return false;
        }
        
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Email is required");
            return false;
        }
        
        if (password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Password is required");
            return false;
        }
        
        if (firstName == null || firstName.trim().isEmpty()) {
            request.setAttribute("error", "First name is required");
            return false;
        }
        
        if (lastName == null || lastName.trim().isEmpty()) {
            request.setAttribute("error", "Last name is required");
            return false;
        }
        
        if (role == null || role.trim().isEmpty()) {
            request.setAttribute("error", "Role is required");
            return false;
        }
        
        // Validate email format
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            request.setAttribute("error", "Please enter a valid email address");
            return false;
        }
        
        // Validate password length
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters long");
            return false;
        }
        
        // Check password confirmation
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            return false;
        }
        
        // Validate username format (alphanumeric and underscore only)
        if (!username.matches("^[a-zA-Z0-9_]+$")) {
            request.setAttribute("error", "Username can only contain letters, numbers, and underscores");
            return false;
        }
        
        // Validate role
        String[] validRoles = {"ADMIN", "RECEPTIONIST", "DENTIST", "PATIENT", "BILLING_ASSISTANT"};
        boolean validRole = false;
        for (String validRoleStr : validRoles) {
            if (role.equals(validRoleStr)) {
                validRole = true;
                break;
            }
        }
        
        if (!validRole) {
            request.setAttribute("error", "Please select a valid role");
            return false;
        }
        
        return true;
    }
} 