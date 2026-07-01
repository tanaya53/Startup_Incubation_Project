<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Manage Users - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row mb-4">
        <div class="col-12">
            <h1 class="h3 fw-bold mb-0">System Users</h1>
            <p class="text-muted">List of all registered users in the Startup Incubation Management System</p>
        </div>
    </div>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header py-3">
                    <h5 class="mb-0 fw-bold">All Registered Users</h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="px-4">ID</th>
                                    <th>Full Name</th>
                                    <th>Username</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="u" items="${requestScope.usersList}">
                                    <tr>
                                        <td class="px-4 text-muted">${u.id}</td>
                                        <td>
                                            <span class="fw-semibold">${u.fullName}</span>
                                        </td>
                                        <td><code>${u.username}</code></td>
                                        <td>${u.email}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${u.role == 'ADMIN'}">
                                                    <span class="badge bg-danger">ADMIN</span>
                                                </c:when>
                                                <c:when test="${u.role == 'MENTOR'}">
                                                    <span class="badge bg-success">MENTOR</span>
                                                </c:when>
                                                <c:when test="${u.role == 'FOUNDER'}">
                                                    <span class="badge bg-primary">FOUNDER</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-secondary">${u.role}</span>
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
