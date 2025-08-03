<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Schedule Management - Smile Dental</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.1.3/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .schedule-card {
            border-left: 4px solid #007bff;
            margin-bottom: 15px;
        }
        .schedule-card.completed {
            border-left-color: #28a745;
        }
        .schedule-card.cancelled {
            border-left-color: #dc3545;
        }
        .schedule-card.pending {
            border-left-color: #ffc107;
        }
        .search-container {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .status-badge {
            font-size: 0.8em;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2><i class="fas fa-calendar-alt"></i> Schedule Management</h2>
                    <a href="schedule?action=create" class="btn btn-primary">
                        <i class="fas fa-plus"></i> New Schedule
                    </a>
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

                <!-- Search and Filter Section -->
                <div class="search-container">
                    <form action="schedule" method="get" class="row g-3">
                        <input type="hidden" name="action" value="list">
                        
                        <div class="col-md-3">
                            <label for="searchTerm" class="form-label">Search</label>
                            <input type="text" class="form-control" id="searchTerm" name="searchTerm" 
                                   value="${param.searchTerm}" placeholder="Patient name, doctor...">
                        </div>
                        
                        <div class="col-md-2">
                            <label for="status" class="form-label">Status</label>
                            <select class="form-select" id="status" name="status">
                                <option value="">All Status</option>
                                <option value="pending" ${param.status == 'pending' ? 'selected' : ''}>Pending</option>
                                <option value="confirmed" ${param.status == 'confirmed' ? 'selected' : ''}>Confirmed</option>
                                <option value="completed" ${param.status == 'completed' ? 'selected' : ''}>Completed</option>
                                <option value="cancelled" ${param.status == 'cancelled' ? 'selected' : ''}>Cancelled</option>
                            </select>
                        </div>
                        
                        <div class="col-md-2">
                            <label for="dateFrom" class="form-label">From Date</label>
                            <input type="date" class="form-control" id="dateFrom" name="dateFrom" 
                                   value="${param.dateFrom}">
                        </div>
                        
                        <div class="col-md-2">
                            <label for="dateTo" class="form-label">To Date</label>
                            <input type="date" class="form-control" id="dateTo" name="dateTo" 
                                   value="${param.dateTo}">
                        </div>
                        
                        <div class="col-md-3 d-flex align-items-end">
                            <button type="submit" class="btn btn-primary me-2">
                                <i class="fas fa-search"></i> Search
                            </button>
                            <a href="schedule" class="btn btn-secondary">
                                <i class="fas fa-times"></i> Clear
                            </a>
                        </div>
                    </form>
                </div>

                <!-- Schedule List -->
                <c:if test="${empty schedules}">
                    <div class="text-center py-5">
                        <i class="fas fa-calendar-times fa-3x text-muted mb-3"></i>
                        <h4 class="text-muted">No schedules found</h4>
                        <p class="text-muted">Try adjusting your search criteria or create a new schedule.</p>
                        <a href="schedule?action=create" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Create Schedule
                        </a>
                    </div>
                </c:if>

                <c:if test="${not empty schedules}">
                    <div class="row">
                        <c:forEach var="schedule" items="${schedules}">
                            <div class="col-md-6 col-lg-4">
                                <div class="card schedule-card ${schedule.status}">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-start mb-2">
                                            <h6 class="card-title mb-0">
                                                <i class="fas fa-user-md"></i> ${schedule.doctorName}
                                            </h6>
                                            <span class="badge bg-${schedule.status == 'completed' ? 'success' : 
                                                                   schedule.status == 'cancelled' ? 'danger' : 
                                                                   schedule.status == 'confirmed' ? 'primary' : 'warning'} status-badge">
                                                ${schedule.status}
                                            </span>
                                        </div>
                                        
                                        <p class="card-text mb-2">
                                            <i class="fas fa-user"></i> <strong>Patient:</strong> ${schedule.patientName}
                                        </p>
                                        
                                        <p class="card-text mb-2">
                                            <i class="fas fa-calendar"></i> <strong>Date:</strong> 
                                            <fmt:formatDate value="${schedule.scheduleDate}" pattern="MMM dd, yyyy"/>
                                        </p>
                                        
                                        <p class="card-text mb-2">
                                            <i class="fas fa-clock"></i> <strong>Time:</strong> 
                                            <fmt:formatDate value="${schedule.scheduleTime}" pattern="HH:mm"/>
                                        </p>
                                        
                                        <p class="card-text mb-3">
                                            <i class="fas fa-stethoscope"></i> <strong>Treatment:</strong> ${schedule.treatmentType}
                                        </p>
                                        
                                        <div class="d-flex justify-content-between">
                                            <a href="schedule?action=view&id=${schedule.id}" class="btn btn-sm btn-outline-primary">
                                                <i class="fas fa-eye"></i> View
                                            </a>
                                            <a href="schedule?action=edit&id=${schedule.id}" class="btn btn-sm btn-outline-secondary">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <button type="button" class="btn btn-sm btn-outline-danger" 
                                                    onclick="confirmDelete(${schedule.id})">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Schedule pagination" class="mt-4">
                            <ul class="pagination justify-content-center">
                                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                    <a class="page-link" href="schedule?action=list&page=${currentPage - 1}&searchTerm=${param.searchTerm}&status=${param.status}&dateFrom=${param.dateFrom}&dateTo=${param.dateTo}">
                                        <i class="fas fa-chevron-left"></i> Previous
                                    </a>
                                </li>
                                
                                <c:forEach begin="1" end="${totalPages}" var="pageNum">
                                    <li class="page-item ${pageNum == currentPage ? 'active' : ''}">
                                        <a class="page-link" href="schedule?action=list&page=${pageNum}&searchTerm=${param.searchTerm}&status=${param.status}&dateFrom=${param.dateFrom}&dateTo=${param.dateTo}">
                                            ${pageNum}
                                        </a>
                                    </li>
                                </c:forEach>
                                
                                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="schedule?action=list&page=${currentPage + 1}&searchTerm=${param.searchTerm}&status=${param.status}&dateFrom=${param.dateFrom}&dateTo=${param.dateTo}">
                                        Next <i class="fas fa-chevron-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </c:if>
                </c:if>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.1.3/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmDelete(scheduleId) {
            if (confirm('Are you sure you want to delete this schedule? This action cannot be undone.')) {
                window.location.href = 'schedule?action=delete&id=' + scheduleId;
            }
        }
    </script>
</body>
</html> 