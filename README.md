# CSC584 Individual Assignment 2

## Profile Management System

### Student Information

**Student Name:** Muhammad Zikril bin Mohd Nasri  
**Student ID:** 2025144441  
**Course:** CSC584 Enterprise Programming

### Project Description

This project is a Profile Management System developed for CSC584 Enterprise Programming. It extends the Personal Profile Web Application from Individual Assignment 1 by integrating a database to store and manage student profile information.

The application allows users to enter their personal details through an HTML form, save the information in a database, view saved profiles, and search for existing profiles using a Student ID or Name.

The system follows the Model-View-Controller (MVC) concept by using JavaBean for the data model, Java Servlet for processing requests and database operations, and JSP for displaying information.

### Technologies Used

* HTML5
* CSS3
* Java Servlet
* JavaBean
* JavaServer Pages (JSP)
* Java Database Connectivity (JDBC)
* Apache Derby Database
* Java Development Kit (JDK) 8
* Java EE 7 Web
* NetBeans IDE 8.2
* GlassFish Server 4.1.1

### Application Features

* Student profile form with six input fields: Full Name, Student ID, Programme, Email Address, Hobbies, and Short Self-Introduction.
* Form submission using the HTTP POST method.
* Profile information stored in `StudentProfilesDB` using JDBC.
* JavaBean implementation using `ProfileBean.java`.
* Profile details displayed after successful submission.
* View all student profiles stored in the database.
* Search existing profiles using Student ID or Name.
* Navigation between the profile form, profile list, and search pages.

### Project Structure

* `web/index.html` — Student profile input form.
* `web/profile.jsp` — Displays the submitted profile information.
* `web/viewProfiles.jsp` — Displays all student profiles retrieved by the Servlet.
* `web/searchProfile.jsp` — Displays the search form and matching profiles.
* `src/java/com/csc584/profile/ProfileBean.java` — JavaBean containing student profile attributes, getters, and setters.
* `src/java/com/csc584/profile/ProfileServlet.java` — Processes form submissions and saves profile information using JDBC.
* `src/java/com/csc584/profile/ViewProfilesServlet.java` — Retrieves all student profiles from the database.
* `src/java/com/csc584/profile/SearchProfileServlet.java` — Searches student profiles by Student ID or Name.
* `database.sql` — SQL script for creating the PROFILE table.
* `screenshots/` — Screenshots of the application.

### Database Structure

The application uses an Apache Derby database named `StudentProfilesDB` with a table named `PROFILE`.

The table contains six fields:

|Field|Data Type|
|-|-|
|studentID|VARCHAR(20)|
|name|VARCHAR(100)|
|programme|VARCHAR(100)|
|email|VARCHAR(100)|
|hobbies|VARCHAR(255)|
|introduction|VARCHAR(500)|

The SQL script is provided in `database.sql`.

### How to Run the Application

1. Install JDK 8 and NetBeans IDE 8.2.
2. Configure GlassFish Server 4.1.1 and Java DB in NetBeans.
3. Start Java DB Server.
4. Create the `StudentProfilesDB` database using `app` as the username and password.
5. Execute the SQL script in `database.sql` to create the `PROFILE` table.
6. Open NetBeans and select **File > Open Project**.
7. Select the `CSC584\_IndividualAssignment2` project folder.
8. Ensure GlassFish Server 4.1.1 and Java DB Driver are configured.
9. Right-click the project and select **Clean and Build**.
10. Right-click the project and select **Run**.
11. Open `http://localhost:8080/CSC584\_IndividualAssignment2/` if the browser does not open automatically.
12. Fill in the profile form and click **Generate My Profile** to save and display the profile information.
13. Open `/ViewProfilesServlet` to view all saved profiles.
14. Open `/SearchProfileServlet` to search profiles using Student ID or Name.

### Screenshots

#### Profile Form
![Profile Form](screenshots/ProfileForm.png)

#### Profile Details
![Profile Details](screenshots/ProfileDetails.png)

#### View Profiles
![View Profiles](screenshots/ViewProfiles.png)

#### Search Profile
![Search Profile](screenshots/SearchProfile.png)
