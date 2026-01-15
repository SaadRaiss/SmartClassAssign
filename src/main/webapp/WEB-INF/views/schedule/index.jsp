<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    /* Planning Styles */
    .planning-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        flex-wrap: wrap;
        gap: 1rem;
    }

    .planning-title h1 {
        font-family: 'Playfair Display', serif;
        color: var(--text-accent);
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }

    /* Personalized Banner */
    .personal-banner {
        background: linear-gradient(135deg, rgba(201, 162, 39, 0.15), rgba(30, 58, 95, 0.4));
        border: 1px solid var(--border-accent);
        border-radius: 16px;
        padding: 1.5rem;
        margin-bottom: 2rem;
        display: flex;
        align-items: center;
        gap: 1.5rem;
        flex-wrap: wrap;
    }

    .personal-banner-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
    }

    .personal-banner-icon.admin { background: linear-gradient(135deg, #c9a227, #d4a017); color: #1e3a5f; }
    .personal-banner-icon.chef { background: linear-gradient(135deg, #6366f1, #8b5cf6); color: white; }
    .personal-banner-icon.professeur { background: linear-gradient(135deg, #10b981, #14b8a6); color: white; }
    .personal-banner-icon.etudiant { background: linear-gradient(135deg, #3b82f6, #06b6d4); color: white; }

    .personal-banner h2 {
        color: var(--text-primary);
        margin: 0 0 0.25rem 0;
        font-size: 1.25rem;
    }

    .personal-banner p {
        color: var(--text-secondary);
        margin: 0;
        font-size: 0.9rem;
    }

    .personal-banner .filiere-info {
        margin-left: auto;
        text-align: right;
    }

    .filiere-badge-large {
        display: inline-block;
        padding: 0.5rem 1rem;
        border-radius: 10px;
        font-weight: 600;
        font-size: 0.9rem;
    }

    .filiere-badge-large.ai { background: rgba(139, 92, 246, 0.2); color: #a78bfa; border: 1px solid rgba(139, 92, 246, 0.3); }
    .filiere-badge-large.bigdata { background: rgba(6, 182, 212, 0.2); color: #22d3ee; border: 1px solid rgba(6, 182, 212, 0.3); }
    .filiere-badge-large.web { background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.3); }
    .filiere-badge-large.robotique { background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.3); }
    .filiere-badge-large.cyber { background: rgba(239, 68, 68, 0.2); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.3); }

    /* Filter Section for Admin */
    .filter-section {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 1.25rem;
        margin-bottom: 2rem;
    }

    .filter-section h3 {
        color: var(--text-accent);
        font-size: 1rem;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .filter-row {
        display: flex;
        gap: 1rem;
        flex-wrap: wrap;
        align-items: flex-end;
    }

    .filter-group {
        flex: 1;
        min-width: 180px;
    }

    .filter-group label {
        display: block;
        color: var(--text-secondary);
        font-size: 0.85rem;
        margin-bottom: 0.5rem;
    }

    /* Add Form */
    .add-session-form {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 1.5rem;
        margin-bottom: 2rem;
    }

    .add-session-form h2 {
        color: var(--text-accent);
        font-size: 1.1rem;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .form-row {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
        gap: 1rem;
    }

    .room-status {
        font-size: 0.75rem;
        margin-top: 0.25rem;
    }

    .room-status.available { color: #10b981; }
    .room-status.checking { color: #f59e0b; }
    .room-status.unavailable { color: #ef4444; }

    /* Days Container */
    .days-container {
        display: flex;
        flex-direction: column;
        gap: 1.5rem;
    }

    .day-section {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        overflow: hidden;
    }

    .day-section.empty {
        opacity: 0.6;
    }

    .day-header {
        padding: 1rem 1.5rem;
        display: flex;
        align-items: center;
        gap: 1rem;
        border-bottom: 1px solid var(--border-color);
    }

    .day-header.monday { background: linear-gradient(135deg, rgba(59, 130, 246, 0.15), transparent); }
    .day-header.tuesday { background: linear-gradient(135deg, rgba(16, 185, 129, 0.15), transparent); }
    .day-header.wednesday { background: linear-gradient(135deg, rgba(245, 158, 11, 0.15), transparent); }
    .day-header.thursday { background: linear-gradient(135deg, rgba(139, 92, 246, 0.15), transparent); }
    .day-header.friday { background: linear-gradient(135deg, rgba(239, 68, 68, 0.15), transparent); }
    .day-header.saturday { background: linear-gradient(135deg, rgba(201, 162, 39, 0.15), transparent); }

    .day-icon {
        width: 50px;
        height: 50px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: 700;
        font-size: 1.1rem;
        color: white;
    }

    .day-icon.monday { background: linear-gradient(135deg, #3b82f6, #1d4ed8); }
    .day-icon.tuesday { background: linear-gradient(135deg, #10b981, #059669); }
    .day-icon.wednesday { background: linear-gradient(135deg, #f59e0b, #d97706); }
    .day-icon.thursday { background: linear-gradient(135deg, #8b5cf6, #6d28d9); }
    .day-icon.friday { background: linear-gradient(135deg, #ef4444, #dc2626); }
    .day-icon.saturday { background: linear-gradient(135deg, #c9a227, #a88a1d); }

    .day-info h3 {
        color: var(--text-primary);
        margin: 0;
        font-size: 1.1rem;
    }

    .day-info span {
        color: var(--text-secondary);
        font-size: 0.85rem;
    }

    .day-count {
        margin-left: auto;
        background: rgba(201, 162, 39, 0.15);
        color: var(--text-accent);
        padding: 0.35rem 0.75rem;
        border-radius: 20px;
        font-size: 0.8rem;
        font-weight: 600;
    }

    /* Sessions List */
    .sessions-container {
        padding: 1rem;
    }

    .session-item {
        display: flex;
        gap: 1.25rem;
        padding: 1rem;
        background: rgba(255, 255, 255, 0.02);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        margin-bottom: 0.75rem;
        transition: all 0.3s ease;
    }

    .session-item:last-child {
        margin-bottom: 0;
    }

    .session-item:hover {
        border-color: var(--border-accent);
        background: rgba(201, 162, 39, 0.05);
    }

    .session-time {
        min-width: 90px;
        text-align: center;
        padding: 0.5rem;
        background: rgba(201, 162, 39, 0.1);
        border-radius: 10px;
        border: 1px solid rgba(201, 162, 39, 0.2);
    }

    .session-time .start {
        font-size: 1.1rem;
        font-weight: 700;
        color: var(--text-primary);
    }

    .session-time .end {
        font-size: 0.8rem;
        color: var(--text-secondary);
    }

    .session-details {
        flex: 1;
    }

    .session-details h4 {
        color: var(--text-primary);
        margin: 0 0 0.5rem 0;
        font-size: 1rem;
        display: flex;
        align-items: center;
        gap: 0.75rem;
        flex-wrap: wrap;
    }

    .session-meta {
        display: flex;
        flex-wrap: wrap;
        gap: 1rem;
    }

    .session-meta-item {
        display: flex;
        align-items: center;
        gap: 0.35rem;
        font-size: 0.85rem;
        color: var(--text-secondary);
    }

    .session-meta-item i {
        color: var(--text-accent);
    }

    .session-actions {
        display: flex;
        align-items: center;
    }

    /* Empty State */
    .empty-day {
        padding: 1.5rem;
        text-align: center;
        color: var(--text-muted);
        font-size: 0.9rem;
    }

    .empty-day i {
        display: block;
        font-size: 2rem;
        margin-bottom: 0.5rem;
        opacity: 0.5;
    }

    .no-sessions {
        text-align: center;
        padding: 3rem;
        color: var(--text-muted);
    }

    .no-sessions i {
        font-size: 4rem;
        margin-bottom: 1rem;
        display: block;
        opacity: 0.5;
    }

    @media (max-width: 768px) {
        .session-item {
            flex-direction: column;
        }
        .personal-banner {
            flex-direction: column;
            text-align: center;
        }
        .personal-banner .filiere-info {
            margin-left: 0;
            text-align: center;
        }
    }
</style>

<!-- Personalized Banner -->
<div class="personal-banner">
    <div class="personal-banner-icon ${sessionScope.authUser.role.toString().toLowerCase()}">
        <c:choose>
            <c:when test="${sessionScope.authUser.role == 'ADMIN'}"><i class="bi bi-shield-check"></i></c:when>
            <c:when test="${sessionScope.authUser.role == 'CHEF'}"><i class="bi bi-person-badge"></i></c:when>
            <c:when test="${sessionScope.authUser.role == 'PROFESSEUR'}"><i class="bi bi-mortarboard"></i></c:when>
            <c:otherwise><i class="bi bi-book"></i></c:otherwise>
        </c:choose>
    </div>
    <div>
        <h2>
            <c:choose>
                <c:when test="${sessionScope.authUser.role == 'ADMIN'}">Planning Général</c:when>
                <c:when test="${sessionScope.authUser.role == 'CHEF'}">Planning du Département</c:when>
                <c:when test="${sessionScope.authUser.role == 'PROFESSEUR'}">Mon Emploi du Temps</c:when>
                <c:otherwise>Mon Planning de Cours</c:otherwise>
            </c:choose>
        </h2>
        <p>
            <c:choose>
                <c:when test="${sessionScope.authUser.role == 'ADMIN' || sessionScope.authUser.role == 'CHEF'}">
                    Gérez et visualisez les séances de cours • ${sessions.size()} séance(s) affichée(s)
                </c:when>
                <c:when test="${sessionScope.authUser.role == 'PROFESSEUR'}">
                    Consultez vos séances d'enseignement
                </c:when>
                <c:otherwise>
                    Votre emploi du temps hebdomadaire
                </c:otherwise>
            </c:choose>
        </p>
    </div>
    <c:if test="${sessionScope.authUser.role == 'ETUDIANT' && userFiliere != null}">
        <div class="filiere-info">
            <span class="filiere-badge-large ${userFiliere.toLowerCase()}">
                <c:choose>
                    <c:when test="${userFiliere == 'AI'}">🤖 Intelligence Artificielle</c:when>
                    <c:when test="${userFiliere == 'BigData'}">📊 Big Data</c:when>
                    <c:when test="${userFiliere == 'Web'}">🌐 Développement Web</c:when>
                    <c:when test="${userFiliere == 'Robotique'}">🔧 Robotique</c:when>
                    <c:when test="${userFiliere == 'Cyber'}">🔒 Cybersécurité</c:when>
                    <c:otherwise>${userFiliere}</c:otherwise>
                </c:choose>
            </span>
            <div style="margin-top: 0.5rem; font-size: 0.85rem; color: var(--text-secondary);">
                Semestre ${userSemestre}
            </div>
        </div>
    </c:if>
</div>

<c:if test="${not empty error}">
    <div class="alert alert-danger border-0 rounded-3 mb-4">
        <i class="bi bi-exclamation-triangle me-2"></i>
        <c:out value="${error}"/>
    </div>
</c:if>

<!-- Filter Section for Admin/Chef -->
<c:if test="${sessionScope.authUser.role == 'ADMIN' || sessionScope.authUser.role == 'CHEF'}">
    <div class="filter-section">
        <h3><i class="bi bi-funnel"></i> Filtrer par Groupe</h3>
        <form method="get" action="${pageContext.request.contextPath}/schedule" class="filter-row">
            <div class="filter-group">
                <label>Filière</label>
                <select class="form-select" name="filiere" id="filterFiliere">
                    <option value="">Toutes les filières</option>
                    <option value="AI" ${selectedFiliere == 'AI' ? 'selected' : ''}>🤖 Intelligence Artificielle</option>
                    <option value="BigData" ${selectedFiliere == 'BigData' ? 'selected' : ''}>📊 Big Data</option>
                    <option value="Web" ${selectedFiliere == 'Web' ? 'selected' : ''}>🌐 Développement Web</option>
                    <option value="Robotique" ${selectedFiliere == 'Robotique' ? 'selected' : ''}>🔧 Robotique</option>
                    <option value="Cyber" ${selectedFiliere == 'Cyber' ? 'selected' : ''}>🔒 Cybersécurité</option>
                </select>
            </div>
            <div class="filter-group">
                <label>Semestre</label>
                <select class="form-select" name="semestre" id="filterSemestre">
                    <option value="">Tous les semestres</option>
                    <option value="1" ${selectedSemestre == 1 ? 'selected' : ''}>Semestre 1</option>
                    <option value="2" ${selectedSemestre == 2 ? 'selected' : ''}>Semestre 2</option>
                    <option value="3" ${selectedSemestre == 3 ? 'selected' : ''}>Semestre 3</option>
                    <option value="4" ${selectedSemestre == 4 ? 'selected' : ''}>Semestre 4</option>
                    <option value="5" ${selectedSemestre == 5 ? 'selected' : ''}>Semestre 5</option>
                    <option value="6" ${selectedSemestre == 6 ? 'selected' : ''}>Semestre 6</option>
                </select>
            </div>
            <div>
                <button type="submit" class="btn btn-uni-primary">
                    <i class="bi bi-filter me-1"></i> Filtrer
                </button>
                <a href="${pageContext.request.contextPath}/schedule" class="btn btn-uni-secondary ms-2">
                    <i class="bi bi-x-circle me-1"></i> Réinitialiser
                </a>
            </div>
        </form>
    </div>
</c:if>

<!-- Add Session Form (Admin/Chef only) -->
<c:if test="${sessionScope.authUser.role == 'ADMIN' || sessionScope.authUser.role == 'CHEF'}">
    <div class="add-session-form">
        <h2><i class="bi bi-plus-circle"></i> Ajouter une séance</h2>
        <form method="post" action="${pageContext.request.contextPath}/schedule/create" id="addSessionForm">
            <div class="form-row mb-3">
                <div>
                    <label class="form-label small text-secondary">Module</label>
                    <select class="form-select" name="moduleId" required>
                        <option value="">Sélectionner un module</option>
                        <c:forEach var="m" items="${modules}">
                            <option value="${m.id}">${m.code} — ${m.intitule} (${m.filiere} S${m.semestre})</option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label class="form-label small text-secondary">Jour</label>
                    <select class="form-select" name="day" id="sessionDay" required>
                        <option value="">Jour</option>
                        <option value="MONDAY">Lundi</option>
                        <option value="TUESDAY">Mardi</option>
                        <option value="WEDNESDAY">Mercredi</option>
                        <option value="THURSDAY">Jeudi</option>
                        <option value="FRIDAY">Vendredi</option>
                        <option value="SATURDAY">Samedi</option>
                    </select>
                </div>
                <div>
                    <label class="form-label small text-secondary">Début</label>
                    <input class="form-control" type="time" name="startTime" id="sessionStart" required>
                </div>
                <div>
                    <label class="form-label small text-secondary">Fin</label>
                    <input class="form-control" type="time" name="endTime" id="sessionEnd" required>
                </div>
                <div>
                    <label class="form-label small text-secondary">Salle disponible</label>
                    <select class="form-select" name="roomId" id="roomSelect" required>
                        <option value="">Sélectionnez jour/heure d'abord</option>
                    </select>
                    <div class="room-status" id="roomStatus"></div>
                </div>
            </div>
            <button class="btn btn-uni-primary" type="submit">
                <i class="bi bi-plus-lg me-1"></i> Créer la séance
            </button>
        </form>
    </div>
</c:if>

<!-- Days Schedule -->
<c:if test="${empty sessions}">
    <div class="no-sessions">
        <i class="bi bi-calendar-x"></i>
        <h3 style="color: var(--text-primary); margin-bottom: 0.5rem;">Aucune séance programmée</h3>
        <p>
            <c:choose>
                <c:when test="${sessionScope.authUser.role == 'ETUDIANT'}">
                    Aucun cours n'est programmé pour votre filière et semestre.
                </c:when>
                <c:when test="${not empty selectedFiliere}">
                    Aucune séance pour cette filière/semestre. <a href="${pageContext.request.contextPath}/schedule">Voir tout</a>
                </c:when>
                <c:otherwise>
                    Aucune séance planifiée pour le moment.
                </c:otherwise>
            </c:choose>
        </p>
    </div>
</c:if>

<c:if test="${not empty sessions}">
    <div class="days-container">
        <c:set var="days" value="${['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY']}"/>
        <c:set var="dayNames" value="${['Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi']}"/>
        <c:set var="dayNamesEn" value="${['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday']}"/>
        <c:set var="dayShort" value="${['LUN', 'MAR', 'MER', 'JEU', 'VEN', 'SAM']}"/>

        <c:forEach var="day" items="${['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY']}" varStatus="idx">
            <c:set var="daySessions" value="${sessionsByDay[day]}"/>
            <div class="day-section ${empty daySessions ? 'empty' : ''}">
                <div class="day-header ${day.toLowerCase()}">
                    <div class="day-icon ${day.toLowerCase()}">
                        <c:choose>
                            <c:when test="${day == 'MONDAY'}">LUN</c:when>
                            <c:when test="${day == 'TUESDAY'}">MAR</c:when>
                            <c:when test="${day == 'WEDNESDAY'}">MER</c:when>
                            <c:when test="${day == 'THURSDAY'}">JEU</c:when>
                            <c:when test="${day == 'FRIDAY'}">VEN</c:when>
                            <c:when test="${day == 'SATURDAY'}">SAM</c:when>
                        </c:choose>
                    </div>
                    <div class="day-info">
                        <h3>
                            <c:choose>
                                <c:when test="${day == 'MONDAY'}">Lundi</c:when>
                                <c:when test="${day == 'TUESDAY'}">Mardi</c:when>
                                <c:when test="${day == 'WEDNESDAY'}">Mercredi</c:when>
                                <c:when test="${day == 'THURSDAY'}">Jeudi</c:when>
                                <c:when test="${day == 'FRIDAY'}">Vendredi</c:when>
                                <c:when test="${day == 'SATURDAY'}">Samedi</c:when>
                            </c:choose>
                        </h3>
                    </div>
                    <span class="day-count">${daySessions.size()} séance(s)</span>
                </div>
                <div class="sessions-container">
                    <c:choose>
                        <c:when test="${empty daySessions}">
                            <div class="empty-day">
                                <i class="bi bi-calendar-check"></i>
                                Aucune séance programmée
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="cs" items="${daySessions}">
                                <div class="session-item">
                                    <div class="session-time">
                                        <div class="start">${cs.startTime}</div>
                                        <div class="end">→ ${cs.endTime}</div>
                                    </div>
                                    <div class="session-details">
                                        <h4>
                                            <span class="filiere-badge filiere-${cs.module.filiere.toLowerCase()}">${cs.module.filiere}</span>
                                            ${cs.module.code} — ${cs.module.intitule}
                                        </h4>
                                        <div class="session-meta">
                                            <span class="session-meta-item"><i class="bi bi-geo-alt"></i> ${cs.room.code} - ${cs.room.batiment}</span>
                                            <span class="session-meta-item"><i class="bi bi-people"></i> ${cs.room.capacite} places</span>
                                            <c:if test="${cs.module.teacher != null}">
                                                <span class="session-meta-item"><i class="bi bi-person"></i> Prof. ${cs.module.teacher.nom}</span>
                                            </c:if>
                                        </div>
                                    </div>
                                    <c:if test="${sessionScope.authUser.role == 'ADMIN' || sessionScope.authUser.role == 'CHEF'}">
                                        <div class="session-actions">
                                            <form method="post" action="${pageContext.request.contextPath}/schedule/delete?id=${cs.id}"
                                                  onsubmit="return confirm('Supprimer cette séance ?');">
                                                <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                                            </form>
                                        </div>
                                    </c:if>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:forEach>
    </div>
</c:if>

<script>
    // Mise à jour dynamique des salles disponibles
    const daySelect = document.getElementById('sessionDay');
    const startInput = document.getElementById('sessionStart');
    const endInput = document.getElementById('sessionEnd');
    const roomSelect = document.getElementById('roomSelect');
    const roomStatus = document.getElementById('roomStatus');

    function updateAvailableRooms() {
        const day = daySelect?.value;
        const start = startInput?.value;
        const end = endInput?.value;

        if (!day || !start || !end || !roomSelect) return;

        roomStatus.textContent = 'Recherche des salles disponibles...';
        roomStatus.className = 'room-status checking';

        fetch('${pageContext.request.contextPath}/schedule/available-rooms?day=' + day + '&startTime=' + start + '&endTime=' + end)
            .then(response => response.json())
            .then(rooms => {
                roomSelect.innerHTML = '';
                if (rooms.length === 0) {
                    roomSelect.innerHTML = '<option value="">Aucune salle disponible</option>';
                    roomStatus.textContent = '⚠️ Aucune salle libre sur ce créneau';
                    roomStatus.className = 'room-status unavailable';
                } else {
                    roomSelect.innerHTML = '<option value="">-- Choisir une salle --</option>';
                    rooms.forEach(room => {
                        const option = document.createElement('option');
                        option.value = room.id;
                        option.textContent = room.code + ' - ' + room.batiment + ' (' + room.capacite + ' places)';
                        roomSelect.appendChild(option);
                    });
                    roomStatus.textContent = '✓ ' + rooms.length + ' salle(s) disponible(s)';
                    roomStatus.className = 'room-status available';
                }
            })
            .catch(err => {
                roomStatus.textContent = 'Erreur de chargement';
                roomStatus.className = 'room-status unavailable';
            });
    }

    if (daySelect) daySelect.addEventListener('change', updateAvailableRooms);
    if (startInput) startInput.addEventListener('change', updateAvailableRooms);
    if (endInput) endInput.addEventListener('change', updateAvailableRooms);
</script>

