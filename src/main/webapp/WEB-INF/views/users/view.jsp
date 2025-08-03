<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Details - Smile Dental</title>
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
                            <a class="nav-link text-white" href="patients">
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
                            <a class="nav-link text-white active" href="users">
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
                    <h1 class="h2">User Details</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <a href="users?action=list" class="btn btn-sm btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> Back to List
                            </a>
                            <a href="users?action=edit&id=${user.id}" class="btn btn-sm btn-primary">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">User Information</h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6">
                                        <p><strong>User ID:</strong> ${user.id}</p>
                                        <p><strong>Username:</strong> ${user.username}</p>
                                        <p><strong>Name:</strong> ${user.firstName} ${user.lastName}</p>
                                        <p><strong>Email:</strong> <a href="mailto:${user.email}">${user.email}</a></p>
                                        <p><strong>Phone:</strong> <a href="tel:${user.phone}">${user.phone}</a></p>
                                    </div>
                                    <div class="col-md-6">
                                        <p><strong>Role:</strong> 
                                            <span class="badge 
                                                <c:choose>
                                                    <c:when test="${user.role == 'ADMIN'}">bg-danger</c:when>
                                                    <c:when test="${user.role == 'DENTIST'}">bg-primary</c:when>
                                                    <c:when test="${user.role == 'RECEPTIONIST'}">bg-success</c:when>
                                                    <c:when test="${user.role == 'BILLING_ASSISTANT'}">bg-warning</c:when>
                                                    <c:when test="${user.role == 'PATIENT'}">bg-info</c:when>
                                                    <c:otherwise>bg-secondary</c:otherwise>
                                                </c:choose>">
                                                ${user.role}
                                            </span>
                                        </p>
                                        <p><strong>Status:</strong> 
                                            <span class="badge ${user.active ? 'bg-success' : 'bg-danger'}">
                                                ${user.active ? 'Active' : 'Inactive'}
                                            </span>
                                        </p>
                                        <p><strong>Date of Birth:</strong> <fmt:formatDate value="${user.dateOfBirth}" pattern="MMM dd, yyyy"/></p>
                                        <p><strong>Gender:</strong> ${user.gender}</p>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-12">
                                        <p><strong>Address:</strong> ${user.address}</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">Account Information</h5>
                            </div>
                            <div class="card-body">
                                <p><strong>Created:</strong> <fmt:formatDate value="${user.createdAt}" pattern="MMM dd, yyyy"/></p>
                                <p><strong>Last Updated:</strong> <fmt:formatDate value="${user.updatedAt}" pattern="MMM dd, yyyy"/></p>
                                <p><strong>Clinic ID:</strong> ${user.clinicId}</p>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 