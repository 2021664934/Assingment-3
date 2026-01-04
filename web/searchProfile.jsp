private void searchProfile(HttpServletRequest request, HttpServletResponse response)
        throws Exception {

    String searchTerm = request.getParameter("searchTerm");

    // Validate input
    if (searchTerm == null || searchTerm.trim().isEmpty()) {
        request.setAttribute("message", "Please enter Student ID or Name.");
        RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
        dispatcher.forward(request, response);
        return;
    }

    Class.forName("com.mysql.cj.jdbc.Driver");

    try (Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/student_profiles", "root", "");
         PreparedStatement ps = conn.prepareStatement(
                 "SELECT * FROM profiles WHERE student_id = ? OR name LIKE ?")) {

        ps.setString(1, searchTerm);
        ps.setString(2, "%" + searchTerm + "%");

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {

                request.setAttribute("studentId", rs.getString("student_id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("programme", rs.getString("programme"));
                request.setAttribute("hobby", rs.getString("hobby"));

            } else {
                request.setAttribute("message", 
                        "No profile found for: " + searchTerm);
            }

            RequestDispatcher dispatcher = 
                    request.getRequestDispatcher("profile.jsp");
            dispatcher.forward(request, response);
        }
    }
}
