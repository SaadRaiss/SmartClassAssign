<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="isEdit" value="${mode == 'edit'}"/>

<div class="d-flex align-items-center justify-content-between mb-3">
  <div>
    <h1 class="h4 mb-1">
      <c:choose>
        <c:when test="${isEdit}">Modifier un enseignant</c:when>
        <c:otherwise>Ajouter un enseignant</c:otherwise>
      </c:choose>
    </h1>
    <div class="muted">Informations administratives</div>
  </div>
  <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/teachers">← Retour</a>
</div>

<c:if test="${not empty requestScope.error}">
  <div class="alert alert-danger border-0">
    <c:out value="${requestScope.error}"/>
  </div>
</c:if>

<div class="card rounded-4">
  <div class="card-body p-4">
    <form method="post"
          action="${pageContext.request.contextPath}${isEdit ? '/teachers/update?id=' : '/teachers/create'}${isEdit ? teacher.id : ''}"
          class="needs-validation" novalidate>

      <div class="row g-3">
        <div class="col-12 col-md-4">
          <label class="form-label">Matricule</label>
          <input class="form-control" name="matricule" required value="${teacher.matricule}">
          <div class="invalid-feedback">Matricule obligatoire.</div>
        </div>

        <div class="col-12 col-md-4">
          <label class="form-label">Nom</label>
          <input class="form-control" name="nom" required value="${teacher.nom}">
          <div class="invalid-feedback">Nom obligatoire.</div>
        </div>

        <div class="col-12 col-md-4">
          <label class="form-label">Prénom</label>
          <input class="form-control" name="prenom" required value="${teacher.prenom}">
          <div class="invalid-feedback">Prénom obligatoire.</div>
        </div>

        <div class="col-12 col-md-6">
          <label class="form-label">Email</label>
          <input class="form-control" name="email" type="email" required value="${teacher.email}">
          <div class="invalid-feedback">Email valide obligatoire.</div>
        </div>

        <div class="col-12 col-md-6">
          <label class="form-label">Département</label>
          <input class="form-control" name="departement" required value="${teacher.departement}" placeholder="Ex: Informatique">
          <div class="invalid-feedback">Département obligatoire.</div>
        </div>
      </div>

      <hr class="my-4"/>

      <div class="d-flex gap-2">
        <button class="btn btn-primary" type="submit">
          <c:choose>
            <c:when test="${isEdit}">Enregistrer</c:when>
            <c:otherwise>Créer</c:otherwise>
          </c:choose>
        </button>
        <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/teachers">Annuler</a>
      </div>

    </form>
  </div>
</div>

<script>
  (() => {
    const forms = document.querySelectorAll('.needs-validation');
    Array.from(forms).forEach(form => {
      form.addEventListener('submit', event => {
        if (!form.checkValidity()) {
          event.preventDefault();
          event.stopPropagation();
        }
        form.classList.add('was-validated');
      }, false);
    });
  })();
</script>
