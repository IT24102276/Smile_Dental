<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Smile Dental</title>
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
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: var(--gradient-primary);
            min-height: 100vh;
            padding: 20px 0;
            position: relative;
            overflow-x: hidden;
        }

        .background-shapes {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: 1;
        }

        .shape {
            position: absolute;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        .shape:nth-child(1) {
            width: 120px;
            height: 120px;
            top: 10%;
            left: 5%;
            animation-delay: 0s;
        }

        .shape:nth-child(2) {
            width: 80px;
            height: 80px;
            top: 70%;
            right: 10%;
            animation-delay: 2s;
        }

        .shape:nth-child(3) {
            width: 60px;
            height: 60px;
            top: 30%;
            left: 70%;
            animation-delay: 4s;
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0px) rotate(0deg);
            }
            50% {
                transform: translateY(-20px) rotate(180deg);
            }
        }

        .register-container {
            position: relative;
            z-index: 2;
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 0 auto;
        }

        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .register-logo {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 10px;
        }

        .register-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 5px;
        }

        .register-subtitle {
            color: #666;
            font-size: 1rem;
        }

        .form-group {
            margin-bottom: 20px;
            position: relative;
        }

        .form-control {
            border: 2px solid #e1e5e9;
            border-radius: 10px;
            padding: 15px 20px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: rgba(255,255,255,0.9);
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(74, 144, 226, 0.25);
            outline: none;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
            z-index: 3;
        }

        .form-control.with-icon {
            padding-left: 50px;
        }

        .btn-register {
            background: var(--gradient-secondary);
            border: none;
            color: white;
            padding: 15px;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            color: white;
        }

        .register-footer {
            text-align: center;
            margin-top: 20px;
        }

        .register-footer a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
        }

        .register-footer a:hover {
            text-decoration: underline;
        }

        .alert {
            border-radius: 10px;
            border: none;
            padding: 15px;
            margin-bottom: 20px;
        }

        .alert-danger {
            background: linear-gradient(135deg, #ff6b6b, #ee5a52);
            color: white;
        }

        .alert-success {
            background: linear-gradient(135deg, #51cf66, #40c057);
            color: white;
        }

        .back-home {
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 3;
        }

        .back-home a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            background: rgba(255,255,255,0.2);
            padding: 10px 20px;
            border-radius: 25px;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .back-home a:hover {
            background: rgba(255,255,255,0.3);
            color: white;
            text-decoration: none;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-row .form-group {
            flex: 1;
        }

        .password-requirements {
            background: rgba(74, 144, 226, 0.1);
            border: 1px solid var(--primary-color);
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
            font-size: 0.9rem;
        }

        .password-requirements h6 {
            color: var(--primary-color);
            margin-bottom: 10px;
            font-weight: 600;
        }

        .password-requirements ul {
            margin-bottom: 0;
            padding-left: 20px;
        }

        .password-requirements li {
            color: #666;
            margin-bottom: 5px;
        }

        @media (max-width: 768px) {
            .register-container {
                margin: 10px;
                padding: 30px 20px;
            }
            
            .register-title {
                font-size: 1.5rem;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>
    <div class="background-shapes">
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
    </div>

    <div class="back-home">
        <a href="index.jsp">
            <i class="fas fa-arrow-left me-2"></i>Back to Home
        </a>
    </div>

    <div class="register-container">
        <div class="register-header">
            <div class="register-logo">
                <i class="fas fa-tooth"></i>
            </div>
            <h1 class="register-title">Create Account</h1>
            <p class="register-subtitle">Join Smile Dental for professional dental care</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-triangle me-2"></i>
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle me-2"></i>
                <%= request.getAttribute("success") %>
            </div>
        <% } %>

        <div class="password-requirements">
            <h6><i class="fas fa-shield-alt me-2"></i>Password Requirements</h6>
            <ul>
                <li>At least 6 characters long</li>
                <li>Can contain letters, numbers, and special characters</li>
                <li>Should be unique and secure</li>
            </ul>
        </div>

        <form action="register" method="post">
            <div class="form-row">
                <div class="form-group">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" 
                           class="form-control with-icon" 
                           name="firstName" 
                           placeholder="First Name" 
                           required>
                </div>
                <div class="form-group">
                    <input type="text" 
                           class="form-control" 
                           name="lastName" 
                           placeholder="Last Name" 
                           required>
                </div>
            </div>

            <div class="form-group">
                <i class="fas fa-at input-icon"></i>
                <input type="text" 
                       class="form-control with-icon" 
                       name="username" 
                       placeholder="Username" 
                       required>
            </div>

            <div class="form-group">
                <i class="fas fa-envelope input-icon"></i>
                <input type="email" 
                       class="form-control with-icon" 
                       name="email" 
                       placeholder="Email Address" 
                       required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" 
                           class="form-control with-icon" 
                           name="password" 
                           placeholder="Password" 
                           required 
                           id="password">
                </div>
                <div class="form-group">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" 
                           class="form-control with-icon" 
                           name="confirmPassword" 
                           placeholder="Confirm Password" 
                           required 
                           id="confirmPassword">
                </div>
            </div>

            <div class="form-group">
                <i class="fas fa-phone input-icon"></i>
                <input type="tel" 
                       class="form-control with-icon" 
                       name="phone" 
                       placeholder="Phone Number">
            </div>

            <div class="form-group">
                <i class="fas fa-map-marker-alt input-icon"></i>
                <input type="text" 
                       class="form-control with-icon" 
                       name="address" 
                       placeholder="Address">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <select class="form-control" name="gender">
                        <option value="">Select Gender</option>
                        <option value="MALE">Male</option>
                        <option value="FEMALE">Female</option>
                        <option value="OTHER">Other</option>
                    </select>
                </div>
                <div class="form-group">
                    <select class="form-control" name="role" required>
                        <option value="">Select Role</option>
                        <option value="PATIENT">Patient</option>
                        <option value="DENTIST">Dentist</option>
                        <option value="RECEPTIONIST">Receptionist</option>
                        <option value="BILLING_ASSISTANT">Billing Assistant</option>
                        <option value="ADMIN">Administrator</option>
                    </select>
                </div>
            </div>

            <button type="submit" class="btn btn-register">
                <i class="fas fa-user-plus me-2"></i>Create Account
            </button>
        </form>

        <div class="register-footer">
            <p>Already have an account? <a href="login.jsp">Sign in here</a></p>
            <p><a href="support.jsp">Need help?</a></p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Add some interactive effects
        document.querySelectorAll('.form-control').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'scale(1.02)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'scale(1)';
            });
        });

        // Password confirmation validation
        document.getElementById('confirmPassword').addEventListener('input', function() {
            const password = document.getElementById('password').value;
            const confirmPassword = this.value;
            
            if (password !== confirmPassword) {
                this.setCustomValidity('Passwords do not match');
            } else {
                this.setCustomValidity('');
            }
        });

        // Auto-focus on first name field
        document.querySelector('input[name="firstName"]').focus();
    </script>
</body>
</html> 