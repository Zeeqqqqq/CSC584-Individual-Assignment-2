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
    List<ProfileBean> profiles =
            (List<ProfileBean>) request.getAttribute("profiles");

    if (profiles == null) {
        response.sendRedirect(
                request.getContextPath() + "/ViewProfilesServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profiles | CSC584</title>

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
            background-color: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
        }

        h1 {
            color: #2563eb;
            margin-top: 0;
        }

        p {
            color: #64748b;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th {
            background-color: #2563eb;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e2e8f0;
            word-break: break-word;
        }

        tr:hover {
            background-color: #f8fafc;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        .button {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background-color: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
    </style>
</head>

<body>
<div class="container">

    <h1>Student Profiles</h1>
    <p>List of student profiles stored in the database.</p>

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

            <%
                if (profiles.isEmpty()) {
            %>
            <tr>
                <td colspan="6">No profiles found.</td>
            </tr>
            <%
                } else {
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

    <a href="index.html" class="button">
        Back to Profile Form
    </a>

</div>
</body>
</html>
