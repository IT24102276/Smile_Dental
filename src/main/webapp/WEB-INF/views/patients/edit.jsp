<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Patient - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block bg-dark sidebar collapse">
                <div class="position-sticky pt-3">
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link text-white" href="dashboard">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white active" href="patients">
                                <i class="fas fa-users"></i> Patients
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="appointments">
                                <i class="fas fa-calendar-check"></i> Appointments
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="billing">
                                <i class="fas fa-file-invoice-dollar"></i> Billing
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="schedule">
                                <i class="fas fa-clock"></i> Schedule
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="users">
                                <i class="fas fa-user-cog"></i> Users
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="support">
                                <i class="fas fa-headset"></i> Support
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="logout">
                                <i class="fas fa-sign-out-alt"></i> Logout
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2">Edit Patient</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <a href="patients?action=list" class="btn btn-sm btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> Back to List
                            </a>
                            <a href="patients?action=view&id=${patient.id}" class="btn btn-sm btn-info">
                                <i class="fas fa-eye"></i> View
                            </a>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle"></i> ${error}
                    </div>
                </c:if>

                <div class="card">
                    <div class="card-body">
                        <form action="patients" method="post">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${patient.id}">
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <h5>Personal Information</h5>
                                    <div class="mb-3">
                                        <label for="firstName" class="form-label">First Name *</label>
                                        <input type="text" class="form-control" id="firstName" name="firstName" 
                                               value="${patient.firstName}" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="lastName" class="form-label">Last Name *</label>
                                        <input type="text" class="form-control" id="lastName" name="lastName" 
                                               value="${patient.lastName}" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="email" class="form-label">Email *</label>
                                        <input type="email" class="form-control" id="email" name="email" 
                                               value="${patient.email}" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="phone" class="form-label">Phone *</label>
                                        <input type="tel" class="form-control" id="phone" name="phone" 
                                               value="${patient.phone}" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <h5>Additional Information</h5>
                                    <div class="mb-3">
                                        <label for="dateOfBirth" class="form-label">Date of Birth</label>
                                        <input type="date" class="form-control" id="dateOfBirth" name="dateOfBirth" 
                                               value="<fmt:formatDate value="${patient.dateOfBirth}" pattern="yyyy-MM-dd"/>">
                                    </div>
                                    <div class="mb-3">
                                        <label for="gender" class="form-label">Gender</label>
                                        <select class="form-select" id="gender" name="gender">
                                            <option value="">Select Gender</option>
                                            <option value="MALE" ${patient.gender == 'MALE' ? 'selected' : ''}>Male</option>
                                            <option value="FEMALE" ${patient.gender == 'FEMALE' ? 'selected' : ''}>Female</option>
                                            <option value="OTHER" ${patient.gender == 'OTHER' ? 'selected' : ''}>Other</option>
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label for="bloodGroup" class="form-label">Blood Group</label>
                                        <select class="form-select" id="bloodGroup" name="bloodGroup">
                                            <option value="">Select Blood Group</option>
                                            <option value="A+" ${patient.bloodGroup == 'A+' ? 'selected' : ''}>A+</option>
                                            <option value="A-" ${patient.bloodGroup == 'A-' ? 'selected' : ''}>A-</option>
                                            <option value="B+" ${patient.bloodGroup == 'B+' ? 'selected' : ''}>B+</option>
                                            <option value="B-" ${patient.bloodGroup == 'B-' ? 'selected' : ''}>B-</option>
                                            <option value="AB+" ${patient.bloodGroup == 'AB+' ? 'selected' : ''}>AB+</option>
                                            <option value="AB-" ${patient.bloodGroup == 'AB-' ? 'selected' : ''}>AB-</option>
                                            <option value="O+" ${patient.bloodGroup == 'O+' ? 'selected' : ''}>O+</option>
                                            <option value="O-" ${patient.bloodGroup == 'O-' ? 'selected' : ''}>O-</option>
                                        </select>
                                    </div>
                                </div>
                            </div>

                            <hr>

                            <div class="row">
                                <div class="col-12">
                                    <h5>Address</h5>
                                    <div class="mb-3">
                                        <label for="address" class="form-label">Address</label>
                                        <textarea class="form-control" id="address" name="address" rows="3">${patient.address}</textarea>
                                    </div>
                                </div>
                            </div>

                            <hr>

                            <div class="row">
                                <div class="col-md-6">
                                    <h5>Emergency Contact</h5>
                                    <div class="mb-3">
                                        <label for="emergencyContact" class="form-label">Emergency Contact Name</label>
                                        <input type="text" class="form-control" id="emergencyContact" name="emergencyContact" 
                                               value="${patient.emergencyContact}">
                                    </div>
                                    <div class="mb-3">
                                        <label for="emergencyPhone" class="form-label">Emergency Contact Phone</label>
                                        <input type="tel" class="form-control" id="emergencyPhone" name="emergencyPhone" 
                                               value="${patient.emergencyPhone}">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <h5>Medical Information</h5>
                                    <div class="mb-3">
                                        <label for="medicalHistory" class="form-label">Medical History</label>
                                        <textarea class="form-control" id="medicalHistory" name="medicalHistory" rows="3">${patient.medicalHistory}</textarea>
                                    </div>
                                    <div class="mb-3">
                                        <label for="allergies" class="form-label">Allergies</label>
                                        <textarea class="form-control" id="allergies" name="allergies" rows="3">${patient.allergies}</textarea>
                                    </div>
                                </div>
                            </div>

                            <hr>

                            <div class="row">
                                <div class="col-md-6">
                                    <h5>Insurance Information</h5>
                                    <div class="mb-3">
                                        <label for="insuranceProvider" class="form-label">Insurance Provider</label>
                                        <input type="text" class="form-control" id="insuranceProvider" name="insuranceProvider" 
                                               value="${patient.insuranceProvider}">
                                    </div>
                                    <div class="mb-3">
                                        <label for="insuranceNumber" class="form-label">Insurance Number</label>
                                        <input type="text" class="form-control" id="insuranceNumber" name="insuranceNumber" 
                                               value="${patient.insuranceNumber}">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <h5>Status</h5>
                                    <div class="mb-3">
                                        <label for="active" class="form-label">Status</label>
                                        <select class="form-select" id="active" name="active">
                                            <option value="true" ${patient.active ? 'selected' : ''}>Active</option>
                                            <option value="false" ${!patient.active ? 'selected' : ''}>Inactive</option>
                                        </select>
                                    </div>
                                </div>
                            </div>

                            <hr>

                            <div class="row">
                                <div class="col-12">
                                    <div class="d-flex justify-content-between">
                                        <a href="patients?action=list" class="btn btn-secondary">
                                            <i class="fas fa-times"></i> Cancel
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save"></i> Update Patient
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 