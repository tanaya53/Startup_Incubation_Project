<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Startup Progress - IgniteIncubator" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <!-- Back Navigation -->
    <div class="row mb-3">
        <div class="col-12">
            <a href="${pageContext.request.contextPath}/mentor/dashboard" class="btn btn-sm btn-outline-secondary">
                &larr; Back to Dashboard
            </a>
        </div>
    </div>

    <!-- Startup Header Summary -->
    <div class="card mb-4 border-0 bg-white">
        <div class="card-body p-4">
            <div class="d-flex justify-content-between align-items-start border-bottom pb-3 mb-3">
                <div>
                    <h2 class="fw-bold mb-1">${requestScope.startup.name}</h2>
                    <small class="text-secondary fw-semibold d-block mb-2">Domain: ${requestScope.startup.domain}</small>
                </div>
                <strong class="text-success">${requestScope.startup.stage} STAGE</strong>
            </div>
            <p class="text-secondary" style="line-height: 1.6;">${requestScope.startup.description}</p>
            
            <div class="mt-4 pt-3 border-top row">
                <div class="col-md-6 col-lg-4">
                    <small class="text-muted text-uppercase d-block fw-bold" style="font-size: 0.7rem;">Founder</small>
                    <span class="fw-semibold text-dark">${requestScope.startup.founder.fullName}</span>
                </div>
                <div class="col-md-6 col-lg-4">
                    <small class="text-muted text-uppercase d-block fw-bold" style="font-size: 0.7rem;">Email</small>
                    <a href="mailto:${requestScope.startup.founder.email}" class="text-decoration-none">${requestScope.startup.founder.email}</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Progress Updates and Review Form -->
    <div class="row">
        <div class="col-12 col-lg-12">
            <div class="card">
                <div class="card-header py-3">
                    <h5 class="mb-0 fw-bold">Progress Updates & Feedback Log</h5>
                </div>
                <div class="card-body p-4">
                    <c:choose>
                        <c:when test="${empty requestScope.progressUpdates}">
                            <div class="text-center py-5 text-muted">
                                <p class="mb-0">The founder has not submitted any progress updates yet.</p>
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
                                    <div class="bg-light p-3 rounded border-start border-primary border-3">
                                        <c:choose>
                                            <c:when test="${up.feedback != null}">
                                                <div class="d-flex justify-content-between align-items-center mb-2">
                                                    <span class="small fw-bold text-success text-uppercase">Your Feedback</span>
                                                    <small class="text-muted">
                                                        <fmt:formatDate value="${up.feedback.feedbackDateAsDate}" pattern="MMM dd, yyyy - hh:mm a" />
                                                    </small>
                                                </div>
                                                <p class="mb-3 text-dark small" style="white-space: pre-line;">${up.feedback.feedbackText}</p>
                                                
                                                <!-- Edit Form Trigger -->
                                                <button class="btn btn-sm btn-outline-secondary" type="button" data-bs-toggle="collapse" data-bs-target="#editForm-${up.id}" aria-expanded="false" aria-controls="editForm-${up.id}">
                                                    Edit Feedback
                                                </button>
                                                
                                                <div class="collapse mt-3" id="editForm-${up.id}">
                                                    <form action="${pageContext.request.contextPath}/mentor/add-feedback" method="post">
                                                        <input type="hidden" name="updateId" value="${up.id}">
                                                        <div class="mb-2">
                                                            <textarea name="feedbackText" class="form-control form-control-sm" rows="3" required placeholder="Edit your feedback here...">${up.feedback.feedbackText}</textarea>
                                                        </div>
                                                        <button type="submit" class="btn btn-sm btn-primary">Update</button>
                                                    </form>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="mb-2">
                                                    <span class="small fw-bold text-warning text-uppercase d-block mb-2">Leave Feedback</span>
                                                    <form action="${pageContext.request.contextPath}/mentor/add-feedback" method="post">
                                                        <input type="hidden" name="updateId" value="${up.id}">
                                                        <div class="mb-2">
                                                            <textarea name="feedbackText" class="form-control form-control-sm" rows="3" required placeholder="Type constructive feedback, suggestions or questions..."></textarea>
                                                        </div>
                                                        <button type="submit" class="btn btn-sm btn-success">Submit Feedback</button>
                                                    </form>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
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
