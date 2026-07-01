<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Login - Incubator System" />
</jsp:include>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card p-4" style="width: 100%; max-width: 420px;">
        <div class="text-center mb-4">
            <h3 class="fw-bold"><span class="text-primary">Mini</span>Incubator</h3>
            <p class="text-muted">Startup Incubation Management System</p>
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
                <input type="text" class="form-control" id="username" name="username" required placeholder="e.g. founder1 or admin">
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required placeholder="••••••••">
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2 mt-2">Sign In</button>
        </form>

        <div class="text-center mt-4 border-top pt-3">
            <p class="mb-0 text-muted">Are you a startup founder?</p>
            <a href="${pageContext.request.contextPath}/register" class="fw-medium text-decoration-none">Register Startup Founder Account</a>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
