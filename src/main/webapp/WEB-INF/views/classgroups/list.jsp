<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="d-flex justify-content-between align-items-center mb-3">
  <div>
    <h1 class="h4 mb-1">Classes (Groupes)</h1>
    <div class="muted">Capacité + filière + semestre</div>
  </div>
  <a class="btn btn-primary" href="${pageContext.request.contextPath}/classgroups/new">+ Ajouter</a>
</div>

<div class="card rounded-4">
  <div class="card-body p-4">
    <div class="table-responsive">
      <table class="table table-dark table-hover align-middle">
        <thead>
        <tr><th>#</th><th>Code</th><th>Filière</th><th>Sem</th><th>Capacité</th><th class="text-end">Actions</th></tr>
        </thead>
        <tbody>
        <c:forEach var="c" items="${classgroups}">
          <tr>
            <td>${c.id}</td>
            <td><b>${c.code}</b></td>
            <td>${c.filiere}</td>
            <td>${c.semestre}</td>
            <td>${c.capacite}</td>
            <td class="text-end">
              <a class="btn btn-sm btn-outline-light" href="${pageContext.request.contextPath}/classgroups/edit?id=${c.id}">Modifier</a>
              <form class="d-inline" method="post" action="${pageContext.request.contextPath}/classgroups/delete?id=${c.id}"
                    onsubmit="return confirm('Supprimer cette classe ?');">
                <button class="btn btn-sm btn-outline-danger">Supprimer</button>
              </form>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>
