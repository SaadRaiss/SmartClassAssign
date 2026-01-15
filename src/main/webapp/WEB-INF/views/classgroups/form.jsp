<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="isEdit" value="${mode=='edit'}"/>

<div class="d-flex justify-content-between align-items-center mb-3">
  <div>
    <h1 class="h4 mb-1">${isEdit ? "Modifier une classe" : "Ajouter une classe"}</h1>
    <div class="muted">Groupe d’étudiants</div>
  </div>
  <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/classgroups">← Retour</a>
</div>

<div class="card rounded-4">
  <div class="card-body p-4">
    <form method="post" action="${pageContext.request.contextPath}${isEdit?'/classgroups/update?id=':'/classgroups/create'}${isEdit?classgroup.id:''}">
      <div class="row g-3">
        <div class="col-md-4">
          <label class="form-label">Code</label>
          <input class="form-control" name="code" required value="${classgroup.code}" placeholder="Ex: BD-S4-A">
        </div>
        <div class="col-md-4">
          <label class="form-label">Filière</label>
          <input class="form-control" name="filiere" required value="${classgroup.filiere}" placeholder="Ex: Big Data">
        </div>
        <div class="col-md-2">
          <label class="form-label">Semestre</label>
          <input class="form-control" type="number" min="1" max="12" name="semestre" required value="${classgroup.semestre}">
        </div>
        <div class="col-md-2">
          <label class="form-label">Capacité</label>
          <input class="form-control" type="number" min="1" name="capacite" required value="${classgroup.capacite}">
        </div>
      </div>

      <hr class="my-4">
      <button class="btn btn-primary">${isEdit ? "Enregistrer" : "Créer"}</button>
      <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/classgroups">Annuler</a>
    </form>
  </div>
</div>
