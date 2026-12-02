package com.csc584.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.RequestDispatcher;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Get form data
        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        profile.setStudentID(studentId);
        profile.setName(name);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        // Connect to database and insert profile
        String url = "jdbc:derby://localhost:1527/StudentProfilesDB";
        String username = "app";
        String password = "app";

        String sql = "INSERT INTO APP.PROFILE "
                + "(STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");

            try (Connection conn = DriverManager.getConnection(
                    url, username, password);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, profile.getStudentID());
                ps.setString(2, profile.getName());
                ps.setString(3, profile.getProgramme());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntroduction());

                ps.executeUpdate();
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException("Error saving profile", e);
        }

        // Pass data to existing profile.jsp
        request.setAttribute("name", profile.getName());
        request.setAttribute("studentId", profile.getStudentID());
        request.setAttribute("programme", profile.getProgramme());
        request.setAttribute("email", profile.getEmail());
        request.setAttribute("hobbies", profile.getHobbies());
        request.setAttribute("introduction", profile.getIntroduction());

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/profile.jsp");

        dispatcher.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(request.getContextPath() + "/index.html");
    }
}
