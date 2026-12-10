<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Create Account</title>

  <!-- Prevent theme flicker & sync with index.jsp / login.jsp -->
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
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 & Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <!-- Lenis Smooth Scroll CSS -->
  <link rel="stylesheet" href="https://unpkg.com/lenis@1.1.18/dist/lenis.css" />

  <style>
    /* =========================================
       THEME TOKENS — CRISP LIGHT (DEFAULT)
    ========================================= */
    :root,
    [data-bs-theme="light"] {
      --bg-canvas: #FFFFFF;
      --bg-subtle: #F8FAFC;
      --bg-surface: #FFFFFF;
      --bg-elevated: #F1F5F9;
      --navbar-bg: rgba(255, 255, 255, 0.84);
      --border-hairline: rgba(15, 23, 42, 0.08);
      --border-strong: rgba(15, 23, 42, 0.16);
      --accent: #4F46E5;
      --accent-hover: #4338CA;
      --accent-soft: rgba(79, 70, 229, 0.08);
      --accent-border: rgba(79, 70, 229, 0.18);
      --accent-text: #4F46E5;
      --text-primary: #0F172A;
      --text-secondary: #475569;
      --text-muted: #64748B;
      --shadow-sm: 0 2px 8px rgba(15, 23, 42, 0.04);
      --shadow-card: 0 24px 60px -12px rgba(15, 23, 42, 0.10), 0 4px 18px -4px rgba(15, 23, 42, 0.04);
      --hero-glow: radial-gradient(ellipse 70% 55% at 50% -10%, rgba(79, 70, 229, 0.09), transparent 70%);
      --grid-line: rgba(15, 23, 42, 0.035);
      --error-bg: rgba(239, 68, 68, 0.08);
      --error-border: rgba(239, 68, 68, 0.24);
      --error-text: #DC2626;
    }

    /* =========================================
       THEME TOKENS — DEEP SLATE DARK MODE
    ========================================= */
    [data-bs-theme="dark"] {
      --bg-canvas: #09090B;
      --bg-subtle: #0E0E12;
      --bg-surface: #121216;
      --bg-elevated: #1A1A20;
      --navbar-bg: rgba(9, 9, 11, 0.82);
      --border-hairline: rgba(255, 255, 255, 0.08);
      --border-strong: rgba(255, 255, 255, 0.18);
      --accent: #6366F1;
      --accent-hover: #4F46E5;
      --accent-soft: rgba(99, 102, 241, 0.14);
      --accent-border: rgba(99, 102, 241, 0.28);
      --accent-text: #A5B4FC;
      --text-primary: #FAFAFA;
      --text-secondary: #A1A1AA;
      --text-muted: #71717A;
      --shadow-sm: 0 2px 10px rgba(0, 0, 0, 0.28);
      --shadow-card: 0 28px 64px rgba(0, 0, 0, 0.6);
      --hero-glow: radial-gradient(ellipse 65% 50% at 50% -10%, rgba(99, 102, 241, 0.16), transparent 70%);
      --grid-line: rgba(255, 255, 255, 0.03);
      --error-bg: rgba(239, 68, 68, 0.12);
      --error-border: rgba(239, 68, 68, 0.30);
      --error-text: #FCA5A5;
    }

    /* =========================================
       BASE & TYPOGRAPHY
    ========================================= */
    html.lenis, html.lenis body {
      height: auto;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      background-color: var(--bg-canvas);
      color: var(--text-primary);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      overflow-x: hidden;
      -webkit-font-smoothing: antialiased;
      transition: background-color 0.25s ease, color 0.25s ease;
    }

    h1, h2, h3, h4, h5, .navbar-brand {
      font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
      letter-spacing: -0.025em;
      color: var(--text-primary);
    }

    .text-body-secondary-custom {
      color: var(--text-secondary);
    }

    .text-muted-custom {
      color: var(--text-muted);
    }

    /* =========================================
       TOP NAVBAR
    ========================================= */
    .navbar-minimal {
      background: var(--navbar-bg);
      backdrop-filter: blur(18px);
      -webkit-backdrop-filter: blur(18px);
      border-bottom: 1px solid var(--border-hairline);
      transition: background-color 0.25s ease, border-color 0.25s ease;
    }

    .brand-icon {
      width: 34px;
      height: 34px;
      background: var(--accent);
      color: #fff;
      border-radius: 10px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1rem;
      box-shadow: 0 4px 12px rgba(79, 70, 229, 0.28);
    }

    .theme-toggle-btn {
      width: 38px;
      height: 38px;
      border-radius: 999px;
      border: 1px solid var(--border-hairline);
      background: var(--bg-surface);
      color: var(--text-secondary);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: all 0.2s ease;
    }

    .theme-toggle-btn:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: var(--border-strong);
      transform: translateY(-1px);
    }

    [data-bs-theme="light"] .icon-sun { display: none; }
    [data-bs-theme="dark"] .icon-moon { display: none; }

    .btn-minimal-ghost {
      background: var(--bg-surface);
      color: var(--text-primary);
      border: 1px solid var(--border-hairline);
      border-radius: 999px;
      padding: 0.55rem 1.2rem;
      font-weight: 500;
      font-size: 0.88rem;
      transition: all 0.18s ease;
    }

    .btn-minimal-ghost:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: var(--border-strong);
    }

    /* =========================================
       AUTH STAGE & CARD
    ========================================= */
    .auth-stage {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 4rem 1rem 5rem;
      background-image:
        var(--hero-glow),
        linear-gradient(to right, var(--grid-line) 1px, transparent 1px),
        linear-gradient(to bottom, var(--grid-line) 1px, transparent 1px);
      background-size: 100% 100%, 48px 48px, 48px 48px;
    }

    .auth-card {
      width: 100%;
      max-width: 460px;
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      border-radius: 22px;
      padding: 2.5rem 2.25rem;
      box-shadow: var(--shadow-card);
      transition: background-color 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease;
    }

    @media (max-width: 480px) {
      .auth-card {
        padding: 2rem 1.4rem;
      }
    }

    .access-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: var(--accent-soft);
      color: var(--accent-text);
      border: 1px solid var(--accent-border);
      border-radius: 999px;
      padding: 5px 12px;
      font-size: 0.76rem;
      font-weight: 600;
      letter-spacing: 0.02em;
    }

    /* Error Alert (optional backend binding) */
    .auth-error {
      display: flex;
      align-items: flex-start;
      gap: 10px;
      background: var(--error-bg);
      border: 1px solid var(--error-border);
      color: var(--error-text);
      border-radius: 12px;
      padding: 0.75rem 0.95rem;
      font-size: 0.86rem;
      font-weight: 500;
      margin-bottom: 1.25rem;
    }

    /* Form Controls */
    .form-label-custom {
      font-size: 0.85rem;
      font-weight: 600;
      color: var(--text-primary);
      margin-bottom: 0.45rem;
    }

    .input-wrapper {
      position: relative;
      display: flex;
      align-items: center;
    }

    .input-icon-left {
      position: absolute;
      left: 14px;
      color: var(--text-muted);
      font-size: 1rem;
      pointer-events: none;
    }

    .auth-input {
      background-color: var(--bg-subtle);
      border: 1px solid var(--border-strong);
      border-radius: 12px;
      color: var(--text-primary);
      padding: 0.72rem 0.95rem 0.72rem 2.55rem;
      font-size: 0.92rem;
      transition: border-color 0.18s ease, box-shadow 0.18s ease, background-color 0.18s ease;
    }

    .auth-input::placeholder {
      color: var(--text-muted);
    }

    .auth-input:focus {
      background-color: var(--bg-surface);
      border-color: var(--accent);
      color: var(--text-primary);
      box-shadow: 0 0 0 4px var(--accent-soft);
      outline: none;
    }

    .password-toggle-btn {
      position: absolute;
      right: 12px;
      background: transparent;
      border: none;
      color: var(--text-muted);
      padding: 4px;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      transition: color 0.15s ease;
    }

    .password-toggle-btn:hover {
      color: var(--text-primary);
    }

    .btn-auth-submit {
      background: var(--accent);
      color: #fff;
      border: 1px solid transparent;
      border-radius: 12px;
      padding: 0.75rem 1.25rem;
      font-weight: 600;
      font-size: 0.94rem;
      box-shadow: 0 4px 14px rgba(79, 70, 229, 0.25);
      transition: background-color 0.18s ease, transform 0.18s ease, box-shadow 0.18s ease;
    }

    .btn-auth-submit:hover {
      background: var(--accent-hover);
      color: #fff;
      transform: translateY(-1px);
      box-shadow: 0 6px 20px rgba(79, 70, 229, 0.35);
    }

    /* Role Quick-Access Badges */
    .role-divider {
      display: flex;
      align-items: center;
      gap: 12px;
      margin: 1.5rem 0 1rem;
      color: var(--text-muted);
      font-size: 0.75rem;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      font-weight: 600;
    }

    .role-divider::before,
    .role-divider::after {
      content: "";
      flex: 1;
      height: 1px;
      background: var(--border-hairline);
    }

    .role-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 0.35rem 0.8rem;
      border-radius: 999px;
      font-size: 0.78rem;
      font-weight: 600;
      text-decoration: none;
      background: var(--bg-subtle);
      color: var(--text-secondary);
      border: 1px solid var(--border-hairline);
      transition: all 0.15s ease;
    }

    .role-pill:hover {
      background: var(--accent-soft);
      color: var(--accent-text);
      border-color: var(--accent-border);
      transform: translateY(-1px);
    }

    .dot-emerald {
      width: 7px;
      height: 7px;
      border-radius: 50%;
      background: #10B981;
    }

    .dot-amber {
      width: 7px;
      height: 7px;
      border-radius: 50%;
      background: #F59E0B;
    }

    .dot-rose {
      width: 7px;
      height: 7px;
      border-radius: 50%;
      background: #EC4899;
    }

    /* =========================================
       PROFESSIONAL MULTI-COLUMN FOOTER
    ========================================= */
    .site-footer {
      margin-top: auto;
      background: var(--bg-subtle);
      border-top: 1px solid var(--border-hairline);
      padding: 3.5rem 0 2rem;
    }

    .footer-heading {
      font-size: 0.78rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      color: var(--text-primary);
      margin-bottom: 1rem;
    }

    .footer-link {
      display: inline-block;
      color: var(--text-secondary);
      text-decoration: none;
      font-size: 0.88rem;
      margin-bottom: 0.55rem;
      transition: color 0.15s ease, transform 0.15s ease;
    }

    .footer-link:hover {
      color: var(--accent-text);
      transform: translateX(2px);
    }

    .live-dot {
      width: 7px;
      height: 7px;
      background-color: #10B981;
      border-radius: 50%;
    }

    .social-btn {
      width: 36px;
      height: 36px;
      border-radius: 10px;
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      color: var(--text-secondary);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      text-decoration: none;
      transition: all 0.18s ease;
    }

    .social-btn:hover {
      background: var(--accent-soft);
      color: var(--accent-text);
      border-color: var(--accent-border);
      transform: translateY(-2px);
    }

    .footer-bottom {
      margin-top: 2.5rem;
      padding-top: 1.5rem;
      border-top: 1px solid var(--border-hairline);
    }
  </style>
</head>
<body>

  <!-- 1. MINIMAL STICKY NAVBAR -->
  <nav class="navbar navbar-minimal sticky-top py-3">
    <div class="container d-flex align-items-center justify-content-between">
      <a class="navbar-brand d-flex align-items-center gap-2 fw-bold fs-5" href="${pageContext.request.contextPath}/">
        <span class="brand-icon"><i class="bi bi-chat-square-text-fill"></i></span>
        <span>ConnectHub</span>
      </a>

      <div class="d-flex align-items-center gap-2">
        <!-- Dark / Light Mode Toggle -->
        <button type="button" id="themeToggle" class="theme-toggle-btn" aria-label="Toggle dark mode" title="Switch theme">
          <i class="bi bi-moon-stars-fill icon-moon"></i>
          <i class="bi bi-sun-fill icon-sun"></i>
        </button>

        <a href="${pageContext.request.contextPath}/" class="btn btn-minimal-ghost">
          <i class="bi bi-arrow-left me-1"></i> Home
        </a>
      </div>
    </div>
  </nav>

  <!-- 2. MAIN REGISTER SECTION -->
  <main class="auth-stage">
    <section class="auth-card">
      <div class="text-center mb-4">
        <div class="access-pill mb-3">
          <i class="bi bi-person-plus-fill"></i>
          <span>Join ConnectHub</span>
        </div>
        <h1 class="h3 fw-bold mb-1">Create your account</h1>
        <p class="small text-body-secondary-custom mb-0">
          Start private &amp; group messaging in a calm, focused workspace.
        </p>
      </div>

      <form action="${pageContext.request.contextPath}/register" method="post">
        <c:if test="${not empty registerError}">
          <div class="auth-error" role="alert">
            <i class="bi bi-exclamation-circle-fill mt-1"></i>
            <span><c:out value="${registerError}" /></span>
          </div>
        </c:if>

        <div class="mb-3">
          <label class="form-label form-label-custom" for="regFullName">Full Name</label>
          <div class="input-wrapper">
            <i class="bi bi-person input-icon-left"></i>
            <input
              id="regFullName"
              class="form-control auth-input"
              type="text"
              name="fullname"
              placeholder="Rohit Mule"
              autocomplete="name"
              required
            />
          </div>
        </div>

        <div class="mb-3">
          <label class="form-label form-label-custom" for="regUsername">Username Handle</label>
          <div class="input-wrapper">
            <i class="bi bi-at input-icon-left"></i>
            <input
              id="regUsername"
              class="form-control auth-input"
              type="text"
              name="username"
              value="<c:out value='${param.username}' />"
              placeholder="rohit_dev"
              autocomplete="username"
              required
            />
          </div>
        </div>

        <div class="mb-3">
          <label class="form-label form-label-custom" for="regEmail">Work or Personal Email</label>
          <div class="input-wrapper">
            <i class="bi bi-envelope input-icon-left"></i>
            <input
              id="regEmail"
              class="form-control auth-input"
              type="email"
              name="email"
              placeholder="rohit@connecthub.io"
              autocomplete="email"
              required
            />
          </div>
        </div>

        <div class="mb-4">
          <label class="form-label form-label-custom" for="regPassword">Password</label>
          <div class="input-wrapper">
            <i class="bi bi-lock input-icon-left"></i>
            <input
              id="regPassword"
              class="form-control auth-input pe-5"
              type="password"
              name="passwordHash"
              placeholder="Minimum 8 characters"
              minlength="8"
              autocomplete="new-password"
              required
            />
            <button type="button" id="togglePassword" class="password-toggle-btn" aria-label="Show password" title="Show or hide password">
              <i class="bi bi-eye" id="togglePasswordIcon"></i>
            </button>
          </div>
        </div>

        <button type="submit" class="btn btn-auth-submit w-100">
          Create Account <i class="bi bi-arrow-right ms-1"></i>
        </button>
      </form>

      <div class="text-center mt-4 small text-body-secondary-custom">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login" class="fw-semibold text-decoration-none" style="color: var(--accent-text);">
          Sign In
        </a>
      </div>

      <div class="role-divider">Quick Access</div>

      <div class="d-flex flex-wrap justify-content-center gap-2">
        <a href="${pageContext.request.contextPath}/chat" class="role-pill">
          <span class="dot-emerald"></span> User Chat
        </a>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="role-pill">
          <span class="dot-amber"></span> Admin
        </a>
        <a href="${pageContext.request.contextPath}/super-admin/dashboard" class="role-pill">
          <span class="dot-rose"></span> Super Admin
        </a>
      </div>
    </section>
  </main>

  <!-- 3. PROFESSIONAL MULTI-COLUMN FOOTER -->
  <footer class="site-footer">
    <div class="container">
      <div class="row g-4 justify-content-between">

        <!-- Brand & Summary -->
        <div class="col-lg-4">
          <a class="d-inline-flex align-items-center gap-2 fw-bold fs-5 text-decoration-none mb-3" style="color: var(--text-primary);" href="${pageContext.request.contextPath}/">
            <span class="brand-icon" style="width: 30px; height: 30px; font-size: 0.85rem; border-radius: 8px;">
              <i class="bi bi-chat-square-text-fill"></i>
            </span>
            <span>ConnectHub</span>
          </a>
          <p class="small lh-lg text-body-secondary-custom mb-3" style="max-width: 320px;">
            A calm, high-speed messaging workspace built for private chats, file collaboration, and safe community management.
          </p>
          <div class="d-inline-flex align-items-center gap-2 small mb-4 px-3 py-1 rounded-pill" style="background: var(--bg-surface); border: 1px solid var(--border-hairline); color: var(--text-secondary);">
            <span class="live-dot"></span>
            <span>All systems operational</span>
          </div>
          <div class="d-flex gap-2">
            <a href="#" class="social-btn" aria-label="GitHub"><i class="bi bi-github"></i></a>
            <a href="#" class="social-btn" aria-label="Twitter"><i class="bi bi-twitter-x"></i></a>
            <a href="#" class="social-btn" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
          </div>
        </div>

        <!-- Navigation -->
        <div class="col-6 col-md-4 col-lg-2">
          <div class="footer-heading">Platform</div>
          <ul class="list-unstyled mb-0">
            <li><a href="${pageContext.request.contextPath}/" class="footer-link">Home</a></li>
            <li><a href="${pageContext.request.contextPath}/#features" class="footer-link">Features</a></li>
            <li><a href="${pageContext.request.contextPath}/chat" class="footer-link">Workspace</a></li>
          </ul>
        </div>

        <!-- Account -->
        <div class="col-6 col-md-4 col-lg-2">
          <div class="footer-heading">Account</div>
          <ul class="list-unstyled mb-0">
            <li><a href="${pageContext.request.contextPath}/login" class="footer-link">Sign In</a></li>
            <li><a href="${pageContext.request.contextPath}/register" class="footer-link">Create Account</a></li>
          </ul>
        </div>

        <!-- Administration -->
        <div class="col-6 col-md-4 col-lg-2">
          <div class="footer-heading">Administration</div>
          <ul class="list-unstyled mb-0">
            <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="footer-link">Admin Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/super-admin/dashboard" class="footer-link">Super Admin</a></li>
          </ul>
        </div>

      </div>

      <div class="footer-bottom d-flex flex-column flex-md-row justify-content-between align-items-center gap-2 small text-muted-custom">
        <div>&copy; 2026 ConnectHub. All rights reserved.</div>
        <div class="d-flex gap-4">
          <a href="#" class="footer-link mb-0">Privacy Policy</a>
          <a href="#" class="footer-link mb-0">Terms of Service</a>
          <a href="#" class="footer-link mb-0">Security</a>
        </div>
      </div>
    </div>
  </footer>

  <!-- Bootstrap 5.3 JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Lenis Smooth Scroll JS -->
  <script src="https://unpkg.com/lenis@1.1.18/dist/lenis.min.js"></script>

  <script>
    // 1. Theme Toggle synced across index, login, and register via localStorage
    const themeToggleBtn = document.getElementById('themeToggle');
    themeToggleBtn.addEventListener('click', () => {
      const currentTheme = document.documentElement.getAttribute('data-bs-theme');
      const nextTheme = currentTheme === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-bs-theme', nextTheme);
      localStorage.setItem('connecthub-theme', nextTheme);
    });

    // 2. Password Visibility Toggle
    const togglePasswordBtn = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('regPassword');
    const togglePasswordIcon = document.getElementById('togglePasswordIcon');

    togglePasswordBtn.addEventListener('click', () => {
      const isPassword = passwordInput.getAttribute('type') === 'password';
      passwordInput.setAttribute('type', isPassword ? 'text' : 'password');
      togglePasswordIcon.classList.toggle('bi-eye', !isPassword);
      togglePasswordIcon.classList.toggle('bi-eye-slash', isPassword);
    });

    // 3. Initialize Lenis Smooth Scroll
    const lenis = new Lenis({
      duration: 1.15,
      easing: (t) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
      smoothWheel: true,
      touchMultiplier: 1.5
    });

    function raf(time) {
      lenis.raf(time);
      requestAnimationFrame(raf);
    }
    requestAnimationFrame(raf);
  </script>
</body>
</html>
