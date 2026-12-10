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
    :root,
    [data-bs-theme="light"] {
      --bg-canvas: #FAFAFB;
      --bg-surface: #FFFFFF;
      --bg-subtle: #F4F5F7;
      --bg-elevated: #ECEEF2;
      --border-hairline: rgba(15, 23, 42, 0.08);
      --border-strong: rgba(15, 23, 42, 0.16);
      --accent: #4F46E5;
      --accent-hover: #4338CA;
      --accent-soft: rgba(79, 70, 229, 0.08);
      --accent-text: #4F46E5;
      --text-primary: #0F172A;
      --text-secondary: #64748B;
      --text-muted: #94A3B8;
      --shadow-card: 0 12px 36px -10px rgba(15, 23, 42, 0.08), 0 2px 8px rgba(15, 23, 42, 0.03);
      --error-bg: rgba(239, 68, 68, 0.08);
      --error-border: rgba(239, 68, 68, 0.22);
      --error-text: #DC2626;
    }

    [data-bs-theme="dark"] {
      --bg-canvas: #09090B;
      --bg-surface: #111115;
      --bg-subtle: #18181D;
      --bg-elevated: #222229;
      --border-hairline: rgba(255, 255, 255, 0.08);
      --border-strong: rgba(255, 255, 255, 0.16);
      --accent: #6366F1;
      --accent-hover: #4F46E5;
      --accent-soft: rgba(99, 102, 241, 0.14);
      --accent-text: #A5B4FC;
      --text-primary: #FAFAFA;
      --text-secondary: #A1A1AA;
      --text-muted: #71717A;
      --shadow-card: 0 20px 48px rgba(0, 0, 0, 0.55);
      --error-bg: rgba(239, 68, 68, 0.12);
      --error-border: rgba(239, 68, 68, 0.28);
      --error-text: #FCA5A5;
    }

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
      color: var(--text-primary);
      min-height: 100dvh;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      -webkit-font-smoothing: antialiased;
      transition: background-color 0.2s ease, color 0.2s ease;
    }

    h1, .brand-name {
      font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
      letter-spacing: -0.025em;
    }

    /* Minimal Top Bar */
    .top-bar {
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
      gap: 0.55rem;
      text-decoration: none;
      color: var(--text-primary);
      font-weight: 700;
      font-size: 1.05rem;
    }

    .brand-icon {
      width: 30px;
      height: 30px;
      background: var(--accent);
      color: #fff;
      border-radius: 8px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 0.88rem;
    }

    .icon-btn {
      width: 34px;
      height: 34px;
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

    /* Centered Viewport Stage */
    .auth-stage {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 1rem;
    }

    .auth-card {
      width: 100%;
      max-width: 380px;
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      border-radius: 18px;
      padding: 2rem 1.75rem;
      box-shadow: var(--shadow-card);
    }

    .auth-title {
      font-size: 1.45rem;
      font-weight: 700;
      margin-bottom: 0.35rem;
      color: var(--text-primary);
    }

    .auth-subtitle {
      font-size: 0.875rem;
      color: var(--text-secondary);
      margin-bottom: 1.5rem;
    }

    /* Error Alert */
    .auth-error {
      display: flex;
      align-items: center;
      gap: 8px;
      background: var(--error-bg);
      border: 1px solid var(--error-border);
      color: var(--error-text);
      border-radius: 10px;
      padding: 0.65rem 0.85rem;
      font-size: 0.84rem;
      font-weight: 500;
      margin-bottom: 1rem;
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

    .auth-input {
      background-color: var(--bg-subtle);
      border: 1px solid var(--border-hairline);
      border-radius: 10px;
      color: var(--text-primary);
      padding: 0.65rem 0.85rem;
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

    .password-toggle-btn {
      position: absolute;
      right: 10px;
      background: transparent;
      border: none;
      color: var(--text-muted);
      padding: 4px;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    .password-toggle-btn:hover {
      color: var(--text-primary);
    }

    .btn-auth-submit {
      background: var(--accent);
      color: #fff;
      border: none;
      border-radius: 10px;
      padding: 0.68rem 1rem;
      font-weight: 600;
      font-size: 0.92rem;
      transition: background-color 0.15s ease, transform 0.15s ease;
    }

    .btn-auth-submit:hover {
      background: var(--accent-hover);
      color: #fff;
      transform: translateY(-1px);
    }

    .auth-footer-note {
      text-align: center;
      margin-top: 1.25rem;
      font-size: 0.84rem;
      color: var(--text-secondary);
    }

    .auth-link {
      color: var(--accent-text);
      font-weight: 600;
      text-decoration: none;
    }

    .auth-link:hover {
      text-decoration: underline;
    }

    /* Subtle Bottom Copyright */
    .bottom-note {
      text-align: center;
      padding: 0.85rem 1rem;
      font-size: 0.78rem;
      color: var(--text-muted);
      flex-shrink: 0;
    }

    @media (max-height: 600px) {
      .top-bar { padding: 0.65rem 1rem; }
      .auth-card { padding: 1.5rem 1.4rem; }
      .bottom-note { padding: 0.5rem 1rem; }
    }
  </style>
</head>
<body>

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

  <main class="auth-stage">
    <section class="auth-card">
      <h1 class="auth-title">Sign in</h1>
      <p class="auth-subtitle">Enter your credentials to continue to ConnectHub.</p>

      <form action="${pageContext.request.contextPath}/login" method="post">
        <c:if test="${not empty loginError}">
          <div class="auth-error" role="alert">
            <i class="bi bi-exclamation-circle-fill"></i>
            <span><c:out value="${loginError}" /></span>
          </div>
        </c:if>

        <div class="mb-3">
          <label class="form-label form-label-custom" for="loginEmail">Email</label>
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

        <div class="mb-4">
          <label class="form-label form-label-custom" for="loginPassword">Password</label>
          <div class="input-wrapper">
            <input
              id="loginPassword"
              class="form-control auth-input pe-5"
              type="password"
              name="password"
              placeholder="••••••••"
              autocomplete="current-password"
              required
            />
            <button type="button" id="togglePassword" class="password-toggle-btn" aria-label="Show password" title="Show or hide password">
              <i class="bi bi-eye" id="togglePasswordIcon"></i>
            </button>
          </div>
        </div>

        <button type="submit" class="btn btn-auth-submit w-100">
          Sign In
        </button>
      </form>

      <div class="auth-footer-note">
        Don't have an account?
        <a href="${pageContext.request.contextPath}/register" class="auth-link">Create one</a>
      </div>
    </section>
  </main>

  <footer class="bottom-note">
    &copy; 2026 ConnectHub
  </footer>

  <script>
    const themeToggleBtn = document.getElementById('themeToggle');
    themeToggleBtn.addEventListener('click', () => {
      const currentTheme = document.documentElement.getAttribute('data-bs-theme');
      const nextTheme = currentTheme === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-bs-theme', nextTheme);
      localStorage.setItem('connecthub-theme', nextTheme);
    });

    const togglePasswordBtn = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('loginPassword');
    const togglePasswordIcon = document.getElementById('togglePasswordIcon');

    togglePasswordBtn.addEventListener('click', () => {
      const isPassword = passwordInput.getAttribute('type') === 'password';
      passwordInput.setAttribute('type', isPassword ? 'text' : 'password');
      togglePasswordIcon.classList.toggle('bi-eye', !isPassword);
      togglePasswordIcon.classList.toggle('bi-eye-slash', isPassword);
    });
  </script>
</body>
</html>
