<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Billing - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .billing-details {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            padding: 2rem;
            margin: 2rem 0;
        }
        .status-badge {
            font-size: 0.9rem;
            padding: 0.5rem 1rem;
        }
        .amount-display {
            font-size: 2rem;
            font-weight: bold;
            color: #28a745;
        }
    </style>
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
                            <a class="nav-link text-white active" href="billing">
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
                    <h1 class="h2">Billing Details</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <a href="billing?action=list" class="btn btn-sm btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> Back to List
                            </a>
                            <a href="billing?action=edit&id=${billing.id}" class="btn btn-sm btn-primary">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                        </div>
                    </div>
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

                <div class="billing-details">
                    <div class="row">
                        <div class="col-md-8">
                            <h3>Invoice #${billing.invoiceNumber}</h3>
                            <p class="text-muted">Generated on <fmt:formatDate value="${billing.createdAt}" pattern="MMM dd, yyyy"/></p>
                        </div>
                        <div class="col-md-4 text-end">
                            <div class="amount-display">$${billing.totalAmount}</div>
                            <span class="badge status-badge 
                                <c:choose>
                                    <c:when test="${billing.paymentStatus == 'PAID'}">bg-success</c:when>
                                    <c:when test="${billing.paymentStatus == 'PARTIAL'}">bg-warning</c:when>
                                    <c:when test="${billing.paymentStatus == 'PENDING'}">bg-danger</c:when>
                                    <c:otherwise>bg-secondary</c:otherwise>
                                </c:choose>">
                                ${billing.paymentStatus}
                            </span>
                        </div>
                    </div>

                    <hr>

                    <div class="row">
                        <div class="col-md-6">
                            <h5>Patient Information</h5>
                            <p><strong>Name:</strong> ${billing.patientName}</p>
                            <p><strong>Email:</strong> ${billing.patientEmail}</p>
                            <p><strong>Phone:</strong> ${billing.patientPhone}</p>
                        </div>
                        <div class="col-md-6">
                            <h5>Service Details</h5>
                            <p><strong>Service:</strong> ${billing.serviceDescription}</p>
                            <p><strong>Date:</strong> <fmt:formatDate value="${billing.serviceDate}" pattern="MMM dd, yyyy"/></p>
                            <p><strong>Dentist:</strong> ${billing.dentistName}</p>
                        </div>
                    </div>

                    <hr>

                    <div class="row">
                        <div class="col-12">
                            <h5>Billing Breakdown</h5>
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Description</th>
                                        <th class="text-end">Amount</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Service Fee</td>
                                        <td class="text-end">$${billing.serviceFee}</td>
                                    </tr>
                                    <tr>
                                        <td>Tax</td>
                                        <td class="text-end">$${billing.taxAmount}</td>
                                    </tr>
                                    <tr>
                                        <td>Discount</td>
                                        <td class="text-end text-danger">-$${billing.discountAmount}</td>
                                    </tr>
                                    <tr class="table-active">
                                        <td><strong>Total</strong></td>
                                        <td class="text-end"><strong>$${billing.totalAmount}</strong></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <c:if test="${not empty billing.notes}">
                        <hr>
                        <div class="row">
                            <div class="col-12">
                                <h5>Notes</h5>
                                <p>${billing.notes}</p>
                            </div>
                        </div>
                    </c:if>

                    <div class="row mt-4">
                        <div class="col-12">
                            <div class="btn-group" role="group">
                                <c:if test="${billing.paymentStatus != 'PAID'}">
                                    <a href="billing?action=payment&id=${billing.id}" class="btn btn-success">
                                        <i class="fas fa-credit-card"></i> Process Payment
                                    </a>
                                </c:if>
                                <a href="billing?action=edit&id=${billing.id}" class="btn btn-primary">
                                    <i class="fas fa-edit"></i> Edit Bill
                                </a>
                                <button type="button" class="btn btn-info" onclick="window.print()">
                                    <i class="fas fa-print"></i> Print
                                </button>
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