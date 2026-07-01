package com.incubation.web;

import com.incubation.dao.ProgressUpdateDAO;
import com.incubation.dao.StartupDAO;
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

@WebServlet(urlPatterns = {"/founder/dashboard", "/founder/profile", "/founder/submit-update"})
public class FounderServlet extends HttpServlet {

    private StartupDAO startupDAO;
    private ProgressUpdateDAO progressUpdateDAO;

    @Override
    public void init() throws ServletException {
        startupDAO = new StartupDAO();
        progressUpdateDAO = new ProgressUpdateDAO();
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

        Startup startup = startupDAO.findByFounderId(user.getId());

        if (path.equals("/founder/dashboard")) {
            if (startup == null) {
                // If they haven't created their startup profile, prompt them
                request.setAttribute("info", "Please complete your startup profile to get started.");
                request.getRequestDispatcher("/WEB-INF/views/founder_profile.jsp").forward(request, response);
            } else {
                List<ProgressUpdate> updates = progressUpdateDAO.findByStartupId(startup.getId());
                request.setAttribute("startup", startup);
                request.setAttribute("progressUpdates", updates);
                request.getRequestDispatcher("/WEB-INF/views/founder_dashboard.jsp").forward(request, response);
            }
        } else if (path.equals("/founder/profile")) {
            request.setAttribute("startup", startup);
            request.getRequestDispatcher("/WEB-INF/views/founder_profile.jsp").forward(request, response);
        } else if (path.equals("/founder/submit-update")) {
            if (startup == null) {
                request.setAttribute("error", "You must create a startup profile before submitting updates.");
                request.getRequestDispatcher("/WEB-INF/views/founder_profile.jsp").forward(request, response);
            } else {
                request.setAttribute("startup", startup);
                request.getRequestDispatcher("/WEB-INF/views/founder_submit_update.jsp").forward(request, response);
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

        Startup startup = startupDAO.findByFounderId(user.getId());

        if (path.equals("/founder/profile")) {
            handleSaveProfile(request, response, user, startup);
        } else if (path.equals("/founder/submit-update")) {
            handleSubmitUpdate(request, response, startup);
        }
    }

    private void handleSaveProfile(HttpServletRequest request, HttpServletResponse response, User user, Startup startup)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String domain = request.getParameter("domain");
        String description = request.getParameter("description");
        String stage = request.getParameter("stage");

        if (name == null || name.trim().isEmpty() ||
            domain == null || domain.trim().isEmpty() ||
            stage == null || stage.trim().isEmpty()) {
            request.setAttribute("error", "Name, Domain, and Stage are required fields.");
            request.setAttribute("startup", startup);
            request.getRequestDispatcher("/WEB-INF/views/founder_profile.jsp").forward(request, response);
            return;
        }

        if (startup == null) {
            startup = new Startup(name.trim(), domain.trim(), description.trim(), stage, user);
        } else {
            startup.setName(name.trim());
            startup.setDomain(domain.trim());
            startup.setDescription(description.trim());
            startup.setStage(stage);
        }

        startupDAO.save(startup);
        response.sendRedirect(request.getContextPath() + "/founder/dashboard");
    }

    private void handleSubmitUpdate(HttpServletRequest request, HttpServletResponse response, Startup startup)
            throws ServletException, IOException {
        if (startup == null) {
            response.sendRedirect(request.getContextPath() + "/founder/profile");
            return;
        }

        String title = request.getParameter("title");
        String updateText = request.getParameter("updateText");

        if (title == null || title.trim().isEmpty() || updateText == null || updateText.trim().isEmpty()) {
            request.setAttribute("error", "Title and details are required.");
            request.setAttribute("startup", startup);
            request.getRequestDispatcher("/WEB-INF/views/founder_submit_update.jsp").forward(request, response);
            return;
        }

        ProgressUpdate update = new ProgressUpdate(startup, title.trim(), updateText.trim(), LocalDateTime.now());
        progressUpdateDAO.save(update);

        response.sendRedirect(request.getContextPath() + "/founder/dashboard");
    }
}
