<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Billing - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .form-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            padding: 2rem;
            margin: 2rem 0;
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
                    <h1 class="h2">Edit Bill</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <a href="billing?action=list" class="btn btn-sm btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> Back to List
                            </a>
                            <a href="billing?action=view&id=${billing.id}" class="btn btn-sm btn-info">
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

                <div class="form-container">
                    <form action="billing" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="${billing.id}">
                        
                        <div class="row">
                            <div class="col-md-6">
                                <h5>Patient Information</h5>
                                <div class="mb-3">
                                    <label for="patientId" class="form-label">Patient *</label>
                                    <select class="form-select" id="patientId" name="patientId" required>
                                        <option value="">Select Patient</option>
                                        <c:forEach var="patient" items="${patients}">
                                            <option value="${patient.id}" ${billing.patientId == patient.id ? 'selected' : ''}>
                                                ${patient.firstName} ${patient.lastName} (${patient.patientId})
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <h5>Service Information</h5>
                                <div class="mb-3">
                                    <label for="appointmentId" class="form-label">Appointment (Optional)</label>
                                    <select class="form-select" id="appointmentId" name="appointmentId">
                                        <option value="">Select Appointment</option>
                                        <c:forEach var="appointment" items="${appointments}">
                                            <option value="${appointment.id}" ${billing.appointmentId == appointment.id ? 'selected' : ''}>
                                                ${appointment.appointmentId} - ${appointment.appointmentType}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-6">
                                <h5>Service Details</h5>
                                <div class="mb-3">
                                    <label for="serviceDescription" class="form-label">Service Description *</label>
                                    <textarea class="form-control" id="serviceDescription" name="serviceDescription" rows="3" required>${billing.serviceDescription}</textarea>
                                </div>
                                <div class="mb-3">
                                    <label for="serviceDate" class="form-label">Service Date *</label>
                                    <input type="date" class="form-control" id="serviceDate" name="serviceDate" 
                                           value="<fmt:formatDate value="${billing.serviceDate}" pattern="yyyy-MM-dd"/>" required>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <h5>Billing Amounts</h5>
                                <div class="mb-3">
                                    <label for="serviceFee" class="form-label">Service Fee *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <input type="number" class="form-control" id="serviceFee" name="serviceFee" 
                                               step="0.01" min="0" value="${billing.serviceFee}" required>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="taxAmount" class="form-label">Tax Amount</label>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <input type="number" class="form-control" id="taxAmount" name="taxAmount" 
                                               step="0.01" min="0" value="${billing.taxAmount}">
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="discountAmount" class="form-label">Discount Amount</label>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <input type="number" class="form-control" id="discountAmount" name="discountAmount" 
                                               step="0.01" min="0" value="${billing.discountAmount}">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-6">
                                <h5>Payment Information</h5>
                                <div class="mb-3">
                                    <label for="paymentStatus" class="form-label">Payment Status</label>
                                    <select class="form-select" id="paymentStatus" name="paymentStatus">
                                        <option value="PENDING" ${billing.paymentStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                                        <option value="PARTIAL" ${billing.paymentStatus == 'PARTIAL' ? 'selected' : ''}>Partial</option>
                                        <option value="PAID" ${billing.paymentStatus == 'PAID' ? 'selected' : ''}>Paid</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label for="paymentMethod" class="form-label">Payment Method</label>
                                    <select class="form-select" id="paymentMethod" name="paymentMethod">
                                        <option value="">Select Payment Method</option>
                                        <option value="CASH" ${billing.paymentMethod == 'CASH' ? 'selected' : ''}>Cash</option>
                                        <option value="CREDIT_CARD" ${billing.paymentMethod == 'CREDIT_CARD' ? 'selected' : ''}>Credit Card</option>
                                        <option value="DEBIT_CARD" ${billing.paymentMethod == 'DEBIT_CARD' ? 'selected' : ''}>Debit Card</option>
                                        <option value="INSURANCE" ${billing.paymentMethod == 'INSURANCE' ? 'selected' : ''}>Insurance</option>
                                        <option value="BANK_TRANSFER" ${billing.paymentMethod == 'BANK_TRANSFER' ? 'selected' : ''}>Bank Transfer</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <h5>Additional Information</h5>
                                <div class="mb-3">
                                    <label for="notes" class="form-label">Notes</label>
                                    <textarea class="form-control" id="notes" name="notes" rows="3">${billing.notes}</textarea>
                                </div>
                                <div class="mb-3">
                                    <label for="dueDate" class="form-label">Due Date</label>
                                    <input type="date" class="form-control" id="dueDate" name="dueDate" 
                                           value="<fmt:formatDate value="${billing.dueDate}" pattern="yyyy-MM-dd"/>">
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-12">
                                <div class="d-flex justify-content-between">
                                    <a href="billing?action=list" class="btn btn-secondary">
                                        <i class="fas fa-times"></i> Cancel
                                    </a>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-save"></i> Update Bill
                                    </button>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 