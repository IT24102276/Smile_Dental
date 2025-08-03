<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Appointment - Smile Dental</title>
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
                    <i class="fas fa-plus-circle me-2"></i>Create Appointment
                </h2>
                <p class="text-white-50 mb-0">Schedule a new appointment</p>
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

        <!-- Create Appointment Form -->
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-calendar-plus me-2"></i>New Appointment Details
                </h5>
            </div>
            <div class="card-body p-4">
                <form action="appointments" method="post">
                    <input type="hidden" name="action" value="create">
                    
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="patientId" class="form-label required-field">Patient</label>
                            <select class="form-select" id="patientId" name="patientId" required>
                                <option value="">Select Patient</option>
                                <c:forEach var="patient" items="${patients}">
                                    <option value="${patient.id}">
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
                                    <option value="${dentist.id}">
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
                                   required min="${java.time.LocalDate.now()}">
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label for="appointmentTime" class="form-label required-field">Appointment Time</label>
                            <input type="time" class="form-control" id="appointmentTime" name="appointmentTime" required>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="appointmentType" class="form-label required-field">Appointment Type</label>
                            <select class="form-select" id="appointmentType" name="appointmentType" required>
                                <option value="">Select Type</option>
                                <option value="CHECKUP">Checkup</option>
                                <option value="CLEANING">Cleaning</option>
                                <option value="FILLING">Filling</option>
                                <option value="EXTRACTION">Extraction</option>
                                <option value="ROOT_CANAL">Root Canal</option>
                                <option value="CROWN">Crown</option>
                                <option value="BRIDGE">Bridge</option>
                                <option value="IMPLANT">Implant</option>
                                <option value="ORTHODONTICS">Orthodontics</option>
                                <option value="EMERGENCY">Emergency</option>
                                <option value="OTHER">Other</option>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label for="cost" class="form-label">Estimated Cost</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" class="form-control" id="cost" name="cost" 
                                       step="0.01" min="0" placeholder="0.00">
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="notes" class="form-label">Notes</label>
                        <textarea class="form-control" id="notes" name="notes" rows="3" 
                                  placeholder="Enter any additional notes or special instructions..."></textarea>
                    </div>

                    <div class="d-flex justify-content-between">
                        <a href="appointments" class="btn btn-outline-secondary">
                            <i class="fas fa-times me-1"></i>Cancel
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-1"></i>Create Appointment
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Set minimum date to today
        document.getElementById('appointmentDate').min = new Date().toISOString().split('T')[0];
        
        // Set default time to next hour
        const now = new Date();
        const nextHour = new Date(now.getTime() + 60 * 60 * 1000);
        document.getElementById('appointmentTime').value = nextHour.toTimeString().slice(0, 5);
    </script>
</body>
</html> 