<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    /* Student Cards Styles */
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

    /* Filters Section */
    .filters-section {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 1.5rem;
        margin-bottom: 2rem;
    }

    .filters-section h3 {
        color: var(--text-accent);
        font-size: 1rem;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .filters-row {
        display: flex;
        gap: 1rem;
        flex-wrap: wrap;
        align-items: flex-end;
    }

    .filter-group {
        flex: 1;
        min-width: 200px;
    }

    .filter-group label {
        display: block;
        color: var(--text-secondary);
        font-size: 0.85rem;
        margin-bottom: 0.5rem;
    }

    .search-box {
        position: relative;
        flex: 2;
        min-width: 300px;
    }

    .search-box input {
        padding-left: 2.5rem;
    }

    .search-box i {
        position: absolute;
        left: 1rem;
        top: 50%;
        transform: translateY(-50%);
        color: var(--text-muted);
    }

    /* Stats Row */
    .stats-row {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
        gap: 1rem;
        margin-bottom: 2rem;
    }

    .stat-mini {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        padding: 1rem;
        text-align: center;
        transition: all 0.3s ease;
    }

    .stat-mini:hover {
        border-color: var(--border-accent);
    }

    .stat-mini .stat-num {
        font-size: 1.75rem;
        font-weight: 700;
        color: var(--text-primary);
    }

    .stat-mini .stat-label {
        font-size: 0.8rem;
        color: var(--text-secondary);
    }

    .stat-mini.filiere-ai { border-left: 4px solid var(--filiere-ai); }
    .stat-mini.filiere-bigdata { border-left: 4px solid var(--filiere-bigdata); }
    .stat-mini.filiere-web { border-left: 4px solid var(--filiere-web); }
    .stat-mini.filiere-robotique { border-left: 4px solid var(--filiere-robotique); }
    .stat-mini.filiere-cyber { border-left: 4px solid var(--filiere-cyber); }

    /* Student Cards Grid */
    .students-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 1.25rem;
    }

    .student-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        overflow: hidden;
        transition: all 0.3s ease;
    }

    .student-card:hover {
        border-color: var(--border-accent);
        transform: translateY(-3px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .student-card-header {
        padding: 1rem 1.25rem;
        display: flex;
        align-items: center;
        gap: 1rem;
        border-bottom: 1px solid var(--border-color);
    }

    .student-avatar {
        width: 50px;
        height: 50px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        font-weight: 700;
        color: white;
    }

    .student-avatar.ai { background: linear-gradient(135deg, #8b5cf6, #6d28d9); }
    .student-avatar.bigdata { background: linear-gradient(135deg, #06b6d4, #0891b2); }
    .student-avatar.web { background: linear-gradient(135deg, #f59e0b, #d97706); }
    .student-avatar.robotique { background: linear-gradient(135deg, #10b981, #059669); }
    .student-avatar.cyber { background: linear-gradient(135deg, #ef4444, #dc2626); }

    .student-name {
        flex: 1;
    }

    .student-name h4 {
        color: var(--text-primary);
        margin: 0 0 0.25rem 0;
        font-size: 1rem;
    }

    .student-name .matricule {
        color: var(--text-muted);
        font-size: 0.8rem;
    }

    .student-card-body {
        padding: 1rem 1.25rem;
    }

    .student-info {
        display: flex;
        flex-direction: column;
        gap: 0.5rem;
    }

    .student-info-row {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-size: 0.875rem;
    }

    .student-info-row i {
        color: var(--text-accent);
        width: 20px;
    }

    .student-info-row span {
        color: var(--text-secondary);
    }

    .student-card-footer {
        padding: 1rem 1.25rem;
        background: rgba(0,0,0,0.1);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .semester-badge {
        background: rgba(201, 162, 39, 0.15);
        color: var(--text-accent);
        padding: 0.25rem 0.75rem;
        border-radius: 20px;
        font-size: 0.75rem;
        font-weight: 600;
    }

    .student-actions {
        display: flex;
        gap: 0.5rem;
    }

    .student-actions .btn {
        padding: 0.35rem 0.75rem;
        font-size: 0.8rem;
    }

    /* No Results */
    .no-results {
        text-align: center;
        padding: 3rem;
        color: var(--text-muted);
    }

    .no-results i {
        font-size: 3rem;
        margin-bottom: 1rem;
        display: block;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .students-grid {
            grid-template-columns: 1fr;
        }

        .filters-row {
            flex-direction: column;
        }

        .filter-group, .search-box {
            width: 100%;
        }
    }
</style>

<!-- Page Header -->
<div class="page-header">
    <div>
        <h1><i class="bi bi-people-fill"></i> Gestion des Étudiants</h1>
        <p class="subtitle">Consultez et gérez les étudiants par filière et semestre</p>
    </div>
    <a class="btn btn-uni-primary" href="${pageContext.request.contextPath}/students/new">
        <i class="bi bi-plus-lg me-1"></i> Nouvel Étudiant
    </a>
</div>

<c:if test="${not empty error}">
    <div class="alert alert-danger border-0 rounded-3 mb-4">
        <i class="bi bi-exclamation-triangle me-2"></i>
        <c:out value="${error}"/>
    </div>
</c:if>

<!-- Filters Section -->
<div class="filters-section">
    <h3><i class="bi bi-funnel"></i> Filtres</h3>
    <div class="filters-row">
        <div class="filter-group">
            <label>Filière</label>
            <select class="form-select" id="filterFiliere">
                <option value="">Toutes les filières</option>
                <option value="AI">🤖 Intelligence Artificielle</option>
                <option value="BigData">📊 Big Data</option>
                <option value="Web">🌐 Développement Web</option>
                <option value="Robotique">🔧 Robotique</option>
                <option value="Cyber">🔒 Cybersécurité</option>
            </select>
        </div>
        <div class="filter-group">
            <label>Semestre</label>
            <select class="form-select" id="filterSemestre">
                <option value="">Tous les semestres</option>
                <option value="1">Semestre 1</option>
                <option value="2">Semestre 2</option>
                <option value="3">Semestre 3</option>
                <option value="4">Semestre 4</option>
                <option value="5">Semestre 5</option>
                <option value="6">Semestre 6</option>
            </select>
        </div>
        <div class="search-box">
            <i class="bi bi-search"></i>
            <input type="text" class="form-control" id="searchInput" placeholder="Rechercher par nom, matricule ou email...">
        </div>
    </div>
</div>

<!-- Stats Row -->
<div class="stats-row">
    <div class="stat-mini">
        <div class="stat-num" id="totalCount">${students.size()}</div>
        <div class="stat-label">Total Étudiants</div>
    </div>
    <div class="stat-mini filiere-ai">
        <div class="stat-num" id="aiCount">0</div>
        <div class="stat-label">AI</div>
    </div>
    <div class="stat-mini filiere-bigdata">
        <div class="stat-num" id="bigdataCount">0</div>
        <div class="stat-label">Big Data</div>
    </div>
    <div class="stat-mini filiere-web">
        <div class="stat-num" id="webCount">0</div>
        <div class="stat-label">Web</div>
    </div>
    <div class="stat-mini filiere-robotique">
        <div class="stat-num" id="robotiqueCount">0</div>
        <div class="stat-label">Robotique</div>
    </div>
    <div class="stat-mini filiere-cyber">
        <div class="stat-num" id="cyberCount">0</div>
        <div class="stat-label">Cyber</div>
    </div>
</div>

<!-- Students Grid -->
<div class="students-grid" id="studentsGrid">
    <c:forEach var="s" items="${students}">
        <div class="student-card"
             data-filiere="${s.filiere}"
             data-semestre="${s.semestre}"
             data-search="${s.nom.toLowerCase()} ${s.prenom.toLowerCase()} ${s.matricule.toLowerCase()} ${s.email.toLowerCase()}">
            <div class="student-card-header">
                <div class="student-avatar ${s.filiere.toLowerCase()}">
                    ${s.prenom.substring(0,1)}${s.nom.substring(0,1)}
                </div>
                <div class="student-name">
                    <h4>${s.prenom} ${s.nom}</h4>
                    <span class="matricule">${s.matricule}</span>
                </div>
                <span class="filiere-badge filiere-${s.filiere.toLowerCase()}">${s.filiere}</span>
            </div>
            <div class="student-card-body">
                <div class="student-info">
                    <div class="student-info-row">
                        <i class="bi bi-envelope"></i>
                        <span>${s.email}</span>
                    </div>
                    <div class="student-info-row">
                        <i class="bi bi-book"></i>
                        <span>Filière ${s.filiere}</span>
                    </div>
                </div>
            </div>
            <div class="student-card-footer">
                <span class="semester-badge">
                    <i class="bi bi-calendar3"></i> Semestre ${s.semestre}
                </span>
                <div class="student-actions">
                    <a class="btn btn-sm btn-uni-secondary" href="${pageContext.request.contextPath}/students/edit?id=${s.id}">
                        <i class="bi bi-pencil"></i>
                    </a>
                    <form class="d-inline" method="post" action="${pageContext.request.contextPath}/students/delete?id=${s.id}"
                          onsubmit="return confirm('Supprimer cet étudiant ?');">
                        <button class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

<!-- No Results Message -->
<div class="no-results" id="noResults" style="display: none;">
    <i class="bi bi-search"></i>
    <p>Aucun étudiant ne correspond aux critères de recherche.</p>
</div>

<script>
    // Count students by filiere
    function updateCounts() {
        const cards = document.querySelectorAll('.student-card');
        let counts = { ai: 0, bigdata: 0, web: 0, robotique: 0, cyber: 0, total: 0 };

        cards.forEach(card => {
            if (card.style.display !== 'none') {
                counts.total++;
                const filiere = card.dataset.filiere.toLowerCase();
                if (counts[filiere] !== undefined) {
                    counts[filiere]++;
                }
            }
        });

        document.getElementById('totalCount').textContent = counts.total;
        document.getElementById('aiCount').textContent = counts.ai;
        document.getElementById('bigdataCount').textContent = counts.bigdata;
        document.getElementById('webCount').textContent = counts.web;
        document.getElementById('robotiqueCount').textContent = counts.robotique;
        document.getElementById('cyberCount').textContent = counts.cyber;
    }

    // Filter function
    function applyFilters() {
        const filiereFilter = document.getElementById('filterFiliere').value.toLowerCase();
        const semestreFilter = document.getElementById('filterSemestre').value;
        const searchQuery = document.getElementById('searchInput').value.toLowerCase();

        const cards = document.querySelectorAll('.student-card');
        let visibleCount = 0;

        cards.forEach(card => {
            const cardFiliere = card.dataset.filiere.toLowerCase();
            const cardSemestre = card.dataset.semestre;
            const cardSearch = card.dataset.search;

            const matchFiliere = !filiereFilter || cardFiliere === filiereFilter;
            const matchSemestre = !semestreFilter || cardSemestre === semestreFilter;
            const matchSearch = !searchQuery || cardSearch.includes(searchQuery);

            if (matchFiliere && matchSemestre && matchSearch) {
                card.style.display = '';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });

        document.getElementById('noResults').style.display = visibleCount === 0 ? 'block' : 'none';
        updateCounts();
    }

    // Event listeners
    document.getElementById('filterFiliere').addEventListener('change', applyFilters);
    document.getElementById('filterSemestre').addEventListener('change', applyFilters);
    document.getElementById('searchInput').addEventListener('input', applyFilters);

    // Initial count
    updateCounts();
</script>

