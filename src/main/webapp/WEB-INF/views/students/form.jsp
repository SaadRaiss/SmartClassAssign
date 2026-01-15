<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="isEdit" value="${mode=='edit'}"/>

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

    .form-page-header .subtitle {
        color: var(--text-secondary);
        font-size: 0.9rem;
        margin-top: 0.25rem;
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
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .form-card-body {
        padding: 2rem;
    }

    .form-section {
        margin-bottom: 2rem;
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

    .form-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 1.5rem;
    }

    .form-group label {
        display: block;
        color: var(--text-secondary);
        font-size: 0.85rem;
        margin-bottom: 0.5rem;
        font-weight: 500;
    }

    .form-group label .required {
        color: #ef4444;
    }

    .filiere-select-wrapper {
        position: relative;
    }

    .filiere-select-wrapper::before {
        content: '';
        position: absolute;
        left: 1rem;
        top: 50%;
        transform: translateY(-50%);
        width: 10px;
        height: 10px;
        border-radius: 50%;
        background: var(--filiere-color, #6c757d);
        z-index: 1;
    }

    .filiere-select-wrapper select {
        padding-left: 2.5rem;
    }

    .form-actions {
        display: flex;
        gap: 1rem;
        padding-top: 1.5rem;
        border-top: 1px solid var(--border-color);
        margin-top: 1.5rem;
    }

    .alert-uni {
        background: rgba(239, 68, 68, 0.15);
        border: 1px solid rgba(239, 68, 68, 0.3);
        color: #fca5a5;
        border-radius: 12px;
        padding: 1rem 1.25rem;
        margin-bottom: 1.5rem;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }

    .alert-uni i {
        font-size: 1.25rem;
    }
</style>

<!-- Page Header -->
<div class="form-page-header">
    <div>
        <h1>
            <i class="bi ${isEdit ? 'bi-pencil-square' : 'bi-person-plus'}"></i>
            ${isEdit ? "Modifier un Étudiant" : "Nouvel Étudiant"}
        </h1>
        <p class="subtitle">${isEdit ? "Modifiez les informations de l'étudiant" : "Remplissez les informations du nouvel étudiant"}</p>
    </div>
    <a class="btn btn-uni-secondary" href="${pageContext.request.contextPath}/students">
        <i class="bi bi-arrow-left me-1"></i> Retour à la liste
    </a>
</div>

<c:if test="${not empty error}">
    <div class="alert-uni">
        <i class="bi bi-exclamation-triangle"></i>
        <span><c:out value="${error}"/></span>
    </div>
</c:if>

<div class="form-card">
    <div class="form-card-header">
        <h2>
            <i class="bi bi-person-badge"></i>
            Fiche Étudiant
        </h2>
    </div>

    <div class="form-card-body">
        <form method="post"
              action="${pageContext.request.contextPath}${isEdit ? '/students/update?id=' : '/students/create'}${isEdit ? student.id : ''}"
              class="needs-validation" novalidate>

            <!-- Identité -->
            <div class="form-section">
                <div class="form-section-title">
                    <i class="bi bi-person"></i> Identité
                </div>
                <div class="form-grid">
                    <div class="form-group">
                        <label>Matricule <span class="required">*</span></label>
                        <input class="form-control" name="matricule" required
                               value="${student.matricule}" placeholder="Ex: STU001">
                    </div>
                    <div class="form-group">
                        <label>Nom <span class="required">*</span></label>
                        <input class="form-control" name="nom" required
                               value="${student.nom}" placeholder="Nom de famille">
                    </div>
                    <div class="form-group">
                        <label>Prénom <span class="required">*</span></label>
                        <input class="form-control" name="prenom" required
                               value="${student.prenom}" placeholder="Prénom">
                    </div>
                </div>
            </div>

            <!-- Contact -->
            <div class="form-section">
                <div class="form-section-title">
                    <i class="bi bi-envelope"></i> Contact
                </div>
                <div class="form-grid">
                    <div class="form-group" style="grid-column: span 2;">
                        <label>Email <span class="required">*</span></label>
                        <input class="form-control" type="email" name="email" required
                               value="${student.email}" placeholder="email@universite.ma">
                    </div>
                </div>
            </div>

            <!-- Académique -->
            <div class="form-section">
                <div class="form-section-title">
                    <i class="bi bi-mortarboard"></i> Informations Académiques
                </div>
                <div class="form-grid">
                    <div class="form-group">
                        <label>Filière <span class="required">*</span></label>
                        <select class="form-select" name="filiere" required id="filiereSelect">
                            <option value="">-- Sélectionner une filière --</option>
                            <option value="AI" ${student.filiere == 'AI' ? 'selected' : ''}>🤖 Intelligence Artificielle</option>
                            <option value="BigData" ${student.filiere == 'BigData' ? 'selected' : ''}>📊 Big Data</option>
                            <option value="Web" ${student.filiere == 'Web' ? 'selected' : ''}>🌐 Développement Web</option>
                            <option value="Robotique" ${student.filiere == 'Robotique' ? 'selected' : ''}>🔧 Robotique</option>
                            <option value="Cyber" ${student.filiere == 'Cyber' ? 'selected' : ''}>🔒 Cybersécurité</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Semestre <span class="required">*</span></label>
                        <select class="form-select" name="semestre" required>
                            <option value="">-- Semestre --</option>
                            <option value="1" ${student.semestre == 1 ? 'selected' : ''}>Semestre 1</option>
                            <option value="2" ${student.semestre == 2 ? 'selected' : ''}>Semestre 2</option>
                            <option value="3" ${student.semestre == 3 ? 'selected' : ''}>Semestre 3</option>
                            <option value="4" ${student.semestre == 4 ? 'selected' : ''}>Semestre 4</option>
                            <option value="5" ${student.semestre == 5 ? 'selected' : ''}>Semestre 5</option>
                            <option value="6" ${student.semestre == 6 ? 'selected' : ''}>Semestre 6</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="form-actions">
                <button type="submit" class="btn btn-uni-primary">
                    <i class="bi ${isEdit ? 'bi-check-lg' : 'bi-plus-lg'} me-1"></i>
                    ${isEdit ? "Enregistrer les modifications" : "Créer l'étudiant"}
                </button>
                <a class="btn btn-uni-secondary" href="${pageContext.request.contextPath}/students">
                    Annuler
                </a>
            </div>
        </form>
    </div>
</div>

<script>
    // Form validation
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

