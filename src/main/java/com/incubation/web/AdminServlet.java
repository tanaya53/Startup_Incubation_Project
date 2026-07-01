package com.incubation.web;

import com.incubation.dao.MentorDAO;
import com.incubation.dao.ProgressUpdateDAO;
import com.incubation.dao.StartupDAO;
import com.incubation.dao.UserDAO;
import com.incubation.model.Mentor;
import com.incubation.model.Startup;
import com.incubation.model.User;
import com.incubation.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/dashboard", "/admin/users", "/admin/startups", "/admin/assign-mentor"})
public class AdminServlet extends HttpServlet {

    private UserDAO userDAO;
    private StartupDAO startupDAO;
    private MentorDAO mentorDAO;
    private ProgressUpdateDAO progressUpdateDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        startupDAO = new StartupDAO();
        mentorDAO = new MentorDAO();
        progressUpdateDAO = new ProgressUpdateDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/admin/dashboard")) {
            showDashboard(request, response);
        } else if (path.equals("/admin/users")) {
            showUsers(request, response);
        } else if (path.equals("/admin/startups")) {
            showStartups(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/admin/assign-mentor")) {
            assignMentor(request, response);
        } else if (path.equals("/admin/users")) {
            addMentor(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        long totalStartups = startupDAO.countAll();
        long totalMentors = mentorDAO.countAll();
        long totalUpdates = progressUpdateDAO.countAll();
        // Get 5 recent progress updates across all startups
        List<?> recentUpdates = progressUpdateDAO.getRecentUpdates(5);

        request.setAttribute("totalStartups", totalStartups);
        request.setAttribute("totalMentors", totalMentors);
        request.setAttribute("totalUpdates", totalUpdates);
        request.setAttribute("recentUpdates", recentUpdates);

        request.getRequestDispatcher("/WEB-INF/views/admin_dashboard.jsp").forward(request, response);
    }

    private void showUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<User> usersList = userDAO.findAll();
        request.setAttribute("usersList", usersList);
        request.getRequestDispatcher("/WEB-INF/views/admin_users.jsp").forward(request, response);
    }

    private void showStartups(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Startup> startupsList = startupDAO.findAll();
        List<Mentor> mentorsList = mentorDAO.findAll();

        request.setAttribute("startupsList", startupsList);
        request.setAttribute("mentorsList", mentorsList);

        request.getRequestDispatcher("/WEB-INF/views/admin_startups.jsp").forward(request, response);
    }

    private void assignMentor(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String startupIdStr = request.getParameter("startupId");
        String mentorIdStr = request.getParameter("mentorId");

        try {
            Long startupId = Long.parseLong(startupIdStr);
            Startup startup = startupDAO.findById(startupId);

            if (startup != null) {
                if (mentorIdStr == null || mentorIdStr.trim().isEmpty() || mentorIdStr.equals("unassigned")) {
                    startup.setMentor(null);
                } else {
                    Long mentorId = Long.parseLong(mentorIdStr);
                    Mentor mentor = mentorDAO.findById(mentorId);
                    startup.setMentor(mentor);
                }
                startupDAO.save(startup);
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/startups");
    }

    private void addMentor(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String specialization = request.getParameter("specialization");
        String experienceStr = request.getParameter("experience");

        if (username == null || username.trim().isEmpty() ||
            password == null || password.isEmpty() ||
            fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            specialization == null || specialization.trim().isEmpty() ||
            experienceStr == null || experienceStr.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required to add a mentor.");
            showUsers(request, response);
            return;
        }

        User existingUser = userDAO.findByUsername(username.trim());
        if (existingUser != null) {
            request.setAttribute("error", "Username already exists.");
            showUsers(request, response);
            return;
        }

        try {
            int experience = Integer.parseInt(experienceStr.trim());
            User mentorUser = new User(
                username.trim(),
                PasswordUtil.hashPassword(password),
                "MENTOR",
                fullName.trim(),
                email.trim()
            );

            Mentor mentor = new Mentor(mentorUser, specialization.trim(), experience);
            mentorDAO.save(mentor);
            request.setAttribute("success", "Mentor added successfully!");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Experience must be a valid number of years.");
        }

        showUsers(request, response);
    }
}
