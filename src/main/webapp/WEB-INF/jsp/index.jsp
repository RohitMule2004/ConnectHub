<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Instant Real-Time Chat &amp; Communities</title>

  <!-- Google Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 & Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <style>
    :root {
      --bg-pastel: #F8F7FF;
      --violet-main: #7C3AED;
      --violet-dark: #5B21B6;
      --pink-accent: #EC4899;
      --text-dark: #1E1B4B;
      --text-muted: #64748B;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: var(--bg-pastel);
      color: var(--text-dark);
      overflow-x: hidden;
    }

    h1, h2, h3, h4, .navbar-brand {
      font-family: 'Plus Jakarta Sans', sans-serif;
    }

    /* Glass Navbar */
    .navbar-glass {
      background: rgba(255, 255, 255, 0.85);
      backdrop-filter: blur(12px);
      border-bottom: 1px solid rgba(124, 58, 237, 0.1);
    }

    .brand-icon {
      width: 40px;
      height: 40px;
      background: linear-gradient(135deg, var(--violet-main), var(--pink-accent));
      color: #fff;
      border-radius: 12px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.25rem;
      box-shadow: 0 6px 16px rgba(124, 58, 237, 0.25);
    }

    /* Hero Mesh Background */
    .hero-section {
      background:
        radial-gradient(circle at 10% 20%, rgba(124, 58, 237, 0.12) 0%, transparent 45%),
        radial-gradient(circle at 90% 15%, rgba(236, 72, 153, 0.12) 0%, transparent 45%),
        radial-gradient(circle at 50% 90%, rgba(56, 189, 248, 0.1) 0%, transparent 50%);
      padding: 4.5rem 0 5rem;
    }

    .gradient-text {
      background: linear-gradient(135deg, var(--violet-main), var(--pink-accent));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    /* Pulsing Green Live Dot */
    .live-dot {
      width: 10px;
      height: 10px;
      background-color: #10B981;
      border-radius: 50%;
      display: inline-block;
      box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.2);
    }

    /* Buttons */
    .btn-aurora {
      background: linear-gradient(135deg, var(--violet-main), #6366F1);
      color: #fff;
      border: none;
      border-radius: 50px;
      padding: 0.75rem 1.75rem;
      font-weight: 600;
      box-shadow: 0 10px 22px rgba(124, 58, 237, 0.28);
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .btn-aurora:hover {
      color: #fff;
      transform: translateY(-2px);
      box-shadow: 0 14px 28px rgba(124, 58, 237, 0.36);
    }

    .btn-outline-aurora {
      background: #fff;
      color: var(--text-dark);
      border: 1px solid rgba(124, 58, 237, 0.2);
      border-radius: 50px;
      padding: 0.75rem 1.5rem;
      font-weight: 600;
      transition: all 0.2s ease;
    }

    .btn-outline-aurora:hover {
      background: #F3E8FF;
      color: var(--violet-main);
      border-color: var(--violet-main);
    }

    /* Instant Start Input Box (Camgo/Ome.gg Style) */
    .quick-start-box {
      background: #fff;
      border-radius: 50px;
      padding: 6px;
      box-shadow: 0 14px 35px rgba(30, 27, 75, 0.08);
      border: 1px solid rgba(124, 58, 237, 0.15);
    }

    .quick-start-box input {
      border: none;
      outline: none;
      box-shadow: none !important;
      padding-left: 1.25rem;
      font-weight: 500;
    }

    .topic-pill {
      background: #fff;
      color: var(--text-dark);
      border: 1px solid rgba(124, 58, 237, 0.15);
      border-radius: 50px;
      padding: 0.35rem 0.9rem;
      font-size: 0.85rem;
      font-weight: 600;
      text-decoration: none;
      transition: all 0.2s ease;
    }

    .topic-pill:hover {
      background: var(--violet-main);
      color: #fff;
    }

    /* Floating Chat Preview Card */
    .chat-mockup-card {
      background: #fff;
      border-radius: 26px;
      border: 1px solid rgba(124, 58, 237, 0.12);
      box-shadow: 0 24px 50px rgba(30, 27, 75, 0.1);
      overflow: hidden;
    }

    .mockup-header {
      background: linear-gradient(135deg, #F5F3FF, #FDF2F8);
      padding: 1rem 1.25rem;
      border-bottom: 1px solid rgba(124, 58, 237, 0.08);
    }

    .avatar-circle {
      width: 42px;
      height: 42px;
      border-radius: 50%;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      color: #fff;
    }

    .bubble-received {
      background: #F1F5F9;
      color: var(--text-dark);
      border-radius: 18px 18px 18px 4px;
      padding: 0.75rem 1rem;
      font-size: 0.92rem;
      max-width: 82%;
    }

    .bubble-sent {
      background: linear-gradient(135deg, var(--violet-main), #6366F1);
      color: #fff;
      border-radius: 18px 18px 4px 18px;
      padding: 0.75rem 1rem;
      font-size: 0.92rem;
      max-width: 82%;
      margin-left: auto;
      box-shadow: 0 6px 16px rgba(124, 58, 237, 0.22);
    }

    /* Feature Cards */
    .feature-card {
      background: #fff;
      border-radius: 22px;
      border: 1px solid rgba(124, 58, 237, 0.08);
      padding: 1.75rem;
      height: 100%;
      box-shadow: 0 10px 28px rgba(30, 27, 75, 0.04);
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .feature-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 18px 36px rgba(124, 58, 237, 0.1);
    }

    .feature-icon-box {
      width: 52px;
      height: 52px;
      border-radius: 16px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
      margin-bottom: 1.15rem;
    }
  </style>
</head>
<body>

  <!-- 1. STICKY GLASS NAVBAR -->
  <nav class="navbar navbar-expand-lg navbar-glass sticky-top py-3">
    <div class="container">
      <a class="navbar-brand d-flex align-items-center gap-2 fw-bold fs-4" href="${pageContext.request.contextPath}/">
        <span class="brand-icon"><i class="bi bi-chat-heart-fill"></i></span>
        <span>ConnectHub</span>
      </a>

      <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse" id="mainNav">
        <ul class="navbar-nav mx-auto mb-2 mb-lg-0 gap-lg-3 fw-medium">
          <li class="nav-item"><a class="nav-link" href="#features">Features</a></li>
          <li class="nav-item"><a class="nav-link" href="#how-it-works">How It Works</a></li>
          <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/chat">Chat Workspace</a></li>
          <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Admin Console</a></li>
        </ul>

        <div class="d-flex align-items-center gap-2">
          <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-aurora btn-sm px-4 py-2">Sign In</a>
          <a href="${pageContext.request.contextPath}/register" class="btn btn-aurora btn-sm px-4 py-2">Get Started</a>
        </div>
      </div>
    </div>
  </nav>

  <!-- 2. HERO SECTION (Instant-Action Style) -->
  <section class="hero-section">
    <div class="container">
      <div class="row align-items-center g-5">

        <!-- Left Column: Headline & Quick Start -->
        <div class="col-lg-6">
          <div class="d-inline-flex align-items-center gap-2 bg-white px-3 py-2 rounded-pill shadow-sm border mb-4">
            <span class="live-dot"></span>
            <span class="small fw-semibold text-dark">1,280+ Active Users Online Now</span>
          </div>

          <h1 class="display-4 fw-extrabold lh-sm mb-3" style="font-weight: 800;">
            Meet, Chat &amp; Connect in <span class="gradient-text">Real Time.</span>
          </h1>

          <p class="lead text-muted mb-4">
            Jump into instant 1-on-1 conversations or vibrant group rooms. Built with WebSocket speed, read receipts, and smart community moderation.
          </p>

          <!-- Instant Entry Form -> Routes to Register / Chat -->
          <form action="${pageContext.request.contextPath}/register" method="get" class="quick-start-box d-flex align-items-center mb-3">
            <i class="bi bi-at text-muted ms-3 fs-5"></i>
            <input type="text" name="username" class="form-control bg-transparent" placeholder="Choose your username to start..." required />
            <button type="submit" class="btn btn-aurora text-nowrap">
              Start Chatting <i class="bi bi-arrow-right ms-1"></i>
            </button>
          </form>

          <!-- Popular Interest / Room Pills -->
          <div class="d-flex flex-wrap align-items-center gap-2 mt-3">
            <span class="small text-muted fw-semibold me-1">Trending Rooms:</span>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#general</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#java-devs</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#study-buddy</a>
            <a href="${pageContext.request.contextPath}/chat" class="topic-pill">#music-lounge</a>
          </div>
        </div>

        <!-- Right Column: Live Chat UI Preview -->
        <div class="col-lg-6">
          <div class="chat-mockup-card">
            <!-- Header -->
            <div class="mockup-header d-flex align-items-center justify-content-between">
              <div class="d-flex align-items-center gap-3">
                <div class="avatar-circle" style="background: linear-gradient(135deg, #EC4899, #F43F5E);">AV</div>
                <div>
                  <div class="fw-bold d-flex align-items-center gap-2">
                    Aarav Verma
                    <span class="badge rounded-pill text-bg-success" style="font-size: 0.7rem;">Online</span>
                  </div>
                  <div class="small text-muted"><i class="bi bi-shield-check text-primary"></i> Verified Member &bull; #java-devs</div>
                </div>
              </div>
              <span class="badge rounded-pill bg-white text-dark border px-3 py-2">
                <i class="bi bi-lightning-charge-fill text-warning"></i> Live WS
              </span>
            </div>

            <!-- Messages Area -->
            <div class="p-4 d-flex flex-column gap-3" style="background: #FAFAFF;">
              <div>
                <div class="bubble-received">
                  Hey! Welcome to ConnectHub 👋 Are you joining the Spring Boot &amp; WebSocket group chat today?
                </div>
                <div class="small text-muted mt-1 ms-1" style="font-size: 0.75rem;">10:14 AM</div>
              </div>

              <div class="text-end">
                <div class="bubble-sent text-start">
                  Yes! Just signed in. Love how clean and fast the messages deliver here! 🚀
                </div>
                <div class="small text-muted mt-1 me-1" style="font-size: 0.75rem;">
                  10:15 AM <i class="bi bi-check2-all text-primary fw-bold"></i>
                </div>
              </div>

              <div>
                <div class="bubble-received">
                  Awesome, I just added you to the group channel. See you inside!
                </div>
                <div class="small text-muted mt-1 ms-1" style="font-size: 0.75rem;">10:15 AM</div>
              </div>
            </div>

            <!-- Bottom Input Preview + Quick Role Links -->
            <div class="p-3 bg-white border-top">
              <div class="d-flex align-items-center gap-2 bg-light rounded-pill px-3 py-2 mb-3">
                <i class="bi bi-emoji-smile text-muted"></i>
                <span class="text-muted small flex-grow-1">Write a message in real time...</span>
                <a href="${pageContext.request.contextPath}/chat" class="btn btn-aurora btn-sm rounded-pill px-3 py-1">
                  <i class="bi bi-send-fill"></i>
                </a>
              </div>

              <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 pt-1">
                <span class="small text-muted fw-semibold">Quick Role Previews:</span>
                <div class="d-flex gap-2">
                  <a href="${pageContext.request.contextPath}/chat" class="btn btn-sm btn-light border rounded-pill">User Chat</a>
                  <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-sm btn-light border rounded-pill">Admin</a>
                  <a href="${pageContext.request.contextPath}/super-admin/dashboard" class="btn btn-sm btn-light border rounded-pill">Super Admin</a>
                </div>
              </div>
            </div>
          </div>
        </div>

      </div>
    </div>
  </section>

  <!-- 3. WHY CONNECTHUB (3 Feature Cards) -->
  <section id="features" class="py-5 bg-white">
    <div class="container py-3">
      <div class="text-center mb-5">
        <span class="badge rounded-pill px-3 py-2 mb-2" style="background: #F3E8FF; color: var(--violet-main);">WHY CONNECTHUB</span>
        <h2 class="fw-bold">Everything You Need for Safe, Fast Messaging</h2>
        <p class="text-muted">Designed for effortless conversations with enterprise-grade control underneath.</p>
      </div>

      <div class="row g-4">
        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box" style="background: #EDE9FE; color: #7C3AED;">
              <i class="bi bi-chat-dots-fill"></i>
            </div>
            <h4 class="fw-bold h5">Instant Private &amp; Group Chat</h4>
            <p class="text-muted mb-0">
              Send messages with zero page reloads, see live delivery &amp; read receipts, and create group rooms with friends in one click.
            </p>
          </div>
        </div>

        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box" style="background: #FCE7F3; color: #DB2777;">
              <i class="bi bi-shield-lock-fill"></i>
            </div>
            <h4 class="fw-bold h5">Safe Community Moderation</h4>
            <p class="text-muted mb-0">
              Report or block disruptive users immediately. Dedicated Admin dashboards review reports and keep every chat room friendly.
            </p>
          </div>
        </div>

        <div class="col-md-4">
          <div class="feature-card">
            <div class="feature-icon-box" style="background: #D1FAE5; color: #059669;">
              <i class="bi bi-person-badge-fill"></i>
            </div>
            <h4 class="fw-bold h5">Role-Based Access Control</h4>
            <p class="text-muted mb-0">
              Separate workspaces for Users, Admins, and Super Admins backed by secure authentication and complete audit logs.
            </p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- 4. HOW IT WORKS (3 Simple Steps) -->
  <section id="how-it-works" class="py-5">
    <div class="container py-3">
      <div class="text-center mb-5">
        <h2 class="fw-bold">Start Chatting in 30 Seconds</h2>
        <p class="text-muted">No complicated setup—just create your profile and connect.</p>
      </div>

      <div class="row g-4 text-center">
        <div class="col-md-4">
          <div class="p-4">
            <div class="avatar-circle mx-auto mb-3 fs-5" style="background: var(--violet-main);">1</div>
            <h5 class="fw-bold">Create Free Account</h5>
            <p class="text-muted small">Pick your unique handle and set up your ConnectHub profile.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="p-4">
            <div class="avatar-circle mx-auto mb-3 fs-5" style="background: var(--pink-accent);">2</div>
            <h5 class="fw-bold">Find Friends or Rooms</h5>
            <p class="text-muted small">Search users directly or join active topic-based group channels.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="p-4">
            <div class="avatar-circle mx-auto mb-3 fs-5" style="background: #10B981;">3</div>
            <h5 class="fw-bold">Message in Real Time</h5>
            <p class="text-muted small">Enjoy smooth, responsive messaging across mobile, tablet, and desktop.</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- 5. FOOTER -->
  <footer class="bg-white border-top py-4">
    <div class="container d-flex flex-column flex-md-row justify-content-between align-items-center gap-3">
      <div class="d-flex align-items-center gap-2 fw-bold">
        <i class="bi bi-chat-heart-fill text-primary"></i>
        <span>ConnectHub</span>
        <span class="text-muted fw-normal small ms-2">&copy; 2026 All rights reserved.</span>
      </div>

      <div class="d-flex gap-4 small fw-semibold">
        <a href="${pageContext.request.contextPath}/login" class="text-decoration-none text-muted">Login</a>
        <a href="${pageContext.request.contextPath}/register" class="text-decoration-none text-muted">Register</a>
        <a href="${pageContext.request.contextPath}/chat" class="text-decoration-none text-muted">Chat</a>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="text-decoration-none text-muted">Admin</a>
      </div>
    </div>
  </footer>

  <!-- Bootstrap 5.3 JS Bundle (for mobile navbar toggle) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>




















<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Real-Time Messaging &amp; Governance</title>

  <!-- Google Fonts: Plus Jakarta Sans & Inter -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet" />

  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
</head>
<body>
 <!-- Top Navigation Header -->
  <header class="site-header">
    <a href="${pageContext.request.contextPath}/" class="brand-lockup">
      <img src="${pageContext.request.contextPath}/images/logo.svg" alt="ConnectHub Logo" />
      <span>ConnectHub</span>
    </a>

    <nav class="site-nav" aria-label="Primary Navigation">
      <a href="${pageContext.request.contextPath}/chat" class="btn btn-secondary btn-sm">Chat Workspace</a>
      <a href="${pageContext.request.contextPath}/login" class="btn btn-secondary btn-sm">Sign In</a>
      <a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Get Started</a>
    </nav>
  </header>

  <!-- Pastel Hero Section -->
  <main class="hero-container">
    <section class="aurora-card hero-copy">
      <span class="badge badge-violet">Real-Time WebSocket + JWT RBAC</span>

      <h1 class="hero-title">
        Friendly, real-time team chat with <span class="hero-gradient-text">built-in governance.</span>
      </h1>

      <p class="hero-subtitle">
        ConnectHub brings private messaging, group channels, instant read receipts, and role-based moderation together in one calm, responsive workspace.
      </p>

      <div class="hero-actions">
        <a href="${pageContext.request.contextPath}/register" class="btn btn-primary">Create Free Account</a>
        <a href="${pageContext.request.contextPath}/login" class="btn btn-secondary">Sign In to Workspace</a>
      </div>

      <div class="hero-feature-grid">
        <article class="hero-feature-item">
          <h3>WebSocket Messaging</h3>
          <p>Instant private &amp; group delivery with live typing and read ticks.</p>
        </article>
        <article class="hero-feature-item">
          <h3>JWT Role Security</h3>
          <p>Scoped access for User, Admin, and Super Admin consoles.</p>
        </article>
        <article class="hero-feature-item">
          <h3>Moderation &amp; Audit</h3>
          <p>One-click user reporting, blocking, and immutable audit trails.</p>
        </article>
      </div>
    </section>

    <!-- Preview Chat Card Illustration -->
    <section class="aurora-card hero-preview-card" aria-label="ConnectHub Workspace Preview">
      <div class="panel-title-row">
        <div class="chat-peer">
          <div class="avatar-wrap">
            <img src="${pageContext.request.contextPath}/images/avatar-group-ds.svg" alt="Design Systems Group Avatar" />
            <span class="status-dot online" title="Online"></span>
          </div>
          <div>
            <div class="chat-peer-name">#design-systems</div>
            <div class="chat-peer-status">12 members online &bull; WebSocket active</div>
          </div>
        </div>
        <span class="badge badge-pink">Live Preview</span>
      </div>

      <img src="${pageContext.request.contextPath}/images/hero-preview.svg" alt="ConnectHub Chat Preview Illustration" style="border-radius: 18px; width: 100%;" />

      <div class="msg-row received" style="max-width: 100%;">
        <img class="msg-avatar-sm" src="${pageContext.request.contextPath}/images/avatar-maya.svg" alt="Maya Lin" />
        <div class="msg-bubble">
          <div>Spring Boot WebSocket endpoint is live! Ready for team messages.</div>
          <div class="msg-meta"><span>09:40 AM</span></div>
        </div>
      </div>

      <div class="msg-row sent" style="max-width: 100%;">
        <div class="msg-bubble">
          <div>Awesome! JWT authentication and read receipts are synced.</div>
          <div class="msg-meta"><span>09:41 AM</span> <span>&#10003;&#10003;</span></div>
        </div>
      </div>

      <div class="role-preview-links">
        <a href="${pageContext.request.contextPath}/chat" class="btn btn-secondary btn-sm">Open User Chat</a>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary btn-sm">Admin Dashboard</a>
        <a href="${pageContext.request.contextPath}/super-admin/dashboard" class="btn btn-secondary btn-sm">Super Admin</a>
      </div>
    </section>
  </main>

</body>
</html> --%>