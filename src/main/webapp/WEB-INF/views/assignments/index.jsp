<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h1 class="h4 mb-1">Affectations Étudiants → Classes</h1>
        <div class="muted">Automatique (capacité) + Manuelle</div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-md-6">
        <div class="card rounded-4">
            <div class="card-body p-4">
                <h2 class="h6 mb-3">Affectation automatique</h2>
                <form method="post" action="${pageContext.request.contextPath}/assignments/auto" class="row g-2">
                    <div class="col-6">
                        <input class="form-control" name="filiere" placeholder="Filière (ex: Big Data)" required>
                    </div>
                    <div class="col-3">
                        <input class="form-control" type="number" min="1" max="12" name="semestre" placeholder="Sem" required>
                    </div>
                    <div class="col-3 d-grid">
                        <button class="btn btn-primary">Auto</button>
                    </div>
                </form>
                <div class="muted small mt-2">Répartit les étudiants non affectés selon capacité restante.</div>
            </div>
        </div>
    </div>

    <div class="col-md-6">
        <div class="card rounded-4">
            <div class="card-body p-4">
                <h2 class="h6 mb-3">Affectation manuelle</h2>
                <form method="post" action="${pageContext.request.contextPath}/assignments/manual" class="row g-2">
                    <div class="col-6">
                        <select class="form-select" name="studentId" required>
                            <option value="">Choisir étudiant</option>
                            <c:forEach var="s" items="${students}">
                                <option value="${s.id}">${s.matricule} — ${s.nom} ${s.prenom}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-6">
                        <select class="form-select" name="classGroupId" required>
                            <option value="">Choisir classe</option>
                            <c:forEach var="c" items="${classgroups}">
                                <option value="${c.id}">${c.code} — ${c.filiere} S${c.semestre}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-12 d-grid">
                        <button class="btn btn-outline-light">Affecter</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<div class="card rounded-4">
    <div class="card-body p-4">
        <h2 class="h6 mb-3">Liste des affectations</h2>
        <div class="table-responsive">
            <table class="table table-dark table-hover align-middle">
                <thead>
                <tr><th>#</th><th>Étudiant</th><th>Classe</th><th>Date</th><th class="text-end">Actions</th></tr>
                </thead>
                <tbody>
                <c:forEach var="a" items="${assignments}">
                    <tr>
                        <td>${a.id}</td>
                        <td><b>${a.student.matricule}</b> — ${a.student.nom} ${a.student.prenom}</td>
                        <td>${a.classGroup.code}</td>
                        <td>${a.assignedAt}</td>
                        <td class="text-end">
                            <form method="post" class="d-inline" action="${pageContext.request.contextPath}/assignments/delete?id=${a.id}"
                                  onsubmit="return confirm('Supprimer cette affectation ?');">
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
