package com.incubation.filter;

import com.incubation.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class SecurityFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String contextPath = httpRequest.getContextPath();
        String uri = httpRequest.getRequestURI().substring(contextPath.length());

        // Allow static resources, login, registration, and logout without authentication
        if (uri.startsWith("/static/") || uri.equals("/login") || uri.equals("/register") || uri.equals("/logout") || uri.equals("/index.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            // Redirect to login page
            httpResponse.sendRedirect(contextPath + "/login");
            return;
        }

        // Role-based authorization check
        if (uri.startsWith("/admin/") && !user.getRole().equals("ADMIN")) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Admin role required.");
            return;
        }

        if (uri.startsWith("/founder/") && !user.getRole().equals("FOUNDER")) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Founder role required.");
            return;
        }

        if (uri.startsWith("/mentor/") && !user.getRole().equals("MENTOR")) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Mentor role required.");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
