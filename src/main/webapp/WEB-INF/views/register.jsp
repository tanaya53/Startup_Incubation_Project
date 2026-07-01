<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Register Founder - IgniteIncubator" />
</jsp:include>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 85vh;">
    <div class="card p-4 my-4" style="width: 100%; max-width: 480px;">
        <div class="text-center mb-4">
            <h3 class="fw-bold"><span class="text-primary">Ignite</span>Incubator</h3>
            <p class="text-muted">Create a founder account to incubate your startup</p>
        </div>

        <c:if test="${not empty requestScope.error}">
            <div class="alert alert-danger" role="alert">
                ${requestScope.error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="mb-3">
                <label for="fullName" class="form-label">Full Name</label>
                <input type="text" class="form-control" id="fullName" name="fullName" required placeholder="Full Name">
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" class="form-control" id="email" name="email" required placeholder="Email Address">
            </div>
            <div class="mb-3">
                <label for="username" class="form-label">Username</label>
                <input type="text" class="form-control" id="username" name="username" required placeholder="Username">
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required placeholder="Password">
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2 mt-2">Register Founder</button>
        </form>

        <div class="text-center mt-4 border-top pt-3">
            <p class="mb-0 text-muted">Already have an account?</p>
            <a href="${pageContext.request.contextPath}/login" class="fw-medium text-decoration-none">Sign In instead</a>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
