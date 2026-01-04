package profile;

import java.io.IOException;
import java.sql.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("save".equals(action)) {
                saveProfile(request, response);
            } else if ("view".equals(action)) {
                response.sendRedirect("viewProfile.jsp"); // make sure this file exists
            } else if ("search".equals(action)) {
                searchProfile(request, response);
            } else {
                response.sendRedirect("index.html");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    private void saveProfile(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        // Get form data
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String programme = request.getParameter("programme");
        String hobby = request.getParameter("hobby");

        // Load MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to database and insert
        try (Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mysql", "root", "");
             PreparedStatement ps = conn.prepareStatement(
                     "INSERT INTO profiles (student_id, name, email, programme, hobby) VALUES (?, ?, ?, ?, ?)")) {

            ps.setString(1, studentId);
            ps.setString(2, name);
            ps.setString(3, email);
            ps.setString(4, programme);
            ps.setString(5, hobby);

            ps.executeUpdate();
        }

        // Forward saved profile data to profile.jsp
        request.setAttribute("studentId", studentId);
        request.setAttribute("name", name);
        request.setAttribute("email", email);
        request.setAttribute("programme", programme);
        request.setAttribute("hobby", hobby);

        RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
        dispatcher.forward(request, response);
    }

    private void searchProfile(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        String searchTerm = request.getParameter("searchTerm");

        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            request.setAttribute("message", "Please enter a Student ID or Name.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
            dispatcher.forward(request, response);
            return;
        }

        Class.forName("com.mysql.jdbc.Driver");

        try (Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mysql", "root", "");
             PreparedStatement ps = conn.prepareStatement(
                     "SELECT * FROM profiles WHERE student_id=? OR name LIKE ?")) {

            ps.setString(1, searchTerm);
            ps.setString(2, "%" + searchTerm + "%");

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    request.setAttribute("studentId", rs.getString("student_id"));
                    request.setAttribute("name", rs.getString("name"));
                    request.setAttribute("email", rs.getString("email"));
                    request.setAttribute("programme", rs.getString("programme"));
                    request.setAttribute("hobby", rs.getString("hobby"));

                    RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
                    dispatcher.forward(request, response);
                } else {
                    request.setAttribute("message", "No profile found for: " + searchTerm);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
                    dispatcher.forward(request, response);
                }
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }
}
