<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Login - IgniteIncubator" />
</jsp:include>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card p-4" style="width: 100%; max-width: 440px;">
        <div class="text-center mb-4">
            <h3 class="fw-bold"><span class="text-primary">Ignite</span>Incubator</h3>
            <p class="text-muted mb-1">Startup Incubation Management System</p>
            <div class="text-secondary small">Unified Login Portal</div>
        </div>

        <c:if test="${not empty requestScope.error}">
            <div class="alert alert-danger" role="alert">
                ${requestScope.error}
            </div>
        </c:if>

        <c:if test="${not empty requestScope.success}">
            <div class="alert alert-success" role="alert">
                ${requestScope.success}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="mb-3">
                <label for="username" class="form-label">Username</label>
                <input type="text" class="form-control" id="username" name="username" required placeholder="Username">
                <div class="form-text">Works for Admins, Mentors, and Founders.</div>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required placeholder="Password">
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2 mt-2">Sign In</button>
        </form>

        <div class="text-center mt-4 border-top pt-3">
            <p class="mb-1 text-muted">Are you a startup founder?</p>
            <a href="${pageContext.request.contextPath}/register" class="fw-medium text-decoration-none">Register Founder Account</a>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
