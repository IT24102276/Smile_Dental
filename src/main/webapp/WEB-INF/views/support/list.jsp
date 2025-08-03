<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Support Management - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .support-card {
            border-left: 4px solid #007bff;
            margin-bottom: 15px;
            transition: transform 0.2s;
        }
        .support-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .support-card.open {
            border-left-color: #dc3545;
        }
        .support-card.in-progress {
            border-left-color: #ffc107;
        }
        .support-card.resolved {
            border-left-color: #28a745;
        }
        .support-card.closed {
            border-left-color: #6c757d;
        }
        .search-container {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .priority-badge {
            font-size: 0.7em;
        }
        .message-preview {
            color: #6c757d;
            font-size: 0.9em;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2><i class="fas fa-headset"></i> Support Management</h2>
                    <a href="support?action=create" class="btn btn-primary">
                        <i class="fas fa-plus"></i> New Support Ticket
                    </a>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle"></i> ${error}
                    </div>
                </c:if>

                <c:if test="${not empty success}">
                    <div class="alert alert-success" role="alert">
                        <i class="fas fa-check-circle"></i> ${success}
                    </div>
                </c:if>

                <!-- Search and Filter Section -->
                <div class="search-container">
                    <form action="support" method="get" class="row g-3">
                        <input type="hidden" name="action" value="list">
                        
                        <div class="col-md-3">
                            <label for="searchTerm" class="form-label">Search</label>
                            <input type="text" class="form-control" id="searchTerm" name="searchTerm" 
                                   value="${param.searchTerm}" placeholder="Subject, patient name...">
                        </div>
                        
                        <div class="col-md-2">
                            <label for="status" class="form-label">Status</label>
                            <select class="form-select" id="status" name="status">
                                <option value="">All Status</option>
                                <option value="open" ${param.status == 'open' ? 'selected' : ''}>Open</option>
                                <option value="in-progress" ${param.status == 'in-progress' ? 'selected' : ''}>In Progress</option>
                                <option value="resolved" ${param.status == 'resolved' ? 'selected' : ''}>Resolved</option>
                                <option value="closed" ${param.status == 'closed' ? 'selected' : ''}>Closed</option>
                            </select>
                        </div>
                        
                        <div class="col-md-2">
                            <label for="priority" class="form-label">Priority</label>
                            <select class="form-select" id="priority" name="priority">
                                <option value="">All Priorities</option>
                                <option value="low" ${param.priority == 'low' ? 'selected' : ''}>Low</option>
                                <option value="medium" ${param.priority == 'medium' ? 'selected' : ''}>Medium</option>
                                <option value="high" ${param.priority == 'high' ? 'selected' : ''}>High</option>
                                <option value="urgent" ${param.priority == 'urgent' ? 'selected' : ''}>Urgent</option>
                            </select>
                        </div>
                        
                        <div class="col-md-2">
                            <label for="dateFrom" class="form-label">From Date</label>
                            <input type="date" class="form-control" id="dateFrom" name="dateFrom" 
                                   value="${param.dateFrom}">
                        </div>
                        
                        <div class="col-md-3 d-flex align-items-end">
                            <button type="submit" class="btn btn-primary me-2">
                                <i class="fas fa-search"></i> Search
                            </button>
                            <a href="support" class="btn btn-secondary">
                                <i class="fas fa-times"></i> Clear
                            </a>
                        </div>
                    </form>
                </div>

                <!-- Support List -->
                <c:if test="${empty supportMessages}">
                    <div class="text-center py-5">
                        <i class="fas fa-inbox fa-3x text-muted mb-3"></i>
                        <h4 class="text-muted">No support tickets found</h4>
                        <p class="text-muted">Try adjusting your search criteria or create a new support ticket.</p>
                        <a href="support?action=create" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Create Support Ticket
                        </a>
                    </div>
                </c:if>

                <c:if test="${not empty supportMessages}">
                    <div class="row">
                        <c:forEach var="message" items="${supportMessages}">
                            <div class="col-md-6 col-lg-4">
                                <div class="card support-card ${message.status}">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-start mb-2">
                                            <h6 class="card-title mb-0">
                                                <i class="fas fa-ticket-alt"></i> ${message.subject}
                                            </h6>
                                            <div class="text-end">
                                                <span class="badge bg-${message.status == 'resolved' ? 'success' : 
                                                                       message.status == 'closed' ? 'secondary' : 
                                                                       message.status == 'in-progress' ? 'warning' : 'danger'} status-badge">
                                                    ${message.status}
                                                </span>
                                                <br>
                                                <span class="badge bg-${message.priority == 'urgent' ? 'danger' : 
                                                                       message.priority == 'high' ? 'warning' : 
                                                                       message.priority == 'medium' ? 'info' : 'light'} priority-badge">
                                                    ${message.priority}
                                                </span>
                                            </div>
                                        </div>
                                        
                                        <p class="card-text mb-2">
                                            <i class="fas fa-user"></i> <strong>From:</strong> ${message.patientName}
                                        </p>
                                        
                                        <p class="card-text mb-2">
                                            <i class="fas fa-envelope"></i> <strong>Email:</strong> ${message.email}
                                        </p>
                                        
                                        <p class="card-text mb-2">
                                            <i class="fas fa-calendar"></i> <strong>Date:</strong> 
                                            <fmt:formatDate value="${message.createdAt}" pattern="MMM dd, yyyy"/>
                                        </p>
                                        
                                        <p class="card-text mb-3">
                                            <i class="fas fa-comment"></i> <strong>Message:</strong><br>
                                            <span class="message-preview">${message.message}</span>
                                        </p>
                                        
                                        <div class="d-flex justify-content-between">
                                            <a href="support?action=view&id=${message.id}" class="btn btn-sm btn-outline-primary">
                                                <i class="fas fa-eye"></i> View
                                            </a>
                                            <a href="support?action=edit&id=${message.id}" class="btn btn-sm btn-outline-secondary">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <button type="button" class="btn btn-sm btn-outline-danger" 
                                                    onclick="confirmDelete(${message.id})">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Support pagination" class="mt-4">
                            <ul class="pagination justify-content-center">
                                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                    <a class="page-link" href="support?action=list&page=${currentPage - 1}&searchTerm=${param.searchTerm}&status=${param.status}&priority=${param.priority}&dateFrom=${param.dateFrom}">
                                        <i class="fas fa-chevron-left"></i> Previous
                                    </a>
                                </li>
                                
                                <c:forEach begin="1" end="${totalPages}" var="pageNum">
                                    <li class="page-item ${pageNum == currentPage ? 'active' : ''}">
                                        <a class="page-link" href="support?action=list&page=${pageNum}&searchTerm=${param.searchTerm}&status=${param.status}&priority=${param.priority}&dateFrom=${param.dateFrom}">
                                            ${pageNum}
                                        </a>
                                    </li>
                                </c:forEach>
                                
                                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="support?action=list&page=${currentPage + 1}&searchTerm=${param.searchTerm}&status=${param.status}&priority=${param.priority}&dateFrom=${param.dateFrom}">
                                        Next <i class="fas fa-chevron-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </c:if>
                </c:if>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmDelete(messageId) {
            if (confirm('Are you sure you want to delete this support ticket? This action cannot be undone.')) {
                window.location.href = 'support?action=delete&id=' + messageId;
            }
        }
    </script>
</body>
</html> 