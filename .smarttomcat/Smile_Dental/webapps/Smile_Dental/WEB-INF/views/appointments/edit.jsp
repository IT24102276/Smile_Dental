<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Appointment - Smile Dental</title>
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

        .form-control, .form-select {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(74, 144, 226, 0.25);
        }

        .form-label {
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 0.5rem;
        }

        .alert {
            border-radius: 10px;
            border: none;
        }

        .required-field::after {
            content: " *";
            color: var(--accent-color);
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
                    <i class="fas fa-edit me-2"></i>Edit Appointment
                </h2>
                <p class="text-white-50 mb-0">Update appointment details</p>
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

        <!-- Edit Appointment Form -->
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-calendar-edit me-2"></i>Appointment Details
                </h5>
            </div>
            <div class="card-body p-4">
                <form action="appointments" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="${appointment.id}">
                    
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="patientId" class="form-label required-field">Patient</label>
                            <select class="form-select" id="patientId" name="patientId" required>
                                <option value="">Select Patient</option>
                                <c:forEach var="patient" items="${patients}">
                                    <option value="${patient.id}" ${patient.id == appointment.patientId ? 'selected' : ''}>
                                        ${patient.firstName} ${patient.lastName} - ${patient.patientId}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label for="dentistId" class="form-label required-field">Dentist</label>
                            <select class="form-select" id="dentistId" name="dentistId" required>
                                <option value="">Select Dentist</option>
                                <c:forEach var="dentist" items="${dentists}">
                                    <option value="${dentist.id}" ${dentist.id == appointment.dentistId ? 'selected' : ''}>
                                        Dr. ${dentist.firstName} ${dentist.lastName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="appointmentDate" class="form-label required-field">Appointment Date</label>
                            <input type="date" class="form-control" id="appointmentDate" name="appointmentDate" 
                                   value="${appointment.appointmentDate}" required>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label for="appointmentTime" class="form-label required-field">Appointment Time</label>
                            <input type="time" class="form-control" id="appointmentTime" name="appointmentTime" 
                                   value="${appointment.appointmentTime}" required>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="appointmentType" class="form-label required-field">Appointment Type</label>
                            <select class="form-select" id="appointmentType" name="appointmentType" required>
                                <option value="">Select Type</option>
                                <option value="CHECKUP" ${appointment.appointmentType == 'CHECKUP' ? 'selected' : ''}>Checkup</option>
                                <option value="CLEANING" ${appointment.appointmentType == 'CLEANING' ? 'selected' : ''}>Cleaning</option>
                                <option value="FILLING" ${appointment.appointmentType == 'FILLING' ? 'selected' : ''}>Filling</option>
                                <option value="EXTRACTION" ${appointment.appointmentType == 'EXTRACTION' ? 'selected' : ''}>Extraction</option>
                                <option value="ROOT_CANAL" ${appointment.appointmentType == 'ROOT_CANAL' ? 'selected' : ''}>Root Canal</option>
                                <option value="CROWN" ${appointment.appointmentType == 'CROWN' ? 'selected' : ''}>Crown</option>
                                <option value="BRIDGE" ${appointment.appointmentType == 'BRIDGE' ? 'selected' : ''}>Bridge</option>
                                <option value="IMPLANT" ${appointment.appointmentType == 'IMPLANT' ? 'selected' : ''}>Implant</option>
                                <option value="ORTHODONTICS" ${appointment.appointmentType == 'ORTHODONTICS' ? 'selected' : ''}>Orthodontics</option>
                                <option value="EMERGENCY" ${appointment.appointmentType == 'EMERGENCY' ? 'selected' : ''}>Emergency</option>
                                <option value="OTHER" ${appointment.appointmentType == 'OTHER' ? 'selected' : ''}>Other</option>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label for="status" class="form-label">Status</label>
                            <select class="form-select" id="status" name="status">
                                <option value="SCHEDULED" ${appointment.status == 'SCHEDULED' ? 'selected' : ''}>Scheduled</option>
                                <option value="CONFIRMED" ${appointment.status == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
                                <option value="IN_PROGRESS" ${appointment.status == 'IN_PROGRESS' ? 'selected' : ''}>In Progress</option>
                                <option value="COMPLETED" ${appointment.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                                <option value="CANCELLED" ${appointment.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                                <option value="NO_SHOW" ${appointment.status == 'NO_SHOW' ? 'selected' : ''}>No Show</option>
                            </select>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="cost" class="form-label">Cost</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" class="form-control" id="cost" name="cost" 
                                       step="0.01" min="0" value="${appointment.cost}" placeholder="0.00">
                            </div>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label for="paymentStatus" class="form-label">Payment Status</label>
                            <select class="form-select" id="paymentStatus" name="paymentStatus">
                                <option value="PENDING" ${appointment.paymentStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                                <option value="PARTIAL" ${appointment.paymentStatus == 'PARTIAL' ? 'selected' : ''}>Partial</option>
                                <option value="PAID" ${appointment.paymentStatus == 'PAID' ? 'selected' : ''}>Paid</option>
                                <option value="REFUNDED" ${appointment.paymentStatus == 'REFUNDED' ? 'selected' : ''}>Refunded</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="notes" class="form-label">Notes</label>
                        <textarea class="form-control" id="notes" name="notes" rows="3" 
                                  placeholder="Enter any additional notes or special instructions...">${appointment.notes}</textarea>
                    </div>

                    <c:if test="${currentUser.role == 'DENTIST'}">
                        <div class="mb-3">
                            <label for="treatmentNotes" class="form-label">Treatment Notes</label>
                            <textarea class="form-control" id="treatmentNotes" name="treatmentNotes" rows="4" 
                                      placeholder="Enter treatment notes and observations...">${appointment.treatmentNotes}</textarea>
                        </div>
                    </c:if>

                    <div class="d-flex justify-content-between">
                        <a href="appointments" class="btn btn-outline-secondary">
                            <i class="fas fa-times me-1"></i>Cancel
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-1"></i>Update Appointment
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 