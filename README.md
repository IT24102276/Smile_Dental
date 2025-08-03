# 🦷 Smile Dental Management System

A complete web-based Dental Management System built with Java Servlets, JSP, and MySQL.

## 🚀 Features

- **User Management**: Registration, login, role-based access control
- **Patient Management**: Complete CRUD operations for patient records
- **Appointment System**: Booking, cancellation, and management
- **Billing & Invoicing**: Payment processing and invoice generation
- **Schedule Management**: Dentist schedule management
- **Support System**: Contact form and message management
- **Modern UI**: Anime-style theme with responsive design

## 👥 User Roles

- **Admin**: Full system access, user management
- **Receptionist**: Patient and appointment management
- **Dentist**: Schedule viewing, treatment notes
- **Patient**: Appointment booking, record viewing
- **Billing Assistant**: Invoice and payment management

## 🛠 Technology Stack

- **Backend**: Java Servlets, JSP
- **Frontend**: HTML, CSS, JavaScript (Anime-style theme)
- **Database**: MySQL
- **Architecture**: MVC pattern with DAO
- **Server**: Apache Tomcat

## 📋 Prerequisites

- Java JDK 17 or higher
- Apache Tomcat 9 or higher
- MySQL 8.0 or higher
- Maven 3.6 or higher

## 🚀 Quick Start

### 1. Database Setup

1. Create a MySQL database named `smile_dental`
2. Import the database schema:
   ```sql
   mysql -u root -p smile_dental < database_schema.sql
   ```
3. Update database credentials in `src/main/resources/database.properties`

### 2. Build the Project

```bash
mvn clean compile
```

### 3. Run on Tomcat

1. **Using Smart Tomcat Plugin (Recommended)**:
   - Open the project in IntelliJ IDEA
   - Install Smart Tomcat plugin if not already installed
   - Configure Tomcat server in Run/Debug Configurations
   - Set Application Server to your Tomcat installation
   - Set Application Context to `/smile_dental`
   - Run the configuration

2. **Manual Deployment**:
   ```bash
   mvn clean package
   ```
   - Copy the generated WAR file from `target/Smile_Dental-1.0-SNAPSHOT.war` to Tomcat's `webapps` directory
   - Start Tomcat server
   - Access the application at `http://localhost:8080/smile_dental`

### 4. Access the Application

- **Main URL**: `http://localhost:8080/smile_dental`
- **Test Page**: `http://localhost:8080/smile_dental/test.jsp`
- **Login**: `http://localhost:8080/smile_dental/login.jsp`

## 🔧 Configuration

### Database Configuration

Edit `src/main/resources/database.properties`:
```properties
db.url=jdbc:mysql://localhost:3306/smile_dental?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
db.username=your_username
db.password=your_password
db.driver=com.mysql.cj.jdbc.Driver
```

### Default Login Credentials

The system comes with pre-configured users:

- **Admin**: admin@smiledental.com / admin123
- **Receptionist**: receptionist@smiledental.com / receptionist123
- **Dentist**: dentist@smiledental.com / dentist123
- **Patient**: patient@smiledental.com / patient123
- **Billing Assistant**: billing@smiledental.com / billing123

## 📁 Project Structure

```
Smile Dental/
├── src/
│   ├── main/
│   │   ├── java/com/smiledental/
│   │   │   ├── controller/     # Servlets
│   │   │   ├── dao/           # Data Access Objects
│   │   │   ├── model/         # Entity classes
│   │   │   ├── filter/        # Authentication filters
│   │   │   └── util/          # Utility classes
│   │   ├── resources/
│   │   │   └── database.properties
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── views/     # JSP pages
│   │       │   └── web.xml
│   │       ├── index.jsp
│   │       ├── login.jsp
│   │       └── register.jsp
│   └── test/
├── database_schema.sql
├── pom.xml
└── README.md
```

## 🐛 Troubleshooting

### Common Issues

1. **Tomcat Configuration Error**:
   - Ensure Tomcat is properly installed and configured
   - Check that the Smart Tomcat plugin is correctly configured
   - Verify the application context path is set correctly

2. **Database Connection Error**:
   - Verify MySQL is running
   - Check database credentials in `database.properties`
   - Ensure the `smile_dental` database exists

3. **Compilation Errors**:
   - Ensure Java 17 is installed and configured
   - Run `mvn clean compile` to rebuild
   - Check that all dependencies are resolved

### Testing the Setup

1. Access the test page: `http://localhost:8080/smile_dental/test.jsp`
2. Verify database connection
3. Test login functionality
4. Check role-based access

## 📝 Development

### Adding New Features

1. Create model classes in `src/main/java/com/smiledental/model/`
2. Create DAO classes in `src/main/java/com/smiledental/dao/`
3. Create servlets in `src/main/java/com/smiledental/controller/`
4. Create JSP views in `src/main/webapp/WEB-INF/views/`
5. Update `web.xml` with new servlet mappings

### Code Style

- Follow Java naming conventions
- Use meaningful variable and method names
- Add comments for complex logic
- Implement proper error handling

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is created for educational purposes as part of a university assignment.

## 🆘 Support

For issues and questions:
- Check the troubleshooting section
- Review the test page for system status
- Contact the development team

---

**🎯 Happy Coding!** 🦷✨ 