<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Support Ticket - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .support-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px 0;
            margin-bottom: 30px;
        }
        .info-card {
            border: none;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            margin-bottom: 20px;
        }
        .info-card .card-header {
            background-color: #f8f9fa;
            border-bottom: 1px solid #dee2e6;
            font-weight: 600;
        }
        .status-badge {
            font-size: 1em;
            padding: 8px 16px;
        }
        .priority-badge {
            font-size: 0.9em;
            padding: 6px 12px;
        }
        .action-buttons {
            margin-top: 20px;
        }
        .message-content {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            border-left: 4px solid #007bff;
        }
        .response-section {
            background-color: #fff3cd;
            padding: 20px;
            border-radius: 8px;
            border-left: 4px solid #ffc107;
        }
    </style>
</head>
<body>
    <div class="support-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1><i class="fas fa-ticket-alt"></i> Support Ticket Details</h1>
                    <p class="mb-0">View and manage support ticket information</p>
                </div>
                <div class="col-md-4 text-end">
                    <c:if test="${not empty supportMessage}">
                        <div class="mb-2">
                            <span class="badge bg-${supportMessage.status == 'resolved' ? 'success' : 
                                                   supportMessage.status == 'closed' ? 'secondary' : 
                                                   supportMessage.status == 'in-progress' ? 'warning' : 'danger'} status-badge">
                                ${supportMessage.status}
                            </span>
                        </div>
                        <div>
                            <span class="badge bg-${supportMessage.priority == 'urgent' ? 'danger' : 
                                                   supportMessage.priority == 'high' ? 'warning' : 
                                                   supportMessage.priority == 'medium' ? 'info' : 'light'} priority-badge">
                                ${supportMessage.priority} Priority
                            </span>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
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

        <c:if test="${empty supportMessage}">
            <div class="text-center py-5">
                <i class="fas fa-ticket-alt fa-3x text-muted mb-3"></i>
                <h4 class="text-muted">Support ticket not found</h4>
                <p class="text-muted">The requested support ticket could not be found.</p>
                <a href="support" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Support
                </a>
            </div>
        </c:if>

        <c:if test="${not empty supportMessage}">
            <div class="row">
                <!-- Support Message Information -->
                <div class="col-md-8">
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-info-circle"></i> Ticket Information
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-ticket-alt"></i> Subject:</strong><br>
                                        ${supportMessage.subject}
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-calendar"></i> Created:</strong><br>
                                        <fmt:formatDate value="${supportMessage.createdAt}" pattern="EEEE, MMMM dd, yyyy 'at' HH:mm"/>
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-clock"></i> Last Updated:</strong><br>
                                        <fmt:formatDate value="${supportMessage.updatedAt}" pattern="MMM dd, yyyy 'at' HH:mm"/>
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-tag"></i> Category:</strong><br>
                                        ${supportMessage.category}
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Message Content -->
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-comment"></i> Message Content
                        </div>
                        <div class="card-body">
                            <div class="message-content">
                                <p><strong>From:</strong> ${supportMessage.patientName}</p>
                                <p><strong>Email:</strong> ${supportMessage.email}</p>
                                <p><strong>Phone:</strong> ${supportMessage.phone}</p>
                                <hr>
                                <div class="mt-3">
                                    ${supportMessage.message}
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Response Section -->
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-reply"></i> Response
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty supportMessage.response}">
                                <div class="response-section">
                                    <p><strong>Response:</strong></p>
                                    <div class="mt-2">
                                        ${supportMessage.response}
                                    </div>
                                    <p class="text-muted mt-3 mb-0">
                                        <small>Responded on: <fmt:formatDate value="${supportMessage.responseDate}" pattern="MMM dd, yyyy 'at' HH:mm"/></small>
                                    </p>
                                </div>
                            </c:if>
                            
                            <c:if test="${empty supportMessage.response}">
                                <p class="text-muted">No response has been provided yet.</p>
                            </c:if>
                            
                            <c:if test="${supportMessage.status != 'closed'}">
                                <form action="support" method="post" class="mt-3">
                                    <input type="hidden" name="action" value="respond">
                                    <input type="hidden" name="messageId" value="${supportMessage.id}">
                                    
                                    <div class="form-group">
                                        <label for="response" class="form-label">Add Response</label>
                                        <textarea class="form-control" id="response" name="response" rows="4" 
                                                  placeholder="Enter your response to this support ticket..."></textarea>
                                    </div>
                                    
                                    <div class="form-group mt-3">
                                        <label for="newStatus" class="form-label">Update Status</label>
                                        <select class="form-select" id="newStatus" name="newStatus">
                                            <option value="${supportMessage.status}">Keep current status (${supportMessage.status})</option>
                                            <option value="in-progress">In Progress</option>
                                            <option value="resolved">Resolved</option>
                                            <option value="closed">Closed</option>
                                        </select>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-primary mt-3">
                                        <i class="fas fa-paper-plane"></i> Send Response
                                    </button>
                                </form>
                            </c:if>
                        </div>
                    </div>
                </div>

                <!-- Sidebar Actions -->
                <div class="col-md-4">
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-cogs"></i> Actions
                        </div>
                        <div class="card-body">
                            <div class="d-grid gap-2">
                                <a href="support?action=edit&id=${supportMessage.id}" class="btn btn-primary">
                                    <i class="fas fa-edit"></i> Edit Ticket
                                </a>
                                
                                <c:if test="${supportMessage.status == 'open'}">
                                    <button type="button" class="btn btn-warning" onclick="updateStatus('in-progress')">
                                        <i class="fas fa-clock"></i> Mark In Progress
                                    </button>
                                </c:if>
                                
                                <c:if test="${supportMessage.status == 'in-progress'}">
                                    <button type="button" class="btn btn-success" onclick="updateStatus('resolved')">
                                        <i class="fas fa-check"></i> Mark Resolved
                                    </button>
                                </c:if>
                                
                                <c:if test="${supportMessage.status != 'closed'}">
                                    <button type="button" class="btn btn-secondary" onclick="updateStatus('closed')">
                                        <i class="fas fa-times"></i> Close Ticket
                                    </button>
                                </c:if>
                                
                                <a href="mailto:${supportMessage.email}?subject=Re: ${supportMessage.subject}" class="btn btn-info">
                                    <i class="fas fa-envelope"></i> Send Email
                                </a>
                                
                                <button type="button" class="btn btn-danger" onclick="confirmDelete()">
                                    <i class="fas fa-trash"></i> Delete Ticket
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Quick Info -->
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-info"></i> Quick Info
                        </div>
                        <div class="card-body">
                            <p><strong>Ticket ID:</strong><br>#${supportMessage.id}</p>
                            <p><strong>Priority:</strong><br>${supportMessage.priority}</p>
                            <p><strong>Status:</strong><br>${supportMessage.status}</p>
                            <p><strong>Category:</strong><br>${supportMessage.category}</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="support" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Back to Support
                </a>
                <a href="support?action=edit&id=${supportMessage.id}" class="btn btn-primary">
                    <i class="fas fa-edit"></i> Edit Ticket
                </a>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function updateStatus(status) {
            if (confirm('Are you sure you want to update the ticket status to "' + status + '"?')) {
                window.location.href = 'support?action=updateStatus&id=${supportMessage.id}&status=' + status;
            }
        }

        function confirmDelete() {
            if (confirm('Are you sure you want to delete this support ticket? This action cannot be undone.')) {
                window.location.href = 'support?action=delete&id=${supportMessage.id}';
            }
        }
    </script>
</body>
</html> 