package com.smiledental.controller;

import com.smiledental.dao.UserDAO;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            response.sendRedirect("dashboard");
            return;
        }
        
        // Forward to login page
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Validate input
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }
        
        try {
            // Authenticate user
            if (userDAO.authenticateUser(username, password)) {
                User user = userDAO.getUserByUsername(username);
                
                if (user != null && user.isActive()) {
                    // Create session
                    HttpSession session = request.getSession();
                    session.setAttribute("user", user);
                    session.setAttribute("userId", user.getId());
                    session.setAttribute("username", user.getUsername());
                    session.setAttribute("userRole", user.getRole());
                    session.setAttribute("userFullName", user.getFullName());
                    
                    // Redirect based on role
                    String redirectUrl = getRedirectUrlByRole(user.getRole());
                    response.sendRedirect(redirectUrl);
                } else {
                    request.setAttribute("error", "Account is inactive. Please contact administrator.");
                    request.getRequestDispatcher("/login.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Invalid username or password");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.err.println("Login error: " + e.getMessage());
            request.setAttribute("error", "An error occurred during login. Please try again.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
    
    private String getRedirectUrlByRole(String role) {
        switch (role) {
            case "ADMIN":
                return "dashboard";
            case "RECEPTIONIST":
                return "dashboard";
            case "DENTIST":
                return "dashboard";
            case "PATIENT":
                return "dashboard";
            case "BILLING_ASSISTANT":
                return "dashboard";
            default:
                return "dashboard";
        }
    }
} 