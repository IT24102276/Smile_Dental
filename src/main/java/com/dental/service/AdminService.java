package com.dental.service;

import com.dental.entity.User;
import com.dental.entity.Role;
import com.dental.entity.Patient;
import com.dental.entity.Dentist;
import com.dental.entity.Appointment;
import com.dental.repository.UserRepository;
import com.dental.repository.RoleRepository;
import com.dental.repository.PatientRepository;
import com.dental.repository.DentistRepository;
import com.dental.repository.AppointmentRepository;
import com.dental.controller.WebSocketController;
import com.dental.dto.UserUpdateMessage;
import com.dental.dto.AppointmentUpdateMessage;
import com.dental.dto.DashboardStatsMessage;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;

@Service
@Transactional
public class AdminService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private PatientRepository patientRepository;

    @Autowired
    private DentistRepository dentistRepository;

    @Autowired
    private AppointmentRepository appointmentRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private WebSocketController webSocketController;

    // User Management
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }

    public List<User> getActiveUsers() {
        return userRepository.findByIsActiveTrue();
    }

    public Optional<User> getUserById(Long id) {
        return userRepository.findById(id);
    }

    public User createUser(User user) {
        // Validate username and email
        if (userRepository.existsByUsername(user.getUsername())) {
            throw new RuntimeException("Username is already taken!");
        }
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new RuntimeException("Email is already in use!");
        }

        // Set user properties
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setCreatedAt(LocalDateTime.now());
        user.setUpdatedAt(LocalDateTime.now());
        user.setIsActive(true);

        // Handle roles
        Set<Role> managedRoles = new HashSet<>();
        if (user.getRoles() != null && !user.getRoles().isEmpty()) {
            for (Role role : user.getRoles()) {
                Role.RoleName roleName;
                try {
                    roleName = Role.RoleName.valueOf(role.getName().toString());
                } catch (IllegalArgumentException e) {
                    throw new RuntimeException("Invalid role: " + role.getName());
                }
                Optional<Role> existingRole = roleRepository.findByName(roleName);
                if (existingRole.isPresent()) {
                    managedRoles.add(existingRole.get());
                } else {
                    Role newRole = new Role(roleName);
                    roleRepository.save(newRole);
                    managedRoles.add(newRole);
                }
            }
        } else {
            // Default to ROLE_PATIENT
            Optional<Role> defaultRole = roleRepository.findByName(Role.RoleName.ROLE_PATIENT);
            if (defaultRole.isPresent()) {
                managedRoles.add(defaultRole.get());
            } else {
                Role newRole = new Role(Role.RoleName.ROLE_PATIENT);
                roleRepository.save(newRole);
                managedRoles.add(newRole);
            }
        }
        user.setRoles(managedRoles);

        // Save the user
        User savedUser = userRepository.save(user);

        // Create Patient or Dentist record based on role
        String userRole = managedRoles.stream()
                .findFirst()
                .map(role -> role.getName().toString())
                .orElse("UNKNOWN");
        if (userRole.equals("ROLE_PATIENT")) {
            Patient patient = new Patient();
            patient.setUser(savedUser);
            // Set additional required fields for Patient, if any
            patientRepository.save(patient);
        } else if (userRole.equals("ROLE_DENTIST")) {
            Dentist dentist = new Dentist();
            dentist.setUser(savedUser);
            // Set additional required fields for Dentist, if any
            dentistRepository.save(dentist);
        }

        // Send WebSocket notifications
        UserUpdateMessage userUpdate = new UserUpdateMessage(
                savedUser.getId(),
                savedUser.getFirstName(),
                savedUser.getLastName(),
                savedUser.getEmail(),
                userRole,
                savedUser.getIsActive(),
                "CREATED"
        );
        webSocketController.sendUserUpdate(userUpdate);
        getDashboardStatsAndNotify("USER_UPDATE");

        return savedUser;
    }
    public User updateUser(Long id, User userDetails) {
        Optional<User> userOpt = userRepository.findById(id);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            user.setFirstName(userDetails.getFirstName());
            user.setLastName(userDetails.getLastName());
            user.setEmail(userDetails.getEmail());
            user.setPhone(userDetails.getPhone());
            user.setAddress(userDetails.getAddress());
            user.setIsActive(userDetails.getIsActive());

            // Handle roles properly
            if (userDetails.getRoles() != null && !userDetails.getRoles().isEmpty()) {
                Set<Role> managedRoles = new HashSet<>();
                for (Role role : userDetails.getRoles()) {
                    Role.RoleName roleName = role.getName();
                    Optional<Role> existingRole = roleRepository.findByName(roleName);
                    if (existingRole.isPresent()) {
                        managedRoles.add(existingRole.get());
                    } else {
                        // Create new role if it doesn't exist
                        Role newRole = new Role(roleName);
                        roleRepository.save(newRole);
                        managedRoles.add(newRole);
                    }
                }
                user.setRoles(managedRoles);
            }

            User updatedUser = userRepository.save(user);

            // Send WebSocket notification
            String userRole = updatedUser.getRoles().stream()
                    .findFirst()
                    .map(role -> role.getName().toString())
                    .orElse("UNKNOWN");

            UserUpdateMessage userUpdate = new UserUpdateMessage(
                    updatedUser.getId(),
                    updatedUser.getFirstName(),
                    updatedUser.getLastName(),
                    updatedUser.getEmail(),
                    userRole,
                    updatedUser.getIsActive(),
                    "UPDATED"
            );
            webSocketController.sendUserUpdate(userUpdate);

            // Send dashboard statistics update
            getDashboardStatsAndNotify("USER_UPDATE");

            return updatedUser;
        }
        throw new RuntimeException("User not found with id: " + id);
    }

    public void deactivateUser(Long id) {
        Optional<User> userOpt = userRepository.findById(id);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            user.setIsActive(false);
            User updatedUser = userRepository.save(user);

            // Send WebSocket notification
            String userRole = updatedUser.getRoles().stream()
                    .findFirst()
                    .map(role -> role.getName().toString())
                    .orElse("UNKNOWN");

            UserUpdateMessage userUpdate = new UserUpdateMessage(
                    updatedUser.getId(),
                    updatedUser.getFirstName(),
                    updatedUser.getLastName(),
                    updatedUser.getEmail(),
                    userRole,
                    updatedUser.getIsActive(),
                    "DEACTIVATED"
            );
            webSocketController.sendUserUpdate(userUpdate);

            // Send dashboard statistics update
            getDashboardStatsAndNotify("USER_UPDATE");
        } else {
            throw new RuntimeException("User not found with id: " + id);
        }
    }

    public void activateUser(Long id) {
        Optional<User> userOpt = userRepository.findById(id);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            user.setIsActive(true);
            User updatedUser = userRepository.save(user);

            // Send WebSocket notification
            String userRole = updatedUser.getRoles().stream()
                    .findFirst()
                    .map(role -> role.getName().toString())
                    .orElse("UNKNOWN");

            UserUpdateMessage userUpdate = new UserUpdateMessage(
                    updatedUser.getId(),
                    updatedUser.getFirstName(),
                    updatedUser.getLastName(),
                    updatedUser.getEmail(),
                    userRole,
                    updatedUser.getIsActive(),
                    "ACTIVATED"
            );
            webSocketController.sendUserUpdate(userUpdate);

            // Send dashboard statistics update
            getDashboardStatsAndNotify("USER_UPDATE");
        } else {
            throw new RuntimeException("User not found with id: " + id);
        }
    }

    public void deleteUser(Long id) {
        Optional<User> userOpt = userRepository.findById(id);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            
            // Check if user has any roles that might have related records
            boolean isDentist = user.getRoles().stream()
                    .anyMatch(role -> role.getName() == Role.RoleName.ROLE_DENTIST);
            boolean isPatient = user.getRoles().stream()
                    .anyMatch(role -> role.getName() == Role.RoleName.ROLE_PATIENT);
            
            // Delete related records first to avoid foreign key constraints
            
            // If user is a dentist, delete dentist profile and related records
            if (isDentist) {
                Optional<Dentist> dentistOpt = dentistRepository.findByUserId(id);
                if (dentistOpt.isPresent()) {
                    Dentist dentist = dentistOpt.get();
                    
                    // Delete dentist's appointments
                    List<Appointment> dentistAppointments = appointmentRepository.findByDentistId(dentist.getId());
                    for (Appointment appointment : dentistAppointments) {
                        appointmentRepository.deleteById(appointment.getId());
                    }
                    
                    // Delete dentist profile
                    dentistRepository.deleteById(dentist.getId());
                }
            }
            
            // If user is a patient, delete patient profile and related records
            if (isPatient) {
                Optional<Patient> patientOpt = patientRepository.findByUserId(id);
                if (patientOpt.isPresent()) {
                    Patient patient = patientOpt.get();
                    
                    // Delete patient's appointments
                    List<Appointment> patientAppointments = appointmentRepository.findByPatientId(patient.getId());
                    for (Appointment appointment : patientAppointments) {
                        appointmentRepository.deleteById(appointment.getId());
                    }
                    
                    // Delete patient profile
                    patientRepository.deleteById(patient.getId());
                }
            }
            
            // Finally, delete the user
            userRepository.deleteById(id);
            
            // Send WebSocket notification
            String userRole = user.getRoles().stream()
                    .findFirst()
                    .map(role -> role.getName().toString())
                    .orElse("UNKNOWN");
            
            UserUpdateMessage userUpdate = new UserUpdateMessage(
                    user.getId(),
                    user.getFirstName(),
                    user.getLastName(),
                    user.getEmail(),
                    userRole,
                    user.getIsActive(),
                    "DELETED"
            );
            webSocketController.sendUserUpdate(userUpdate);
            
            // Send dashboard statistics update
            getDashboardStatsAndNotify("USER_UPDATE");
        } else {
            throw new RuntimeException("User not found with id: " + id);
        }
    }

    public List<User> getUsersByRole(String roleName) {
        return userRepository.findByRoleName(roleName);
    }

    // System Statistics
    public long getTotalPatients() {
        return patientRepository.count();
    }

    public long getTotalDentists() {
        return dentistRepository.count();
    }

    public long getTotalUsers() {
        return userRepository.count();
    }

    public long getPatientCount() {
        return patientRepository.count();
    }

    public long getTotalAppointmentsToday() {
        return appointmentRepository.findTodaysAppointments().size();
    }

    // Get dashboard statistics and send WebSocket update
    public DashboardStatsMessage getDashboardStatsAndNotify(String updateType) {
        DashboardStatsMessage stats = new DashboardStatsMessage(
                getTotalUsers(),
                getTotalPatients(),
                getTotalDentists(),
                getTotalAppointmentsToday(),
                updateType
        );

        // Send WebSocket notification
        webSocketController.sendDashboardStatsUpdate(stats);

        return stats;
    }

    public List<Appointment> getTodaysAppointments() {
        return appointmentRepository.findTodaysAppointments();
    }

    // Role Management
    public List<Role> getAllRoles() {
        return roleRepository.findAll();
    }

    public Optional<Role> getRoleByName(Role.RoleName roleName) {
        return roleRepository.findByName(roleName);
    }

    // System Activity Monitoring
    public List<User> getRecentlyCreatedUsers(int limit) {
        return userRepository.findAll().stream()
                .sorted(Comparator.comparing(User::getCreatedAt).reversed()) // newest first
                .limit(limit) // take only the last N
                .toList();
    }


    public List<Appointment> getRecentAppointments(int days) {
        LocalDateTime since = LocalDateTime.now().minusDays(days);
        return appointmentRepository.findAll().stream()
                .filter(appointment -> appointment.getCreatedAt().isAfter(since))
                .toList();
    }

    // Password Reset
    public void resetUserPassword(Long userId, String newPassword) {
        Optional<User> userOpt = userRepository.findById(userId);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            user.setPassword(passwordEncoder.encode(newPassword));
            userRepository.save(user);
        } else {
            throw new RuntimeException("User not found with id: " + userId);
        }
    }

    // Appointment Reminder
    public void sendAppointmentReminder(Long appointmentId, String message, String method) {
        Optional<Appointment> appointmentOpt = appointmentRepository.findById(appointmentId);
        if (appointmentOpt.isPresent()) {
            Appointment appointment = appointmentOpt.get();
            User patientUser = appointment.getPatient().getUser();

            // In a real implementation, this would send actual emails/SMS
            // For now, we'll just log the reminder
            System.out.println("Sending " + method + " reminder for appointment " + appointmentId + ": " + message);
            System.out.println("Patient: " + patientUser.getFirstName() + " " + patientUser.getLastName());
            System.out.println("Email: " + patientUser.getEmail());
            System.out.println("Phone: " + patientUser.getPhone());

            // TODO: Implement actual email/SMS sending logic
            // This could integrate with services like SendGrid, Twilio, etc.
        } else {
            throw new RuntimeException("Appointment not found with id: " + appointmentId);
        }
    }
}
