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

    /* Rooms Grid */
    .rooms-container {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 2rem;
    }

    .building-section {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 20px;
        overflow: hidden;
    }

    .building-header {
        background: linear-gradient(135deg, rgba(139, 92, 246, 0.15), transparent);
        padding: 1.25rem 1.5rem;
        border-bottom: 1px solid var(--border-color);
        display: flex;
        align-items: center;
        gap: 1rem;
    }

    .building-header.batiment-a {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.15), transparent);
    }

    .building-header.batiment-b {
        background: linear-gradient(135deg, rgba(16, 185, 129, 0.15), transparent);
    }

    .building-icon {
        width: 50px;
        height: 50px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
    }

    .building-icon.a {
        background: linear-gradient(135deg, #3b82f6, #1d4ed8);
        color: white;
    }

    .building-icon.b {
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
    }

    .building-title h3 {
        color: var(--text-primary);
        margin: 0;
        font-size: 1.1rem;
    }

    .building-title span {
        color: var(--text-secondary);
        font-size: 0.85rem;
    }

    .rooms-grid {
        padding: 1.25rem;
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(140px, 1fr));
        gap: 1rem;
    }

    .room-card {
        background: rgba(255,255,255,0.02);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        padding: 1rem;
        text-align: center;
        transition: all 0.3s ease;
        position: relative;
    }

    .room-card:hover {
        border-color: var(--border-accent);
        background: rgba(201, 162, 39, 0.05);
        transform: translateY(-2px);
    }

    .room-code {
        font-size: 1.25rem;
        font-weight: 700;
        color: var(--text-primary);
        margin-bottom: 0.5rem;
    }

    .room-capacity {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.35rem;
        font-size: 0.85rem;
        color: var(--text-secondary);
    }

    .room-capacity i {
        color: var(--text-accent);
    }

    .room-actions {
        position: absolute;
        top: 0.5rem;
        right: 0.5rem;
        opacity: 0;
        transition: opacity 0.3s ease;
    }

    .room-card:hover .room-actions {
        opacity: 1;
    }

    .room-actions .btn {
        padding: 0.25rem 0.5rem;
        font-size: 0.7rem;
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

    .stats-badge {
        background: rgba(201, 162, 39, 0.15);
        color: var(--text-accent);
        padding: 0.5rem 1rem;
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 500;
    }

    /* All rooms list view */
    .rooms-list {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
        gap: 1rem;
    }

    .room-list-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 14px;
        padding: 1.25rem;
        transition: all 0.3s ease;
    }

    .room-list-card:hover {
        border-color: var(--border-accent);
        transform: translateY(-2px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .room-list-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        margin-bottom: 1rem;
    }

    .room-list-code {
        font-size: 1.25rem;
        font-weight: 700;
        color: var(--text-primary);
    }

    .room-list-building {
        background: rgba(201, 162, 39, 0.15);
        color: var(--text-accent);
        padding: 0.25rem 0.5rem;
        border-radius: 6px;
        font-size: 0.7rem;
        font-weight: 600;
    }

    .room-list-info {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: var(--text-secondary);
        font-size: 0.9rem;
        margin-bottom: 1rem;
    }

    .room-list-info i {
        color: var(--text-accent);
    }

    .room-list-actions {
        display: flex;
        gap: 0.5rem;
    }

    @media (max-width: 992px) {
        .rooms-container {
            grid-template-columns: 1fr;
        }
    }
</style>

<!-- Page Header -->
<div class="page-header">
    <div>
        <h1><i class="bi bi-building"></i> Gestion des Salles</h1>
        <p class="subtitle">Gérez les salles de cours et leur capacité</p>
    </div>
    <a class="btn btn-uni-primary" href="${pageContext.request.contextPath}/rooms/new">
        <i class="bi bi-plus-lg me-1"></i> Nouvelle Salle
    </a>
</div>

<c:if test="${not empty error}">
    <div class="alert alert-danger border-0 rounded-3 mb-4">
        <i class="bi bi-exclamation-triangle me-2"></i>
        <c:out value="${error}"/>
    </div>
</c:if>

<!-- Filter Bar -->
<div class="filter-bar">
    <div class="search-wrapper">
        <i class="bi bi-search"></i>
        <input type="text" class="form-control" id="searchInput"
               placeholder="Rechercher par code ou bâtiment...">
    </div>
    <select class="form-select" id="filterBuilding" style="max-width: 200px;">
        <option value="">Tous les bâtiments</option>
        <option value="Bâtiment A">Bâtiment A</option>
        <option value="Bâtiment B">Bâtiment B</option>
    </select>
    <span class="stats-badge">
        <i class="bi bi-door-open me-1"></i>
        <span id="roomCount">${rooms.size()}</span> salles
    </span>
</div>

<!-- Rooms Grid -->
<div class="rooms-list" id="roomsGrid">
    <c:forEach var="r" items="${rooms}">
        <div class="room-list-card"
             data-building="${r.batiment}"
             data-search="${r.code.toLowerCase()} ${r.batiment.toLowerCase()}">
            <div class="room-list-header">
                <span class="room-list-code">${r.code}</span>
                <span class="room-list-building">${r.batiment}</span>
            </div>
            <div class="room-list-info">
                <i class="bi bi-people-fill"></i>
                <span>${r.capacite} places</span>
            </div>
            <div class="room-list-actions">
                <a class="btn btn-sm btn-uni-secondary flex-fill" href="${pageContext.request.contextPath}/rooms/edit?id=${r.id}">
                    <i class="bi bi-pencil me-1"></i> Modifier
                </a>
                <form class="d-inline" method="post"
                      action="${pageContext.request.contextPath}/rooms/delete?id=${r.id}"
                      onsubmit="return confirm('Supprimer cette salle ?');">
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
    <p class="mt-3 text-secondary">Aucune salle ne correspond à votre recherche.</p>
</div>

<script>
    const searchInput = document.getElementById('searchInput');
    const filterBuilding = document.getElementById('filterBuilding');
    const grid = document.getElementById('roomsGrid');
    const noResults = document.getElementById('noResults');
    const countSpan = document.getElementById('roomCount');

    function applyFilters() {
        const query = searchInput.value.toLowerCase();
        const building = filterBuilding.value;
        const cards = grid.querySelectorAll('.room-list-card');
        let visibleCount = 0;

        cards.forEach(card => {
            const searchData = card.dataset.search;
            const cardBuilding = card.dataset.building;

            const matchSearch = !query || searchData.includes(query);
            const matchBuilding = !building || cardBuilding === building;

            if (matchSearch && matchBuilding) {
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
    filterBuilding.addEventListener('change', applyFilters);
</script>

