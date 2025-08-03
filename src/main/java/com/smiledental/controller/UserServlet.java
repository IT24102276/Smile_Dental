package com.smiledental.controller;

import com.smiledental.dao.UserDAO;
import com.smiledental.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class UserServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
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
        
        // Only admin can access user management
        if (!"ADMIN".equals(currentUser.getRole())) {
            request.setAttribute("error", "Access denied. Admin privileges required.");
            response.sendRedirect("dashboard");
            return;
        }

        String action = request.getParameter("action");

        try {
            switch (action != null ? action : "list") {
                case "list":
                    listUsers(request, response, currentUser);
                    break;
                case "view":
                    viewUser(request, response, currentUser);
                    break;
                case "create":
                    showCreateForm(request, response, currentUser);
                    break;
                case "edit":
                    showEditForm(request, response, currentUser);
                    break;
                case "delete":
                    deleteUser(request, response, currentUser);
                    break;
                default:
                    listUsers(request, response, currentUser);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/users/list.jsp").forward(request, response);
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
        
        // Only admin can access user management
        if (!"ADMIN".equals(currentUser.getRole())) {
            request.setAttribute("error", "Access denied. Admin privileges required.");
            response.sendRedirect("dashboard");
            return;
        }

        String action = request.getParameter("action");

        try {
            switch (action) {
                case "create":
                    createUser(request, response, currentUser);
                    break;
                case "update":
                    updateUser(request, response, currentUser);
                    break;
                default:
                    response.sendRedirect("users");
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/users/list.jsp").forward(request, response);
        }
    }

    private void listUsers(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        List<User> users = userDAO.getAllUsers();
        
        request.setAttribute("users", users);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/users/list.jsp").forward(request, response);
    }

    private void viewUser(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));
        User user = userDAO.getUserById(userId);
        
        if (user == null) {
            request.setAttribute("error", "User not found");
            response.sendRedirect("users");
            return;
        }

        request.setAttribute("user", user);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/users/view.jsp").forward(request, response);
    }

    private void showCreateForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/users/create.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));
        User user = userDAO.getUserById(userId);
        
        if (user == null) {
            request.setAttribute("error", "User not found");
            response.sendRedirect("users");
            return;
        }

        request.setAttribute("user", user);
        request.setAttribute("currentUser", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/users/edit.jsp").forward(request, response);
    }

    private void createUser(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        // Validate required fields
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");

        if (username == null || email == null || password == null || 
            firstName == null || lastName == null || role == null) {
            request.setAttribute("error", "All required fields must be filled");
            showCreateForm(request, response, currentUser);
            return;
        }

        // Check if username or email already exists
        if (userDAO.getUserByUsername(username) != null) {
            request.setAttribute("error", "Username already exists");
            showCreateForm(request, response, currentUser);
            return;
        }

        if (userDAO.getUserByEmail(email) != null) {
            request.setAttribute("error", "Email already exists");
            showCreateForm(request, response, currentUser);
            return;
        }

        User newUser = new User();
        newUser.setUsername(username);
        newUser.setEmail(email);
        newUser.setPassword(password); // This should be hashed in production
        newUser.setFirstName(firstName);
        newUser.setLastName(lastName);
        newUser.setRole(role);
        newUser.setPhone(phone);
        newUser.setActive(true);

        userDAO.createUser(newUser);
        request.setAttribute("success", "User created successfully");
        response.sendRedirect("users");
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));
        User existingUser = userDAO.getUserById(userId);
        
        if (existingUser == null) {
            request.setAttribute("error", "User not found");
            response.sendRedirect("users");
            return;
        }

        // Update fields
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String isActiveStr = request.getParameter("isActive");

        if (username != null && !username.isEmpty()) {
            // Check if username is already taken by another user
            User existingUserWithUsername = userDAO.getUserByUsername(username);
            if (existingUserWithUsername != null && existingUserWithUsername.getId() != userId) {
                request.setAttribute("error", "Username already exists");
                showEditForm(request, response, currentUser);
                return;
            }
            existingUser.setUsername(username);
        }
        
        if (email != null && !email.isEmpty()) {
            // Check if email is already taken by another user
            User existingUserWithEmail = userDAO.getUserByEmail(email);
            if (existingUserWithEmail != null && existingUserWithEmail.getId() != userId) {
                request.setAttribute("error", "Email already exists");
                showEditForm(request, response, currentUser);
                return;
            }
            existingUser.setEmail(email);
        }
        
        if (firstName != null && !firstName.isEmpty()) {
            existingUser.setFirstName(firstName);
        }
        if (lastName != null && !lastName.isEmpty()) {
            existingUser.setLastName(lastName);
        }
        if (role != null && !role.isEmpty()) {
            existingUser.setRole(role);
        }
        if (phone != null) {
            existingUser.setPhone(phone);
        }
        if (address != null) {
            existingUser.setAddress(address);
        }
        if (isActiveStr != null && !isActiveStr.isEmpty()) {
            existingUser.setActive(Boolean.parseBoolean(isActiveStr));
        }

        userDAO.updateUser(existingUser);
        request.setAttribute("success", "User updated successfully");
        response.sendRedirect("users");
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response, User currentUser) 
            throws SQLException, ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));
        User user = userDAO.getUserById(userId);
        
        if (user == null) {
            request.setAttribute("error", "User not found");
            response.sendRedirect("users");
            return;
        }

        // Prevent admin from deleting themselves
        if (userId == currentUser.getId()) {
            request.setAttribute("error", "Cannot delete your own account");
            response.sendRedirect("users");
            return;
        }

        userDAO.deleteUser(userId);
        request.setAttribute("success", "User deleted successfully");
        response.sendRedirect("users");
    }
} 