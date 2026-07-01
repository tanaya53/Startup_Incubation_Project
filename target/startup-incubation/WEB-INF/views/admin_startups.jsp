<jsp:include page="common/header.jsp">
    <jsp:param name="title" value="Manage Startups - Incubator System" />
</jsp:include>
<jsp:include page="common/navbar.jsp" />

<div class="main-content container">
    <div class="row mb-4">
        <div class="col-12">
            <h1 class="h3 fw-bold mb-0">Manage Startups</h1>
            <p class="text-muted">Review startup profiles and assign mentors to guide them</p>
        </div>
    </div>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header py-3">
                    <h5 class="mb-0 fw-bold">All Incubated Startups</h5>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty requestScope.startupsList}">
                            <div class="p-5 text-center text-muted">
                                <p class="mb-0">No startups registered in the system yet.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="px-4">Startup Info</th>
                                            <th>Founder</th>
                                            <th>Current Stage</th>
                                            <th>Assigned Mentor</th>
                                            <th class="px-4" style="width: 320px;">Assign / Change Mentor</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="s" items="${requestScope.startupsList}">
                                            <tr>
                                                <td class="px-4">
                                                    <span class="fw-bold text-dark" style="font-size: 1.05rem;">${s.name}</span>
                                                    <br><span class="badge bg-secondary mb-1">${s.domain}</span>
                                                    <br><small class="text-muted d-block text-truncate" style="max-width: 250px;" title="${s.description}">${s.description}</small>
                                                </td>
                                                <td>
                                                    <span class="fw-semibold">${s.founder.fullName}</span>
                                                    <br><small class="text-muted">${s.founder.email}</small>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${s.stage == 'IDEA'}">
                                                            <span class="badge bg-info text-dark">IDEA STAGE</span>
                                                        </c:when>
                                                        <c:when test="${s.stage == 'PROTOTYPE'}">
                                                            <span class="badge bg-warning text-dark">PROTOTYPE</span>
                                                        </c:when>
                                                        <c:when test="${s.stage == 'MVP'}">
                                                            <span class="badge bg-success">MVP LAUNCHED</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">${s.stage}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${s.mentor != null}">
                                                            <span class="fw-semibold text-success">${s.mentor.user.fullName}</span>
                                                            <br><small class="text-muted">${s.mentor.specialization}</small>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-danger fw-semibold">Unassigned</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="px-4">
                                                    <form action="${pageContext.request.contextPath}/admin/assign-mentor" method="post" class="row g-2 align-items-center">
                                                        <input type="hidden" name="startupId" value="${s.id}">
                                                        <div class="col-8">
                                                            <select name="mentorId" class="form-select form-select-sm" required>
                                                                <option value="unassigned" ${s.mentor == null ? 'selected' : ''}>-- Unassigned --</option>
                                                                <c:forEach var="m" items="${requestScope.mentorsList}">
                                                                    <option value="${m.id}" ${s.mentor != null && s.mentor.id == m.id ? 'selected' : ''}>
                                                                        ${m.user.fullName} (${m.specialization})
                                                                    </option>
                                                                </c:forEach>
                                                            </select>
                                                        </div>
                                                        <div class="col-4">
                                                            <button type="submit" class="btn btn-sm btn-primary w-100">Save</button>
                                                        </div>
                                                    </form>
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
