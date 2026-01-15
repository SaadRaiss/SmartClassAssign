<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="isEdit" value="${mode=='edit'}"/>

<div class="d-flex justify-content-between align-items-center mb-3">
  <div>
    <h1 class="h4 mb-1">${isEdit ? "Modifier une salle" : "Ajouter une salle"}</h1>
    <div class="muted">Informations salle</div>
  </div>
  <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/rooms">← Retour</a>
</div>

<c:if test="${not empty error}">
  <div class="alert alert-danger border-0"><c:out value="${error}"/></div>
</c:if>

<div class="card rounded-4">
  <div class="card-body p-4">
    <form method="post" action="${pageContext.request.contextPath}${isEdit?'/rooms/update?id=':'/rooms/create'}${isEdit?room.id:''}">
      <div class="row g-3">
        <div class="col-md-4">
          <label class="form-label">Code</label>
          <input class="form-control" name="code" required value="${room.code}" placeholder="Ex: B1-203">
        </div>
        <div class="col-md-4">
          <label class="form-label">Bâtiment</label>
          <select class="form-select" name="batiment" required>
            <option value="">-- Choisir un bâtiment --</option>
            <option value="Bâtiment A" ${room.batiment == 'Bâtiment A' ? 'selected' : ''}>Bâtiment A</option>
            <option value="Bâtiment B" ${room.batiment == 'Bâtiment B' ? 'selected' : ''}>Bâtiment B</option>
          </select>
        </div>
        <div class="col-md-4">
          <label class="form-label">Capacité</label>
          <input class="form-control" type="number" min="1" name="capacite" required value="${room.capacite}">
        </div>
      </div>

      <hr class="my-4">
      <button class="btn btn-primary">${isEdit ? "Enregistrer" : "Créer"}</button>
      <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/rooms">Annuler</a>
    </form>
  </div>
</div>
