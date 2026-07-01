<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Startup Profile - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card p-4">
                <div class="border-bottom pb-3 mb-4">
                    <h3 class="fw-bold mb-1">
                        <c:choose>
                            <c:when test="${requestScope.startup != null}">Edit Startup Profile</c:when>
                            <c:otherwise>Create Startup Profile</c:otherwise>
                        </c:choose>
                    </h3>
                    <p class="text-muted">Enter accurate information about your startup project for mentors to review.</p>
                </div>

                <c:if test="${not empty requestScope.error}">
                    <div class="alert alert-danger" role="alert">
                        ${requestScope.error}
                    </div>
                </c:if>
                <c:if test="${not empty requestScope.info}">
                    <div class="alert alert-info" role="alert">
                        ${requestScope.info}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/founder/profile" method="post">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="name" class="form-label fw-medium">Startup Name</label>
                            <input type="text" class="form-control" id="name" name="name" 
                                   value="${requestScope.startup != null ? requestScope.startup.name : ''}" 
                                   required placeholder="e.g. Quantum Tech">
                        </div>
                        <div class="col-md-6">
                            <label for="domain" class="form-label fw-medium">Domain</label>
                            <input type="text" class="form-control" id="domain" name="domain" 
                                   value="${requestScope.startup != null ? requestScope.startup.domain : ''}" 
                                   required placeholder="e.g. HealthTech, FinTech, SaaS">
                        </div>
                        <div class="col-12">
                            <label for="stage" class="form-label fw-medium">Current Stage</label>
                            <select class="form-select" id="stage" name="stage" required>
                                <option value="" disabled ${requestScope.startup == null ? 'selected' : ''}>Choose incubation stage...</option>
                                <option value="IDEA" ${requestScope.startup != null && requestScope.startup.stage == 'IDEA' ? 'selected' : ''}>Idea Stage (Conceptualization & Research)</option>
                                <option value="PROTOTYPE" ${requestScope.startup != null && requestScope.startup.stage == 'PROTOTYPE' ? 'selected' : ''}>Prototype Stage (MVP in development)</option>
                                <option value="MVP" ${requestScope.startup != null && requestScope.startup.stage == 'MVP' ? 'selected' : ''}>MVP Stage (Launched, gathering user metrics)</option>
                            </select>
                        </div>
                        <div class="col-12">
                            <label for="description" class="form-label fw-medium">Description</label>
                            <textarea class="form-control" id="description" name="description" rows="5" 
                                      placeholder="Provide a detailed elevator pitch for your startup...">${requestScope.startup != null ? requestScope.startup.description : ''}</textarea>
                        </div>
                        <div class="col-12 mt-4 pt-3 border-top d-flex justify-content-end">
                            <a href="${pageContext.request.contextPath}/founder/dashboard" class="btn btn-outline-secondary me-2">Cancel</a>
                            <button type="submit" class="btn btn-primary px-4">
                                <c:choose>
                                    <c:when test="${requestScope.startup != null}">Save Changes</c:when>
                                    <c:otherwise>Create Profile</c:otherwise>
                                </c:choose>
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
