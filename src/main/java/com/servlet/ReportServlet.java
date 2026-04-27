 package com.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.*;
import javax.servlet.http.*;

import com.model.StudentMark;

public class ReportServlet extends HttpServlet {

    private String url = "jdbc:mysql://localhost:3306/MarkDB";
    private String user = "root";
    private String password = "root";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        List<StudentMark> list = new ArrayList<>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, password);

            String type = request.getParameter("type");

            // ✅ NULL CHECK
            if (type == null || type.isEmpty()) {
                response.getWriter().println("❌ Please select a report type");
                return;
            }

            if (type.equals("above")) {

                String marksStr = request.getParameter("marks");

                if (marksStr == null || marksStr.isEmpty()) {
                    response.getWriter().println("❌ Marks required");
                    return;
                }

                int marks = Integer.parseInt(marksStr);

                ps = con.prepareStatement(
                        "SELECT * FROM StudentMarks WHERE Marks > ?");
                ps.setInt(1, marks);

            } else if (type.equals("subject")) {

                String subject = request.getParameter("subject");

                if (subject == null || subject.trim().isEmpty()) {
                    response.getWriter().println("❌ Subject required");
                    return;
                }

                ps = con.prepareStatement(
                        "SELECT * FROM StudentMarks WHERE Subject = ?");
                ps.setString(1, subject);

            } else if (type.equals("top")) {

                String limitStr = request.getParameter("limit");

                if (limitStr == null || limitStr.isEmpty()) {
                    response.getWriter().println("❌ Limit required");
                    return;
                }

                int limit = Integer.parseInt(limitStr);

                // ⚠️ SAFE FIX for MySQL LIMIT issue
                String query = "SELECT * FROM StudentMarks ORDER BY Marks DESC LIMIT " + limit;

                ps = con.prepareStatement(query);

            } else {
                response.getWriter().println("❌ Invalid report type");
                return;
            }

            // Execute query
            rs = ps.executeQuery();

            while (rs.next()) {

                StudentMark s = new StudentMark();

                s.setStudentID(rs.getInt("StudentID"));
                s.setStudentName(rs.getString("StudentName"));
                s.setSubject(rs.getString("Subject"));
                s.setMarks(rs.getInt("Marks"));
                s.setExamDate(rs.getDate("ExamDate"));

                list.add(s);
            }

            request.setAttribute("reportList", list);

            RequestDispatcher rd = request.getRequestDispatcher("report_result.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("❌ Error occurred in report servlet: " + e.getMessage());

        } finally {

            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
} 