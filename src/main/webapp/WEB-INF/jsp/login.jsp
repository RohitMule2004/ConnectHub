<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Sign In</title>

  <!-- Prevent theme flicker & sync with index.jsp -->
  <script>
    (function () {
      const savedTheme = localStorage.getItem('connecthub-theme');
      const prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
      const theme = savedTheme || (prefersDark ? 'dark' : 'light');
      document.documentElement.setAttribute('data-bs-theme', theme);
    })();
  </script>

  <!-- Google Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 & Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <style>
    /* =========================================
       THEME TOKENS
    ========================================= */
    :root,
    [data-bs-theme="light"] {
      --bg-canvas: #F8FAFC;
      --bg-surface: #FFFFFF;
      --bg-subtle: #F1F5F9;
      --bg-elevated: #E2E8F0;
      --border-hairline: rgba(15, 23, 42, 0.08);
      --border-strong: rgba(15, 23, 42, 0.16);
      --accent: #4F46E5;
      --accent-hover: #4338CA;
      --accent-soft: rgba(79, 70, 229, 0.09);
      --accent-border: rgba(79, 70, 229, 0.20);
      --accent-text: #4F46E5;
      --text-primary: #0F172A;
      --text-secondary: #475569;
      --text-muted: #64748B;
      --shadow-card: 0 20px 50px -12px rgba(15, 23, 42, 0.10), 0 4px 16px -4px rgba(15, 23, 42, 0.04);
      --bg-glow: radial-gradient(ellipse 75% 55% at 50% 0%, rgba(79, 70, 229, 0.10), transparent 70%);
      --bubble-tint: rgba(79, 70, 229, 0.06);
      --bubble-stroke: rgba(79, 70, 229, 0.12);
      --error-bg: rgba(239, 68, 68, 0.08);
      --error-border: rgba(239, 68, 68, 0.24);
      --error-text: #DC2626;
      --info-bg: rgba(79, 70, 229, 0.07);
      --info-border: rgba(79, 70, 229, 0.20);
    }

    [data-bs-theme="dark"] {
      --bg-canvas: #09090B;
      --bg-surface: #111115;
      --bg-subtle: #18181E;
      --bg-elevated: #23232C;
      --border-hairline: rgba(255, 255, 255, 0.08);
      --border-strong: rgba(255, 255, 255, 0.16);
      --accent: #6366F1;
      --accent-hover: #4F46E5;
      --accent-soft: rgba(99, 102, 241, 0.15);
      --accent-border: rgba(99, 102, 241, 0.28);
      --accent-text: #A5B4FC;
      --text-primary: #FAFAFA;
      --text-secondary: #A1A1AA;
      --text-muted: #71717A;
      --shadow-card: 0 24px 60px rgba(0, 0, 0, 0.65);
      --bg-glow: radial-gradient(ellipse 75% 55% at 50% 0%, rgba(99, 102, 241, 0.16), transparent 70%);
      --bubble-tint: rgba(99, 102, 241, 0.08);
      --bubble-stroke: rgba(99, 102, 241, 0.16);
      --error-bg: rgba(239, 68, 68, 0.12);
      --error-border: rgba(239, 68, 68, 0.30);
      --error-text: #FCA5A5;
      --info-bg: rgba(99, 102, 241, 0.12);
      --info-border: rgba(99, 102, 241, 0.28);
    }

    /* =========================================
       BASE & VIEWPORT LAYOUT
    ========================================= */
    * {
      box-sizing: border-box;
    }

    html, body {
      height: 100%;
      margin: 0;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      background-color: var(--bg-canvas);
      background-image: var(--bg-glow);
      color: var(--text-primary);
      min-height: 100dvh;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      position: relative;
      overflow-x: hidden;
      -webkit-font-smoothing: antialiased;
      transition: background-color 0.2s ease, color 0.2s ease;
    }

    h1, .brand-name {
      font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
      letter-spacing: -0.025em;
    }

    /* Subtle Messaging Background Motifs */
    .chat-bg-layer {
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: 0;
      overflow: hidden;
    }

    .bg-bubble {
      position: absolute;
      color: var(--bubble-tint);
      stroke: var(--bubble-stroke);
    }

    .bg-bubble-left {
      top: 14%;
      left: 6%;
      width: 140px;
      height: 140px;
      transform: rotate(-8deg);
    }

    .bg-bubble-right {
      bottom: 12%;
      right: 7%;
      width: 170px;
      height: 170px;
      transform: rotate(10deg);
    }

    @media (max-width: 767px) {
      .bg-bubble-left { width: 90px; height: 90px; left: -10px; top: 10%; }
      .bg-bubble-right { width: 110px; height: 110px; right: -15px; bottom: 8%; }
    }

    /* =========================================
       TOP BAR
    ========================================= */
    .top-bar {
      position: relative;
      z-index: 2;
      width: 100%;
      padding: 1rem 1.5rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-shrink: 0;
    }

    .brand-link {
      display: inline-flex;
      align-items: center;
      gap: 0.6rem;
      text-decoration: none;
      color: var(--text-primary);
      font-weight: 700;
      font-size: 1.05rem;
    }

    .brand-icon {
      width: 32px;
      height: 32px;
      background: var(--accent);
      color: #fff;
      border-radius: 9px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 0.92rem;
      box-shadow: 0 4px 12px rgba(79, 70, 229, 0.25);
    }

    .icon-btn {
      width: 36px;
      height: 36px;
      border-radius: 999px;
      border: 1px solid var(--border-hairline);
      background: var(--bg-surface);
      color: var(--text-secondary);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      text-decoration: none;
      transition: background-color 0.15s ease, color 0.15s ease, border-color 0.15s ease;
    }

    .icon-btn:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: var(--border-strong);
    }

    [data-bs-theme="light"] .icon-sun { display: none; }
    [data-bs-theme="dark"] .icon-moon { display: none; }

    /* =========================================
       CENTERED AUTH CARD
    ========================================= */
    .auth-stage {
      position: relative;
      z-index: 2;
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 1rem;
    }

    .auth-card {
      width: 100%;
      max-width: 410px;
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      border-radius: 20px;
      padding: 2rem 1.85rem;
      box-shadow: var(--shadow-card);
    }

    .chat-badge-header {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      margin-bottom: 1.25rem;
    }

    .chat-illustration-chip {
      width: 44px;
      height: 44px;
      border-radius: 12px;
      background: var(--accent-soft);
      border: 1px solid var(--accent-border);
      color: var(--accent-text);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.25rem;
      flex-shrink: 0;
    }

    .auth-title {
      font-size: 1.35rem;
      font-weight: 700;
      margin: 0;
      color: var(--text-primary);
    }

    .auth-subtitle {
      font-size: 0.84rem;
      color: var(--text-secondary);
      margin: 0.15rem 0 0;
    }

    /* Alerts */
    .auth-alert {
      display: flex;
      align-items: flex-start;
      gap: 9px;
      border-radius: 11px;
      padding: 0.7rem 0.9rem;
      font-size: 0.84rem;
      font-weight: 500;
      margin-bottom: 1rem;
    }

    .auth-error {
      background: var(--error-bg);
      border: 1px solid var(--error-border);
      color: var(--error-text);
    }

    .auth-info {
      background: var(--info-bg);
      border: 1px solid var(--info-border);
      color: var(--text-secondary);
    }

    /* Form Controls */
    .form-label-custom {
      font-size: 0.82rem;
      font-weight: 600;
      color: var(--text-primary);
      margin-bottom: 0.35rem;
    }

    .input-wrapper {
      position: relative;
      display: flex;
      align-items: center;
    }

    .input-icon-left {
      position: absolute;
      left: 13px;
      color: var(--text-muted);
      font-size: 0.95rem;
      pointer-events: none;
    }

    .auth-input {
      background-color: var(--bg-subtle);
      border: 1px solid var(--border-hairline);
      border-radius: 11px;
      color: var(--text-primary);
      padding: 0.65rem 0.85rem 0.65rem 2.4rem;
      font-size: 0.9rem;
      transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
    }

    .auth-input::placeholder {
      color: var(--text-muted);
    }

    .auth-input:focus {
      background-color: var(--bg-surface);
      border-color: var(--accent);
      color: var(--text-primary);
      box-shadow: 0 0 0 3px var(--accent-soft);
      outline: none;
    }

    .auth-input.is-invalid {
      border-color: var(--error-text);
      background-image: none;
    }

    .input-wrapper:has(.is-invalid) + .invalid-feedback {
      display: block;
    }

    .password-toggle-btn {
      position: absolute;
      right: 10px;
      background: transparent;
      border: none;
      color: var(--text-muted);
      padding: 4px 6px;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    .password-toggle-btn:hover {
      color: var(--text-primary);
    }

    .form-check-input:checked {
      background-color: var(--accent);
      border-color: var(--accent);
    }

    .form-check-input:focus {
      box-shadow: 0 0 0 3px var(--accent-soft);
      border-color: var(--accent);
    }

    .remember-label {
      font-size: 0.83rem;
      color: var(--text-secondary);
      cursor: pointer;
      user-select: none;
    }

    .auth-link {
      color: var(--accent-text);
      font-size: 0.83rem;
      font-weight: 600;
      text-decoration: none;
    }

    .auth-link:hover {
      text-decoration: underline;
    }

    .btn-auth-submit {
      background: var(--accent);
      color: #fff;
      border: none;
      border-radius: 11px;
      padding: 0.72rem 1rem;
      font-weight: 600;
      font-size: 0.92rem;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      box-shadow: 0 4px 14px rgba(79, 70, 229, 0.25);
      transition: background-color 0.15s ease, transform 0.15s ease, opacity 0.15s ease;
    }

    .btn-auth-submit:hover:not(:disabled) {
      background: var(--accent-hover);
      color: #fff;
      transform: translateY(-1px);
    }

    .btn-auth-submit:disabled {
      opacity: 0.78;
      cursor: not-allowed;
    }

    .auth-footer-note {
      text-align: center;
      margin-top: 1.25rem;
      padding-top: 1.1rem;
      border-top: 1px solid var(--border-hairline);
      font-size: 0.84rem;
      color: var(--text-secondary);
    }

    .bottom-note {
      position: relative;
      z-index: 2;
      text-align: center;
      padding: 0.75rem 1rem;
      font-size: 0.78rem;
      color: var(--text-muted);
      flex-shrink: 0;
    }

    @media (max-width: 480px) {
      .top-bar { padding: 0.85rem 1rem; }
      .auth-card { padding: 1.65rem 1.3rem; border-radius: 16px; }
    }
  </style>
</head>
<body>

  <!-- Subtle Messaging-Themed Background -->
  <div class="chat-bg-layer" aria-hidden="true">
    <svg class="bg-bubble bg-bubble-left" viewBox="0 0 120 120" fill="currentColor">
      <path d="M20 26C20 18.268 26.268 12 34 12H86C93.732 12 100 18.268 100 26V66C100 73.732 93.732 80 86 80H46L26 98V80H34C26.268 80 20 73.732 20 66V26Z" stroke-width="2" />
    </svg>
    <svg class="bg-bubble bg-bubble-right" viewBox="0 0 120 120" fill="currentColor">
      <path d="M100 30C100 22.268 93.732 16 86 16H34C26.268 16 20 22.268 20 30V70C20 77.732 26.268 84 34 84H74L94 102V84H86C93.732 84 100 77.732 100 70V30Z" stroke-width="2" />
    </svg>
  </div>

  <!-- Minimal Top Bar -->
  <header class="top-bar">
    <a class="brand-link" href="${pageContext.request.contextPath}/">
      <span class="brand-icon"><i class="bi bi-chat-square-text-fill"></i></span>
      <span class="brand-name">ConnectHub</span>
    </a>

    <div class="d-flex align-items-center gap-2">
      <button type="button" id="themeToggle" class="icon-btn" aria-label="Toggle theme" title="Switch theme">
        <i class="bi bi-moon-stars-fill icon-moon"></i>
        <i class="bi bi-sun-fill icon-sun"></i>
      </button>
      <a href="${pageContext.request.contextPath}/" class="icon-btn" aria-label="Back to home" title="Home">
        <i class="bi bi-house"></i>
      </a>
    </div>
  </header>

  <!-- Centered Login Card -->
  <main class="auth-stage">
    <section class="auth-card">
      <div class="chat-badge-header">
        <div class="chat-illustration-chip" aria-hidden="true">
          <i class="bi bi-chat-dots-fill"></i>
        </div>
        <div>
          <h1 class="auth-title">Welcome back</h1>
          <p class="auth-subtitle">Sign in to your real-time workspace</p>
        </div>
      </div>

      <!-- Backend Authentication Error -->
      <c:if test="${not empty loginError}">
        <div class="auth-alert auth-error" role="alert" id="backendErrorAlert">
          <i class="bi bi-exclamation-circle-fill mt-1"></i>
          <span><c:out value="${loginError}" /></span>
        </div>
      </c:if>

      <!-- Client Validation / Forgot Password Notice -->
      <div class="auth-alert auth-error d-none" role="alert" id="clientErrorAlert">
        <i class="bi bi-exclamation-triangle-fill mt-1"></i>
        <span id="clientErrorText"></span>
      </div>

      <div class="auth-alert auth-info d-none" role="status" id="forgotPasswordAlert">
        <i class="bi bi-info-circle-fill mt-1" style="color: var(--accent-text);"></i>
        <span>Please contact your workspace administrator to reset your password.</span>
      </div>

      <form id="loginForm" action="${pageContext.request.contextPath}/login" method="post" novalidate>
        <div class="mb-3">
          <label class="form-label form-label-custom" for="loginEmail">Email Address</label>
          <div class="input-wrapper">
            <i class="bi bi-envelope input-icon-left"></i>
            <input
              id="loginEmail"
              class="form-control auth-input"
              type="email"
              name="email"
              placeholder="you@example.com"
              autocomplete="email"
              required
            />
          </div>
          <div class="invalid-feedback" id="emailFeedback">Please enter a valid email address.</div>
        </div>

        <div class="mb-3">
          <div class="d-flex justify-content-between align-items-center mb-1">
            <label class="form-label form-label-custom mb-0" for="loginPassword">Password</label>
            <a href="#forgot-password" id="forgotPasswordLink" class="auth-link">Forgot password?</a>
          </div>
          <div class="input-wrapper">
            <i class="bi bi-lock input-icon-left"></i>
            <input
              id="loginPassword"
              class="form-control auth-input pe-5"
              type="password"
              name="password"
              placeholder="Enter your password"
              autocomplete="current-password"
              required
            />
            <button type="button" id="togglePassword" class="password-toggle-btn" aria-label="Show password" title="Show or hide password">
              <i class="bi bi-eye" id="togglePasswordIcon"></i>
            </button>
          </div>
          <div class="invalid-feedback" id="passwordFeedback">Please enter your password.</div>
        </div>

        <div class="d-flex align-items-center justify-content-between mb-4">
          <div class="form-check">
            <input class="form-check-input" type="checkbox" id="rememberMe" />
            <label class="form-check-label remember-label" for="rememberMe">Remember me</label>
          </div>
        </div>

        <button type="submit" id="submitBtn" class="btn btn-auth-submit w-100">
          <span id="submitBtnText">Sign In</span>
          <span id="submitSpinner" class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
        </button>
      </form>

      <div class="auth-footer-note">
        New to ConnectHub?
        <a href="${pageContext.request.contextPath}/register" class="auth-link">Create an account</a>
      </div>
    </section>
  </main>

  <footer class="bottom-note">
    &copy; 2026 ConnectHub &middot; Real-time messaging
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    (function () {
      const themeToggleBtn = document.getElementById('themeToggle');
      const loginForm = document.getElementById('loginForm');
      const emailInput = document.getElementById('loginEmail');
      const passwordInput = document.getElementById('loginPassword');
      const rememberMe = document.getElementById('rememberMe');
      const togglePasswordBtn = document.getElementById('togglePassword');
      const togglePasswordIcon = document.getElementById('togglePasswordIcon');
      const forgotPasswordLink = document.getElementById('forgotPasswordLink');
      const forgotPasswordAlert = document.getElementById('forgotPasswordAlert');
      const clientErrorAlert = document.getElementById('clientErrorAlert');
      const clientErrorText = document.getElementById('clientErrorText');
      const submitBtn = document.getElementById('submitBtn');
      const submitBtnText = document.getElementById('submitBtnText');
      const submitSpinner = document.getElementById('submitSpinner');
      const hasBackendError = Boolean(document.getElementById('backendErrorAlert'));

      // 1. Theme toggle synced with localStorage
      themeToggleBtn.addEventListener('click', () => {
        const currentTheme = document.documentElement.getAttribute('data-bs-theme');
        const nextTheme = currentTheme === 'dark' ? 'light' : 'dark';
        document.documentElement.setAttribute('data-bs-theme', nextTheme);
        localStorage.setItem('connecthub-theme', nextTheme);
      });

      // 2. Restore email on failed login redirect or if Remember Me was enabled
      const rememberedEmail = localStorage.getItem('connecthub-remembered-email');
      const lastAttemptedEmail = sessionStorage.getItem('connecthub-last-email');

      if (hasBackendError && lastAttemptedEmail) {
        emailInput.value = lastAttemptedEmail;
      } else if (rememberedEmail) {
        emailInput.value = rememberedEmail;
        rememberMe.checked = true;
      }
      sessionStorage.removeItem('connecthub-last-email');

      // 3. Password visibility toggle
      togglePasswordBtn.addEventListener('click', () => {
        const isPassword = passwordInput.getAttribute('type') === 'password';
        passwordInput.setAttribute('type', isPassword ? 'text' : 'password');
        togglePasswordIcon.classList.toggle('bi-eye', !isPassword);
        togglePasswordIcon.classList.toggle('bi-eye-slash', isPassword);
        togglePasswordBtn.setAttribute('aria-label', isPassword ? 'Hide password' : 'Show password');
      });

      // 4. Forgot password notice
      forgotPasswordLink.addEventListener('click', (e) => {
        e.preventDefault();
        forgotPasswordAlert.classList.toggle('d-none');
      });

      // Clear invalid state as user types
      [emailInput, passwordInput].forEach((input) => {
        input.addEventListener('input', () => {
          input.classList.remove('is-invalid');
          clientErrorAlert.classList.add('d-none');
        });
      });

      // 5. Client-side validation & double-submit prevention
      let isSubmitting = false;
      loginForm.addEventListener('submit', (e) => {
        if (isSubmitting) {
          e.preventDefault();
          return;
        }

        const emailVal = emailInput.value.trim();
        const passwordVal = passwordInput.value;
        let valid = true;

        if (!emailVal || !emailInput.checkValidity()) {
          emailInput.classList.add('is-invalid');
          valid = false;
        } else {
          emailInput.classList.remove('is-invalid');
        }

        if (!passwordVal || passwordVal.trim().length === 0) {
          passwordInput.classList.add('is-invalid');
          valid = false;
        } else {
          passwordInput.classList.remove('is-invalid');
        }

        if (!valid) {
          e.preventDefault();
          clientErrorText.textContent = 'Please enter both a valid email address and your password.';
          clientErrorAlert.classList.remove('d-none');
          return;
        }

        // Preserve email for failed-login redirect & Remember Me
        sessionStorage.setItem('connecthub-last-email', emailVal);
        if (rememberMe.checked) {
          localStorage.setItem('connecthub-remembered-email', emailVal);
        } else {
          localStorage.removeItem('connecthub-remembered-email');
        }

        isSubmitting = true;
        submitBtn.disabled = true;
        submitBtnText.textContent = 'Signing in...';
        submitSpinner.classList.remove('d-none');
      });
    })();
  </script>
</body>
</html>
