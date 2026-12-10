<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Modern Real-Time Messaging</title>

  <!-- Prevent theme flicker before paint -->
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
      --headline-gradient: linear-gradient(135deg, #4F46E5 0%, #7C3AED 100%);
      --cta-bg: linear-gradient(135deg, #0F172A 0%, #1E1B4B 100%);
      --cta-text: #FFFFFF;
      --cta-subtext: #CBD5E1;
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
      --headline-gradient: linear-gradient(135deg, #FFFFFF 0%, #A5B4FC 100%);
      --cta-bg: linear-gradient(135deg, #16161F 0%, #1E1B4B 100%);
      --cta-text: #FAFAFA;
      --cta-subtext: #A1A1AA;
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
       NAVBAR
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

    .nav-link {
      color: var(--text-secondary) !important;
      font-size: 0.9rem;
      font-weight: 500;
      transition: color 0.15s ease;
    }

    .nav-link:hover {
      color: var(--text-primary) !important;
    }

    /* Theme Switch Button */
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

    /* =========================================
       BUTTONS
    ========================================= */
    .btn-minimal-primary {
      background: var(--accent);
      color: #fff;
      border: 1px solid transparent;
      border-radius: 999px;
      padding: 0.65rem 1.4rem;
      font-weight: 600;
      font-size: 0.9rem;
      box-shadow: 0 4px 14px rgba(79, 70, 229, 0.24);
      transition: background-color 0.18s ease, transform 0.18s ease, box-shadow 0.18s ease;
    }

    .btn-minimal-primary:hover {
      background: var(--accent-hover);
      color: #fff;
      transform: translateY(-1px);
      box-shadow: 0 6px 20px rgba(79, 70, 229, 0.34);
    }

    .btn-minimal-ghost {
      background: var(--bg-surface);
      color: var(--text-primary);
      border: 1px solid var(--border-hairline);
      border-radius: 999px;
      padding: 0.65rem 1.35rem;
      font-weight: 500;
      font-size: 0.9rem;
      transition: all 0.18s ease;
    }

    .btn-minimal-ghost:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: var(--border-strong);
    }

    /* =========================================
       HERO SECTION
    ========================================= */
    .hero-section {
      position: relative;
      background-image:
        var(--hero-glow),
        linear-gradient(to right, var(--grid-line) 1px, transparent 1px),
        linear-gradient(to bottom, var(--grid-line) 1px, transparent 1px);
      background-size: 100% 100%, 48px 48px, 48px 48px;
      padding: 5.5rem 0 5rem;
    }

    .status-pill {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      border-radius: 999px;
      padding: 6px 14px;
      font-size: 0.8rem;
      font-weight: 500;
      color: var(--text-secondary);
      box-shadow: var(--shadow-sm);
    }

    .live-dot {
      width: 8px;
      height: 8px;
      background-color: #10B981;
      border-radius: 50%;
      box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.22);
    }

    .gradient-text {
      background: var(--headline-gradient);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    /* Quick Start Input */
    .quick-start-box {
      background: var(--bg-surface);
      border-radius: 999px;
      padding: 5px;
      border: 1px solid var(--border-strong);
      box-shadow: var(--shadow-sm);
      transition: border-color 0.2s ease, box-shadow 0.2s ease;
    }

    .quick-start-box:focus-within {
      border-color: var(--accent);
      box-shadow: 0 0 0 4px var(--accent-soft);
    }

    .quick-start-box input {
      border: none;
      outline: none;
      box-shadow: none !important;
      padding-left: 0.85rem;
      color: var(--text-primary);
      font-size: 0.92rem;
    }

    .quick-start-box input::placeholder {
      color: var(--text-muted);
    }

    .topic-pill {
      background: var(--bg-surface);
      color: var(--text-secondary);
      border: 1px solid var(--border-hairline);
      border-radius: 999px;
      padding: 0.32rem 0.9rem;
      font-size: 0.8rem;
      font-weight: 500;
      text-decoration: none;
      transition: all 0.15s ease;
    }

    .topic-pill:hover {
      background: var(--accent-soft);
      color: var(--accent-text);
      border-color: var(--accent-border);
    }

    /* =========================================
       CHAT PREVIEW MOCKUP
    ========================================= */
    .chat-mockup-card {
      background: var(--bg-surface);
      border-radius: 22px;
      border: 1px solid var(--border-hairline);
      box-shadow: var(--shadow-card);
      overflow: hidden;
    }

    .mockup-header {
      background: var(--bg-subtle);
      padding: 1rem 1.25rem;
      border-bottom: 1px solid var(--border-hairline);
    }

    .mockup-body {
      background: var(--bg-canvas);
    }

    .avatar-circle {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      font-size: 0.85rem;
      color: #fff;
    }

    .bubble-received {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border: 1px solid var(--border-hairline);
      border-radius: 16px 16px 16px 4px;
      padding: 0.72rem 1rem;
      font-size: 0.88rem;
      max-width: 84%;
      line-height: 1.5;
    }

    .bubble-sent {
      background: var(--accent);
      color: #fff;
      border-radius: 16px 16px 4px 16px;
      padding: 0.72rem 1rem;
      font-size: 0.88rem;
      max-width: 84%;
      margin-left: auto;
      line-height: 1.5;
    }

    .file-chip {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      margin-top: 8px;
      padding: 6px 10px;
      border-radius: 10px;
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      font-size: 0.78rem;
      color: var(--text-primary);
    }

    /* =========================================
       SECTIONS & CARDS
    ========================================= */
    .section-subtle {
      background-color: var(--bg-subtle);
      border-top: 1px solid var(--border-hairline);
      border-bottom: 1px solid var(--border-hairline);
    }

    .section-divider {
      border-top: 1px solid var(--border-hairline);
    }

    .metric-item {
      padding: 1.25rem 1rem;
    }

    .feature-card {
      background: var(--bg-surface);
      border-radius: 18px;
      border: 1px solid var(--border-hairline);
      padding: 1.85rem;
      height: 100%;
      box-shadow: var(--shadow-sm);
      transition: border-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
    }

    .feature-card:hover {
      transform: translateY(-4px);
      border-color: var(--accent-border);
      box-shadow: var(--shadow-card);
    }

    .feature-icon-box {
      width: 46px;
      height: 46px;
      border-radius: 12px;
      background: var(--accent-soft);
      color: var(--accent-text);
      border: 1px solid var(--accent-border);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.2rem;
      margin-bottom: 1.15rem;
    }

    .step-card {
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      border-radius: 18px;
      padding: 1.75rem;
      height: 100%;
    }

    .step-badge {
      width: 38px;
      height: 38px;
      border-radius: 12px;
      background: var(--accent-soft);
      border: 1px solid var(--accent-border);
      color: var(--accent-text);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      font-size: 0.9rem;
      margin-bottom: 1.1rem;
    }

    /* CTA Card */
    .cta-banner {
      background: var(--cta-bg);
      border: 1px solid var(--border-hairline);
      border-radius: 24px;
      padding: 3.5rem 2rem;
      color: var(--cta-text);
      box-shadow: var(--shadow-card);
    }

    .cta-banner h2 {
      color: var(--cta-text);
    }

    .cta-banner p {
      color: var(--cta-subtext);
    }

    /* =========================================
       PROFESSIONAL MULTI-COLUMN FOOTER
    ========================================= */
    .site-footer {
      margin-top: auto;
      background: var(--bg-subtle);
      border-top: 1px solid var(--border-hairline);
      padding: 4rem 0 2rem;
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
      margin-bottom: 0.6rem;
      transition: color 0.15s ease, transform 0.15s ease;
    }

    .footer-link:hover {
      color: var(--accent-text);
      transform: translateX(2px);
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
      margin-top: 3rem;
      padding-top: 1.5rem;
      border-top: 1px solid var(--border-hairline);
    }
  </style>
</head>
<body>

  <!-- 1. STICKY NAVBAR WITH THEME SWITCHER -->
  <nav class="navbar navbar-expand-lg navbar-minimal sticky-top py-3">
    <div class="container">
      <a class="navbar-brand d-flex align-items-center gap-2 fw-bold fs-5" href="${pageContext.request.contextPath}/">
        <span class="brand-icon"><i class="bi bi-chat-square-text-fill"></i></span>
        <span>ConnectHub</span>
      </a>

      <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse" id="mainNav">
        <ul class="navbar-nav mx-auto mb-2 mb-lg-0 gap-lg-4">
          <li class="nav-item"><a class="nav-link" href="#features">Features</a></li>
          <li class="nav-item"><a class="nav-link" href="#how-it-works">How It Works</a></li>
          <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/chat">Workspace</a></li>
          <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Admin</a></li>
        </ul>

        <div class="d-flex align-items-center gap-2">
          <!-- Dark / Light Mode Toggle -->
          <button type="button" id="themeToggle" class="theme-toggle-btn me-1" aria-label="Toggle dark mode" title="Switch theme">
            <i class="bi bi-moon-stars-fill icon-moon"></i>
            <i class="bi bi-sun-fill icon-sun"></i>
          </button>

          <a href="${pageContext.request.contextPath}/login" class="btn btn-minimal-ghost btn-sm px-3 py-2">Sign In</a>
          <a href="${pageContext.request.contextPath}/register" class="btn btn-minimal-primary btn-sm px-3 py-2">Get Started</a>
        </div>
      </div>
    </div>
  </nav>

  <!-- 2. HERO SECTION -->
  <section class="hero-section">
    <div class="container">
      <div class="row align-items-center g-5">

        <!-- Left Column -->
        <div class="col-lg-6">
          <div class="status-pill mb-4">
            <span class="live-dot"></span>
            <span>Real-Time Messaging Workspace</span>
          </div>

          <h1 class="display-4 fw-bold lh-sm mb-3">
            Focused conversations, <span class="gradient-text">built for speed.</span>
          </h1>

          <p class="lead mb-4 text-body-secondary-custom" style="font-size: 1.06rem; line-height: 1.65;">
            Private 1-on-1 chats, instant file sharing, and built-in community moderation—wrapped in a crisp, distraction-free workspace with light and dark modes.
          </p>

          <!-- Instant Entry Form -> Routes to Register -->
          <form action="${pageContext.request.contextPath}/register" method="get" class="quick-start-box d-flex align-items-center mb-3">
            <i class="bi bi-at ms-3 fs-5 text-muted-custom"></i>
            <input type="text" name="username" class="form-control bg-transparent" placeholder="Pick a username to begin..." required />
            <button type="submit" class="btn btn-minimal-primary text-nowrap">
              Start <i class="bi bi-arrow-right ms-1"></i>
            </button>
          </form>

          <!-- Quick Room Pills -->
          <div class="d-flex flex-wrap align-items-center gap-2 mt-3">
            <span class="small me-1 text-muted-custom">Popular channels:</span>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#general</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#java-devs</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#design</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#random</a>
          </div>
        </div>

        <!-- Right Column: Interactive-Look Chat Preview -->
        <div class="col-lg-6">
          <div class="chat-mockup-card">
            <div class="mockup-header d-flex align-items-center justify-content-between">
              <div class="d-flex align-items-center gap-3">
                <div class="avatar-circle" style="background: var(--accent);">AV</div>
                <div>
                  <div class="fw-semibold d-flex align-items-center gap-2" style="font-size: 0.94rem; color: var(--text-primary);">
                    Aarav Verma
                    <span class="live-dot" style="width: 7px; height: 7px; box-shadow: none;"></span>
                  </div>
                  <div class="small text-muted-custom" style="font-size: 0.78rem;">#java-devs &bull; Online</div>
                </div>
              </div>
              <span class="badge rounded-pill px-3 py-1" style="background: var(--accent-soft); color: var(--accent-text); border: 1px solid var(--accent-border); font-weight: 600;">
                Live Sync
              </span>
            </div>

            <div class="p-4 d-flex flex-column gap-3 mockup-body">
              <div>
                <div class="bubble-received">
                  Hey! Welcome to ConnectHub. Ready to sync on the Spring MVC release?
                </div>
                <div class="small mt-1 ms-1 text-muted-custom" style="font-size: 0.72rem;">10:14 AM</div>
              </div>

              <div class="text-end">
                <div class="bubble-sent text-start">
                  Yes, just logged in. The new workspace looks super crisp in both light and dark modes.
                </div>
                <div class="small mt-1 me-1 text-muted-custom" style="font-size: 0.72rem;">
                  10:15 AM <i class="bi bi-check2-all text-primary"></i>
                </div>
              </div>

              <div>
                <div class="bubble-received">
                  Agreed. Sharing the architecture notes right now.
                  <div>
                    <span class="file-chip">
                      <i class="bi bi-file-earmark-pdf-fill text-danger"></i>
                      <span>architecture-v2.pdf</span>
                    </span>
                  </div>
                </div>
                <div class="small mt-1 ms-1 text-muted-custom" style="font-size: 0.72rem;">10:15 AM</div>
              </div>
            </div>

            <div class="p-3 border-top" style="background: var(--bg-subtle); border-color: var(--border-hairline) !important;">
              <div class="d-flex align-items-center gap-2 rounded-pill px-3 py-2" style="background: var(--bg-surface); border: 1px solid var(--border-hairline);">
                <i class="bi bi-paperclip text-muted-custom"></i>
                <span class="small flex-grow-1 text-muted-custom">Type a message...</span>
                <a href="${pageContext.request.contextPath}/chat" class="btn btn-minimal-primary btn-sm rounded-circle d-inline-flex align-items-center justify-content-center" style="width: 32px; height: 32px; padding: 0;" aria-label="Open Chat">
                  <i class="bi bi-arrow-up-short fs-5"></i>
                </a>
              </div>
            </div>
          </div>
        </div>

      </div>
    </div>
  </section>

  <!-- 3. CAPABILITIES STRIP -->
  <section class="section-subtle py-4">
    <div class="container">
      <div class="row text-center g-3">
        <div class="col-6 col-md-3 metric-item">
          <div class="fw-bold h5 mb-1">Real-Time</div>
          <div class="small text-muted-custom">Instant message delivery</div>
        </div>
        <div class="col-6 col-md-3 metric-item">
          <div class="fw-bold h5 mb-1">Rich Media</div>
          <div class="small text-muted-custom">Images &amp; PDF attachments</div>
        </div>
        <div class="col-6 col-md-3 metric-item">
          <div class="fw-bold h5 mb-1">Role-Secured</div>
          <div class="small text-muted-custom">Member &amp; admin workspaces</div>
        </div>
        <div class="col-6 col-md-3 metric-item">
          <div class="fw-bold h5 mb-1">Adaptive UI</div>
          <div class="small text-muted-custom">Crisp light &amp; dark themes</div>
        </div>
      </div>
    </div>
  </section>

  <!-- 4. FEATURES -->
  <section id="features" class="py-5">
    <div class="container py-4">
      <div class="text-center mx-auto mb-5" style="max-width: 600px;">
        <span class="small text-uppercase fw-bold" style="color: var(--accent-text); letter-spacing: 0.08em;">Features</span>
        <h2 class="fw-bold mt-2 mb-3">Everything essential, nothing extra.</h2>
        <p class="text-body-secondary-custom mb-0">
          Designed to keep teams and communities connected without visual clutter or notification fatigue.
        </p>
      </div>

      <div class="row g-4">
        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box">
              <i class="bi bi-chat-dots"></i>
            </div>
            <h3 class="fw-semibold h5 mb-2">Instant Messaging</h3>
            <p class="mb-0 small lh-lg text-body-secondary-custom">
              Fast 1-on-1 conversations with image and document attachments inside a clean, focused feed.
            </p>
          </div>
        </div>

        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box">
              <i class="bi bi-shield-check"></i>
            </div>
            <h3 class="fw-semibold h5 mb-2">Community Safety</h3>
            <p class="mb-0 small lh-lg text-body-secondary-custom">
              Report or block disruptive users directly from any conversation header with a single click.
            </p>
          </div>
        </div>

        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box">
              <i class="bi bi-layers"></i>
            </div>
            <h3 class="fw-semibold h5 mb-2">Role Workspaces</h3>
            <p class="mb-0 small lh-lg text-body-secondary-custom">
              Dedicated views for members, admins, and super admins backed by session-secured routes.
            </p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- 5. HOW IT WORKS -->
  <section id="how-it-works" class="py-5 section-subtle">
    <div class="container py-4">
      <div class="text-center mx-auto mb-5" style="max-width: 560px;">
        <span class="small text-uppercase fw-bold" style="color: var(--accent-text); letter-spacing: 0.08em;">Workflow</span>
        <h2 class="fw-bold mt-2">Up and running in three steps.</h2>
      </div>

      <div class="row g-4">
        <div class="col-md-4">
          <div class="step-card">
            <div class="step-badge">01</div>
            <h4 class="fw-semibold h5 mb-2">Create an Account</h4>
            <p class="small mb-0 lh-lg text-body-secondary-custom">
              Choose your handle, set your credentials, and register your profile in seconds.
            </p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="step-card">
            <div class="step-badge">02</div>
            <h4 class="fw-semibold h5 mb-2">Connect with Peers</h4>
            <p class="small mb-0 lh-lg text-body-secondary-custom">
              Open your sidebar, browse active contacts, and jump into any conversation.
            </p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="step-card">
            <div class="step-badge">03</div>
            <h4 class="fw-semibold h5 mb-2">Share &amp; Collaborate</h4>
            <p class="small mb-0 lh-lg text-body-secondary-custom">
              Exchange messages, screenshots, and PDFs seamlessly from one calm interface.
            </p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- 6. CALL TO ACTION BANNER -->
  <section class="py-5">
    <div class="container py-3">
      <div class="cta-banner text-center">
        <h2 class="fw-bold mb-3">Ready to start cleaner conversations?</h2>
        <p class="mx-auto mb-4" style="max-width: 520px;">
          Create your free ConnectHub account and step into your workspace right away.
        </p>
        <div class="d-flex flex-wrap justify-content-center gap-3">
          <a href="${pageContext.request.contextPath}/register" class="btn btn-minimal-primary px-4 py-2">
            Create Account <i class="bi bi-arrow-right ms-1"></i>
          </a>
          <a href="${pageContext.request.contextPath}/chat" class="btn btn-light rounded-pill px-4 py-2 fw-semibold" style="font-size: 0.9rem;">
            Open Workspace
          </a>
        </div>
      </div>
    </div>
  </section>

  <!-- 7. PROFESSIONAL MULTI-COLUMN FOOTER -->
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
            <span class="live-dot" style="width: 7px; height: 7px; box-shadow: none;"></span>
            <span>All systems operational</span>
          </div>
          <div class="d-flex gap-2">
            <a href="#" class="social-btn" aria-label="GitHub"><i class="bi bi-github"></i></a>
            <a href="#" class="social-btn" aria-label="Twitter"><i class="bi bi-twitter-x"></i></a>
            <a href="#" class="social-btn" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
          </div>
        </div>

        <!-- Product Links -->
        <div class="col-6 col-md-4 col-lg-2">
          <div class="footer-heading">Product</div>
          <ul class="list-unstyled mb-0">
            <li><a href="#features" class="footer-link">Features</a></li>
            <li><a href="#how-it-works" class="footer-link">How It Works</a></li>
            <li><a href="${pageContext.request.contextPath}/chat" class="footer-link">Workspace</a></li>
          </ul>
        </div>

        <!-- Channels -->
        <div class="col-6 col-md-4 col-lg-2">
          <div class="footer-heading">Channels</div>
          <ul class="list-unstyled mb-0">
            <li><a href="${pageContext.request.contextPath}/chat" class="footer-link">#general</a></li>
            <li><a href="${pageContext.request.contextPath}/chat" class="footer-link">#java-devs</a></li>
            <li><a href="${pageContext.request.contextPath}/chat" class="footer-link">#design</a></li>
            <li><a href="${pageContext.request.contextPath}/chat" class="footer-link">#random</a></li>
          </ul>
        </div>

        <!-- Account & Admin -->
        <div class="col-6 col-md-4 col-lg-2">
          <div class="footer-heading">Account</div>
          <ul class="list-unstyled mb-0">
            <li><a href="${pageContext.request.contextPath}/login" class="footer-link">Sign In</a></li>
            <li><a href="${pageContext.request.contextPath}/register" class="footer-link">Create Account</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="footer-link">Admin Dashboard</a></li>
          </ul>
        </div>

      </div>

      <!-- Bottom Bar -->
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
    // 1. Theme Toggle with localStorage persistence
    const themeToggleBtn = document.getElementById('themeToggle');
    themeToggleBtn.addEventListener('click', () => {
      const currentTheme = document.documentElement.getAttribute('data-bs-theme');
      const nextTheme = currentTheme === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-bs-theme', nextTheme);
      localStorage.setItem('connecthub-theme', nextTheme);
    });

    // 2. Initialize Lenis Smooth Scroll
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

    // Smooth scroll for internal anchor links (#features, #how-it-works)
    document.querySelectorAll('a[href^="#"]').forEach((anchor) => {
      anchor.addEventListener('click', function (e) {
        const targetId = this.getAttribute('href');
        if (targetId && targetId.length > 1) {
          const targetEl = document.querySelector(targetId);
          if (targetEl) {
            e.preventDefault();
            lenis.scrollTo(targetEl, { offset: -76 });
          }
        }
      });
    });
  </script>
</body>
</html>
