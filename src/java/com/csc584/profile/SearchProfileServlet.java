package com.csc584.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SearchProfileServlet",
        urlPatterns = {"/SearchProfileServlet"})
public class SearchProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        List<ProfileBean> profiles = new ArrayList<ProfileBean>();

        if (keyword != null && !keyword.trim().isEmpty()) {

            String url = "jdbc:derby://localhost:1527/StudentProfilesDB";
            String username = "app";
            String password = "app";

            String sql = "SELECT STUDENTID, NAME, PROGRAMME, "
                    + "EMAIL, HOBBIES, INTRODUCTION "
                    + "FROM APP.PROFILE "
                    + "WHERE LOWER(STUDENTID) LIKE ? "
                    + "OR LOWER(NAME) LIKE ? "
                    + "ORDER BY STUDENTID";

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");

                try (Connection conn = DriverManager.getConnection(
                        url, username, password);
                     PreparedStatement ps = conn.prepareStatement(sql)) {

                    String searchValue = "%"
                            + keyword.trim().toLowerCase() + "%";

                    ps.setString(1, searchValue);
                    ps.setString(2, searchValue);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            ProfileBean profile = new ProfileBean();

                            profile.setStudentID(rs.getString("STUDENTID"));
                            profile.setName(rs.getString("NAME"));
                            profile.setProgramme(rs.getString("PROGRAMME"));
                            profile.setEmail(rs.getString("EMAIL"));
                            profile.setHobbies(rs.getString("HOBBIES"));
                            profile.setIntroduction(rs.getString("INTRODUCTION"));

                            profiles.add(profile);
                        }
                    }
                }

            } catch (ClassNotFoundException | SQLException e) {
                throw new ServletException("Error searching profiles", e);
            }
        }

        request.setAttribute("profiles", profiles);
        request.setAttribute("keyword", keyword);

        request.getRequestDispatcher("/searchProfile.jsp")
                .forward(request, response);
    }
}
