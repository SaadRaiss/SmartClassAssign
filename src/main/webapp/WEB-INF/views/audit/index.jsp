<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h1 class="h4 mb-1">Historique (MongoDB)</h1>
        <div class="muted">50 derniers événements (affectations / planning)</div>
    </div>
</div>

<div class="card rounded-4">
    <div class="card-body p-4">
        <div class="table-responsive">
            <table class="table table-dark table-hover align-middle">
                <thead>
                <tr><th>Date</th><th>Type</th><th>Acteur</th><th>Payload</th></tr>
                </thead>
                <tbody>
                <c:forEach var="e" items="${events}">
                    <tr>
                        <td><c:out value="${e.getString('ts')}"/></td>
                        <td><b><c:out value="${e.getString('type')}"/></b></td>
                        <td><c:out value="${e.getString('actor')}"/> (<c:out value="${e.getString('role')}"/>)</td>
                        <td><c:out value="${e.get('payload').toString()}"/></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
