<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Connexion — SmartClassAssign</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet"/>

    <style>
        * {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #0d1b2a;
            background-image:
                radial-gradient(ellipse at top left, rgba(30, 58, 95, 0.4) 0%, transparent 50%),
                radial-gradient(ellipse at bottom right, rgba(201, 162, 39, 0.15) 0%, transparent 50%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .login-container {
            width: 100%;
            max-width: 450px;
        }

        .login-card {
            background: rgba(30, 58, 95, 0.3);
            border: 1px solid rgba(201, 162, 39, 0.2);
            border-radius: 24px;
            backdrop-filter: blur(20px);
            overflow: hidden;
        }

        .login-header {
            background: linear-gradient(135deg, rgba(201, 162, 39, 0.15), transparent);
            padding: 2rem;
            text-align: center;
            border-bottom: 1px solid rgba(201, 162, 39, 0.2);
        }

        .login-logo {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #c9a227, #e8d48a);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            box-shadow: 0 10px 40px rgba(201, 162, 39, 0.3);
        }

        .login-logo i {
            font-size: 2.5rem;
            color: #1e3a5f;
        }

        .login-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.75rem;
            color: #f8f9fa;
            margin: 0 0 0.5rem 0;
        }

        .login-subtitle {
            color: #adb5bd;
            font-size: 0.9rem;
            margin: 0;
        }

        .login-body {
            padding: 2rem;
        }

        .form-label {
            color: #adb5bd;
            font-size: 0.85rem;
            font-weight: 500;
            margin-bottom: 0.5rem;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(201, 162, 39, 0.2);
            color: #f8f9fa;
            border-radius: 12px;
            padding: 0.875rem 1rem;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            background: rgba(255, 255, 255, 0.08);
            border-color: #c9a227;
            box-shadow: 0 0 0 4px rgba(201, 162, 39, 0.15);
            color: #f8f9fa;
        }

        .form-control::placeholder {
            color: #6c757d;
        }

        .input-group {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #c9a227;
            z-index: 10;
        }

        .input-group .form-control {
            padding-left: 2.75rem;
        }

        .btn-login {
            background: linear-gradient(135deg, #c9a227, #d4a017);
            color: #1e3a5f;
            border: none;
            border-radius: 12px;
            padding: 0.875rem 1.5rem;
            font-size: 1rem;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(201, 162, 39, 0.4);
            color: #1e3a5f;
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .login-footer {
            padding: 1.5rem 2rem;
            background: rgba(0, 0, 0, 0.2);
            border-top: 1px solid rgba(201, 162, 39, 0.1);
        }

        .test-accounts {
            color: #6c757d;
            font-size: 0.8rem;
        }

        .test-accounts h6 {
            color: #c9a227;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 0.75rem;
        }

        .account-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .account-item:last-child {
            border-bottom: none;
        }

        .account-item .role-badge {
            font-size: 0.65rem;
            padding: 0.2rem 0.5rem;
            border-radius: 20px;
            font-weight: 600;
        }

        .role-admin { background: linear-gradient(135deg, #c9a227, #d4a017); color: #1a1a1a; }
        .role-chef { background: linear-gradient(135deg, #6366f1, #8b5cf6); color: white; }
        .role-prof { background: linear-gradient(135deg, #10b981, #14b8a6); color: white; }
        .role-etud { background: linear-gradient(135deg, #3b82f6, #06b6d4); color: white; }

        .account-creds {
            color: #adb5bd;
            font-size: 0.8rem;
        }

        .account-creds strong {
            color: #f8f9fa;
        }

        .alert {
            background: rgba(220, 53, 69, 0.15);
            border: 1px solid rgba(220, 53, 69, 0.3);
            color: #f8d7da;
            border-radius: 12px;
            padding: 1rem;
            margin-bottom: 1rem;
        }

        .alert i {
            margin-right: 0.5rem;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-card {
            animation: fadeIn 0.6s ease forwards;
        }
    </style>
</head>
<body>

<div class="login-container">
    <div class="login-card">
        <div class="login-header">
            <div class="login-logo">
                <i class="bi bi-mortarboard-fill"></i>
            </div>
            <h1 class="login-title">SmartClassAssign</h1>
            <p class="login-subtitle">Système de Gestion Universitaire</p>
        </div>

        <div class="login-body">
            <c:if test="${not empty error}">
                <div class="alert">
                    <i class="bi bi-exclamation-triangle"></i>
                    <c:out value="${error}"/>
                </div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <div class="mb-3">
                    <label class="form-label">Nom d'utilisateur</label>
                    <div class="input-group">
                        <i class="bi bi-person input-icon"></i>
                        <input class="form-control" name="username" required placeholder="Entrez votre identifiant">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Mot de passe</label>
                    <div class="input-group">
                        <i class="bi bi-lock input-icon"></i>
                        <input class="form-control" type="password" name="password" required placeholder="Entrez votre mot de passe">
                    </div>
                </div>

                <button type="submit" class="btn btn-login">
                    <i class="bi bi-box-arrow-in-right me-2"></i>
                    Se connecter
                </button>
            </form>
        </div>

        <div class="login-footer">
            <div class="test-accounts">
                <h6><i class="bi bi-info-circle me-1"></i> Comptes de démonstration</h6>
                <div class="account-item">
                    <span class="role-badge role-admin">ADMIN</span>
                    <span class="account-creds"><strong>admin</strong> / admin123</span>
                </div>
                <div class="account-item">
                    <span class="role-badge role-chef">CHEF</span>
                    <span class="account-creds"><strong>chef</strong> / chef123</span>
                </div>
                <div class="account-item">
                    <span class="role-badge role-prof">PROF</span>
                    <span class="account-creds"><strong>prof1</strong> / prof123</span>
                </div>
                <div class="account-item">
                    <span class="role-badge role-etud">ÉTUDIANT</span>
                    <span class="account-creds"><strong>etudiant1</strong> / etud123</span>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>

