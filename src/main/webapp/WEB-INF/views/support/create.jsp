<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Support Ticket - Smile Dental</title>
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
                <h2><i class="fas fa-ticket-alt"></i> Create New Support Ticket</h2>
                <p class="text-muted">Submit a new support request</p>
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

            <form action="support" method="post" class="needs-validation" novalidate>
                <input type="hidden" name="action" value="create">
                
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
                                    <input type="text" class="form-control" id="patientName" name="patientName" required>
                                    <div class="invalid-feedback">
                                        Please provide your full name.
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="email" class="form-label">Email Address <span class="text-danger">*</span></label>
                                    <input type="email" class="form-control" id="email" name="email" required>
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
                                    <input type="tel" class="form-control" id="phone" name="phone">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="patientId" class="form-label">Patient ID (if applicable)</label>
                                    <input type="text" class="form-control" id="patientId" name="patientId" 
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
                                    <input type="text" class="form-control" id="subject" name="subject" required>
                                    <div class="invalid-feedback">
                                        Please provide a subject for your ticket.
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label for="category" class="form-label">Category <span class="text-danger">*</span></label>
                                    <select class="form-select" id="category" name="category" required>
                                        <option value="">Select category...</option>
                                        <option value="General Inquiry">General Inquiry</option>
                                        <option value="Appointment">Appointment</option>
                                        <option value="Billing">Billing</option>
                                        <option value="Technical Issue">Technical Issue</option>
                                        <option value="Medical Question">Medical Question</option>
                                        <option value="Complaint">Complaint</option>
                                        <option value="Feedback">Feedback</option>
                                        <option value="Other">Other</option>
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
                                        <option value="low">Low</option>
                                        <option value="medium">Medium</option>
                                        <option value="high">High</option>
                                        <option value="urgent">Urgent</option>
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
                                    <label for="preferredContact" class="form-label">Preferred Contact Method</label>
                                    <select class="form-select" id="preferredContact" name="preferredContact">
                                        <option value="email" selected>Email</option>
                                        <option value="phone">Phone</option>
                                        <option value="both">Both</option>
                                    </select>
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
                                      placeholder="Please provide detailed information about your issue or question..." required></textarea>
                            <div class="invalid-feedback">
                                Please provide a message.
                            </div>
                            <div class="form-text">
                                <small class="text-muted">
                                    Please be as detailed as possible to help us assist you better. 
                                    Include relevant dates, times, and any previous communication if applicable.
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
                                      placeholder="Any additional information that might be helpful..."></textarea>
                        </div>
                        
                        <div class="form-group">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="urgentResponse" name="urgentResponse">
                                <label class="form-check-label" for="urgentResponse">
                                    This requires urgent attention
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="btn-container">
                    <button type="submit" class="btn btn-primary me-2">
                        <i class="fas fa-paper-plane"></i> Submit Ticket
                    </button>
                    <a href="support" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Back to Support
                    </a>
                </div>
            </form>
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
            
            // Reset priority
            prioritySelect.value = '';
            
            // Suggest priority based on category
            if (category === 'Medical Question' || category === 'Appointment') {
                prioritySelect.value = 'medium';
            } else if (category === 'Complaint') {
                prioritySelect.value = 'high';
            } else if (category === 'General Inquiry' || category === 'Feedback') {
                prioritySelect.value = 'low';
            }
        });

        // Character counter for message
        document.getElementById('message').addEventListener('input', function() {
            var maxLength = 2000;
            var currentLength = this.value.length;
            var remaining = maxLength - currentLength;
            
            // You could add a character counter here if needed
            if (currentLength > maxLength) {
                this.value = this.value.substring(0, maxLength);
            }
        });
    </script>
</body>
</html> 