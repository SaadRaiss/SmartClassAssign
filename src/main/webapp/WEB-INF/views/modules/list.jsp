<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        flex-wrap: wrap;
        gap: 1rem;
    }

    .page-header h1 {
        font-family: 'Playfair Display', serif;
        color: var(--text-accent);
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }

    .page-header .subtitle {
        color: var(--text-secondary);
        font-size: 0.9rem;
        margin-top: 0.25rem;
    }

    /* Modules Grid */
    .modules-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
        gap: 1.25rem;
    }

    .module-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        overflow: hidden;
        transition: all 0.3s ease;
        border-left: 4px solid var(--module-color, var(--text-accent));
    }

    .module-card:hover {
        border-color: var(--border-accent);
        transform: translateY(-3px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .module-card.ai { --module-color: #8b5cf6; }
    .module-card.bigdata { --module-color: #06b6d4; }
    .module-card.web { --module-color: #f59e0b; }
    .module-card.robotique { --module-color: #10b981; }
    .module-card.cyber { --module-color: #ef4444; }

    .module-card-header {
        padding: 1.25rem;
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        border-bottom: 1px solid var(--border-color);
    }

    .module-code {
        background: rgba(201, 162, 39, 0.15);
        color: var(--text-accent);
        padding: 0.35rem 0.75rem;
        border-radius: 8px;
        font-size: 0.8rem;
        font-weight: 700;
        font-family: monospace;
    }

    .module-title {
        flex: 1;
        margin-left: 1rem;
    }

    .module-title h4 {
        color: var(--text-primary);
        margin: 0;
        font-size: 1rem;
    }

    .module-card-body {
        padding: 1.25rem;
    }

    .module-info-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 1rem;
    }

    .module-info-item {
        display: flex;
        flex-direction: column;
        gap: 0.25rem;
    }

    .module-info-item .label {
        font-size: 0.7rem;
        color: var(--text-muted);
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .module-info-item .value {
        color: var(--text-primary);
        font-weight: 500;
        font-size: 0.9rem;
        display: flex;
        align-items: center;
        gap: 0.35rem;
    }

    .module-info-item .value i {
        color: var(--text-accent);
    }

    .module-card-footer {
        padding: 1rem 1.25rem;
        background: rgba(0,0,0,0.1);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .teacher-badge {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-size: 0.85rem;
        color: var(--text-secondary);
    }

    .teacher-badge i {
        color: var(--text-accent);
    }

    .teacher-badge.none {
        color: var(--text-muted);
        font-style: italic;
    }

    /* Filter Bar */
    .filter-bar {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 1.25rem;
        margin-bottom: 2rem;
        display: flex;
        gap: 1rem;
        flex-wrap: wrap;
        align-items: center;
    }

    .search-wrapper {
        flex: 1;
        min-width: 250px;
        position: relative;
    }

    .search-wrapper i {
        position: absolute;
        left: 1rem;
        top: 50%;
        transform: translateY(-50%);
        color: var(--text-muted);
    }

    .search-wrapper input {
        padding-left: 2.5rem;
    }

    .filter-select {
        min-width: 180px;
    }

    .stats-badge {
        background: rgba(201, 162, 39, 0.15);
        color: var(--text-accent);
        padding: 0.5rem 1rem;
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 500;
    }
</style>

<!-- Page Header -->
<div class="page-header">
    <div>
        <h1><i class="bi bi-book"></i> Modules de Cours</h1>
        <p class="subtitle">Gérez les modules et affectez les enseignants</p>
    </div>
    <a class="btn btn-uni-primary" href="${pageContext.request.contextPath}/modules/new">
        <i class="bi bi-plus-lg me-1"></i> Nouveau Module
    </a>
</div>

<!-- Filter Bar -->
<div class="filter-bar">
    <div class="search-wrapper">
        <i class="bi bi-search"></i>
        <input type="text" class="form-control" id="searchInput"
               placeholder="Rechercher par code, intitulé ou enseignant...">
    </div>
    <select class="form-select filter-select" id="filterFiliere">
        <option value="">Toutes les filières</option>
        <option value="ai">🤖 AI</option>
        <option value="bigdata">📊 BigData</option>
        <option value="web">🌐 Web</option>
        <option value="robotique">🔧 Robotique</option>
        <option value="cyber">🔒 Cyber</option>
    </select>
    <span class="stats-badge">
        <i class="bi bi-journal-text me-1"></i>
        <span id="moduleCount">${modules.size()}</span> modules
    </span>
</div>

<!-- Modules Grid -->
<div class="modules-grid" id="modulesGrid">
    <c:forEach var="m" items="${modules}">
        <div class="module-card ${m.filiere.toLowerCase()}"
             data-filiere="${m.filiere.toLowerCase()}"
             data-search="${m.code.toLowerCase()} ${m.intitule.toLowerCase()} ${m.teacher != null ? m.teacher.nom.toLowerCase() : ''}">
            <div class="module-card-header">
                <span class="module-code">${m.code}</span>
                <div class="module-title">
                    <h4>${m.intitule}</h4>
                </div>
                <span class="filiere-badge filiere-${m.filiere.toLowerCase()}">${m.filiere}</span>
            </div>

            <div class="module-card-body">
                <div class="module-info-grid">
                    <div class="module-info-item">
                        <span class="label">Semestre</span>
                        <span class="value"><i class="bi bi-calendar3"></i> S${m.semestre}</span>
                    </div>
                    <div class="module-info-item">
                        <span class="label">Volume Horaire</span>
                        <span class="value"><i class="bi bi-clock"></i> ${m.volumeHoraire}h</span>
                    </div>
                </div>
            </div>

            <div class="module-card-footer">
                <div class="teacher-badge ${m.teacher == null ? 'none' : ''}">
                    <i class="bi bi-person-workspace"></i>
                    <c:choose>
                        <c:when test="${m.teacher != null}">
                            Prof. ${m.teacher.nom} ${m.teacher.prenom}
                        </c:when>
                        <c:otherwise>Non affecté</c:otherwise>
                    </c:choose>
                </div>
                <div class="d-flex gap-2">
                    <a class="btn btn-sm btn-uni-secondary" href="${pageContext.request.contextPath}/modules/edit?id=${m.id}">
                        <i class="bi bi-pencil"></i>
                    </a>
                    <form class="d-inline" method="post"
                          action="${pageContext.request.contextPath}/modules/delete?id=${m.id}"
                          onsubmit="return confirm('Supprimer ce module ?');">
                        <button class="btn btn-sm btn-outline-danger" type="submit">
                            <i class="bi bi-trash"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

<!-- No Results -->
<div class="text-center py-5" id="noResults" style="display: none;">
    <i class="bi bi-search" style="font-size: 3rem; color: var(--text-muted);"></i>
    <p class="mt-3 text-secondary">Aucun module ne correspond à votre recherche.</p>
</div>

<script>
    const searchInput = document.getElementById('searchInput');
    const filterFiliere = document.getElementById('filterFiliere');
    const grid = document.getElementById('modulesGrid');
    const noResults = document.getElementById('noResults');
    const countSpan = document.getElementById('moduleCount');

    function applyFilters() {
        const query = searchInput.value.toLowerCase();
        const filiere = filterFiliere.value.toLowerCase();
        const cards = grid.querySelectorAll('.module-card');
        let visibleCount = 0;

        cards.forEach(card => {
            const searchData = card.dataset.search;
            const cardFiliere = card.dataset.filiere;

            const matchSearch = !query || searchData.includes(query);
            const matchFiliere = !filiere || cardFiliere === filiere;

            if (matchSearch && matchFiliere) {
                card.style.display = '';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });

        noResults.style.display = visibleCount === 0 ? 'block' : 'none';
        countSpan.textContent = visibleCount;
    }

    searchInput.addEventListener('input', applyFilters);
    filterFiliere.addEventListener('change', applyFilters);
</script>

