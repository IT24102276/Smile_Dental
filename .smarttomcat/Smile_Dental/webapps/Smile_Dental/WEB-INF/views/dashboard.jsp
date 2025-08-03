<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4A90E2;
            --secondary-color: #F39C12;
            --accent-color: #E74C3C;
            --success-color: #27AE60;
            --dark-color: #2C3E50;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        
        .navbar {
            background: rgba(255,255,255,0.95) !important;
            backdrop-filter: blur(10px);
        }
        
        .dashboard-container {
            padding: 20px;
            margin-top: 80px;
        }
        
        .card {
            border-radius: 15px;
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        
        .card:hover {
            transform: translateY(-5px);
        }
        
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-custom {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            border: none;
            color: white;
            border-radius: 10px;
            padding: 10px 20px;
        }
        
        .btn-custom:hover {
            color: white;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fas fa-tooth me-2"></i>Smile Dental
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Welcome, ${sessionScope.userFullName} (${sessionScope.userRole})
                </span>
                <a href="logout" class="btn btn-outline-danger">
                    <i class="fas fa-sign-out-alt me-2"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="dashboard-container">
        <div class="container">
            <h1 class="text-white mb-4">Dashboard</h1>
            
            <!-- Statistics Cards -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card stat-card">
                        <div class="card-body text-center">
                            <i class="fas fa-users fa-2x mb-2"></i>
                            <h3>${totalPatients != null ? totalPatients : 0}</h3>
                            <p>Total Patients</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stat-card">
                        <div class="card-body text-center">
                            <i class="fas fa-calendar-check fa-2x mb-2"></i>
                            <h3>${totalAppointments != null ? totalAppointments : 0}</h3>
                            <p>Total Appointments</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stat-card">
                        <div class="card-body text-center">
                            <i class="fas fa-dollar-sign fa-2x mb-2"></i>
                            <h3>$${totalRevenue != null ? totalRevenue : 0}</h3>
                            <p>Total Revenue</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stat-card">
                        <div class="card-body text-center">
                            <i class="fas fa-user-md fa-2x mb-2"></i>
                            <h3>${totalUsers != null ? totalUsers : 0}</h3>
                            <p>Total Users</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-bolt me-2"></i>Quick Actions</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-2">
                                    <a href="patients?action=list" class="btn btn-custom w-100 mb-2">
                                        <i class="fas fa-users me-2"></i>Patients
                                    </a>
                                </div>
                                <div class="col-md-2">
                                    <a href="appointments?action=list" class="btn btn-custom w-100 mb-2">
                                        <i class="fas fa-calendar me-2"></i>Appointments
                                    </a>
                                </div>
                                <div class="col-md-2">
                                    <a href="billing?action=list" class="btn btn-custom w-100 mb-2">
                                        <i class="fas fa-file-invoice me-2"></i>Billing
                                    </a>
                                </div>
                                <div class="col-md-2">
                                    <a href="schedule?action=list" class="btn btn-custom w-100 mb-2">
                                        <i class="fas fa-clock me-2"></i>Schedule
                                    </a>
                                </div>
                                <div class="col-md-2">
                                    <a href="users?action=list" class="btn btn-custom w-100 mb-2">
                                        <i class="fas fa-user-cog me-2"></i>Users
                                    </a>
                                </div>
                                <div class="col-md-2">
                                    <a href="support" class="btn btn-custom w-100 mb-2">
                                        <i class="fas fa-headset me-2"></i>Support
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Data -->
            <div class="row">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-calendar me-2"></i>Recent Appointments</h5>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty recentAppointments}">
                                <div class="list-group">
                                    <c:forEach var="appointment" items="${recentAppointments}" varStatus="loop">
                                        <div class="list-group-item">
                                            <div class="d-flex justify-content-between">
                                                <div>
                                                    <strong>${appointment.patientName}</strong><br>
                                                    <small>${appointment.appointmentType} - ${appointment.appointmentTime}</small>
                                                </div>
                                                <span class="badge bg-primary">${appointment.status}</span>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <c:if test="${empty recentAppointments}">
                                <p class="text-muted">No recent appointments</p>
                            </c:if>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-exclamation-triangle me-2"></i>Overdue Billing</h5>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty overdueBilling}">
                                <div class="list-group">
                                    <c:forEach var="billing" items="${overdueBilling}" varStatus="loop">
                                        <div class="list-group-item">
                                            <div class="d-flex justify-content-between">
                                                <div>
                                                    <strong>${billing.patientName}</strong><br>
                                                    <small>${billing.invoiceNumber} - ${billing.formattedBalanceAmount}</small>
                                                </div>
                                                <span class="badge bg-danger">Overdue</span>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <c:if test="${empty overdueBilling}">
                                <p class="text-muted">No overdue billing</p>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 