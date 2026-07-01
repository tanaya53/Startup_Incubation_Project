<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Admin Dashboard - IgniteIncubator" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row mb-4">
        <div class="col-12">
            <h1 class="h3 fw-bold mb-0">Admin Dashboard</h1>
            <p class="text-muted">Overview of the incubation system activities</p>
        </div>
    </div>

    <!-- Stats Section (2 columns, border-start highlight, shadow-sm) -->
    <div class="row g-4 mb-4">
        <div class="col-md-6">
            <div class="card p-3 shadow-sm border-0 border-start border-primary border-4">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h5 class="text-uppercase text-muted fw-bold mb-1" style="font-size: 0.85rem; letter-spacing: 0.5px;">Total Startups</h5>
                        <span class="display-6 fw-bold mb-0 text-dark">${requestScope.totalStartups}</span>
                    </div>
                    <div>
                        <a href="${pageContext.request.contextPath}/admin/startups" class="btn btn-outline-primary btn-sm rounded-pill px-3">Manage</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card p-3 shadow-sm border-0 border-start border-success border-4">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h5 class="text-uppercase text-muted fw-bold mb-1" style="font-size: 0.85rem; letter-spacing: 0.5px;">Total Mentors</h5>
                        <span class="display-6 fw-bold mb-0 text-dark">${requestScope.totalMentors}</span>
                    </div>
                    <div>
                        <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-success btn-sm rounded-pill px-3">View Users</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Recent Updates Table (Full Width) -->
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center border-bottom">
                    <h5 class="mb-0 fw-bold text-dark">Recent Progress Updates</h5>
                    <span class="text-muted small fw-semibold">(Latest Activity)</span>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty requestScope.recentUpdates}">
                            <div class="p-5 text-center text-muted">
                                No progress updates submitted yet.
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="px-4" style="width: 200px;">Startup</th>
                                            <th style="width: 220px;">Update Title</th>
                                            <th>Progress Description</th>
                                            <th style="width: 180px;">Submission Date</th>
                                            <th class="text-end px-4" style="width: 140px;">Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="update" items="${requestScope.recentUpdates}">
                                            <tr>
                                                <td class="px-4">
                                                    <strong class="text-dark">${update.startup.name}</strong>
                                                    <br><span class="text-secondary small">${update.startup.domain}</span>
                                                </td>
                                                <td>
                                                    <span class="fw-semibold text-dark">${update.title}</span>
                                                </td>
                                                <td>
                                                    <div class="text-secondary small" style="white-space: pre-line; word-break: break-word; line-height: 1.5;">
                                                        ${update.updateText}
                                                    </div>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${update.submissionDateAsDate}" pattern="MMM dd, yyyy - hh:mm a" />
                                                </td>
                                                <td class="text-end px-4">
                                                    <strong class="${update.feedback != null ? 'text-success' : 'text-danger'}">
                                                        ${update.feedback != null ? 'Feedback Provided' : 'Pending Review'}
                                                    </strong>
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
