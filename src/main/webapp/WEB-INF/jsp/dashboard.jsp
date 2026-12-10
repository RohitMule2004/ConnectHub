<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Chat Workspace</title>

  <!-- Prevent theme flicker & sync with index / login / register -->
  <script>
    (function () {
      const savedTheme = localStorage.getItem('connecthub-theme');
      const prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
      const theme = savedTheme || (prefersDark ? 'dark' : 'light');
      document.documentElement.setAttribute('data-bs-theme', theme);
    })();
  </script>

  <!-- Google Fonts: Plus Jakarta Sans & Inter -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 CSS & Bootstrap Icons CDN -->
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
      --bg-hover: #F1F5F9;
      --bg-active: rgba(79, 70, 229, 0.08);
      --border-hairline: rgba(15, 23, 42, 0.08);
      --border-strong: rgba(15, 23, 42, 0.16);
      --accent: #4F46E5;
      --accent-hover: #4338CA;
      --accent-soft: rgba(79, 70, 229, 0.08);
      --accent-border: rgba(79, 70, 229, 0.20);
      --accent-text: #4F46E5;
      --text-primary: #0F172A;
      --text-secondary: #475569;
      --text-muted: #64748B;
      --bubble-received-bg: #FFFFFF;
      --bubble-received-border: rgba(15, 23, 42, 0.08);
      --bubble-sent-bg: #4F46E5;
      --bubble-sent-text: #FFFFFF;
      --feed-bg: #F8FAFC;
      --feed-grid: rgba(15, 23, 42, 0.028);
      --shadow-sm: 0 2px 8px rgba(15, 23, 42, 0.04);
      --shadow-dropdown: 0 14px 36px rgba(15, 23, 42, 0.12);
    }

    /* =========================================
       THEME TOKENS — DEEP SLATE DARK MODE
    ========================================= */
    [data-bs-theme="dark"] {
      --bg-canvas: #09090B;
      --bg-subtle: #0E0E12;
      --bg-surface: #121216;
      --bg-elevated: #1A1A20;
      --bg-hover: #18181F;
      --bg-active: rgba(99, 102, 241, 0.14);
      --border-hairline: rgba(255, 255, 255, 0.08);
      --border-strong: rgba(255, 255, 255, 0.16);
      --accent: #6366F1;
      --accent-hover: #4F46E5;
      --accent-soft: rgba(99, 102, 241, 0.14);
      --accent-border: rgba(99, 102, 241, 0.28);
      --accent-text: #A5B4FC;
      --text-primary: #FAFAFA;
      --text-secondary: #A1A1AA;
      --text-muted: #71717A;
      --bubble-received-bg: #18181F;
      --bubble-received-border: rgba(255, 255, 255, 0.08);
      --bubble-sent-bg: #6366F1;
      --bubble-sent-text: #FFFFFF;
      --feed-bg: #09090B;
      --feed-grid: rgba(255, 255, 255, 0.025);
      --shadow-sm: 0 2px 10px rgba(0, 0, 0, 0.25);
      --shadow-dropdown: 0 18px 42px rgba(0, 0, 0, 0.55);
    }

    /* =========================================
       BASE & FULL-HEIGHT WORKSPACE SHELL
    ========================================= */
    * {
      box-sizing: border-box;
    }

    html, body {
      height: 100%;
      margin: 0;
      padding: 0;
      overflow: hidden;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      background-color: var(--bg-canvas);
      color: var(--text-primary);
      -webkit-font-smoothing: antialiased;
      transition: background-color 0.22s ease, color 0.22s ease;
    }

    h1, h2, h3, h4, h5, h6, .brand-font {
      font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
      letter-spacing: -0.02em;
      color: var(--text-primary);
    }

    .text-secondary-custom { color: var(--text-secondary); }
    .text-muted-custom { color: var(--text-muted); }

    .chat-viewport {
      display: flex;
      flex-direction: column;
      height: 100vh;
      height: 100dvh;
      width: 100%;
      background: var(--bg-canvas);
    }

    .chat-app-shell {
      display: flex;
      flex: 1;
      min-height: 0;
      overflow: hidden;
    }

    /* =========================================
       LEFT PANE: SIDEBAR (360px ON DESKTOP)
    ========================================= */
    .chat-sidebar {
      width: 360px;
      flex-shrink: 0;
      display: flex;
      flex-direction: column;
      background: var(--bg-surface);
      border-right: 1px solid var(--border-hairline);
      min-height: 0;
      transition: background-color 0.22s ease, border-color 0.22s ease;
    }

    .sidebar-topbar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 0.5rem;
      padding: 0.9rem 1rem;
      border-bottom: 1px solid var(--border-hairline);
      background: var(--bg-surface);
    }

    .user-identity {
      display: flex;
      align-items: center;
      gap: 0.7rem;
      min-width: 0;
    }

    /* Avatars & Presence */
    .avatar-circle {
      position: relative;
      width: 42px;
      height: 42px;
      border-radius: 50%;
      flex-shrink: 0;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      background: var(--bg-elevated);
      border: 1px solid var(--border-hairline);
    }

    .avatar-circle.avatar-sm {
      width: 38px;
      height: 38px;
    }

    .avatar-circle img {
      width: 100%;
      height: 100%;
      border-radius: 50%;
      object-fit: cover;
    }

    .online-dot {
      position: absolute;
      bottom: 0;
      right: 0;
      width: 10px;
      height: 10px;
      border-radius: 50%;
      background-color: #10B981;
      border: 2px solid var(--bg-surface);
    }

    .status-select-btn {
      padding: 0;
      border: none;
      background: transparent;
      color: var(--text-muted);
      font-size: 0.76rem;
      font-weight: 500;
      display: inline-flex;
      align-items: center;
      gap: 4px;
    }

    .status-select-btn:hover,
    .status-select-btn:focus {
      color: var(--text-primary);
    }

    /* Icon Action Buttons & Theme Switch */
    .icon-action-btn {
      width: 34px;
      height: 34px;
      border-radius: 10px;
      border: 1px solid transparent;
      background: transparent;
      color: var(--text-secondary);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: all 0.15s ease;
    }

    .icon-action-btn:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
      border-color: var(--border-hairline);
    }

    [data-bs-theme="light"] .icon-sun { display: none; }
    [data-bs-theme="dark"] .icon-moon { display: none; }

    /* Search & Filter Strip */
    .sidebar-search-area {
      padding: 0.85rem 1rem 0.75rem;
      border-bottom: 1px solid var(--border-hairline);
      background: var(--bg-subtle);
    }

    .search-input-group {
      display: flex;
      align-items: center;
      gap: 0.55rem;
      background: var(--bg-surface);
      border: 1px solid var(--border-strong);
      border-radius: 999px;
      padding: 0.42rem 0.85rem;
      transition: border-color 0.18s ease, box-shadow 0.18s ease;
    }

    .search-input-group:focus-within {
      border-color: var(--accent);
      box-shadow: 0 0 0 3px var(--accent-soft);
    }

    .search-input-group input {
      border: none;
      outline: none;
      background: transparent;
      color: var(--text-primary);
      font-size: 0.86rem;
      width: 100%;
    }

    .search-input-group input::placeholder {
      color: var(--text-muted);
    }

    .filter-pills {
      display: flex;
      align-items: center;
      gap: 0.4rem;
      margin-top: 0.7rem;
      overflow-x: auto;
      scrollbar-width: none;
    }

    .filter-pills::-webkit-scrollbar {
      display: none;
    }

    .filter-pill {
      padding: 0.28rem 0.78rem;
      border-radius: 999px;
      font-size: 0.77rem;
      font-weight: 600;
      text-decoration: none;
      color: var(--text-secondary);
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      white-space: nowrap;
      transition: all 0.15s ease;
    }

    .filter-pill:hover {
      background: var(--bg-elevated);
      color: var(--text-primary);
    }

    .filter-pill.active {
      background: var(--accent);
      color: #FFFFFF;
      border-color: var(--accent);
    }

    /* Conversation List */
    .conversation-list {
      flex: 1;
      overflow-y: auto;
      padding: 0.5rem;
    }

    .contact-row {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      padding: 0.72rem 0.8rem;
      border-radius: 14px;
      text-decoration: none;
      color: var(--text-primary);
      border: 1px solid transparent;
      margin-bottom: 0.25rem;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }

    .contact-row:hover {
      background: var(--bg-hover);
      color: var(--text-primary);
    }

    .contact-row.active {
      background: var(--bg-active);
      border-color: var(--accent-border);
    }

    .contact-content {
      flex: 1;
      min-width: 0;
    }

    .contact-name {
      font-weight: 600;
      font-size: 0.9rem;
      color: var(--text-primary);
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .contact-time {
      font-size: 0.72rem;
      font-weight: 500;
      color: #10B981;
      flex-shrink: 0;
    }

    .contact-preview {
      font-size: 0.8rem;
      color: var(--text-muted);
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    /* =========================================
       CENTER PANE: ACTIVE CONVERSATION STAGE
    ========================================= */
    .chat-stage {
      flex: 1;
      display: flex;
      flex-direction: column;
      min-width: 0;
      min-height: 0;
      background-color: var(--feed-bg);
      background-image:
        linear-gradient(to right, var(--feed-grid) 1px, transparent 1px),
        linear-gradient(to bottom, var(--feed-grid) 1px, transparent 1px);
      background-size: 40px 40px;
    }

    .chat-stage-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 0.75rem;
      padding: 0.8rem 1.25rem;
      background: var(--bg-surface);
      border-bottom: 1px solid var(--border-hairline);
      flex-shrink: 0;
    }

    .chat-peer-trigger {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      border: none;
      background: transparent;
      padding: 0.2rem 0.4rem 0.2rem 0;
      border-radius: 12px;
      text-align: left;
      min-width: 0;
      cursor: pointer;
      transition: opacity 0.15s ease;
    }

    .chat-peer-trigger:hover {
      opacity: 0.85;
    }

    .chat-peer-name {
      font-weight: 700;
      font-size: 0.95rem;
      color: var(--text-primary);
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .chat-peer-status {
      font-size: 0.76rem;
      color: #10B981;
      font-weight: 500;
    }

    .chat-search-bar {
      padding: 0.65rem 1.25rem;
      background: var(--bg-subtle);
      border-bottom: 1px solid var(--border-hairline);
    }

    /* Scrollable Message Feed */
    .message-feed {
      flex: 1;
      overflow-y: auto;
      padding: 1.5rem 1.5rem 1.25rem;
      min-height: 0;
    }

    .message-feed-inner {
      display: flex;
      flex-direction: column;
      gap: 0.85rem;
      min-height: 100%;
    }

    .date-divider {
      align-self: center;
      font-size: 0.72rem;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.06em;
      color: var(--text-muted);
      background: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      border-radius: 999px;
      padding: 0.25rem 0.85rem;
      margin-bottom: 0.5rem;
      box-shadow: var(--shadow-sm);
    }

    .msg-wrapper {
      display: flex;
      align-items: flex-end;
      gap: 0.55rem;
      max-width: 74%;
    }

    .msg-wrapper.sent {
      align-self: flex-end;
      flex-direction: row-reverse;
    }

    .msg-wrapper.received {
      align-self: flex-start;
    }

    .msg-avatar {
      width: 28px;
      height: 28px;
      border-radius: 50%;
      object-fit: cover;
      flex-shrink: 0;
      border: 1px solid var(--border-hairline);
    }

    .msg-bubble {
      padding: 0.72rem 1rem;
      font-size: 0.9rem;
      line-height: 1.5;
      word-break: break-word;
      box-shadow: var(--shadow-sm);
    }

    .msg-wrapper.sent .msg-bubble {
      background: var(--bubble-sent-bg);
      color: var(--bubble-sent-text);
      border-radius: 18px 18px 4px 18px;
    }

    .msg-wrapper.sent .msg-bubble a {
      color: #FFFFFF;
      font-weight: 600;
      text-decoration: underline;
    }

    .msg-wrapper.received .msg-bubble {
      background: var(--bubble-received-bg);
      color: var(--text-primary);
      border: 1px solid var(--bubble-received-border);
      border-radius: 18px 18px 18px 4px;
    }

    .msg-wrapper.received .msg-bubble a {
      color: var(--accent-text);
      font-weight: 600;
      text-decoration: none;
    }

    .msg-meta {
      display: flex;
      align-items: center;
      justify-content: flex-end;
      gap: 4px;
      margin-top: 0.3rem;
      font-size: 0.7rem;
      opacity: 0.78;
    }

    .tick-read {
      font-size: 0.85rem;
    }

    /* Sticky Bottom Composer Bar */
    .composer-bar {
      padding: 0.85rem 1.25rem;
      background: var(--bg-surface);
      border-top: 1px solid var(--border-hairline);
      flex-shrink: 0;
    }

    .composer-form {
      display: flex;
      align-items: center;
      gap: 0.65rem;
    }

    .btn-attach-plus {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      border: 1px solid var(--border-hairline);
      background: var(--bg-subtle);
      color: var(--text-secondary);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      flex-shrink: 0;
      transition: all 0.16s ease;
    }

    .btn-attach-plus:hover {
      background: var(--accent-soft);
      color: var(--accent-text);
      border-color: var(--accent-border);
    }

    .composer-input-box {
      flex: 1;
      background: var(--bg-subtle);
      border: 1px solid var(--border-strong);
      border-radius: 999px;
      padding: 0.55rem 1.1rem;
      transition: border-color 0.18s ease, box-shadow 0.18s ease, background-color 0.18s ease;
    }

    .composer-input-box:focus-within {
      background: var(--bg-surface);
      border-color: var(--accent);
      box-shadow: 0 0 0 3px var(--accent-soft);
    }

    .composer-input-box input {
      width: 100%;
      border: none;
      outline: none;
      background: transparent;
      color: var(--text-primary);
      font-size: 0.92rem;
    }

    .composer-input-box input::placeholder {
      color: var(--text-muted);
    }

    .btn-indigo-send {
      width: 42px;
      height: 42px;
      border-radius: 50%;
      border: none;
      background: var(--accent);
      color: #FFFFFF;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      flex-shrink: 0;
      box-shadow: 0 4px 12px rgba(79, 70, 229, 0.28);
      transition: background-color 0.16s ease, transform 0.16s ease;
    }

    .btn-indigo-send:hover {
      background: var(--accent-hover);
      transform: translateY(-1px);
    }

    /* =========================================
       COMPACT PROFESSIONAL WORKSPACE FOOTER
    ========================================= */
    .chat-footer {
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 0.75rem;
      padding: 0.55rem 1.25rem;
      background: var(--bg-surface);
      border-top: 1px solid var(--border-hairline);
      font-size: 0.78rem;
      color: var(--text-muted);
      flex-shrink: 0;
    }

    .chat-footer a {
      color: var(--text-secondary);
      text-decoration: none;
      font-weight: 500;
      transition: color 0.15s ease;
    }

    .chat-footer a:hover {
      color: var(--accent-text);
    }

    .brand-mini-icon {
      width: 22px;
      height: 22px;
      border-radius: 6px;
      background: var(--accent);
      color: #fff;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 0.68rem;
    }

    /* =========================================
       DROPDOWNS, OFFCANVAS & MODALS (THEMED)
    ========================================= */
    .dropdown-menu {
      background-color: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      box-shadow: var(--shadow-dropdown);
      border-radius: 14px;
      padding: 0.4rem;
    }

    .dropdown-item {
      border-radius: 10px;
      font-size: 0.86rem;
      padding: 0.5rem 0.75rem;
      color: var(--text-primary);
    }

    .dropdown-item:hover {
      background-color: var(--bg-elevated);
      color: var(--text-primary);
    }

    .offcanvas {
      background-color: var(--bg-surface);
      border-left: 1px solid var(--border-hairline);
      color: var(--text-primary);
    }

    .drawer-profile-card {
      text-align: center;
      padding: 1.5rem 1rem;
      border-radius: 18px;
      background: var(--bg-subtle);
      border: 1px solid var(--border-hairline);
    }

    .drawer-avatar-lg {
      width: 76px;
      height: 76px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 0.75rem;
      border: 2px solid var(--accent-border);
    }

    .modal-content {
      background-color: var(--bg-surface);
      border: 1px solid var(--border-hairline);
      color: var(--text-primary);
    }

    .modal-content .form-control {
      background-color: var(--bg-subtle);
      border: 1px solid var(--border-strong);
      color: var(--text-primary);
    }

    .modal-content .form-control:focus {
      background-color: var(--bg-surface);
      border-color: var(--accent);
      box-shadow: 0 0 0 3px var(--accent-soft);
      color: var(--text-primary);
    }

    .btn-accent {
      background-color: var(--accent);
      border-color: var(--accent);
      color: #FFFFFF;
      font-weight: 600;
    }

    .btn-accent:hover {
      background-color: var(--accent-hover);
      border-color: var(--accent-hover);
      color: #FFFFFF;
    }

    /* Subtle Custom Scrollbars */
    .conversation-list::-webkit-scrollbar,
    .message-feed::-webkit-scrollbar {
      width: 6px;
    }

    .conversation-list::-webkit-scrollbar-thumb,
    .message-feed::-webkit-scrollbar-thumb {
      background: var(--border-strong);
      border-radius: 999px;
    }

    /* =========================================
       MOBILE RESPONSIVE (< 768px)
    ========================================= */
    @media (max-width: 767.98px) {
      .chat-sidebar {
        width: 100%;
        border-right: none;
      }

      .chat-app-shell:not(.chat-open) .chat-stage {
        display: none;
      }

      .chat-app-shell.chat-open .chat-sidebar {
        display: none;
      }

      .msg-wrapper {
        max-width: 86%;
      }
    }
  </style>
</head>
<body>

  <div class="chat-viewport">
    <!-- On mobile (<768px): shows Friends List when conversationId is empty, or Active Chat when selected -->
    <div class="chat-app-shell ${not empty conversationId ? 'chat-open' : ''}">

      <!-- ==================================================================
           1. LEFT PANE: CONTACTS, SEARCH & FILTERS (360px on Desktop)
           ================================================================== -->
      <aside class="chat-sidebar" aria-label="Friends List">

        <!-- User Profile Top Bar -->
        <div class="sidebar-topbar">
          <div class="user-identity">
            <a href="${pageContext.request.contextPath}/" class="avatar-circle" title="ConnectHub Home">
              <img src="${pageContext.request.contextPath}/images/avatar-1.svg" alt="User Avatar" />
              <span class="online-dot" title="Online"></span>
            </a>
            <div class="min-w-0">
              <div class="fw-bold text-truncate brand-font" style="font-size: 0.95rem;">ConnectHub</div>
              <!-- Presence Status Selector -->
              <div class="dropdown">
                <button
                  class="btn status-select-btn dropdown-toggle"
                  type="button"
                  data-bs-toggle="dropdown"
                  aria-expanded="false"
                >
                  Available
                </button>
                <ul class="dropdown-menu">
                  <li>
                    <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat/status?state=AVAILABLE">
                      <span class="rounded-circle bg-success d-inline-block" style="width: 8px; height: 8px;"></span>
                      Available
                    </a>
                  </li>
                  <li>
                    <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat/status?state=BUSY">
                      <span class="rounded-circle bg-danger d-inline-block" style="width: 8px; height: 8px;"></span>
                      Busy
                    </a>
                  </li>
                  <li>
                    <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat/status?state=AWAY">
                      <span class="rounded-circle bg-warning d-inline-block" style="width: 8px; height: 8px;"></span>
                      Away
                    </a>
                  </li>
                </ul>
              </div>
            </div>
          </div>

          <!-- Quick Action Buttons -->
          <div class="d-flex align-items-center gap-1">
            <!-- Theme Switch Button -->
            <button
              type="button"
              id="themeToggle"
              class="icon-action-btn"
              title="Switch light / dark theme"
              aria-label="Toggle dark mode"
            >
              <i class="bi bi-moon-stars-fill icon-moon"></i>
              <i class="bi bi-sun-fill icon-sun"></i>
            </button>

            <button
              type="button"
              class="icon-action-btn"
              title="Friend Requests"
              aria-label="Friend Requests"
              data-bs-toggle="modal"
              data-bs-target="#friendRequestsModal"
            >
              <i class="bi bi-person-check fs-5"></i>
            </button>

            <button
              type="button"
              class="icon-action-btn"
              title="Add Friend / New Chat"
              aria-label="Add Friend or New Chat"
              data-bs-toggle="modal"
              data-bs-target="#addFriendModal"
            >
              <i class="bi bi-person-plus fs-5"></i>
            </button>

            <a
              href="${pageContext.request.contextPath}/chat/group/new"
              class="icon-action-btn text-decoration-none"
              title="New Group"
              aria-label="New Group"
            >
              <i class="bi bi-people fs-5"></i>
            </a>

            <!-- User Menu Dropdown -->
            <div class="dropdown">
              <button
                type="button"
                class="icon-action-btn"
                title="Menu"
                aria-label="User Menu"
                data-bs-toggle="dropdown"
                aria-expanded="false"
              >
                <i class="bi bi-three-dots-vertical fs-5"></i>
              </button>
              <ul class="dropdown-menu dropdown-menu-end">
                <li>
                  <button type="button" class="dropdown-item d-flex align-items-center gap-2" data-bs-toggle="modal" data-bs-target="#myProfileModal">
                    <i class="bi bi-person-circle text-primary"></i> My Profile
                  </button>
                </li>
                <li>
                  <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat?filter=starred">
                    <i class="bi bi-star text-warning"></i> Starred Messages
                  </a>
                </li>
                <li>
                  <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat/blocked">
                    <i class="bi bi-slash-circle text-secondary"></i> Blocked Users
                  </a>
                </li>
                <li><hr class="dropdown-divider" /></li>
                <li>
                  <a class="dropdown-item d-flex align-items-center gap-2 text-danger" href="${pageContext.request.contextPath}/logout">
                    <i class="bi bi-box-arrow-right"></i> Sign Out
                  </a>
                </li>
              </ul>
            </div>
          </div>
        </div>

        <!-- Search & Filter Strip -->
        <div class="sidebar-search-area">
          <form action="${pageContext.request.contextPath}/chat/search" method="get">
            <div class="search-input-group">
              <i class="bi bi-search text-muted-custom"></i>
              <input
                type="search"
                name="query"
                value="<c:out value='${param.query}' />"
                placeholder="Search friends..."
                aria-label="Search friends"
              />
              <button type="submit" class="btn btn-sm btn-link text-decoration-none fw-semibold p-0" style="color: var(--accent-text);">Find</button>
            </div>
          </form>

          <div class="filter-pills" role="navigation" aria-label="Conversation filters">
            <a href="${pageContext.request.contextPath}/chat?filter=all" class="filter-pill ${empty param.filter or param.filter == 'all' ? 'active' : ''}">All</a>
            <a href="${pageContext.request.contextPath}/chat?filter=unread" class="filter-pill ${param.filter == 'unread' ? 'active' : ''}">Unread</a>
            <a href="${pageContext.request.contextPath}/chat?filter=favorites" class="filter-pill ${param.filter == 'favorites' ? 'active' : ''}">Favorites</a>
            <a href="${pageContext.request.contextPath}/chat?filter=groups" class="filter-pill ${param.filter == 'groups' ? 'active' : ''}">Groups</a>
          </div>
        </div>

        <!-- Dynamic Friends List from Spring MVC Model (${friends}) -->
        <div class="conversation-list" id="conversationList">
          <div class="conversation-list-inner">
            <c:if test="${empty friends}">
              <div class="text-center p-4 text-muted-custom small">
                <i class="bi bi-chat-dots fs-3 d-block mb-2 opacity-75" style="color: var(--accent-text);"></i>
                No friends found.
              </div>
            </c:if>

            <c:forEach var="friend" items="${friends}">
              <a
                href="${pageContext.request.contextPath}/chat/conversation?conversationId=${friend.conversationId}"
                class="contact-row ${friend.conversationId == conversationId ? 'active' : ''}"
              >
                <div class="avatar-circle">
                  <img src="${pageContext.request.contextPath}/images/avatar-2.svg" alt="Friend Avatar" />
                  <span class="online-dot" title="Online"></span>
                </div>

                <div class="contact-content">
                  <div class="d-flex align-items-center justify-content-between gap-2">
                    <span class="contact-name"><c:out value="${friend.username}" /></span>
                    <span class="contact-time">Online</span>
                  </div>
                  <div class="d-flex align-items-center justify-content-between gap-2 mt-1">
                    <span class="contact-preview">Click to open chat</span>
                  </div>
                </div>
              </a>
            </c:forEach>
          </div>
        </div>
      </aside>

      <!-- ==================================================================
           2. CENTER PANE: ACTIVE CONVERSATION STAGE
           ================================================================== -->
      <main class="chat-stage" aria-label="Active Conversation">

        <c:choose>
          <c:when test="${not empty conversationId}">

            <!-- Sticky Chat Header -->
            <header class="chat-stage-header">
              <div class="d-flex align-items-center gap-2 min-w-0">
                <!-- Mobile Back Button -->
                <a href="${pageContext.request.contextPath}/chat" class="icon-action-btn d-md-none text-decoration-none" aria-label="Back to Friends">
                  <i class="bi bi-arrow-left fs-5"></i>
                </a>

                <!-- Active Friend Avatar & Status -->
                <button
                  type="button"
                  class="chat-peer-trigger"
                  data-bs-toggle="offcanvas"
                  data-bs-target="#contactInfoDrawer"
                  aria-controls="contactInfoDrawer"
                >
                  <div class="avatar-circle avatar-sm">
                    <img src="${pageContext.request.contextPath}/images/avatar-2.svg" alt="Active Friend Avatar" />
                    <span class="online-dot" title="Online"></span>
                  </div>
                  <div class="min-w-0">
                    <div class="chat-peer-name"><c:out value="${activeFriend.username}" /></div>
                    <div class="chat-peer-status">Connected &bull; Online</div>
                  </div>
                </button>
              </div>

              <!-- Header Action Buttons -->
              <div class="d-flex align-items-center gap-1">
                <button
                  type="button"
                  class="icon-action-btn"
                  title="Search in Chat"
                  aria-label="Search in Chat"
                  data-bs-toggle="collapse"
                  data-bs-target="#chatSearchCollapse"
                  aria-expanded="false"
                >
                  <i class="bi bi-search fs-5"></i>
                </button>

                <button
                  type="button"
                  class="icon-action-btn"
                  title="Contact &amp; Shared Info"
                  aria-label="Open Contact Info Drawer"
                  data-bs-toggle="offcanvas"
                  data-bs-target="#contactInfoDrawer"
                  aria-controls="contactInfoDrawer"
                >
                  <i class="bi bi-layout-sidebar-reverse fs-5"></i>
                </button>

                <a
                  href="${pageContext.request.contextPath}/chat/report?conversationId=${conversationId}"
                  class="btn btn-outline-danger btn-sm rounded-pill px-3 ms-1 d-none d-sm-inline-flex align-items-center gap-1 fw-semibold"
                >
                  <i class="bi bi-shield-exclamation"></i> Report / Block
                </a>

                <!-- More Options Dropdown -->
                <div class="dropdown">
                  <button
                    type="button"
                    class="icon-action-btn"
                    title="Conversation Options"
                    aria-label="Conversation Options"
                    data-bs-toggle="dropdown"
                    aria-expanded="false"
                  >
                    <i class="bi bi-three-dots-vertical fs-5"></i>
                  </button>
                  <ul class="dropdown-menu dropdown-menu-end">
                    <li>
                      <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat/mute?conversationId=${conversationId}">
                        <i class="bi bi-bell-slash"></i> Mute Notifications
                      </a>
                    </li>
                    <li>
                      <a class="dropdown-item d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/chat/clear?conversationId=${conversationId}">
                        <i class="bi bi-eraser"></i> Clear Chat
                      </a>
                    </li>
                    <li><hr class="dropdown-divider" /></li>
                    <li>
                      <a class="dropdown-item d-flex align-items-center gap-2 text-danger" href="${pageContext.request.contextPath}/chat/report?conversationId=${conversationId}">
                        <i class="bi bi-shield-exclamation"></i> Report / Block User
                      </a>
                    </li>
                  </ul>
                </div>
              </div>
            </header>

            <!-- Collapsible In-Chat Search Bar -->
            <div class="collapse chat-search-bar" id="chatSearchCollapse">
              <form class="d-flex align-items-center gap-2" action="${pageContext.request.contextPath}/chat/conversation" method="get">
                <input type="hidden" name="conversationId" value="${conversationId}" />
                <div class="search-input-group flex-grow-1">
                  <i class="bi bi-search text-muted-custom"></i>
                  <input type="search" name="q" value="<c:out value='${param.q}' />" placeholder="Search messages in this conversation..." aria-label="Search in chat" />
                </div>
                <button type="submit" class="btn btn-accent btn-sm rounded-pill px-3">Find</button>
              </form>
            </div>

            <!-- Scrollable Dynamic Message Feed (${messages}) -->
            <div class="message-feed" id="messageFeed">
              <div class="message-feed-inner">
                <div class="date-divider">Conversation</div>

                <c:if test="${empty messages}">
                  <div class="text-center my-auto py-5 text-muted-custom small">
                    <i class="bi bi-chat-square-text fs-2 d-block mb-2 opacity-75" style="color: var(--accent-text);"></i>
                    No messages yet. Say hello to <strong style="color: var(--text-primary);"><c:out value="${activeFriend.username}" /></strong>!
                  </div>
                </c:if>

                <c:forEach var="msg" items="${messages}">
                  <c:choose>
                    <c:when test="${msg.senderId == currentUserId}">
                      <!-- Sent Message Bubble -->
                      <div class="msg-wrapper sent">
                        <div class="msg-bubble">
                          <c:choose>
                            <c:when test="${msg.messageType == 'IMAGE'}">
                              <img
                                src="${pageContext.request.contextPath}${msg.content}"
                                alt="Shared image"
                                style="max-width: 220px; max-height: 220px; border-radius: 10px;"
                              />
                            </c:when>
                            <c:when test="${msg.messageType == 'FILE'}">
                              <a href="${pageContext.request.contextPath}${msg.content}" target="_blank" class="d-inline-flex align-items-center gap-1">
                                <i class="bi bi-file-earmark-pdf"></i>
                                <span>View attachment</span>
                              </a>
                            </c:when>
                            <c:otherwise>
                              <c:out value="${msg.content}" />
                            </c:otherwise>
                          </c:choose>
                          <div class="msg-meta">
                            <span>Sent</span>
                            <i class="bi bi-check-all tick-read" title="Delivered"></i>
                          </div>
                        </div>
                      </div>
                    </c:when>

                    <c:otherwise>
                      <!-- Received Message Bubble -->
                      <div class="msg-wrapper received">
                        <img class="msg-avatar" src="${pageContext.request.contextPath}/images/avatar-2.svg" alt="Sender Avatar" />
                        <div class="msg-bubble">
                          <c:choose>
                            <c:when test="${msg.messageType == 'IMAGE'}">
                              <img
                                src="${pageContext.request.contextPath}${msg.content}"
                                alt="Shared image"
                                style="max-width: 220px; max-height: 220px; border-radius: 10px;"
                              />
                            </c:when>
                            <c:when test="${msg.messageType == 'FILE'}">
                              <a href="${pageContext.request.contextPath}${msg.content}" target="_blank" class="d-inline-flex align-items-center gap-1">
                                <i class="bi bi-file-earmark-pdf"></i>
                                <span>View attachment</span>
                              </a>
                            </c:when>
                            <c:otherwise>
                              <c:out value="${msg.content}" />
                            </c:otherwise>
                          </c:choose>
                          <div class="msg-meta">
                            <span><c:out value="${activeFriend.username}" /></span>
                          </div>
                        </div>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </c:forEach>
              </div>
            </div>

            <!-- Sticky Bottom Message Composer Bar -->
            <footer class="composer-bar">
              <form class="composer-form" action="${pageContext.request.contextPath}/chat/send" method="post">
                <input type="hidden" name="conversationId" value="${conversationId}" />

                <!-- Attachment Dropup Menu -->
                <div class="dropup">
                  <button
                    type="button"
                    class="btn-attach-plus"
                    title="Attach File or Media"
                    aria-label="Attach File or Media"
                    data-bs-toggle="dropdown"
                    aria-expanded="false"
                  >
                    <i class="bi bi-paperclip fs-5"></i>
                  </button>
                  <ul class="dropdown-menu mb-2">
                    <li>
                      <button type="button" class="dropdown-item d-flex align-items-center gap-2" data-bs-toggle="modal" data-bs-target="#attachFileModal">
                        <i class="bi bi-file-earmark-text text-primary fs-5"></i>
                        <span>Document (PDF / DOCX)</span>
                      </button>
                    </li>
                    <li>
                      <button type="button" class="dropdown-item d-flex align-items-center gap-2" data-bs-toggle="modal" data-bs-target="#attachFileModal">
                        <i class="bi bi-image text-success fs-5"></i>
                        <span>Photos &amp; Media</span>
                      </button>
                    </li>
                  </ul>
                </div>

                <div class="composer-input-box">
                  <input
                    type="text"
                    name="content"
                    placeholder="Type a message..."
                    aria-label="Type a message"
                    autocomplete="off"
                    required
                  />
                </div>

                <button type="submit" class="btn-indigo-send" title="Send Message" aria-label="Send Message">
                  <i class="bi bi-send-fill"></i>
                </button>
              </form>
            </footer>

          </c:when>

          <c:otherwise>
            <!-- Empty State when no conversation is selected -->
            <div class="d-flex flex-column align-items-center justify-content-center h-100 text-center p-4">
              <div class="rounded-4 d-inline-flex align-items-center justify-content-center mb-3" style="width: 72px; height: 72px; background: var(--accent-soft); color: var(--accent-text); border: 1px solid var(--accent-border);">
                <i class="bi bi-chat-square-text fs-2"></i>
              </div>
              <h3 class="fw-bold mb-2">Select a friend to start chatting</h3>
              <p class="text-secondary-custom mb-4" style="max-width: 42ch;">
                Choose a conversation from the left sidebar, or add a friend to start a real-time private chat.
              </p>
              <button
                type="button"
                class="btn btn-accent rounded-pill px-4 py-2"
                data-bs-toggle="modal"
                data-bs-target="#addFriendModal"
              >
                <i class="bi bi-person-plus me-1"></i> Add Friend
              </button>
            </div>
          </c:otherwise>
        </c:choose>

      </main>
    </div>

    <!-- Compact Professional Workspace Footer -->
    <footer class="chat-footer">
      <div class="d-flex align-items-center gap-2">
        <span class="brand-mini-icon"><i class="bi bi-chat-square-text-fill"></i></span>
        <strong style="color: var(--text-primary);">ConnectHub</strong>
        <span>&copy; 2026 All rights reserved</span>
        <span class="d-none d-sm-inline-flex align-items-center gap-1 ms-2">
          <span class="rounded-circle bg-success d-inline-block" style="width: 7px; height: 7px;"></span>
          <span>Live</span>
        </span>
      </div>
      <div class="d-flex align-items-center gap-3">
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/chat">Chats</a>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Admin</a>
        <a href="${pageContext.request.contextPath}/logout" class="text-danger">Sign Out</a>
      </div>
    </footer>
  </div>

  <!-- ==================================================================
       3. RIGHT SLIDE-OVER DRAWER: CONTACT INFO (OFFCANVAS)
       ================================================================== -->
  <div class="offcanvas offcanvas-end" tabindex="-1" id="contactInfoDrawer" aria-labelledby="contactInfoLabel">
    <div class="offcanvas-header border-bottom" style="border-color: var(--border-hairline) !important;">
      <h5 class="offcanvas-title fw-bold" id="contactInfoLabel">Contact Info</h5>
      <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    </div>

    <div class="offcanvas-body d-flex flex-column gap-3">
      <c:if test="${not empty conversationId}">
        <div class="drawer-profile-card">
          <img class="drawer-avatar-lg" src="${pageContext.request.contextPath}/images/avatar-2.svg" alt="Contact Avatar" />
          <h6 class="fw-bold mb-1"><c:out value="${activeFriend.username}" /></h6>
          <div class="text-muted-custom small mb-2">ConnectHub Member</div>
          <span class="badge rounded-pill bg-success-subtle text-success fw-semibold px-3 py-2">
            &#9679; Connected
          </span>
        </div>

        <div>
          <ul class="nav nav-pills nav-fill p-1 rounded-pill small fw-semibold" style="background: var(--bg-subtle); border: 1px solid var(--border-hairline);" id="sharedTabs" role="tablist">
            <li class="nav-item" role="presentation">
              <button class="nav-link active rounded-pill py-1" id="media-tab" data-bs-toggle="tab" data-bs-target="#mediaPane" type="button" role="tab">Media</button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link rounded-pill py-1" id="docs-tab" data-bs-toggle="tab" data-bs-target="#docsPane" type="button" role="tab">Docs</button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link rounded-pill py-1" id="links-tab" data-bs-toggle="tab" data-bs-target="#linksPane" type="button" role="tab">Links</button>
            </li>
          </ul>

          <div class="tab-content pt-3 small text-muted-custom text-center">
            <div class="tab-pane fade show active" id="mediaPane" role="tabpanel">
              Shared photos &amp; media from this chat will appear here.
            </div>
            <div class="tab-pane fade" id="docsPane" role="tabpanel">
              Shared PDF &amp; document attachments will appear here.
            </div>
            <div class="tab-pane fade" id="linksPane" role="tabpanel">
              Shared links from this conversation will appear here.
            </div>
          </div>
        </div>

        <div class="border-top pt-3 mt-auto d-grid gap-2" style="border-color: var(--border-hairline) !important;">
          <a
            href="${pageContext.request.contextPath}/chat/report?conversationId=${conversationId}"
            class="btn btn-outline-danger rounded-pill fw-semibold"
          >
            <i class="bi bi-shield-exclamation me-1"></i> Report / Block <c:out value="${activeFriend.username}" />
          </a>
        </div>
      </c:if>
    </div>
  </div>

  <!-- ==================================================================
       4. BOOTSTRAP MODALS FOR SPRING MVC FORMS
       ================================================================== -->

  <!-- Add Friend Modal -->
  <div class="modal fade" id="addFriendModal" tabindex="-1" aria-labelledby="addFriendLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold" id="addFriendLabel">Add Friend / Start Chat</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/chat/friends/add" method="post">
          <div class="modal-body pt-0">
            <label for="friendUsername" class="form-label small fw-semibold text-secondary-custom">Enter Username or Email</label>
            <input
              id="friendUsername"
              type="text"
              name="usernameOrEmail"
              class="form-control rounded-pill px-3"
              placeholder="@username or friend@connecthub.io"
              required
            />
          </div>
          <div class="modal-footer border-top-0">
            <button type="button" class="btn btn-outline-secondary rounded-pill px-3" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-accent rounded-pill px-4">Send Friend Request</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Friend Requests Modal -->
  <div class="modal fade" id="friendRequestsModal" tabindex="-1" aria-labelledby="friendRequestsLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow">
        <div class="modal-header" style="border-color: var(--border-hairline);">
          <h5 class="modal-title fw-bold" id="friendRequestsLabel">Friend Requests</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center text-muted-custom small py-4">
          No pending friend requests right now.
        </div>
      </div>
    </div>
  </div>

  <!-- Attach & Send File Modal -->
  <div class="modal fade" id="attachFileModal" tabindex="-1" aria-labelledby="attachFileLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold" id="attachFileLabel">Send File or Media</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/chat/send-file" method="post" enctype="multipart/form-data">
          <input type="hidden" name="conversationId" value="${conversationId}" />
          <div class="modal-body pt-0 d-grid gap-3">
            <div>
              <label for="fileInput" class="form-label small fw-semibold text-secondary-custom">Choose Document or Image</label>
              <input id="fileInput" type="file" name="attachment" class="form-control rounded-pill" required />
            </div>
            <div>
              <label for="fileCaption" class="form-label small fw-semibold text-secondary-custom">Caption (Optional)</label>
              <input id="fileCaption" type="text" name="content" class="form-control rounded-pill px-3" placeholder="Add a message (optional)" />
            </div>
          </div>
          <div class="modal-footer border-top-0">
            <button type="button" class="btn btn-outline-secondary rounded-pill px-3" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-accent rounded-pill px-4">Upload &amp; Send</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- My Profile Modal -->
  <div class="modal fade" id="myProfileModal" tabindex="-1" aria-labelledby="myProfileLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold" id="myProfileLabel">My Profile</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center pb-4">
          <img src="${pageContext.request.contextPath}/images/avatar-1.svg" alt="User Avatar" class="rounded-circle mb-2 border" width="72" height="72" />
          <div class="fw-bold">ConnectHub User</div>
          <div class="text-muted-custom small">User ID: <c:out value="${currentUserId}" /></div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap 5.3 JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Lenis Smooth Scroll JS -->
  <script src="https://unpkg.com/lenis@1.1.18/dist/lenis.min.js"></script>

  <script>
    // 1. Theme Toggle synced across index, login, register, and chat via localStorage
    const themeToggleBtn = document.getElementById('themeToggle');
    themeToggleBtn.addEventListener('click', () => {
      const currentTheme = document.documentElement.getAttribute('data-bs-theme');
      const nextTheme = currentTheme === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-bs-theme', nextTheme);
      localStorage.setItem('connecthub-theme', nextTheme);
    });

    // 2. Lenis Smooth Scrolling on the scrollable sidebar & message feed panes
    const lenisInstances = [];

    const sidebarList = document.getElementById('conversationList');
    if (sidebarList && sidebarList.firstElementChild) {
      lenisInstances.push(new Lenis({
        wrapper: sidebarList,
        content: sidebarList.firstElementChild,
        duration: 1.0,
        smoothWheel: true
      }));
    }

    const messageFeed = document.getElementById('messageFeed');
    if (messageFeed && messageFeed.firstElementChild) {
      // Auto-scroll to latest message on load
      messageFeed.scrollTop = messageFeed.scrollHeight;

      lenisInstances.push(new Lenis({
        wrapper: messageFeed,
        content: messageFeed.firstElementChild,
        duration: 1.0,
        smoothWheel: true
      }));
    }

    function raf(time) {
      lenisInstances.forEach((instance) => instance.raf(time));
      requestAnimationFrame(raf);
    }
    if (lenisInstances.length > 0) {
      requestAnimationFrame(raf);
    }
  </script>
</body>
</html>
