<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Create Account</title>

  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet" />

  <!-- Spring Boot Thymeleaf/JSP hook here: th:href="@{/css/style.css}" -->
  <link rel="stylesheet" href="css/style.css" />
</head>
<body>

  <main class="auth-page">
    <a href="/" class="brand-lockup">
      <img src="images/logo.svg" alt="ConnectHub Logo" />
      <span>ConnectHub</span>
    </a>

    <section class="aurora-card auth-card">
      <div class="auth-header">
        <span class="badge badge-pink">Join ConnectHub</span>
        <h1>Create your account</h1>
        <p>Start private &amp; group messaging with instant WebSocket sync.</p>
      </div>


      <!-- Spring Boot Thymeleaf/JSP hook here: th:action="@{/register}" th:object="${registerRequest}" method="post" -->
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

        <button type="submit" class="btn btn-primary btn-block">Create ConnectHub Account</button>
      </form>

      <div class="auth-footer-links">
        <div>
          Already have an account? <a href="/login"><strong>Sign In</strong></a>
        </div>

        <div class="role-preview-links">
          <a href="/chat" class="badge badge-online">User Chat (/chat)</a>
          <a href="/admin/dashboard" class="badge badge-pending">Admin (/admin/dashboard)</a>
          <a href="/super-admin/dashboard" class="badge badge-pink">Super Admin (/super-admin/dashboard)</a>
        </div>
      </div>
    </section>
  </main>

</body>
</html>