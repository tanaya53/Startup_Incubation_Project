<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Founder Dashboard - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row g-4 mb-4">
        <!-- Startup Profile Card -->
        <div class="col-lg-8">
            <div class="card h-100">
                <div class="card-header d-flex justify-content-between align-items-center py-3">
                    <h4 class="mb-0 fw-bold">${requestScope.startup.name}</h4>
                    <span class="badge bg-primary px-3 py-2">${requestScope.startup.stage} STAGE</span>
                </div>
                <div class="card-body">
                    <h6 class="text-uppercase text-muted fw-bold" style="font-size: 0.8rem; letter-spacing: 0.5px;">Domain</h6>
                    <p class="fs-5 fw-medium text-dark">${requestScope.startup.domain}</p>
                    
                    <h6 class="text-uppercase text-muted fw-bold mt-4" style="font-size: 0.8rem; letter-spacing: 0.5px;">Description</h6>
                    <p class="text-secondary" style="line-height: 1.6;">${requestScope.startup.description}</p>
                    
                    <div class="mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/founder/profile" class="btn btn-sm btn-outline-secondary">Edit Startup Details</a>
                        <a href="${pageContext.request.contextPath}/founder/submit-update" class="btn btn-sm btn-primary ms-2">Submit Progress Update</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Assigned Mentor Card -->
        <div class="col-lg-4">
            <div class="card h-100">
                <div class="card-header py-3">
                    <h5 class="mb-0 fw-bold">Assigned Mentor</h5>
                </div>
                <div class="card-body d-flex flex-column justify-content-center">
                    <c:choose>
                        <c:when test="${requestScope.startup.mentor != null}">
                            <div class="text-center py-2">
                                <div class="bg-light rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 72px; height: 72px;">
                                    <span class="fs-2 text-primary fw-bold">${fn:substring(requestScope.startup.mentor.user.fullName, 0, 1)}</span>
                                </div>
                                <h5 class="fw-bold mb-1">${requestScope.startup.mentor.user.fullName}</h5>
                                <p class="text-muted mb-3">${requestScope.startup.mentor.user.email}</p>
                                
                                <div class="text-start bg-light p-3 rounded">
                                    <div class="mb-2">
                                        <small class="text-muted text-uppercase d-block fw-bold" style="font-size: 0.7rem;">Specialization</small>
                                        <span class="fw-medium">${requestScope.startup.mentor.specialization}</span>
                                    </div>
                                    <div>
                                        <small class="text-muted text-uppercase d-block fw-bold" style="font-size: 0.7rem;">Experience</small>
                                        <span class="fw-medium">${requestScope.startup.mentor.experience} Years</span>
                                    </div>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-4 text-muted">
                                <div class="mb-3 text-warning">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" fill="currentColor" class="bi bi-person-x-fill" viewBox="0 0 16 16">
                                      <path fill-rule="evenodd" d="M1 14s-1 0-1-1 1-4 6-4 6 3 6 4-1 1-1 1H1zm5-6a3 3 0 1 0 0-6 3 3 0 0 0 0 6zm6.146-2.854a.5.5 0 1 1 .708-.708L14 5.293l1.146-1.147a.5.5 0 0 1 .708.708L14.707 6l1.147 1.146a.5.5 0 0 1-.708.708L14 6.707l-1.146 1.147a.5.5 0 0 1-.708-.708L13.293 6l-1.147-1.146z"/>
                                    </svg>
                                </div>
                                <h6 class="fw-bold mb-1">Mentor Pending</h6>
                                <p class="small">The administrator has not assigned a mentor to your startup yet.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Progress Updates Timeline -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header py-3">
                    <h5 class="mb-0 fw-bold">Progress Timeline & Mentor Feedback</h5>
                </div>
                <div class="card-body p-4">
                    <c:choose>
                        <c:when test="${empty requestScope.progressUpdates}">
                            <div class="text-center py-5 text-muted">
                                <p class="mb-2">No progress updates submitted yet.</p>
                                <a href="${pageContext.request.contextPath}/founder/submit-update" class="btn btn-sm btn-primary">Submit First Update</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="up" items="${requestScope.progressUpdates}" varStatus="status">
                                <div class="pb-4 ${!status.last ? 'border-bottom mb-4' : ''}">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <h5 class="fw-bold text-dark mb-0">${up.title}</h5>
                                        <small class="text-muted">
                                            <fmt:formatDate value="${up.submissionDateAsDate}" pattern="MMMM dd, yyyy - hh:mm a" />
                                        </small>
                                    </div>
                                    <p class="text-secondary mb-3" style="white-space: pre-line; line-height: 1.6;">${up.updateText}</p>

                                    <!-- Feedback Section -->
                                    <c:choose>
                                        <c:when test="${up.feedback != null}">
                                            <div class="card bg-light border-0 shadow-none mt-2">
                                                <div class="card-body p-3">
                                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                                        <span class="small fw-bold text-success text-uppercase">
                                                            Feedback from ${up.feedback.mentor.user.fullName}
                                                        </span>
                                                        <small class="text-muted">
                                                            <fmt:formatDate value="${up.feedback.feedbackDateAsDate}" pattern="MMM dd, yyyy - hh:mm a" />
                                                        </small>
                                                    </div>
                                                    <p class="mb-0 text-dark small" style="white-space: pre-line;">${up.feedback.feedbackText}</p>
                                                </div>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="text-muted small mt-2">
                                                <span class="badge bg-warning text-dark">Awaiting Mentor Feedback</span>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
