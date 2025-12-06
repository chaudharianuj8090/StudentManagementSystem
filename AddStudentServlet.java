package com.studentmanager; 

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

// This is the mapping used in the form action
@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet { 
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Direct link access forwards to the form
        RequestDispatcher dispatcher = request.getRequestDispatcher("addStudent.jsp"); 
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get parameters from the form
        String name = request.getParameter("name");
        String rollNumber = request.getParameter("rollNumber");
        String course = request.getParameter("course");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        Connection con = null;
        PreparedStatement pst = null;
        String status = "failed";

        try {
            // 2. Load Driver and Connect to Database
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/studentmanager", // Database name is 'studentmanager'
                    "root",
                    "2004" // <<< IMPORTANT: USE YOUR ACTUAL PASSWORD
            );

            // 3. SQL Insert Statement (uses 5 placeholders)
            pst = con.prepareStatement(
                    "INSERT INTO students (name, roll_number, course, email, address) VALUES (?, ?, ?, ?, ?)");

            pst.setString(1, name);
            pst.setString(2, rollNumber);
            pst.setString(3, course);
            pst.setString(4, email);
            pst.setString(5, address);

            // 4. Execute Update
            int rowCount = pst.executeUpdate();

            if (rowCount > 0) {
                status = "success";
            } 

        } catch (Exception e) {
            e.printStackTrace();
            status = "failed";
        } finally {
            // 5. Close Resources
            try {
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (Exception e) {
                 System.err.println("Error closing resources: " + e.getMessage());
            }
        }

        // 6. Forward back to the JSP with status attribute
        request.setAttribute("status", status);
        RequestDispatcher dispatcher = request.getRequestDispatcher("addStudent.jsp"); 
        dispatcher.forward(request, response);
    }
}