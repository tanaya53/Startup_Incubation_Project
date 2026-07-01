package com.incubation.web;

import com.incubation.dao.FeedbackDAO;
import com.incubation.dao.MentorDAO;
import com.incubation.dao.ProgressUpdateDAO;
import com.incubation.dao.StartupDAO;
import com.incubation.model.Feedback;
import com.incubation.model.Mentor;
import com.incubation.model.ProgressUpdate;
import com.incubation.model.Startup;
import com.incubation.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet(urlPatterns = {"/mentor/dashboard", "/mentor/startup-details", "/mentor/add-feedback"})
public class MentorServlet extends HttpServlet {

    private MentorDAO mentorDAO;
    private StartupDAO startupDAO;
    private ProgressUpdateDAO progressUpdateDAO;
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() throws ServletException {
        mentorDAO = new MentorDAO();
        startupDAO = new StartupDAO();
        progressUpdateDAO = new ProgressUpdateDAO();
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Mentor mentor = mentorDAO.findByUserId(user.getId());
        if (mentor == null) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Mentor profile not found.");
            return;
        }

        if (path.equals("/mentor/dashboard")) {
            List<Startup> assignedStartups = startupDAO.findByMentorId(mentor.getId());
            request.setAttribute("mentor", mentor);
            request.setAttribute("assignedStartups", assignedStartups);
            request.getRequestDispatcher("/WEB-INF/views/mentor_dashboard.jsp").forward(request, response);
        } else if (path.equals("/mentor/startup-details")) {
            String startupIdStr = request.getParameter("startupId");
            if (startupIdStr == null || startupIdStr.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/mentor/dashboard");
                return;
            }

            try {
                Long startupId = Long.parseLong(startupIdStr);
                Startup startup = startupDAO.findById(startupId);

                // Security Check: Verify this startup is assigned to this mentor
                if (startup == null || startup.getMentor() == null || !startup.getMentor().getId().equals(mentor.getId())) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: You are not assigned to this startup.");
                    return;
                }

                List<ProgressUpdate> updates = progressUpdateDAO.findByStartupId(startupId);
                request.setAttribute("startup", startup);
                request.setAttribute("progressUpdates", updates);
                request.getRequestDispatcher("/WEB-INF/views/mentor_startup_details.jsp").forward(request, response);
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/mentor/dashboard");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Mentor mentor = mentorDAO.findByUserId(user.getId());
        if (mentor == null) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Mentor profile not found.");
            return;
        }

        if (path.equals("/mentor/add-feedback")) {
            handleAddFeedback(request, response, mentor);
        } else {
            response.sendRedirect(request.getContextPath() + "/mentor/dashboard");
        }
    }

    private void handleAddFeedback(HttpServletRequest request, HttpServletResponse response, Mentor mentor)
            throws ServletException, IOException {
        String updateIdStr = request.getParameter("updateId");
        String feedbackText = request.getParameter("feedbackText");

        if (updateIdStr == null || updateIdStr.trim().isEmpty() || feedbackText == null || feedbackText.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/mentor/dashboard");
            return;
        }

        try {
            Long updateId = Long.parseLong(updateIdStr);
            ProgressUpdate update = progressUpdateDAO.findById(updateId);

            if (update == null) {
                response.sendRedirect(request.getContextPath() + "/mentor/dashboard");
                return;
            }

            Startup startup = update.getStartup();
            // Security Check: Verify this startup is assigned to this mentor
            if (startup == null || startup.getMentor() == null || !startup.getMentor().getId().equals(mentor.getId())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: You are not assigned to this startup.");
                return;
            }

            // Check if feedback already exists for this progress update
            Feedback feedback = feedbackDAO.findByProgressUpdateId(updateId);
            if (feedback == null) {
                feedback = new Feedback(update, mentor, feedbackText.trim(), LocalDateTime.now());
            } else {
                feedback.setFeedbackText(feedbackText.trim());
                feedback.setFeedbackDate(LocalDateTime.now());
            }

            feedbackDAO.save(feedback);

            response.sendRedirect(request.getContextPath() + "/mentor/startup-details?startupId=" + startup.getId());
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/mentor/dashboard");
        }
    }
}
