package com.smiledental.controller;

import com.smiledental.dao.PatientDAO;
import com.smiledental.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;


public class PatientServlet extends HttpServlet {
    private PatientDAO patientDAO;
    
    @Override
    public void init() throws ServletException {
        patientDAO = new PatientDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }
        
        try {
            switch (action) {
                case "list":
                    listPatients(request, response);
                    break;
                case "view":
                    viewPatient(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deletePatient(request, response);
                    break;
                case "search":
                    searchPatients(request, response);
                    break;
                default:
                    listPatients(request, response);
                    break;
            }
        } catch (Exception e) {
            System.err.println("PatientServlet error: " + e.getMessage());
            request.setAttribute("error", "An error occurred while processing the request.");
            listPatients(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "add":
                    addPatient(request, response);
                    break;
                case "edit":
                    updatePatient(request, response);
                    break;
                case "search":
                    searchPatients(request, response);
                    break;
                default:
                    listPatients(request, response);
                    break;
            }
        } catch (Exception e) {
            System.err.println("PatientServlet POST error: " + e.getMessage());
            request.setAttribute("error", "An error occurred while processing the request.");
            listPatients(request, response);
        }
    }
    
    private void listPatients(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Patient> patients = patientDAO.getAllPatients();
        request.setAttribute("patients", patients);
        request.getRequestDispatcher("/WEB-INF/views/patients/list.jsp").forward(request, response);
    }
    
    private void viewPatient(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("patients");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Patient patient = patientDAO.getPatientById(id);
            
            if (patient != null) {
                request.setAttribute("patient", patient);
                request.getRequestDispatcher("/WEB-INF/views/patients/view.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Patient not found.");
                listPatients(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid patient ID.");
            listPatients(request, response);
        }
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/WEB-INF/views/patients/add.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("patients");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Patient patient = patientDAO.getPatientById(id);
            
            if (patient != null) {
                request.setAttribute("patient", patient);
                request.getRequestDispatcher("/WEB-INF/views/patients/edit.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Patient not found.");
                listPatients(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid patient ID.");
            listPatients(request, response);
        }
    }
    
    private void addPatient(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String dateOfBirthStr = request.getParameter("dateOfBirth");
        String gender = request.getParameter("gender");
        String bloodGroup = request.getParameter("bloodGroup");
        String emergencyContact = request.getParameter("emergencyContact");
        String emergencyPhone = request.getParameter("emergencyPhone");
        String medicalHistory = request.getParameter("medicalHistory");
        String allergies = request.getParameter("allergies");
        String insuranceProvider = request.getParameter("insuranceProvider");
        String insuranceNumber = request.getParameter("insuranceNumber");
        
        // Validate required fields
        if (!validatePatientInput(request, firstName, lastName, email, phone)) {
            request.getRequestDispatcher("/WEB-INF/views/patients/add.jsp").forward(request, response);
            return;
        }
        
        try {
            // Create new patient
            Patient patient = new Patient(firstName, lastName, email, phone);
            patient.setPatientId(patientDAO.generatePatientId());
            patient.setAddress(address);
            patient.setGender(gender);
            patient.setBloodGroup(bloodGroup);
            patient.setEmergencyContact(emergencyContact);
            patient.setEmergencyPhone(emergencyPhone);
            patient.setMedicalHistory(medicalHistory);
            patient.setAllergies(allergies);
            patient.setInsuranceProvider(insuranceProvider);
            patient.setInsuranceNumber(insuranceNumber);
            patient.setClinicId(1); // Default clinic ID
            
            // Parse date of birth
            if (dateOfBirthStr != null && !dateOfBirthStr.trim().isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date dateOfBirth = sdf.parse(dateOfBirthStr);
                patient.setDateOfBirth(dateOfBirth);
            }
            
            if (patientDAO.createPatient(patient)) {
                request.setAttribute("success", "Patient added successfully!");
                listPatients(request, response);
            } else {
                request.setAttribute("error", "Failed to add patient. Please try again.");
                request.getRequestDispatcher("/WEB-INF/views/patients/add.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.err.println("Error adding patient: " + e.getMessage());
            request.setAttribute("error", "An error occurred while adding the patient.");
            request.getRequestDispatcher("/WEB-INF/views/patients/add.jsp").forward(request, response);
        }
    }
    
    private void updatePatient(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("patients");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Patient patient = patientDAO.getPatientById(id);
            
            if (patient == null) {
                request.setAttribute("error", "Patient not found.");
                listPatients(request, response);
                return;
            }
            
            // Update patient fields
            patient.setFirstName(request.getParameter("firstName"));
            patient.setLastName(request.getParameter("lastName"));
            patient.setEmail(request.getParameter("email"));
            patient.setPhone(request.getParameter("phone"));
            patient.setAddress(request.getParameter("address"));
            patient.setGender(request.getParameter("gender"));
            patient.setBloodGroup(request.getParameter("bloodGroup"));
            patient.setEmergencyContact(request.getParameter("emergencyContact"));
            patient.setEmergencyPhone(request.getParameter("emergencyPhone"));
            patient.setMedicalHistory(request.getParameter("medicalHistory"));
            patient.setAllergies(request.getParameter("allergies"));
            patient.setInsuranceProvider(request.getParameter("insuranceProvider"));
            patient.setInsuranceNumber(request.getParameter("insuranceNumber"));
            
            // Parse date of birth
            String dateOfBirthStr = request.getParameter("dateOfBirth");
            if (dateOfBirthStr != null && !dateOfBirthStr.trim().isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date dateOfBirth = sdf.parse(dateOfBirthStr);
                patient.setDateOfBirth(dateOfBirth);
            }
            
            if (patientDAO.updatePatient(patient)) {
                request.setAttribute("success", "Patient updated successfully!");
                listPatients(request, response);
            } else {
                request.setAttribute("error", "Failed to update patient. Please try again.");
                request.setAttribute("patient", patient);
                request.getRequestDispatcher("/WEB-INF/views/patients/edit.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid patient ID.");
            listPatients(request, response);
        } catch (Exception e) {
            System.err.println("Error updating patient: " + e.getMessage());
            request.setAttribute("error", "An error occurred while updating the patient.");
            listPatients(request, response);
        }
    }
    
    private void deletePatient(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("patients");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            
            if (patientDAO.deletePatient(id)) {
                request.setAttribute("success", "Patient deleted successfully!");
            } else {
                request.setAttribute("error", "Failed to delete patient. Please try again.");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid patient ID.");
        } catch (Exception e) {
            System.err.println("Error deleting patient: " + e.getMessage());
            request.setAttribute("error", "An error occurred while deleting the patient.");
        }
        
        listPatients(request, response);
    }
    
    private void searchPatients(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String searchTerm = request.getParameter("searchTerm");
        
        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            listPatients(request, response);
            return;
        }
        
        List<Patient> patients = patientDAO.searchPatients(searchTerm.trim());
        request.setAttribute("patients", patients);
        request.setAttribute("searchTerm", searchTerm);
        request.getRequestDispatcher("/WEB-INF/views/patients/list.jsp").forward(request, response);
    }
    
    private boolean validatePatientInput(HttpServletRequest request, String firstName, String lastName, 
                                       String email, String phone) {
        
        if (firstName == null || firstName.trim().isEmpty()) {
            request.setAttribute("error", "First name is required.");
            return false;
        }
        
        if (lastName == null || lastName.trim().isEmpty()) {
            request.setAttribute("error", "Last name is required.");
            return false;
        }
        
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Email is required.");
            return false;
        }
        
        if (phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Phone number is required.");
            return false;
        }
        
        // Validate email format
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            request.setAttribute("error", "Please enter a valid email address.");
            return false;
        }
        
        return true;
    }
} 