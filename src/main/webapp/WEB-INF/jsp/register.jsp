<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Create Account</title>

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
        <span class="badge badge-violet">Join ConnectHub</span>
        <h1>Create your account</h1>
        <p>Start private &amp; group messaging in a calm dark workspace.</p>
      </div>

      <form action="${pageContext.request.contextPath}/register" method="post">
        <div class="form-group">
          <label class="form-label" for="regFullName">Full Name</label>
          <input
            id="regFullName"
            class="form-input"
            type="text"
            name="fullname"
            placeholder="Rohit Mule"
            required
          />
        </div>

        <div class="form-group">
          <label class="form-label" for="regUsername">Username Handle</label>
          <input
            id="regUsername"
            class="form-input"
            type="text"
            name="username"
            value="<c:out value='${param.username}' />"
            placeholder="rohit_dev"
            required
          />
        </div>

        <div class="form-group">
          <label class="form-label" for="regEmail">Work or Personal Email</label>
          <input
            id="regEmail"
            class="form-input"
            type="email"
            name="email"
            placeholder="rohit@connecthub.io"
            required
          />
        </div>

        <div class="form-group">
          <label class="form-label" for="regPassword">Password</label>
          <input
            id="regPassword"
            class="form-input"
            type="password"
            name="passwordHash"
            placeholder="Minimum 8 characters"
            required
          />
        </div>

        <button type="submit" class="btn btn-primary btn-block">Create Account</button>
      </form>

      <div class="auth-footer-links">
        <div>
          Already have an account?
          <a href="${pageContext.request.contextPath}/login"><strong>Sign In</strong></a>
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
        <a href="${pageContext.request.contextPath}/login">Sign In</a>
        <a href="${pageContext.request.contextPath}/chat">Workspace</a>
      </div>
    </div>
  </footer>

</body>
</html>
