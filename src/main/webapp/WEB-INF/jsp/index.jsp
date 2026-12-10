<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Minimal Real-Time Messaging</title>

  <!-- Google Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 & Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <style>
    :root {
      --bg-canvas: #09090B;
      --bg-surface: #111114;
      --bg-elevated: #18181B;
      --border-hairline: rgba(255, 255, 255, 0.08);
      --accent: #6366F1;
      --accent-hover: #4F46E5;
      --text-primary: #FAFAFA;
      --text-secondary: #A1A1AA;
      --text-muted: #71717A;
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
    }

    h1, h2, h3, h4, .navbar-brand {
      font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
      letter-spacing: -0.025em;
    }

    /* Minimalist Glass Navbar */
    .navbar-minimal {
      background: rgba(9, 9, 11, 0.78);
      backdrop-filter: blur(16px);
      -webkit-backdrop-filter: blur(16px);
      border-bottom: 1px solid var(--border-hairline);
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

    /* Subtle Hero Glow */
    .hero-section {
      background:
        radial-gradient(ellipse 60% 50% at 50% -10%, rgba(99, 102, 241, 0.14), transparent);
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
      color: var(--text-secondary);
    }

    .live-dot {
      width: 8px;
      height: 8px;
      background-color: #10B981;
      border-radius: 50%;
      box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.2);
    }

    .gradient-text {
      background: linear-gradient(135deg, #FFFFFF 0%, #A5B4FC 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    /* Buttons */
    .btn-minimal-primary {
      background: var(--accent);
      color: #fff;
      border: 1px solid transparent;
      border-radius: 999px;
      padding: 0.65rem 1.4rem;
      font-weight: 600;
      font-size: 0.9rem;
      transition: background-color 0.15s ease, transform 0.15s ease;
    }

    .btn-minimal-primary:hover {
      background: var(--accent-hover);
      color: #fff;
      transform: translateY(-1px);
    }

    .btn-minimal-ghost {
      background: transparent;
      color: var(--text-secondary);
      border: 1px solid var(--border-hairline);
      border-radius: 999px;
      padding: 0.65rem 1.35rem;
      font-weight: 500;
      font-size: 0.9rem;
      transition: all 0.15s ease;
    }

    .btn-minimal-ghost:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: rgba(255, 255, 255, 0.18);
    }

    /* Quick Start Input */
    .quick-start-box {
      background: var(--bg-surface);
      border-radius: 999px;
      padding: 5px;
      border: 1px solid var(--border-hairline);
      transition: border-color 0.15s ease;
    }

    .quick-start-box:focus-within {
      border-color: var(--accent);
    }

    .quick-start-box input {
      border: none;
      outline: none;
      box-shadow: none !important;
      padding-left: 1rem;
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
      padding: 0.3rem 0.85rem;
      font-size: 0.8rem;
      font-weight: 500;
      text-decoration: none;
      transition: all 0.15s ease;
    }

    .topic-pill:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: rgba(255, 255, 255, 0.18);
    }

    /* Minimalist Chat Preview Card */
    .chat-mockup-card {
      background: var(--bg-surface);
      border-radius: 20px;
      border: 1px solid var(--border-hairline);
      box-shadow: 0 24px 64px rgba(0, 0, 0, 0.55);
      overflow: hidden;
    }

    .mockup-header {
      background: var(--bg-elevated);
      padding: 0.95rem 1.25rem;
      border-bottom: 1px solid var(--border-hairline);
    }

    .avatar-circle {
      width: 38px;
      height: 38px;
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
      padding: 0.7rem 1rem;
      font-size: 0.88rem;
      max-width: 82%;
    }

    .bubble-sent {
      background: var(--accent);
      color: #fff;
      border-radius: 16px 16px 4px 16px;
      padding: 0.7rem 1rem;
      font-size: 0.88rem;
      max-width: 82%;
      margin-left: auto;
    }

    /* Minimalist Feature Cards */
    .section-divider {
      border-top: 1px solid var(--border-hairline);
    }

    .feature-card {
      background: var(--bg-surface);
      border-radius: 16px;
      border: 1px solid var(--border-hairline);
      padding: 1.75rem;
      height: 100%;
      transition: border-color 0.2s ease, transform 0.2s ease;
    }

    .feature-card:hover {
      transform: translateY(-3px);
      border-color: rgba(255, 255, 255, 0.16);
    }

    .feature-icon-box {
      width: 44px;
      height: 44px;
      border-radius: 12px;
      background: rgba(99, 102, 241, 0.12);
      color: #A5B4FC;
      border: 1px solid rgba(99, 102, 241, 0.2);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.2rem;
      margin-bottom: 1.1rem;
    }

    .step-badge {
      width: 36px;
      height: 36px;
      border-radius: 50%;
      background: var(--bg-elevated);
      border: 1px solid var(--border-hairline);
      color: var(--text-primary);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      font-size: 0.88rem;
      margin-bottom: 1rem;
    }

    /* Minimalist Footer */
    .site-footer {
      margin-top: auto;
      background: var(--bg-canvas);
      border-top: 1px solid var(--border-hairline);
      padding: 2rem 0;
    }

    .footer-link {
      color: var(--text-secondary);
      text-decoration: none;
      font-size: 0.85rem;
      font-weight: 500;
      transition: color 0.15s ease;
    }

    .footer-link:hover {
      color: var(--text-primary);
    }
  </style>
</head>
<body>

  <!-- 1. STICKY MINIMALIST NAVBAR -->
  <nav class="navbar navbar-expand-lg navbar-minimal sticky-top py-3">
    <div class="container">
      <a class="navbar-brand d-flex align-items-center gap-2 fw-bold fs-5 text-white" href="${pageContext.request.contextPath}/">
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

          <p class="lead mb-4" style="color: var(--text-secondary); font-size: 1.05rem;">
            Private 1-on-1 chats, file sharing, and clean community moderation—wrapped in a calm, distraction-free dark workspace.
          </p>

          <!-- Instant Entry Form -> Routes to Register -->
          <form action="${pageContext.request.contextPath}/register" method="get" class="quick-start-box d-flex align-items-center mb-3">
            <i class="bi bi-at ms-3 fs-5" style="color: var(--text-muted);"></i>
            <input type="text" name="username" class="form-control bg-transparent" placeholder="Pick a username to begin..." required />
            <button type="submit" class="btn btn-minimal-primary text-nowrap">
              Start <i class="bi bi-arrow-right ms-1"></i>
            </button>
          </form>

          <!-- Quick Room Pills -->
          <div class="d-flex flex-wrap align-items-center gap-2 mt-3">
            <span class="small me-1" style="color: var(--text-muted);">Channels:</span>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#general</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#java-devs</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#design</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#random</a>
          </div>
        </div>

        <!-- Right Column: Minimalist Chat Preview -->
        <div class="col-lg-6">
          <div class="chat-mockup-card">
            <div class="mockup-header d-flex align-items-center justify-content-between">
              <div class="d-flex align-items-center gap-3">
                <div class="avatar-circle" style="background: var(--accent);">AV</div>
                <div>
                  <div class="fw-semibold d-flex align-items-center gap-2 text-white" style="font-size: 0.92rem;">
                    Aarav Verma
                    <span class="live-dot" style="width: 7px; height: 7px; box-shadow: none;"></span>
                  </div>
                  <div class="small" style="color: var(--text-muted); font-size: 0.78rem;">#java-devs &bull; Online</div>
                </div>
              </div>
              <span class="badge rounded-pill border px-2 py-1" style="background: rgba(255,255,255,0.04); border-color: var(--border-hairline) !important; color: var(--text-secondary); font-weight: 500;">
                Live
              </span>
            </div>

            <div class="p-4 d-flex flex-column gap-3" style="background: var(--bg-canvas);">
              <div>
                <div class="bubble-received">
                  Hey! Welcome to ConnectHub. Ready to sync on the Spring MVC release?
                </div>
                <div class="small mt-1 ms-1" style="color: var(--text-muted); font-size: 0.72rem;">10:14 AM</div>
              </div>

              <div class="text-end">
                <div class="bubble-sent text-start">
                  Yes, just logged in. The new dark workspace feels super clean.
                </div>
                <div class="small mt-1 me-1" style="color: var(--text-muted); font-size: 0.72rem;">
                  10:15 AM <i class="bi bi-check2-all text-info"></i>
                </div>
              </div>

              <div>
                <div class="bubble-received">
                  Agreed. Sharing the architecture notes in a second.
                </div>
                <div class="small mt-1 ms-1" style="color: var(--text-muted); font-size: 0.72rem;">10:15 AM</div>
              </div>
            </div>

            <div class="p-3 border-top" style="background: var(--bg-surface); border-color: var(--border-hairline) !important;">
              <div class="d-flex align-items-center gap-2 rounded-pill px-3 py-2" style="background: var(--bg-elevated); border: 1px solid var(--border-hairline);">
                <span class="small flex-grow-1" style="color: var(--text-muted);">Type a message...</span>
                <a href="${pageContext.request.contextPath}/chat" class="btn btn-minimal-primary btn-sm rounded-circle d-inline-flex align-items-center justify-content-center" style="width: 30px; height: 30px; padding: 0;" aria-label="Open Chat">
                  <i class="bi bi-arrow-up-short fs-5"></i>
                </a>
              </div>
            </div>
          </div>
        </div>

      </div>
    </div>
  </section>

  <!-- 3. FEATURES -->
  <section id="features" class="py-5 section-divider">
    <div class="container py-3">
      <div class="mb-5">
        <span class="small text-uppercase fw-semibold" style="color: #A5B4FC; letter-spacing: 0.08em;">Features</span>
        <h2 class="fw-bold mt-1 text-white">Everything essential, nothing extra.</h2>
      </div>

      <div class="row g-4">
        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box">
              <i class="bi bi-chat-dots"></i>
            </div>
            <h3 class="fw-semibold h5 text-white">Instant Messaging</h3>
            <p class="mb-0 small lh-lg" style="color: var(--text-secondary);">
              Fast 1-on-1 conversations with image and document attachments in a clean, focused feed.
            </p>
          </div>
        </div>

        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box">
              <i class="bi bi-shield-check"></i>
            </div>
            <h3 class="fw-semibold h5 text-white">Community Safety</h3>
            <p class="mb-0 small lh-lg" style="color: var(--text-secondary);">
              Report or block disruptive users directly from any conversation header with a single click.
            </p>
          </div>
        </div>

        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box">
              <i class="bi bi-layers"></i>
            </div>
            <h3 class="fw-semibold h5 text-white">Role Workspaces</h3>
            <p class="mb-0 small lh-lg" style="color: var(--text-secondary);">
              Dedicated views for members, admins, and super admins backed by session-secured routes.
            </p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- 4. HOW IT WORKS -->
  <section id="how-it-works" class="py-5 section-divider">
    <div class="container py-3">
      <div class="row g-4">
        <div class="col-md-4">
          <div class="step-badge">1</div>
          <h4 class="fw-semibold h6 text-white">Create an Account</h4>
          <p class="small mb-0" style="color: var(--text-secondary);">Choose your handle and register in seconds.</p>
        </div>
        <div class="col-md-4">
          <div class="step-badge">2</div>
          <h4 class="fw-semibold h6 text-white">Connect with Friends</h4>
          <p class="small mb-0" style="color: var(--text-secondary);">Open your sidebar and pick any active conversation.</p>
        </div>
        <div class="col-md-4">
          <div class="step-badge">3</div>
          <h4 class="fw-semibold h6 text-white">Share &amp; Collaborate</h4>
          <p class="small mb-0" style="color: var(--text-secondary);">Send text, images, and PDFs seamlessly.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- 5. MINIMALIST DARK FOOTER -->
  <footer class="site-footer">
    <div class="container d-flex flex-column flex-md-row justify-content-between align-items-center gap-3">
      <div class="d-flex align-items-center gap-2 small" style="color: var(--text-secondary);">
        <span class="brand-icon" style="width: 24px; height: 24px; font-size: 0.72rem; border-radius: 6px;">
          <i class="bi bi-chat-square-text-fill"></i>
        </span>
        <strong class="text-white">ConnectHub</strong>
        <span>&copy; 2026 All rights reserved.</span>
      </div>

      <div class="d-flex flex-wrap gap-4">
        <a href="${pageContext.request.contextPath}/login" class="footer-link">Sign In</a>
        <a href="${pageContext.request.contextPath}/register" class="footer-link">Register</a>
        <a href="${pageContext.request.contextPath}/chat" class="footer-link">Workspace</a>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="footer-link">Admin</a>
      </div>
    </div>
  </footer>

  <!-- Bootstrap 5.3 JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
