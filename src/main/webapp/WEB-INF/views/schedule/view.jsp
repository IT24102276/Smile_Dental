<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Schedule - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .schedule-header {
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
        .action-buttons {
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="schedule-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1><i class="fas fa-calendar-check"></i> Schedule Details</h1>
                    <p class="mb-0">View and manage schedule information</p>
                </div>
                <div class="col-md-4 text-end">
                    <c:if test="${not empty schedule}">
                        <span class="badge bg-${schedule.status == 'completed' ? 'success' : 
                                               schedule.status == 'cancelled' ? 'danger' : 
                                               schedule.status == 'confirmed' ? 'primary' : 'warning'} status-badge">
                            ${schedule.status}
                        </span>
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

        <c:if test="${empty schedule}">
            <div class="text-center py-5">
                <i class="fas fa-calendar-times fa-3x text-muted mb-3"></i>
                <h4 class="text-muted">Schedule not found</h4>
                <p class="text-muted">The requested schedule could not be found.</p>
                <a href="schedule" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Back to Schedules
                </a>
            </div>
        </c:if>

        <c:if test="${not empty schedule}">
            <div class="row">
                <!-- Schedule Information -->
                <div class="col-md-8">
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-info-circle"></i> Schedule Information
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-calendar"></i> Date:</strong><br>
                                        <fmt:formatDate value="${schedule.scheduleDate}" pattern="EEEE, MMMM dd, yyyy"/>
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-clock"></i> Time:</strong><br>
                                        <fmt:formatDate value="${schedule.scheduleTime}" pattern="HH:mm"/>
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-stethoscope"></i> Treatment Type:</strong><br>
                                        ${schedule.treatmentType}
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong><i class="fas fa-clock"></i> Duration:</strong><br>
                                        ${schedule.duration} minutes
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12">
                                    <p><strong><i class="fas fa-comment"></i> Notes:</strong><br>
                                        <c:choose>
                                            <c:when test="${not empty schedule.notes}">
                                                ${schedule.notes}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">No notes available</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Patient Information -->
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-user"></i> Patient Information
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Name:</strong><br>${schedule.patientName}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Phone:</strong><br>${schedule.patientPhone}</p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Email:</strong><br>${schedule.patientEmail}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Age:</strong><br>${schedule.patientAge} years</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Doctor Information -->
                    <div class="card info-card">
                        <div class="card-header">
                            <i class="fas fa-user-md"></i> Doctor Information
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Name:</strong><br>${schedule.doctorName}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Specialization:</strong><br>${schedule.doctorSpecialization}</p>
                                </div>
                            </div>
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
                                <a href="schedule?action=edit&id=${schedule.id}" class="btn btn-primary">
                                    <i class="fas fa-edit"></i> Edit Schedule
                                </a>
                                
                                <c:if test="${schedule.status == 'pending'}">
                                    <button type="button" class="btn btn-success" onclick="updateStatus('confirmed')">
                                        <i class="fas fa-check"></i> Confirm Schedule
                                    </button>
                                </c:if>
                                
                                <c:if test="${schedule.status == 'confirmed'}">
                                    <button type="button" class="btn btn-success" onclick="updateStatus('completed')">
                                        <i class="fas fa-check-double"></i> Mark as Completed
                                    </button>
                                </c:if>
                                
                                <c:if test="${schedule.status != 'cancelled' && schedule.status != 'completed'}">
                                    <button type="button" class="btn btn-warning" onclick="updateStatus('cancelled')">
                                        <i class="fas fa-times"></i> Cancel Schedule
                                    </button>
                                </c:if>
                                
                                <a href="appointment?action=create&scheduleId=${schedule.id}" class="btn btn-info">
                                    <i class="fas fa-calendar-plus"></i> Create Appointment
                                </a>
                                
                                <button type="button" class="btn btn-danger" onclick="confirmDelete()">
                                    <i class="fas fa-trash"></i> Delete Schedule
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
                            <p><strong>Created:</strong><br>
                                <fmt:formatDate value="${schedule.createdAt}" pattern="MMM dd, yyyy HH:mm"/>
                            </p>
                            <p><strong>Last Updated:</strong><br>
                                <fmt:formatDate value="${schedule.updatedAt}" pattern="MMM dd, yyyy HH:mm"/>
                            </p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="schedule" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Back to Schedules
                </a>
                <a href="schedule?action=edit&id=${schedule.id}" class="btn btn-primary">
                    <i class="fas fa-edit"></i> Edit Schedule
                </a>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function updateStatus(status) {
            if (confirm('Are you sure you want to update the schedule status to "' + status + '"?')) {
                window.location.href = 'schedule?action=updateStatus&id=${schedule.id}&status=' + status;
            }
        }

        function confirmDelete() {
            if (confirm('Are you sure you want to delete this schedule? This action cannot be undone.')) {
                window.location.href = 'schedule?action=delete&id=${schedule.id}';
            }
        }
    </script>
</body>
</html> 