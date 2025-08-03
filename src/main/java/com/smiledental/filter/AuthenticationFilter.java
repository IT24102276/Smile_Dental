package com.smiledental.filter;

import com.smiledental.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class AuthenticationFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization code if needed
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        // Allow access to login, register, and static resources
        if (isPublicResource(requestURI, contextPath)) {
            chain.doFilter(request, response);
            return;
        }
        
        // Check if user is logged in
        if (session == null || session.getAttribute("user") == null) {
            httpResponse.sendRedirect(contextPath + "/login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        
        // Check role-based access
        if (!hasAccess(user, requestURI, contextPath)) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied");
            return;
        }
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // Cleanup code if needed
    }
    
    private boolean isPublicResource(String requestURI, String contextPath) {
        String relativePath = requestURI.substring(contextPath.length());
        
        return relativePath.equals("/") ||
               relativePath.equals("/src/main/webapp/index.jsp") ||
               relativePath.equals("/login.jsp") ||
               relativePath.equals("/register.jsp") ||
               relativePath.equals("/support.jsp") ||
               relativePath.startsWith("/assets/") ||
               relativePath.startsWith("/css/") ||
               relativePath.startsWith("/js/") ||
               relativePath.startsWith("/images/") ||
               relativePath.equals("/login") ||
               relativePath.equals("/register") ||
               relativePath.equals("/support") ||
               relativePath.equals("/logout");
    }
    
    private boolean hasAccess(User user, String requestURI, String contextPath) {
        String relativePath = requestURI.substring(contextPath.length());
        String userRole = user.getRole();
        
        // Admin has access to everything
        if ("ADMIN".equals(userRole)) {
            return true;
        }
        
        // Role-based access control
        switch (userRole) {
            case "RECEPTIONIST":
                return hasReceptionistAccess(relativePath);
            case "DENTIST":
                return hasDentistAccess(relativePath);
            case "PATIENT":
                return hasPatientAccess(relativePath);
            case "BILLING_ASSISTANT":
                return hasBillingAssistantAccess(relativePath);
            default:
                return false;
        }
    }
    
    private boolean hasReceptionistAccess(String path) {
        return path.startsWith("/dashboard") ||
               path.startsWith("/patients") ||
               path.startsWith("/appointments") ||
               path.startsWith("/schedule") ||
               path.startsWith("/support");
    }
    
    private boolean hasDentistAccess(String path) {
        return path.startsWith("/dashboard") ||
               path.startsWith("/appointments") ||
               path.startsWith("/schedule") ||
               path.startsWith("/patients") ||
               path.startsWith("/support");
    }
    
    private boolean hasPatientAccess(String path) {
        return path.startsWith("/dashboard") ||
               path.startsWith("/appointments") ||
               path.startsWith("/support");
    }
    
    private boolean hasBillingAssistantAccess(String path) {
        return path.startsWith("/dashboard") ||
               path.startsWith("/billing") ||
               path.startsWith("/patients") ||
               path.startsWith("/support");
    }
} 