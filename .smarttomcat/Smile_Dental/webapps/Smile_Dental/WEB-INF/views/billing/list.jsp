<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Billing - Smile Dental</title>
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

        .payment-status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .status-pending { background: #f39c12; color: white; }
        .status-partial { background: #e67e22; color: white; }
        .status-paid { background: #27ae60; color: white; }
        .status-overdue { background: #e74c3c; color: white; }
        .status-cancelled { background: #95a5a6; color: white; }

        .amount {
            font-weight: 600;
            font-size: 1.1rem;
        }

        .amount.paid { color: #27ae60; }
        .amount.balance { color: #e74c3c; }
        .amount.total { color: #2c3e50; }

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

        .stats-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            backdrop-filter: blur(10px);
        }

        .stats-number {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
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
                    <i class="fas fa-file-invoice me-2"></i>Billing
                </h2>
                <p class="text-white-50 mb-0">Manage invoices and payments</p>
            </div>
            <div class="col-md-4 text-end">
                <c:if test="${currentUser.role == 'BILLING_ASSISTANT' || currentUser.role == 'ADMIN' || currentUser.role == 'RECEPTIONIST'}">
                    <a href="billing?action=create" class="btn btn-primary">
                        <i class="fas fa-plus me-1"></i>New Invoice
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

        <!-- Billing List -->
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-list me-2"></i>Billing Records
                </h5>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${not empty billingRecords}">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>Invoice #</th>
                                        <th>Patient</th>
                                        <th>Description</th>
                                        <th>Total Amount</th>
                                        <th>Paid Amount</th>
                                        <th>Balance</th>
                                        <th>Status</th>
                                        <th>Due Date</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="billing" items="${billingRecords}">
                                        <tr>
                                            <td>
                                                <strong>${billing.invoiceNumber}</strong>
                                            </td>
                                            <td>
                                                <div>
                                                    <strong>${billing.patientName}</strong>
                                                    <br>
                                                    <small class="text-muted">${billing.patientPhone}</small>
                                                </div>
                                            </td>
                                            <td>
                                                <div>
                                                    <strong>${billing.description}</strong>
                                                    <c:if test="${not empty billing.appointmentType}">
                                                        <br>
                                                        <small class="text-muted">${billing.appointmentType}</small>
                                                    </c:if>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="amount total">$<fmt:formatNumber value="${billing.totalAmount}" pattern="#,##0.00"/></span>
                                            </td>
                                            <td>
                                                <span class="amount paid">$<fmt:formatNumber value="${billing.paidAmount}" pattern="#,##0.00"/></span>
                                            </td>
                                            <td>
                                                <span class="amount balance">$<fmt:formatNumber value="${billing.balanceAmount}" pattern="#,##0.00"/></span>
                                            </td>
                                            <td>
                                                <span class="payment-status status-${billing.paymentStatus.toLowerCase()}">
                                                    ${billing.paymentStatus}
                                                </span>
                                            </td>
                                            <td>
                                                <c:if test="${not empty billing.dueDate}">
                                                    <fmt:formatDate value="${billing.dueDate}" pattern="MMM dd, yyyy"/>
                                                </c:if>
                                            </td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="billing?action=view&id=${billing.id}" 
                                                       class="btn btn-sm btn-outline-primary" title="View">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <c:if test="${currentUser.role == 'BILLING_ASSISTANT' || currentUser.role == 'ADMIN' || currentUser.role == 'RECEPTIONIST'}">
                                                        <a href="billing?action=edit&id=${billing.id}" 
                                                           class="btn btn-sm btn-outline-warning" title="Edit">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                    </c:if>
                                                    <c:if test="${billing.paymentStatus != 'PAID'}">
                                                        <a href="billing?action=pay&id=${billing.id}" 
                                                           class="btn btn-sm btn-outline-success" title="Process Payment">
                                                            <i class="fas fa-credit-card"></i>
                                                        </a>
                                                    </c:if>
                                                    <c:if test="${currentUser.role == 'BILLING_ASSISTANT' || currentUser.role == 'ADMIN'}">
                                                        <a href="billing?action=delete&id=${billing.id}" 
                                                           class="btn btn-sm btn-outline-danger" title="Delete"
                                                           onclick="return confirm('Are you sure you want to delete this billing record?')">
                                                            <i class="fas fa-trash"></i>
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
                            <i class="fas fa-file-invoice"></i>
                            <h5>No Billing Records Found</h5>
                            <p>There are no billing records to display at the moment.</p>
                            <c:if test="${currentUser.role == 'BILLING_ASSISTANT' || currentUser.role == 'ADMIN' || currentUser.role == 'RECEPTIONIST'}">
                                <a href="billing?action=create" class="btn btn-primary">
                                    <i class="fas fa-plus me-1"></i>Create First Invoice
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