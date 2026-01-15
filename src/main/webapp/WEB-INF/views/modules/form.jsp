<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="isEdit" value="${mode == 'edit'}"/>

<style>
    .form-page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
    }

    .form-page-header h1 {
        font-family: 'Playfair Display', serif;
        color: var(--text-accent);
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }

    .form-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 20px;
        overflow: hidden;
    }

    .form-card-header {
        background: linear-gradient(135deg, rgba(201, 162, 39, 0.1), transparent);
        padding: 1.5rem;
        border-bottom: 1px solid var(--border-color);
    }

    .form-card-header h2 {
        color: var(--text-accent);
        font-size: 1.1rem;
        margin: 0;
    }

    .form-card-body {
        padding: 2rem;
    }

    .form-section-title {
        color: var(--text-secondary);
        font-size: 0.85rem;
        text-transform: uppercase;
        letter-spacing: 1px;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .form-section-title::after {
        content: '';
        flex: 1;
        height: 1px;
        background: var(--border-color);
        margin-left: 1rem;
    }

    .form-actions {
        display: flex;
        gap: 1rem;
        padding-top: 1.5rem;
        border-top: 1px solid var(--border-color);
        margin-top: 1.5rem;
    }
</style>

<div class="form-page-header">
    <div>
        <h1>
            <i class="bi ${isEdit ? 'bi-pencil-square' : 'bi-journal-plus'}"></i>
            ${isEdit ? "Modifier le Module" : "Nouveau Module"}
        </h1>
        <p class="text-secondary">${isEdit ? "Modifiez les informations du module" : "Créez un nouveau module de cours"}</p>
    </div>
    <a class="btn btn-uni-secondary" href="${pageContext.request.contextPath}/modules">
        <i class="bi bi-arrow-left me-1"></i> Retour
    </a>
</div>

<c:if test="${not empty requestScope.error}">
    <div class="alert alert-danger border-0 rounded-3 mb-4">
        <i class="bi bi-exclamation-triangle me-2"></i>
        <c:out value="${requestScope.error}"/>
    </div>
</c:if>

<div class="form-card">
    <div class="form-card-header">
        <h2><i class="bi bi-book me-2"></i> Informations du Module</h2>
    </div>

    <div class="form-card-body">
        <form method="post"
              action="${pageContext.request.contextPath}${isEdit ? '/modules/update?id=' : '/modules/create'}${isEdit ? module.id : ''}"
              class="needs-validation" novalidate>

            <!-- Identification -->
            <div class="mb-4">
                <div class="form-section-title"><i class="bi bi-tag"></i> Identification</div>
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">Code du module <span class="text-danger">*</span></label>
                        <input class="form-control" name="code" required value="${module.code}" placeholder="Ex: AI101, BD201">
                    </div>
                    <div class="col-md-8">
                        <label class="form-label">Intitulé <span class="text-danger">*</span></label>
                        <input class="form-control" name="intitule" required value="${module.intitule}" placeholder="Ex: Introduction au Machine Learning">
                    </div>
                </div>
            </div>

            <!-- Classification -->
            <div class="mb-4">
                <div class="form-section-title"><i class="bi bi-diagram-3"></i> Classification</div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Filière <span class="text-danger">*</span></label>
                        <select class="form-select" name="filiere" required>
                            <option value="">-- Sélectionner une filière --</option>
                            <option value="AI" ${module.filiere == 'AI' ? 'selected' : ''}>🤖 Intelligence Artificielle (AI)</option>
                            <option value="BigData" ${module.filiere == 'BigData' ? 'selected' : ''}>📊 Big Data & Analytics</option>
                            <option value="Web" ${module.filiere == 'Web' ? 'selected' : ''}>🌐 Développement Web</option>
                            <option value="Robotique" ${module.filiere == 'Robotique' ? 'selected' : ''}>🔧 Robotique</option>
                            <option value="Cyber" ${module.filiere == 'Cyber' ? 'selected' : ''}>🔒 Cybersécurité</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Semestre <span class="text-danger">*</span></label>
                        <select class="form-select" name="semestre" required>
                            <option value="">-- Semestre --</option>
                            <option value="1" ${module.semestre == 1 ? 'selected' : ''}>Semestre 1</option>
                            <option value="2" ${module.semestre == 2 ? 'selected' : ''}>Semestre 2</option>
                            <option value="3" ${module.semestre == 3 ? 'selected' : ''}>Semestre 3</option>
                            <option value="4" ${module.semestre == 4 ? 'selected' : ''}>Semestre 4</option>
                            <option value="5" ${module.semestre == 5 ? 'selected' : ''}>Semestre 5</option>
                            <option value="6" ${module.semestre == 6 ? 'selected' : ''}>Semestre 6</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Volume horaire <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <input class="form-control" name="volumeHoraire" type="number" min="1" max="200" required value="${module.volumeHoraire}" placeholder="50">
                            <span class="input-group-text">heures</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Enseignant -->
            <div class="mb-4">
                <div class="form-section-title"><i class="bi bi-person-workspace"></i> Enseignant Responsable</div>
                <div class="row g-3">
                    <div class="col-12">
                        <label class="form-label">Enseignant (optionnel)</label>
                        <select class="form-select" name="teacherId">
                            <option value="">— Aucun enseignant assigné —</option>
                            <c:forEach var="t" items="${teachers}">
                                <option value="${t.id}" ${module.teacher != null && module.teacher.id == t.id ? "selected" : ""}>
                                    Prof. ${t.nom} ${t.prenom} — ${t.departement}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="form-actions">
                <button class="btn btn-uni-primary" type="submit">
                    <i class="bi ${isEdit ? 'bi-check-lg' : 'bi-plus-lg'} me-1"></i>
                    ${isEdit ? "Enregistrer les modifications" : "Créer le module"}
                </button>
                <a class="btn btn-uni-secondary" href="${pageContext.request.contextPath}/modules">Annuler</a>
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

