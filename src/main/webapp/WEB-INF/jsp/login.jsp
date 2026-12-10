<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Sign In</title>

  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet" />

  <!-- Spring Boot Thymeleaf/JSP hook here: th:href="@{/css/style.css}" -->
  <link rel="stylesheet" href="css/style.css" />
</head>

<style>
.error-message {
    background: #fee2e2;
    color: #dc2626;
    padding: 12px;
    border-radius: 6px;
    font-size: 14px;
    margin-bottom: 16px;
    border: 1px solid #fecaca;
}
</style>
<body>

  <main class="auth-page">
    <a href="/" class="brand-lockup">
      <img src="images/logo.svg" alt="ConnectHub Logo" />
      <span>ConnectHub</span>
    </a>

    <section class="aurora-card auth-card">
      <div class="auth-header">
        <span class="badge badge-violet">JWT Role Authentication</span>
        <h1>Welcome back</h1>
        <p>Sign in to access your real-time chats and role console.</p>
      </div>
      
      
      
      <h2>Session Testing</h2>

<p class ="userid">User ID: ${sessionScope.userId}</p>

      <!-- Spring Boot Thymeleaf/JSP hook here: Display authentication error banner with th:if="${param.error}" -->

      <!-- Spring Boot Thymeleaf/JSP hook here: th:action="@{/login}" method="post" + CSRF token input -->
     <form action="${pageContext.request.contextPath}/login" method="post">

    <!-- Login Error Message -->
    <c:if test="${not empty loginError}">
        <div class="error-message">
            ${loginError}
        </div>
    </c:if>

    <div class="form-group">
        <label class="form-label" for="loginEmail">
            Email
        </label>

        <input
            id="loginEmail"
            class="form-input"
            type="email"
            name="email"
            placeholder="Enter your email"
            required
        />
    </div>

    <div class="form-group">
        <label class="form-label" for="loginPassword">
            Password
        </label>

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
        Sign In to ConnectHub
    </button>

</form>

      <div class="auth-footer-links">
        <div>
          New to ConnectHub? <a href="${pageContext.request.contextPath}/register"><strong>Create an account</strong></a>
        </div>

        <!-- Direct Spring Boot Controller Preview Links -->
        <div class="role-preview-links">
          <a href="/chat" class="badge badge-online">User Chat (/chat)</a>
          <a href="/admin/dashboard" class="badge badge-pending">Admin (/admin/dashboard)</a>
          <a href="/super-admin/dashboard" class="badge badge-pink">Super Admin (/super-admin/dashboard)</a>
        </div>
      </div>
    </section>
  </main>
<script type="text/javascript">
        

</script>
</body>
</html>