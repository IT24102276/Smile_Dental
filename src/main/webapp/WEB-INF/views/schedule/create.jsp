<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Schedule - Smile Dental</title>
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
        .time-slot {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h2><i class="fas fa-calendar-plus"></i> Create New Schedule</h2>
                <p class="text-muted">Schedule a new appointment for a patient</p>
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

            <form action="schedule" method="post" class="needs-validation" novalidate>
                <input type="hidden" name="action" value="create">
                
                <!-- Patient Selection -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5><i class="fas fa-user"></i> Patient Information</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="patientId" class="form-label">Select Patient <span class="text-danger">*</span></label>
                                    <select class="form-select" id="patientId" name="patientId" required>
                                        <option value="">Choose a patient...</option>
                                        <c:forEach var="patient" items="${patients}">
                                            <option value="${patient.id}">${patient.firstName} ${patient.lastName} - ${patient.phone}</option>
                                        </c:forEach>
                                    </select>
                                    <div class="invalid-feedback">
                                        Please select a patient.
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="newPatient" class="form-label">Or Add New Patient</label>
                                    <a href="patients?action=create" class="btn btn-outline-primary">
                                        <i class="fas fa-user-plus"></i> Add New Patient
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Doctor Selection -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5><i class="fas fa-user-md"></i> Doctor Information</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="doctorId" class="form-label">Select Doctor <span class="text-danger">*</span></label>
                                    <select class="form-select" id="doctorId" name="doctorId" required>
                                        <option value="">Choose a doctor...</option>
                                        <c:forEach var="doctor" items="${doctors}">
                                            <option value="${doctor.id}">Dr. ${doctor.firstName} ${doctor.lastName} - ${doctor.specialization}</option>
                                        </c:forEach>
                                    </select>
                                    <div class="invalid-feedback">
                                        Please select a doctor.
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="clinicId" class="form-label">Clinic <span class="text-danger">*</span></label>
                                    <select class="form-select" id="clinicId" name="clinicId" required>
                                        <option value="">Choose a clinic...</option>
                                        <c:forEach var="clinic" items="${clinics}">
                                            <option value="${clinic.id}">${clinic.name} - ${clinic.address}</option>
                                        </c:forEach>
                                    </select>
                                    <div class="invalid-feedback">
                                        Please select a clinic.
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Schedule Details -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5><i class="fas fa-calendar-alt"></i> Schedule Details</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="scheduleDate" class="form-label">Date <span class="text-danger">*</span></label>
                                    <input type="date" class="form-control" id="scheduleDate" name="scheduleDate" required>
                                    <div class="invalid-feedback">
                                        Please select a date.
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="scheduleTime" class="form-label">Time <span class="text-danger">*</span></label>
                                    <input type="time" class="form-control" id="scheduleTime" name="scheduleTime" required>
                                    <div class="invalid-feedback">
                                        Please select a time.
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="treatmentType" class="form-label">Treatment Type <span class="text-danger">*</span></label>
                                    <select class="form-select" id="treatmentType" name="treatmentType" required>
                                        <option value="">Select treatment type...</option>
                                        <option value="Consultation">Consultation</option>
                                        <option value="Cleaning">Cleaning</option>
                                        <option value="Filling">Filling</option>
                                        <option value="Extraction">Extraction</option>
                                        <option value="Root Canal">Root Canal</option>
                                        <option value="Crown">Crown</option>
                                        <option value="Bridge">Bridge</option>
                                        <option value="Dentures">Dentures</option>
                                        <option value="Orthodontics">Orthodontics</option>
                                        <option value="Emergency">Emergency</option>
                                        <option value="Follow-up">Follow-up</option>
                                    </select>
                                    <div class="invalid-feedback">
                                        Please select a treatment type.
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="duration" class="form-label">Duration (minutes) <span class="text-danger">*</span></label>
                                    <select class="form-select" id="duration" name="duration" required>
                                        <option value="">Select duration...</option>
                                        <option value="15">15 minutes</option>
                                        <option value="30">30 minutes</option>
                                        <option value="45">45 minutes</option>
                                        <option value="60">1 hour</option>
                                        <option value="90">1.5 hours</option>
                                        <option value="120">2 hours</option>
                                    </select>
                                    <div class="invalid-feedback">
                                        Please select duration.
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="notes" class="form-label">Notes</label>
                            <textarea class="form-control" id="notes" name="notes" rows="3" 
                                      placeholder="Additional notes about the appointment..."></textarea>
                        </div>
                    </div>
                </div>

                <!-- Status -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5><i class="fas fa-info-circle"></i> Status</h5>
                    </div>
                    <div class="card-body">
                        <div class="form-group">
                            <label for="status" class="form-label">Initial Status</label>
                            <select class="form-select" id="status" name="status">
                                <option value="pending" selected>Pending</option>
                                <option value="confirmed">Confirmed</option>
                                <option value="cancelled">Cancelled</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="btn-container">
                    <button type="submit" class="btn btn-primary me-2">
                        <i class="fas fa-save"></i> Create Schedule
                    </button>
                    <a href="schedule" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Back to Schedules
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

        // Set minimum date to today
        document.getElementById('scheduleDate').min = new Date().toISOString().split('T')[0];

        // Auto-populate time slots based on selected doctor
        document.getElementById('doctorId').addEventListener('change', function() {
            // This could be enhanced to fetch available time slots from the server
            console.log('Doctor selected:', this.value);
        });
    </script>
</body>
</html> 