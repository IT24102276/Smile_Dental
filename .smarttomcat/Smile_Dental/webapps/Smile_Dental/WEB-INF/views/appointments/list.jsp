<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Appointments - Smile Dental</title>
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

        .table {
            border-radius: 10px;
            overflow: hidden;
        }

        .table th {
            background: var(--gradient-secondary);
            color: white;
            border: none;
            font-weight: 600;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .status-scheduled { background: #3498db; color: white; }
        .status-confirmed { background: #f39c12; color: white; }
        .status-in-progress { background: #e67e22; color: white; }
        .status-completed { background: #27ae60; color: white; }
        .status-cancelled { background: #e74c3c; color: white; }
        .status-no-show { background: #95a5a6; color: white; }

        .appointment-type {
            padding: 3px 8px;
            border-radius: 12px;
            font-size: 0.75rem;
            background: var(--light-color);
            color: var(--dark-color);
        }

        .action-buttons .btn {
            margin: 2px;
            border-radius: 20px;
            font-size: 0.8rem;
        }

        .alert {
            border-radius: 10px;
            border: none;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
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
                    <i class="fas fa-calendar-alt me-2"></i>Appointments
                </h2>
                <p class="text-white-50 mb-0">Manage your appointments</p>
            </div>
            <div class="col-md-4 text-end">
                <c:if test="${currentUser.role == 'RECEPTIONIST' || currentUser.role == 'ADMIN'}">
                    <a href="appointments?action=create" class="btn btn-primary">
                        <i class="fas fa-plus me-1"></i>New Appointment
                    </a>
                </c:if>
            </div>
        </div>

        <!-- Alerts -->
        <c:if test="${not empty success}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i>${success}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i>${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Appointments List -->
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-list me-2"></i>Appointment List
                </h5>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${not empty appointments}">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Patient</th>
                                        <th>Dentist</th>
                                        <th>Date & Time</th>
                                        <th>Type</th>
                                        <th>Status</th>
                                        <th>Payment</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="appointment" items="${appointments}">
                                        <tr>
                                            <td>
                                                <strong>${appointment.appointmentId}</strong>
                                            </td>
                                            <td>
                                                <div>
                                                    <strong>${appointment.patientName}</strong>
                                                    <br>
                                                    <small class="text-muted">${appointment.patientPhone}</small>
                                                </div>
                                            </td>
                                            <td>
                                                <div>
                                                    <strong>${appointment.dentistName}</strong>
                                                </div>
                                            </td>
                                            <td>
                                                <div>
                                                    <strong>${appointment.formattedDate}</strong>
                                                    <br>
                                                    <small class="text-muted">${appointment.appointmentTime}</small>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="appointment-type">${appointment.appointmentType}</span>
                                            </td>
                                            <td>
                                                <span class="status-badge status-${appointment.status.toLowerCase()}">
                                                    ${appointment.status}
                                                </span>
                                            </td>
                                            <td>
                                                <span class="badge bg-${appointment.paymentStatus == 'PAID' ? 'success' : appointment.paymentStatus == 'PARTIAL' ? 'warning' : 'secondary'}">
                                                    ${appointment.paymentStatus}
                                                </span>
                                            </td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="appointments?action=view&id=${appointment.id}" 
                                                       class="btn btn-sm btn-outline-primary" title="View">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <c:if test="${currentUser.role == 'RECEPTIONIST' || currentUser.role == 'ADMIN' || 
                                                                  (currentUser.role == 'DENTIST' && appointment.dentistId == currentUser.id)}">
                                                        <a href="appointments?action=edit&id=${appointment.id}" 
                                                           class="btn btn-sm btn-outline-warning" title="Edit">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                    </c:if>
                                                    <c:if test="${appointment.status == 'SCHEDULED' || appointment.status == 'CONFIRMED'}">
                                                        <a href="appointments?action=cancel&id=${appointment.id}" 
                                                           class="btn btn-sm btn-outline-danger" title="Cancel"
                                                           onclick="return confirm('Are you sure you want to cancel this appointment?')">
                                                            <i class="fas fa-times"></i>
                                                        </a>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <i class="fas fa-calendar-times"></i>
                            <h5>No Appointments Found</h5>
                            <p>There are no appointments to display at the moment.</p>
                            <c:if test="${currentUser.role == 'RECEPTIONIST' || currentUser.role == 'ADMIN'}">
                                <a href="appointments?action=create" class="btn btn-primary">
                                    <i class="fas fa-plus me-1"></i>Create First Appointment
                                </a>
                            </c:if>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 