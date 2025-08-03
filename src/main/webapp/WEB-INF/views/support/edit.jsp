<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Support Ticket - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .form-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .btn-container {
            text-align: center;
            margin-top: 30px;
        }
        .priority-indicator {
            font-size: 0.8em;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h2><i class="fas fa-edit"></i> Edit Support Ticket</h2>
                <p class="text-muted">Update support ticket information</p>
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

            <c:if test="${empty supportMessage}">
                <div class="alert alert-warning" role="alert">
                    <i class="fas fa-exclamation-triangle"></i> Support ticket not found.
                </div>
                <div class="text-center">
                    <a href="support" class="btn btn-primary">
                        <i class="fas fa-arrow-left"></i> Back to Support
                    </a>
                </div>
            </c:if>

            <c:if test="${not empty supportMessage}">
                <form action="support" method="post" class="needs-validation" novalidate>
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="messageId" value="${supportMessage.id}">
                    
                    <!-- Contact Information -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5><i class="fas fa-user"></i> Contact Information</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="patientName" class="form-label">Full Name <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="patientName" name="patientName" 
                                               value="${supportMessage.patientName}" required>
                                        <div class="invalid-feedback">
                                            Please provide the full name.
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="email" class="form-label">Email Address <span class="text-danger">*</span></label>
                                        <input type="email" class="form-control" id="email" name="email" 
                                               value="${supportMessage.email}" required>
                                        <div class="invalid-feedback">
                                            Please provide a valid email address.
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="phone" class="form-label">Phone Number</label>
                                        <input type="tel" class="form-control" id="phone" name="phone" 
                                               value="${supportMessage.phone}">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="patientId" class="form-label">Patient ID (if applicable)</label>
                                        <input type="text" class="form-control" id="patientId" name="patientId" 
                                               value="${supportMessage.patientId}" 
                                               placeholder="Leave blank if not a registered patient">
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Ticket Information -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5><i class="fas fa-info-circle"></i> Ticket Information</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-8">
                                    <div class="form-group">
                                        <label for="subject" class="form-label">Subject <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="subject" name="subject" 
                                               value="${supportMessage.subject}" required>
                                        <div class="invalid-feedback">
                                            Please provide a subject for the ticket.
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="category" class="form-label">Category <span class="text-danger">*</span></label>
                                        <select class="form-select" id="category" name="category" required>
                                            <option value="">Select category...</option>
                                            <option value="General Inquiry" ${supportMessage.category == 'General Inquiry' ? 'selected' : ''}>General Inquiry</option>
                                            <option value="Appointment" ${supportMessage.category == 'Appointment' ? 'selected' : ''}>Appointment</option>
                                            <option value="Billing" ${supportMessage.category == 'Billing' ? 'selected' : ''}>Billing</option>
                                            <option value="Technical Issue" ${supportMessage.category == 'Technical Issue' ? 'selected' : ''}>Technical Issue</option>
                                            <option value="Medical Question" ${supportMessage.category == 'Medical Question' ? 'selected' : ''}>Medical Question</option>
                                            <option value="Complaint" ${supportMessage.category == 'Complaint' ? 'selected' : ''}>Complaint</option>
                                            <option value="Feedback" ${supportMessage.category == 'Feedback' ? 'selected' : ''}>Feedback</option>
                                            <option value="Other" ${supportMessage.category == 'Other' ? 'selected' : ''}>Other</option>
                                        </select>
                                        <div class="invalid-feedback">
                                            Please select a category.
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="priority" class="form-label">Priority <span class="text-danger">*</span></label>
                                        <select class="form-select" id="priority" name="priority" required>
                                            <option value="">Select priority...</option>
                                            <option value="low" ${supportMessage.priority == 'low' ? 'selected' : ''}>Low</option>
                                            <option value="medium" ${supportMessage.priority == 'medium' ? 'selected' : ''}>Medium</option>
                                            <option value="high" ${supportMessage.priority == 'high' ? 'selected' : ''}>High</option>
                                            <option value="urgent" ${supportMessage.priority == 'urgent' ? 'selected' : ''}>Urgent</option>
                                        </select>
                                        <div class="invalid-feedback">
                                            Please select a priority level.
                                        </div>
                                        <div class="priority-indicator">
                                            <small class="text-muted">
                                                <strong>Low:</strong> General questions, feedback<br>
                                                <strong>Medium:</strong> Appointment changes, billing questions<br>
                                                <strong>High:</strong> Urgent appointment requests, medical concerns<br>
                                                <strong>Urgent:</strong> Emergency situations, critical issues
                                            </small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="status" class="form-label">Status <span class="text-danger">*</span></label>
                                        <select class="form-select" id="status" name="status" required>
                                            <option value="open" ${supportMessage.status == 'open' ? 'selected' : ''}>Open</option>
                                            <option value="in-progress" ${supportMessage.status == 'in-progress' ? 'selected' : ''}>In Progress</option>
                                            <option value="resolved" ${supportMessage.status == 'resolved' ? 'selected' : ''}>Resolved</option>
                                            <option value="closed" ${supportMessage.status == 'closed' ? 'selected' : ''}>Closed</option>
                                        </select>
                                        <div class="invalid-feedback">
                                            Please select a status.
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Message Content -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5><i class="fas fa-comment"></i> Message</h5>
                        </div>
                        <div class="card-body">
                            <div class="form-group">
                                <label for="message" class="form-label">Message <span class="text-danger">*</span></label>
                                <textarea class="form-control" id="message" name="message" rows="6" 
                                          placeholder="Please provide detailed information about the issue or question..." required>${supportMessage.message}</textarea>
                                <div class="invalid-feedback">
                                    Please provide a message.
                                </div>
                                <div class="form-text">
                                    <small class="text-muted">
                                        Please be as detailed as possible to help us assist better. 
                                        Include relevant dates, times, and any previous communication if applicable.
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Response Section -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5><i class="fas fa-reply"></i> Response</h5>
                        </div>
                        <div class="card-body">
                            <div class="form-group">
                                <label for="response" class="form-label">Response</label>
                                <textarea class="form-control" id="response" name="response" rows="4" 
                                          placeholder="Enter response to this support ticket...">${supportMessage.response}</textarea>
                                <div class="form-text">
                                    <small class="text-muted">
                                        This response will be sent to the customer.
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Additional Information -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5><i class="fas fa-plus-circle"></i> Additional Information</h5>
                        </div>
                        <div class="card-body">
                            <div class="form-group">
                                <label for="additionalInfo" class="form-label">Additional Information</label>
                                <textarea class="form-control" id="additionalInfo" name="additionalInfo" rows="3" 
                                          placeholder="Any additional information that might be helpful...">${supportMessage.additionalInfo}</textarea>
                            </div>
                            
                            <div class="form-group">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="urgentResponse" name="urgentResponse" 
                                           ${supportMessage.urgentResponse ? 'checked' : ''}>
                                    <label class="form-check-label" for="urgentResponse">
                                        This requires urgent attention
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="btn-container">
                        <button type="submit" class="btn btn-primary me-2">
                            <i class="fas fa-save"></i> Update Ticket
                        </button>
                        <a href="support" class="btn btn-secondary me-2">
                            <i class="fas fa-arrow-left"></i> Back to Support
                        </a>
                        <a href="support?action=view&id=${supportMessage.id}" class="btn btn-info">
                            <i class="fas fa-eye"></i> View Ticket
                        </a>
                    </div>
                </form>
            </c:if>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Form validation
        (function() {
            'use strict';
            window.addEventListener('load', function() {
                var forms = document.getElementsByClassName('needs-validation');
                var validation = Array.prototype.filter.call(forms, function(form) {
                    form.addEventListener('submit', function(event) {
                        if (form.checkValidity() === false) {
                            event.preventDefault();
                            event.stopPropagation();
                        }
                        form.classList.add('was-validated');
                    }, false);
                });
            }, false);
        })();

        // Auto-adjust priority based on category
        document.getElementById('category').addEventListener('change', function() {
            var category = this.value;
            var prioritySelect = document.getElementById('priority');
            
            // Only suggest priority if none is currently selected
            if (prioritySelect.value === '') {
                if (category === 'Medical Question' || category === 'Appointment') {
                    prioritySelect.value = 'medium';
                } else if (category === 'Complaint') {
                    prioritySelect.value = 'high';
                } else if (category === 'General Inquiry' || category === 'Feedback') {
                    prioritySelect.value = 'low';
                }
            }
        });

        // Character counter for message
        document.getElementById('message').addEventListener('input', function() {
            var maxLength = 2000;
            var currentLength = this.value.length;
            
            if (currentLength > maxLength) {
                this.value = this.value.substring(0, maxLength);
            }
        });

        // Character counter for response
        document.getElementById('response').addEventListener('input', function() {
            var maxLength = 2000;
            var currentLength = this.value.length;
            
            if (currentLength > maxLength) {
                this.value = this.value.substring(0, maxLength);
            }
        });
    </script>
</body>
</html> 