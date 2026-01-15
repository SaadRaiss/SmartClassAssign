<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="row">
  <div class="col-12">
    <div class="card rounded-4 shadow-sm">
      <div class="card-body p-4">
        <h1 class="h5 mb-1">Health Check</h1>
        <div class="muted mb-4">Statut des services (MySQL & MongoDB)</div>

        <div class="row g-3">
          <div class="col-12 col-md-6">
            <div class="card rounded-4">
              <div class="card-body">
                <h2 class="h6 mb-2">MySQL</h2>
                <c:choose>
                  <c:when test="${requestScope.mysqlOk}">
                    <span class="badge text-bg-success">OK</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge text-bg-danger">KO</span>
                    <div class="muted small mt-2">
                      <c:out value="${requestScope.mysqlMsg}"/>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
          </div>

          <div class="col-12 col-md-6">
            <div class="card rounded-4">
              <div class="card-body">
                <h2 class="h6 mb-2">MongoDB</h2>
                <c:choose>
                  <c:when test="${requestScope.mongoOk}">
                    <span class="badge text-bg-success">OK</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge text-bg-danger">KO</span>
                    <div class="muted small mt-2">
                      <c:out value="${requestScope.mongoMsg}"/>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
          </div>
        </div>

        <hr class="my-4"/>

        <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/">Retour</a>
      </div>
    </div>
  </div>
</div>
