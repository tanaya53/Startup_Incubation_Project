<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="#">
            <span class="text-primary">Mini</span>Incubator
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <c:choose>
                    <c:when test="${sessionScope.user.role == 'ADMIN'}">
                        <li class="nav-item">
                            <a class="nav-link ${requestScope['javax.servlet.forward.servlet_path'] == '/admin/dashboard' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${requestScope['javax.servlet.forward.servlet_path'] == '/admin/startups' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/startups">Manage Startups</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${requestScope['javax.servlet.forward.servlet_path'] == '/admin/users' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/users">View Users</a>
                        </li>
                    </c:when>
                    <c:when test="${sessionScope.user.role == 'FOUNDER'}">
                        <li class="nav-item">
                            <a class="nav-link ${requestScope['javax.servlet.forward.servlet_path'] == '/founder/dashboard' ? 'active' : ''}" href="${pageContext.request.contextPath}/founder/dashboard">Dashboard</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${requestScope['javax.servlet.forward.servlet_path'] == '/founder/profile' ? 'active' : ''}" href="${pageContext.request.contextPath}/founder/profile">Startup Profile</a>
                        </li>
                    </c:when>
                    <c:when test="${sessionScope.user.role == 'MENTOR'}">
                        <li class="nav-item">
                            <a class="nav-link ${requestScope['javax.servlet.forward.servlet_path'] == '/mentor/dashboard' ? 'active' : ''}" href="${pageContext.request.contextPath}/mentor/dashboard">Dashboard</a>
                        </li>
                    </c:when>
                </c:choose>
            </ul>
            <div class="d-flex align-items-center">
                <span class="text-light me-3">
                    Welcome, <strong>${sessionScope.user.fullName}</strong> 
                    <span class="badge bg-secondary ms-1">${sessionScope.user.role}</span>
                </span>
                <a class="btn btn-outline-danger btn-sm" href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </div>
    </div>
</nav>
