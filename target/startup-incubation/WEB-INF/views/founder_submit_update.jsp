<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Submit Update - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card p-4">
                <div class="border-bottom pb-3 mb-4">
                    <h3 class="fw-bold mb-1">Submit Progress Update</h3>
                    <p class="text-muted">Report on achievements, milestones met, or blockers encountered to receive mentor feedback.</p>
                </div>

                <c:if test="${not empty requestScope.error}">
                    <div class="alert alert-danger" role="alert">
                        ${requestScope.error}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/founder/submit-update" method="post">
                    <div class="mb-3">
                        <label for="title" class="form-label fw-medium">Update Title / Milestone</label>
                        <input type="text" class="form-control" id="title" name="title" required 
                               placeholder="e.g. Completed wireframing, Launched landing page, Hired first developer">
                    </div>
                    <div class="mb-3">
                        <label for="updateText" class="form-label fw-medium">Detailed Progress / Work Done</label>
                        <textarea class="form-control" id="updateText" name="updateText" rows="6" required 
                                  placeholder="Describe the details of your progress, challenges solved, what you plan to work on next, and where you need mentor input."></textarea>
                    </div>
                    
                    <div class="mt-4 pt-3 border-top d-flex justify-content-end">
                        <a href="${pageContext.request.contextPath}/founder/dashboard" class="btn btn-outline-secondary me-2">Cancel</a>
                        <button type="submit" class="btn btn-primary px-4">Submit Update</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
