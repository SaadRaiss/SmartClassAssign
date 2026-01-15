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

    /* Teachers Grid */
    .teachers-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
        gap: 1.5rem;
    }

    .teacher-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        overflow: hidden;
        transition: all 0.3s ease;
    }

    .teacher-card:hover {
        border-color: var(--border-accent);
        transform: translateY(-3px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .teacher-card-header {
        background: linear-gradient(135deg, rgba(16, 185, 129, 0.15), transparent);
        padding: 1.25rem;
        display: flex;
        align-items: center;
        gap: 1rem;
        border-bottom: 1px solid var(--border-color);
    }

    .teacher-avatar {
        width: 55px;
        height: 55px;
        border-radius: 14px;
        background: linear-gradient(135deg, #10b981, #059669);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        font-weight: 700;
        color: white;
    }

    .teacher-name {
        flex: 1;
    }

    .teacher-name h4 {
        color: var(--text-primary);
        margin: 0 0 0.25rem 0;
        font-size: 1.1rem;
    }

    .teacher-name .matricule {
        color: var(--text-muted);
        font-size: 0.8rem;
        display: flex;
        align-items: center;
        gap: 0.25rem;
    }

    .teacher-card-body {
        padding: 1.25rem;
    }

    .teacher-info-row {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        padding: 0.5rem 0;
        font-size: 0.9rem;
    }

    .teacher-info-row i {
        color: var(--text-accent);
        width: 20px;
    }

    .teacher-info-row span {
        color: var(--text-secondary);
    }

    .dept-badge {
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
        background: rgba(201, 162, 39, 0.15);
        border: 1px solid rgba(201, 162, 39, 0.3);
        color: var(--text-accent);
        padding: 0.35rem 0.75rem;
        border-radius: 20px;
        font-size: 0.8rem;
        font-weight: 500;
    }

    .teacher-card-footer {
        padding: 1rem 1.25rem;
        background: rgba(0,0,0,0.1);
        display: flex;
        justify-content: flex-end;
        gap: 0.5rem;
    }

    /* Search & Filter */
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
        <h1><i class="bi bi-person-workspace"></i> Gestion des Enseignants</h1>
        <p class="subtitle">Gérez le corps professoral de l'université</p>
    </div>
    <a class="btn btn-uni-primary" href="${pageContext.request.contextPath}/teachers/new">
        <i class="bi bi-plus-lg me-1"></i> Nouvel Enseignant
    </a>
</div>

<!-- Filter Bar -->
<div class="filter-bar">
    <div class="search-wrapper">
        <i class="bi bi-search"></i>
        <input type="text" class="form-control" id="searchInput"
               placeholder="Rechercher par nom, matricule, email ou département...">
    </div>
    <span class="stats-badge">
        <i class="bi bi-people me-1"></i>
        <span id="teacherCount">${teachers.size()}</span> enseignants
    </span>
</div>

<!-- Teachers Grid -->
<div class="teachers-grid" id="teachersGrid">
    <c:forEach var="t" items="${teachers}">
        <div class="teacher-card"
             data-search="${t.nom.toLowerCase()} ${t.prenom.toLowerCase()} ${t.matricule.toLowerCase()} ${t.email.toLowerCase()} ${t.departement.toLowerCase()}">
            <div class="teacher-card-header">
                <div class="teacher-avatar">
                    ${t.prenom.substring(0,1)}${t.nom.substring(0,1)}
                </div>
                <div class="teacher-name">
                    <h4>${t.prenom} ${t.nom}</h4>
                    <span class="matricule">
                        <i class="bi bi-person-badge"></i> ${t.matricule}
                    </span>
                </div>
            </div>

            <div class="teacher-card-body">
                <div class="teacher-info-row">
                    <i class="bi bi-envelope"></i>
                    <span>${t.email}</span>
                </div>
                <div class="teacher-info-row">
                    <i class="bi bi-building"></i>
                    <span class="dept-badge">
                        <i class="bi bi-mortarboard"></i>
                        ${t.departement}
                    </span>
                </div>
            </div>

            <div class="teacher-card-footer">
                <a class="btn btn-sm btn-uni-secondary" href="${pageContext.request.contextPath}/teachers/edit?id=${t.id}">
                    <i class="bi bi-pencil"></i> Modifier
                </a>
                <form class="d-inline" method="post"
                      action="${pageContext.request.contextPath}/teachers/delete?id=${t.id}"
                      onsubmit="return confirm('Supprimer cet enseignant ?');">
                    <button class="btn btn-sm btn-outline-danger" type="submit">
                        <i class="bi bi-trash"></i>
                    </button>
                </form>
            </div>
        </div>
    </c:forEach>
</div>

<!-- No Results -->
<div class="text-center py-5" id="noResults" style="display: none;">
    <i class="bi bi-search" style="font-size: 3rem; color: var(--text-muted);"></i>
    <p class="mt-3 text-secondary">Aucun enseignant ne correspond à votre recherche.</p>
</div>

<script>
    const searchInput = document.getElementById('searchInput');
    const grid = document.getElementById('teachersGrid');
    const noResults = document.getElementById('noResults');
    const countSpan = document.getElementById('teacherCount');

    searchInput.addEventListener('input', () => {
        const query = searchInput.value.toLowerCase();
        const cards = grid.querySelectorAll('.teacher-card');
        let visibleCount = 0;

        cards.forEach(card => {
            const searchData = card.dataset.search;
            if (searchData.includes(query)) {
                card.style.display = '';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });

        noResults.style.display = visibleCount === 0 ? 'block' : 'none';
        countSpan.textContent = visibleCount;
    });
</script>

