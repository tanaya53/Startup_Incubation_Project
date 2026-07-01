<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Admin Dashboard - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row mb-4">
        <div class="col-12">
            <h1 class="h3 fw-bold mb-0">Admin Dashboard</h1>
            <p class="text-muted">Overview of the incubation system activities</p>
        </div>
    </div>

    <!-- Stats Section -->
    <div class="row g-4 mb-5">
        <div class="col-md-6 col-lg-6">
            <div class="card dashboard-stat-card border-start border-primary border-4 p-3">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-subtitle text-muted text-uppercase fw-semibold mb-1" style="font-size: 0.75rem;">Total Startups</h6>
                        <span class="card-title h2 fw-bold mb-0">${requestScope.totalStartups}</span>
                    </div>
                    <div>
                        <a href="${pageContext.request.contextPath}/admin/startups" class="btn btn-outline-primary btn-sm">Manage</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-lg-6">
            <div class="card dashboard-stat-card border-start border-success border-4 p-3">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-subtitle text-muted text-uppercase fw-semibold mb-1" style="font-size: 0.75rem;">Total Mentors</h6>
                        <span class="card-title h2 fw-bold mb-0">${requestScope.totalMentors}</span>
                    </div>
                    <div>
                        <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-success btn-sm">View Users</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Recent Updates Table -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center py-3">
                    <h5 class="mb-0 fw-bold">Recent Progress Updates</h5>
                    <span class="badge bg-primary">Latest Activity</span>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty requestScope.recentUpdates}">
                            <div class="p-4 text-center text-muted">
                                No progress updates submitted yet.
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="px-4">Startup</th>
                                            <th>Update Title</th>
                                            <th>Submission Date</th>
                                            <th class="text-end px-4">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="update" items="${requestScope.recentUpdates}">
                                            <tr>
                                                <td class="px-4">
                                                    <span class="fw-semibold">${update.startup.name}</span>
                                                    <br><small class="text-muted">${update.startup.domain}</small>
                                                </td>
                                                <td>
                                                    <span class="fw-medium">${update.title}</span>
                                                    <br><small class="text-muted text-truncate d-inline-block" style="max-width: 300px;">${update.updateText}</small>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${update.submissionDateAsDate}" pattern="MMM dd, yyyy - hh:mm a" />
                                                </td>
                                                <td class="text-end px-4">
                                                    <span class="badge ${update.feedback != null ? 'bg-success' : 'bg-warning'}">
                                                        ${update.feedback != null ? 'Feedback Provided' : 'Pending Review'}
                                                    </span>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
