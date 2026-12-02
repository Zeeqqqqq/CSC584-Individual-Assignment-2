<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.csc584.profile.ProfileBean" %>

<%!
    public String escapeHTML(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String keyword = (String) request.getAttribute("keyword");

    List<ProfileBean> profiles =
            (List<ProfileBean>) request.getAttribute("profiles");

    if (profiles == null) {
        response.sendRedirect(
                request.getContextPath() + "/SearchProfileServlet");
        return;
    }

    boolean searched = keyword != null
            && keyword.trim().length() > 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Profile | CSC584</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f4f8;
            margin: 0;
            padding: 40px 20px;
        }

        .container {
            max-width: 1150px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
        }

        h1 {
            color: #2563eb;
            margin-top: 0;
        }

        .description {
            color: #64748b;
        }

        .search-form {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 25px;
        }

        input[type="text"] {
            flex: 1;
            min-width: 220px;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 15px;
        }

        button, .button {
            display: inline-block;
            padding: 12px 20px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
        }

        button:hover, .button:hover {
            background: #1d4ed8;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th {
            background: #2563eb;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e2e8f0;
            word-break: break-word;
        }

        .message {
            margin-top: 20px;
            color: #64748b;
        }

        .navigation {
            margin-top: 25px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Search Profile</h1>

    <p class="description">
        Search student profiles by Student ID or Name.
    </p>

    <form action="SearchProfileServlet"
          method="get"
          class="search-form">

        <input type="text"
               name="keyword"
               placeholder="Enter Student ID or Name"
               value="<%= escapeHTML(keyword) %>"
               required>

        <button type="submit">Search</button>
    </form>

    <% if (searched) { %>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>Student ID</th>
                <th>Full Name</th>
                <th>Programme</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
            </tr>

            <% if (profiles.isEmpty()) { %>

            <tr>
                <td colspan="6">
                    No matching profiles found.
                </td>
            </tr>

            <% } else {
                for (ProfileBean profile : profiles) {
            %>

            <tr>
                <td><%= escapeHTML(profile.getStudentID()) %></td>
                <td><%= escapeHTML(profile.getName()) %></td>
                <td><%= escapeHTML(profile.getProgramme()) %></td>
                <td><%= escapeHTML(profile.getEmail()) %></td>
                <td><%= escapeHTML(profile.getHobbies()) %></td>
                <td><%= escapeHTML(profile.getIntroduction()) %></td>
            </tr>

            <%
                }
            }
            %>

        </table>
    </div>

    <% } %>

    <div class="navigation">
        <a href="ViewProfilesServlet" class="button">
            View All Profiles
        </a>

        <a href="index.html" class="button">
            Back to Profile Form
        </a>
    </div>

</div>

</body>
</html>
