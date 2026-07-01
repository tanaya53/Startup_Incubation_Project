<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Mentor Dashboard - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <!-- Mentor Profile Banner -->
    <div class="card mb-4 bg-light shadow-sm">
        <div class="card-body p-4">
            <div class="row align-items-center">
                <div class="col-auto">
                    <div class="bg-primary text-light rounded-circle d-flex align-items-center justify-content-center fw-bold" style="width: 64px; height: 64px; font-size: 1.5rem;">
                        M
                    </div>
                </div>
                <div class="col">
                    <h2 class="h4 fw-bold mb-1">${requestScope.mentor.user.fullName}</h2>
                    <p class="text-secondary mb-0">
                        Specialization: <span class="fw-semibold">${requestScope.mentor.specialization}</span> &bull; 
                        Experience: <span class="fw-semibold">${requestScope.mentor.experience} Years</span>
                    </p>
                </div>
            </div>
        </div>
    </div>

    <!-- Assigned Startups Section -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header py-3">
                    <h5 class="mb-0 fw-bold">Assigned Incubated Startups</h5>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty requestScope.assignedStartups}">
                            <div class="p-5 text-center text-muted">
                                <p class="mb-0">You are not assigned to any startups at the moment.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="px-4">Startup Name</th>
                                            <th>Domain</th>
                                            <th>Incubation Stage</th>
                                            <th>Founder</th>
                                            <th class="text-end px-4">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="s" items="${requestScope.assignedStartups}">
                                            <tr>
                                                <td class="px-4">
                                                    <span class="fw-bold text-primary">${s.name}</span>
                                                    <br><small class="text-muted d-block text-truncate" style="max-width: 320px;">${s.description}</small>
                                                </td>
                                                <td><span class="badge bg-secondary">${s.domain}</span></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${s.stage == 'IDEA'}">
                                                            <span class="badge bg-info text-dark">IDEA</span>
                                                        </c:when>
                                                        <c:when test="${s.stage == 'PROTOTYPE'}">
                                                            <span class="badge bg-warning text-dark">PROTOTYPE</span>
                                                        </c:when>
                                                        <c:when test="${s.stage == 'MVP'}">
                                                            <span class="badge bg-success">MVP</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">${s.stage}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <span class="fw-semibold">${s.founder.fullName}</span>
                                                    <br><small class="text-muted">${s.founder.email}</small>
                                                </td>
                                                <td class="text-end px-4">
                                                    <a href="${pageContext.request.contextPath}/mentor/startup-details?startupId=${s.id}" class="btn btn-sm btn-primary">Review Progress</a>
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
