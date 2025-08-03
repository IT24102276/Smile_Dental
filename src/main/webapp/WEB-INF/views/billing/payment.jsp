<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Process Payment - Smile Dental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .payment-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            padding: 2rem;
            margin: 2rem 0;
        }
        .amount-display {
            font-size: 2.5rem;
            font-weight: bold;
            color: #28a745;
            text-align: center;
            margin: 1rem 0;
        }
        .payment-method-card {
            border: 2px solid #e9ecef;
            border-radius: 10px;
            padding: 1rem;
            margin: 0.5rem 0;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .payment-method-card:hover {
            border-color: #007bff;
            background-color: #f8f9fa;
        }
        .payment-method-card.selected {
            border-color: #007bff;
            background-color: #e3f2fd;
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
                    <h1 class="h2">Process Payment</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <a href="billing?action=view&id=${billing.id}" class="btn btn-sm btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> Back to Bill
                            </a>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle"></i> ${error}
                    </div>
                </c:if>

                <div class="payment-container">
                    <div class="row">
                        <div class="col-md-8">
                            <h3>Invoice #${billing.invoiceNumber}</h3>
                            <p class="text-muted">Patient: ${billing.patientName}</p>
                            <p class="text-muted">Service: ${billing.serviceDescription}</p>
                        </div>
                        <div class="col-md-4 text-end">
                            <div class="amount-display">$${billing.totalAmount}</div>
                            <span class="badge bg-warning">${billing.paymentStatus}</span>
                        </div>
                    </div>

                    <hr>

                    <form action="billing" method="post">
                        <input type="hidden" name="action" value="processPayment">
                        <input type="hidden" name="id" value="${billing.id}">
                        
                        <div class="row">
                            <div class="col-md-6">
                                <h5>Payment Amount</h5>
                                <div class="mb-3">
                                    <label for="paymentAmount" class="form-label">Amount to Pay *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <input type="number" class="form-control" id="paymentAmount" name="paymentAmount" 
                                               step="0.01" min="0" max="${billing.totalAmount}" value="${billing.totalAmount}" required>
                                    </div>
                                    <div class="form-text">Maximum amount: $${billing.totalAmount}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <h5>Payment Method</h5>
                                <div class="mb-3">
                                    <div class="payment-method-card" onclick="selectPaymentMethod('CASH')">
                                        <input type="radio" name="paymentMethod" value="CASH" id="cash" style="display: none;">
                                        <label for="cash" class="mb-0">
                                            <i class="fas fa-money-bill-wave text-success"></i> Cash
                                        </label>
                                    </div>
                                    <div class="payment-method-card" onclick="selectPaymentMethod('CREDIT_CARD')">
                                        <input type="radio" name="paymentMethod" value="CREDIT_CARD" id="creditCard" style="display: none;">
                                        <label for="creditCard" class="mb-0">
                                            <i class="fas fa-credit-card text-primary"></i> Credit Card
                                        </label>
                                    </div>
                                    <div class="payment-method-card" onclick="selectPaymentMethod('DEBIT_CARD')">
                                        <input type="radio" name="paymentMethod" value="DEBIT_CARD" id="debitCard" style="display: none;">
                                        <label for="debitCard" class="mb-0">
                                            <i class="fas fa-credit-card text-info"></i> Debit Card
                                        </label>
                                    </div>
                                    <div class="payment-method-card" onclick="selectPaymentMethod('INSURANCE')">
                                        <input type="radio" name="paymentMethod" value="INSURANCE" id="insurance" style="display: none;">
                                        <label for="insurance" class="mb-0">
                                            <i class="fas fa-shield-alt text-warning"></i> Insurance
                                        </label>
                                    </div>
                                    <div class="payment-method-card" onclick="selectPaymentMethod('BANK_TRANSFER')">
                                        <input type="radio" name="paymentMethod" value="BANK_TRANSFER" id="bankTransfer" style="display: none;">
                                        <label for="bankTransfer" class="mb-0">
                                            <i class="fas fa-university text-secondary"></i> Bank Transfer
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-6">
                                <h5>Payment Details</h5>
                                <div class="mb-3">
                                    <label for="transactionId" class="form-label">Transaction ID (Optional)</label>
                                    <input type="text" class="form-control" id="transactionId" name="transactionId" 
                                           placeholder="Enter transaction reference">
                                </div>
                                <div class="mb-3">
                                    <label for="paymentDate" class="form-label">Payment Date</label>
                                    <input type="date" class="form-control" id="paymentDate" name="paymentDate" 
                                           value="<fmt:formatDate value="${billing.serviceDate}" pattern="yyyy-MM-dd"/>" required>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <h5>Additional Information</h5>
                                <div class="mb-3">
                                    <label for="paymentNotes" class="form-label">Payment Notes</label>
                                    <textarea class="form-control" id="paymentNotes" name="paymentNotes" rows="3" 
                                              placeholder="Any additional notes about this payment"></textarea>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-12">
                                <div class="d-flex justify-content-between">
                                    <a href="billing?action=view&id=${billing.id}" class="btn btn-secondary">
                                        <i class="fas fa-times"></i> Cancel
                                    </a>
                                    <button type="submit" class="btn btn-success">
                                        <i class="fas fa-credit-card"></i> Process Payment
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
    <script>
        function selectPaymentMethod(method) {
            // Remove selected class from all cards
            document.querySelectorAll('.payment-method-card').forEach(card => {
                card.classList.remove('selected');
            });
            
            // Add selected class to clicked card
            event.currentTarget.classList.add('selected');
            
            // Check the radio button
            document.querySelector(`input[value="${method}"]`).checked = true;
        }
        
        // Set default payment method
        document.addEventListener('DOMContentLoaded', function() {
            selectPaymentMethod('CASH');
        });
    </script>
</body>
</html> 