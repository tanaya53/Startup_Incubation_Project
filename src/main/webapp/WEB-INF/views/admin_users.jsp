<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Manage Users - IgniteIncubator" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row mb-4">
        <div class="col-12">
            <h2 class="fw-bold mb-1">System Users & Mentors</h2>
            <p class="text-secondary">View system users and create new mentor accounts.</p>
        </div>
    </div>

    <!-- Alert Messages -->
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

    <div class="row g-4 mb-4">
        <!-- Add Mentor Form Column -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white py-3 border-bottom">
                    <h5 class="mb-0 fw-bold text-dark">Add New Mentor</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/users" method="post">
                        <div class="mb-3">
                            <label for="fullName" class="form-label small fw-semibold">Full Name</label>
                            <input type="text" class="form-control form-control-sm" id="fullName" name="fullName" required placeholder="Full Name">
                        </div>
                        <div class="mb-3">
                            <label for="email" class="form-label small fw-semibold">Email</label>
                            <input type="email" class="form-control form-control-sm" id="email" name="email" required placeholder="Email Address">
                        </div>
                        <div class="mb-3">
                            <label for="username" class="form-label small fw-semibold">Username</label>
                            <input type="text" class="form-control form-control-sm" id="username" name="username" required placeholder="Username">
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label small fw-semibold">Password</label>
                            <input type="password" class="form-control form-control-sm" id="password" name="password" required placeholder="Password">
                        </div>
                        <div class="mb-3">
                            <label for="specialization" class="form-label small fw-semibold">Specialization</label>
                            <input type="text" class="form-control form-control-sm" id="specialization" name="specialization" required placeholder="e.g. AI/ML, SaaS">
                        </div>
                        <div class="mb-3">
                            <label for="experience" class="form-label small fw-semibold">Experience (Years)</label>
                            <input type="number" class="form-control form-control-sm" id="experience" name="experience" min="0" required placeholder="e.g. 5">
                        </div>
                        <button type="submit" class="btn btn-sm btn-primary w-100">Add Mentor Account</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Users List Table Column -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white py-3 border-bottom">
                    <h5 class="mb-0 fw-bold text-dark">All Registered Users</h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped align-middle mb-0" style="font-size: 0.9rem;">
                            <thead class="table-light">
                                <tr>
                                    <th class="text-center" style="width: 60px;">ID</th>
                                    <th>Full Name</th>
                                    <th>Username</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="u" items="${requestScope.usersList}">
                                    <tr>
                                        <td class="text-center text-secondary font-monospace">${u.id}</td>
                                        <td>
                                            <strong>${u.fullName}</strong>
                                        </td>
                                        <td><code>${u.username}</code></td>
                                        <td>${u.email}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${u.role == 'ADMIN'}">
                                                    <strong class="text-danger">ADMIN</strong>
                                                </c:when>
                                                <c:when test="${u.role == 'MENTOR'}">
                                                    <strong class="text-success">MENTOR</strong>
                                                </c:when>
                                                <c:when test="${u.role == 'FOUNDER'}">
                                                    <strong class="text-primary">FOUNDER</strong>
                                                </c:when>
                                                <c:otherwise>
                                                    <strong class="text-secondary">${u.role}</strong>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
