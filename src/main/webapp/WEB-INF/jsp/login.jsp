<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Sign In</title>

  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
</head>
<body>

  <main class="auth-page">
    <a href="${pageContext.request.contextPath}/" class="brand-lockup">
      <img src="${pageContext.request.contextPath}/images/logo.svg" alt="ConnectHub Logo" />
      <span>ConnectHub</span>
    </a>

    <section class="aurora-card auth-card">
      <div class="auth-header">
        <span class="badge badge-violet">Member Access</span>
        <h1>Welcome back</h1>
        <p>Sign in to open your real-time chat workspace.</p>
      </div>

      <form action="${pageContext.request.contextPath}/login" method="post">
        <c:if test="${not empty loginError}">
          <div class="error-message">
            <c:out value="${loginError}" />
          </div>
        </c:if>

        <div class="form-group">
          <label class="form-label" for="loginEmail">Email</label>
          <input
            id="loginEmail"
            class="form-input"
            type="email"
            name="email"
            placeholder="you@connecthub.io"
            required
          />
        </div>

        <div class="form-group">
          <label class="form-label" for="loginPassword">Password</label>
          <input
            id="loginPassword"
            class="form-input"
            type="password"
            name="password"
            placeholder="Enter your password"
            required
          />
        </div>

        <button type="submit" class="btn btn-primary btn-block">
          Sign In
        </button>
      </form>

      <div class="auth-footer-links">
        <div>
          New to ConnectHub?
          <a href="${pageContext.request.contextPath}/register"><strong>Create an account</strong></a>
        </div>

        <div class="role-preview-links">
          <a href="${pageContext.request.contextPath}/chat" class="badge badge-online">User Chat</a>
          <a href="${pageContext.request.contextPath}/admin/dashboard" class="badge badge-pending">Admin</a>
          <a href="${pageContext.request.contextPath}/super-admin/dashboard" class="badge badge-pink">Super Admin</a>
        </div>
      </div>
    </section>
  </main>

  <footer class="site-footer">
    <div class="site-footer-inner">
      <div class="site-footer-brand">
        <strong>ConnectHub</strong>
        <span>&copy; 2026 All rights reserved.</span>
      </div>
      <div class="site-footer-links">
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/register">Create Account</a>
        <a href="${pageContext.request.contextPath}/chat">Workspace</a>
      </div>
    </div>
  </footer>

</body>
</html>
