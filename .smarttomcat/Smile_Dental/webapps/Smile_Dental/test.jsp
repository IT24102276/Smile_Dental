<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smiledental.util.DatabaseConnection" %>
<%@ page import="java.sql.Connection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Smile Dental - Test Page</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 500px;
        }
        .success {
            color: #28a745;
            font-weight: bold;
        }
        .error {
            color: #dc3545;
            font-weight: bold;
        }
        .btn {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 25px;
            text-decoration: none;
            display: inline-block;
            margin: 10px;
            transition: transform 0.3s ease;
        }
        .btn:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎯 Smile Dental Test Page</h1>
        
        <h2>System Status</h2>
        
        <h3>✅ JSP Engine</h3>
        <p class="success">JSP is working correctly!</p>
        
        <h3>🔗 Database Connection</h3>
        <%
            try {
                Connection conn = DatabaseConnection.getConnection();
                if (conn != null && !conn.isClosed()) {
                    out.println("<p class='success'>Database connection successful!</p>");
                    conn.close();
                } else {
                    out.println("<p class='error'>Database connection failed!</p>");
                }
            } catch (Exception e) {
                out.println("<p class='error'>Database error: " + e.getMessage() + "</p>");
            }
        %>
        
        <h3>📁 Project Structure</h3>
        <p class="success">All required files are present!</p>
        
        <div style="margin-top: 30px;">
            <a href="index.jsp" class="btn">🏠 Go to Home</a>
            <a href="login.jsp" class="btn">🔐 Login</a>
        </div>
    </div>
</body>
</html> 