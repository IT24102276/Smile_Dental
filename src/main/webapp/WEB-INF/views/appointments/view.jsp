<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Appointment - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4A90E2;
            --secondary-color: #F39C12;
            --accent-color: #E74C3C;
            --success-color: #27AE60;
            --dark-color: #2C3E50;
            --light-color: #ECF0F1;
            --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-secondary: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            --gradient-success: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }

        .main-content {
            padding: 2rem 0;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            background: rgba(255, 255, 255, 0.95);
        }

        .card-header {
            background: var(--gradient-primary);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            border: none;
            padding: 1.5rem;
        }

        .btn-primary {
            background: var(--gradient-primary);
            border: none;
            border-radius: 25px;
            padding: 10px 25px;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .info-row {
            padding: 1rem 0;
            border-bottom: 1px solid #e9ecef;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 0.5rem;
        }

        .info-value {
            color: #6c757d;
        }

        .status-badge {
            padding: 8px 16px;
            border-radius: 25px;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-block;
        }

        .status-scheduled { background: #3498db; color: white; }
        .status-confirmed { background: #f39c12; color: white; }
        .status-in-progress { background: #e67e22; color: white; }
        .status-completed { background: #27ae60; color: white; }
        .status-cancelled { background: #e74c3c; color: white; }
        .status-no-show { background: #95a5a6; color: white; }

        .appointment-type {
            padding: 6px 12px;
            border-radius: 15px;
            font-size: 0.8rem;
            background: var(--light-color);
            color: var(--dark-color);
            display: inline-block;
        }

        .alert {
            border-radius: 10px;
            border: none;
        }

        .action-buttons .btn {
            margin: 5px;
            border-radius: 20px;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container">
            <a class="navbar-brand fw-bold" href="dashboard">
                <i class="fas fa-tooth me-2"></i>Smile Dental
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Welcome, ${currentUser.firstName} ${currentUser.lastName}
                </span>
                <a class="btn btn-outline-danger btn-sm" href="logout">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container main-content">
        <!-- Header -->
        <div class="row mb-4">
            <div class="col-md-8">
                <h2 class="text-white mb-0">
                    <i class="fas fa-calendar-check me-2"></i>Appointment Details
                </h2>
                <p class="text-white-50 mb-0">View appointment information</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="appointments" class="btn btn-outline-light">
                    <i class="fas fa-arrow-left me-1"></i>Back to Appointments
                </a>
            </div>
        </div>

        <!-- Alerts -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i>${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Appointment Details -->
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-calendar-alt me-2"></i>Appointment #${appointment.appointmentId}
                </h5>
            </div>
            <div class="card-body p-4">
                <div class="row">
                    <div class="col-md-8">
                        <!-- Basic Information -->
                        <div class="info-row">
                            <div class="info-label">Patient Information</div>
                            <div class="info-value">
                                <strong>${appointment.patientName}</strong><br>
                                Phone: ${appointment.patientPhone}<br>
                                Email: ${appointment.patientEmail}
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-label">Dentist</div>
                            <div class="info-value">
                                <strong>${appointment.dentistName}</strong>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-label">Date & Time</div>
                            <div class="info-value">
                                <strong>${appointment.formattedDate}</strong> at <strong>${appointment.appointmentTime}</strong>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-label">Appointment Type</div>
                            <div class="info-value">
                                <span class="appointment-type">${appointment.appointmentType}</span>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-label">Status</div>
                            <div class="info-value">
                                <span class="status-badge status-${appointment.status.toLowerCase()}">
                                    ${appointment.status}
                                </span>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-label">Payment Status</div>
                            <div class="info-value">
                                <span class="badge bg-${appointment.paymentStatus == 'PAID' ? 'success' : appointment.paymentStatus == 'PARTIAL' ? 'warning' : 'secondary'}">
                                    ${appointment.paymentStatus}
                                </span>
                            </div>
                        </div>

                        <c:if test="${not empty appointment.cost}">
                            <div class="info-row">
                                <div class="info-label">Cost</div>
                                <div class="info-value">
                                    <strong>$<fmt:formatNumber value="${appointment.cost}" pattern="#,##0.00"/></strong>
                                </div>
                            </div>
                        </c:if>

                        <c:if test="${not empty appointment.notes}">
                            <div class="info-row">
                                <div class="info-label">Notes</div>
                                <div class="info-value">
                                    ${appointment.notes}
                                </div>
                            </div>
                        </c:if>

                        <c:if test="${not empty appointment.treatmentNotes}">
                            <div class="info-row">
                                <div class="info-label">Treatment Notes</div>
                                <div class="info-value">
                                    ${appointment.treatmentNotes}
                                </div>
                            </div>
                        </c:if>
                    </div>

                    <div class="col-md-4">
                        <!-- Actions -->
                        <div class="card">
                            <div class="card-header">
                                <h6 class="mb-0">
                                    <i class="fas fa-cogs me-2"></i>Actions
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="action-buttons">
                                    <c:if test="${currentUser.role == 'RECEPTIONIST' || currentUser.role == 'ADMIN' || 
                                                  (currentUser.role == 'DENTIST' && appointment.dentistId == currentUser.id)}">
                                        <a href="appointments?action=edit&id=${appointment.id}" 
                                           class="btn btn-warning btn-sm w-100 mb-2">
                                            <i class="fas fa-edit me-1"></i>Edit Appointment
                                        </a>
                                    </c:if>
                                    
                                    <c:if test="${appointment.status == 'SCHEDULED' || appointment.status == 'CONFIRMED'}">
                                        <a href="appointments?action=cancel&id=${appointment.id}" 
                                           class="btn btn-danger btn-sm w-100 mb-2"
                                           onclick="return confirm('Are you sure you want to cancel this appointment?')">
                                            <i class="fas fa-times me-1"></i>Cancel Appointment
                                        </a>
                                    </c:if>

                                    <c:if test="${currentUser.role == 'DENTIST' && appointment.dentistId == currentUser.id}">
                                        <c:if test="${appointment.status == 'CONFIRMED'}">
                                            <a href="appointments?action=update&id=${appointment.id}&status=IN_PROGRESS" 
                                               class="btn btn-info btn-sm w-100 mb-2">
                                                <i class="fas fa-play me-1"></i>Start Treatment
                                            </a>
                                        </c:if>
                                        
                                        <c:if test="${appointment.status == 'IN_PROGRESS'}">
                                            <a href="appointments?action=update&id=${appointment.id}&status=COMPLETED" 
                                               class="btn btn-success btn-sm w-100 mb-2">
                                                <i class="fas fa-check me-1"></i>Complete Treatment
                                            </a>
                                        </c:if>
                                    </c:if>

                                    <a href="billing?action=create&appointmentId=${appointment.id}" 
                                       class="btn btn-primary btn-sm w-100 mb-2">
                                        <i class="fas fa-file-invoice me-1"></i>Create Invoice
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Quick Info -->
                        <div class="card mt-3">
                            <div class="card-header">
                                <h6 class="mb-0">
                                    <i class="fas fa-info-circle me-2"></i>Quick Info
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="info-row">
                                    <div class="info-label">Created</div>
                                    <div class="info-value">
                                        <fmt:formatDate value="${appointment.createdAt}" pattern="MMM dd, yyyy"/>
                                    </div>
                                </div>
                                
                                <div class="info-row">
                                    <div class="info-label">Last Updated</div>
                                    <div class="info-value">
                                        <fmt:formatDate value="${appointment.updatedAt}" pattern="MMM dd, yyyy"/>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 