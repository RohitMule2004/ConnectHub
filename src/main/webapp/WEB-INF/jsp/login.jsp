<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="color-scheme" content="light dark">
    <title>Log in | ConnectHub</title>

    <!-- Set theme before paint: no flash, synced with index.jsp -->
    <script>
        (function () {
            var t = null;
            try { t = localStorage.getItem('connecthub-theme'); } catch (e) {}
            if (!t) t = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
            document.documentElement.setAttribute('data-theme', t);
        })();
    </script>

    <style>
        /* ---------- Tokens (ConnectHub Indigo / Slate Palette) ---------- */
        :root {
            --bg: #eef2f9;
            --surface: #f4f7fc;
            --card: #ffffff;
            --text: #0f172a;
            --muted: #5b6b82;
            --line: #d4deec;
            --dot: #c5d1e3;
            --brand: #4f46e5;
            --brand-hover: #4338ca;
            --on-brand: #ffffff;
            --accent2: #8b5cf6;
            --danger: #b42318;
            --danger-bg: #fdecea;
            --info: #4338ca;
            --info-bg: rgba(79, 70, 229, 0.08);
            --sh-dark: rgba(140, 156, 184, .45);
            --sh-light: #ffffff;
            --focus: #4f46e5;
            --radius: 14px;
        }
        [data-theme="dark"] {
            --bg: #09090b;
            --surface: #111116;
            --card: #16161d;
            --text: #fafafa;
            --muted: #a1a1aa;
            --line: #23232d;
            --dot: #23232e;
            --brand: #6366f1;
            --brand-hover: #818cf8;
            --on-brand: #ffffff;
            --accent2: #a855f7;
            --danger: #ffb4ab;
            --danger-bg: #3a1c1a;
            --info: #a5b4fc;
            --info-bg: rgba(99, 102, 241, 0.14);
            --sh-dark: rgba(0, 0, 0, .65);
            --sh-light: rgba(255, 255, 255, .04);
            --focus: #6366f1;
        }

        /* ---------- Base ---------- */
        *, *::before, *::after { box-sizing: border-box; }
        html { -webkit-text-size-adjust: 100%; }
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: var(--bg);
            color: var(--text);
            font-family: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            font-size: 15px;
            line-height: 1.5;
            transition: background-color .25s ease, color .25s ease;
        }
        a { color: var(--brand); text-underline-offset: 3px; }
        a:hover { color: var(--brand-hover); }
        :focus-visible { outline: 2px solid var(--focus); outline-offset: 3px; border-radius: 6px; }
        [hidden] { display: none !important; }

        /* ---------- Top bar ---------- */
        .topbar {
            height: 68px;
            padding: 0 clamp(20px, 4vw, 40px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            border-bottom: 1px solid var(--line);
            flex-shrink: 0;
        }
        .logo {
            display: inline-flex;
            align-items: center;
            gap: 11px;
            color: var(--text);
            text-decoration: none;
            font-weight: 700;
            font-size: 19px;
            letter-spacing: -.02em;
        }
        .logo:hover { color: var(--text); }
        .logo svg { display: block; filter: drop-shadow(3px 3px 6px var(--sh-dark)) drop-shadow(-2px -2px 5px var(--sh-light)); }
        .logo b { color: var(--brand); font-weight: 700; }

        .nav { display: flex; align-items: center; gap: 6px; }
        .nav-link {
            padding: 8px 14px;
            border-radius: 10px;
            color: var(--muted);
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color .15s ease;
        }
        .nav-link:hover { color: var(--text); }
        .nav-link[aria-current="page"] { color: var(--text); font-weight: 600; }
        .nav-sep { width: 1px; height: 22px; background: var(--line); margin: 0 10px; }

        .nav-cta {
            margin-left: 6px;
            height: 40px;
            padding: 0 20px;
            display: inline-flex; align-items: center;
            border-radius: 999px;
            background: var(--brand);
            color: var(--on-brand);
            font-size: 14px; font-weight: 600;
            text-decoration: none;
            box-shadow: 3px 3px 8px var(--sh-dark), -3px -3px 8px var(--sh-light);
            transition: background-color .15s ease, transform .12s ease;
        }
        .nav-cta:hover { background: var(--brand-hover); color: var(--on-brand); }
        .nav-cta:active { transform: translateY(1px); }

        .icon-btn {
            width: 38px; height: 38px;
            border: 0; border-radius: 50%;
            display: grid; place-items: center;
            cursor: pointer;
            background: var(--bg);
            color: var(--text);
            box-shadow: 3px 3px 7px var(--sh-dark), -3px -3px 7px var(--sh-light);
            transition: box-shadow .15s ease;
            margin-left: 8px;
        }
        .icon-btn:active { box-shadow: inset 2px 2px 5px var(--sh-dark), inset -2px -2px 5px var(--sh-light); }
        .icon-btn .sun { display: none; }
        [data-theme="dark"] .icon-btn .sun { display: block; }
        [data-theme="dark"] .icon-btn .moon { display: none; }

        /* ---------- Layout ---------- */
        main {
            flex: 1;
            display: grid;
            grid-template-columns: minmax(340px, 1fr) 1.25fr;
        }
        .form-col {
            padding: clamp(28px, 6vh, 68px) clamp(20px, 4vw, 48px) 40px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .form-wrap { width: 100%; max-width: 460px; }

        h1 {
            margin: 0 0 8px;
            font-size: clamp(28px, 3.4vw, 36px);
            font-weight: 700;
            letter-spacing: -.025em;
            line-height: 1.15;
        }
        .sub { margin: 0 0 28px; color: var(--muted); }

        .rule { border: 0; border-top: 1px solid var(--line); margin: 24px 0; }

        /* ---------- Form ---------- */
        .field { margin-bottom: 18px; }
        label.lbl { display: block; font-size: 13px; font-weight: 500; color: var(--muted); margin-bottom: 8px; }

        .input {
            width: 100%;
            height: 50px;
            padding: 0 16px;
            font: inherit;
            color: var(--text);
            background: var(--bg);
            border: 1px solid transparent;
            border-radius: var(--radius);
            box-shadow: inset 3px 3px 7px var(--sh-dark), inset -3px -3px 7px var(--sh-light);
            transition: border-color .15s ease, box-shadow .15s ease;
        }
        .input::placeholder { color: var(--muted); opacity: .7; }
        .input:focus { outline: none; border-color: var(--focus); }
        .input.is-invalid { border-color: var(--danger); }
        .input:-webkit-autofill {
            -webkit-text-fill-color: var(--text);
            transition: background-color 9999s ease-out;
        }

        .pw-wrap { position: relative; }
        .pw-wrap .input { padding-right: 48px; }
        .pw-toggle {
            position: absolute; right: 6px; top: 6px;
            width: 38px; height: 38px;
            border: 0; background: transparent;
            color: var(--muted);
            border-radius: 10px;
            cursor: pointer;
            display: grid; place-items: center;
        }
        .pw-toggle:hover { color: var(--text); }

        .btn {
            width: 100%;
            height: 52px;
            padding: 0 18px;
            display: flex; align-items: center; justify-content: space-between;
            font: inherit; font-weight: 600;
            border: 0; border-radius: var(--radius);
            cursor: pointer;
            text-decoration: none;
            transition: transform .12s ease, box-shadow .15s ease, background-color .15s ease;
        }
        .btn-primary {
            background: var(--brand);
            color: var(--on-brand);
            box-shadow: 4px 4px 10px var(--sh-dark), -4px -4px 10px var(--sh-light);
        }
        .btn-primary:hover { background: var(--brand-hover); color: var(--on-brand); }
        .btn-primary:active { transform: translateY(1px); box-shadow: 2px 2px 5px var(--sh-dark), -2px -2px 5px var(--sh-light); }
        .btn-primary[aria-busy="true"] { opacity: .8; pointer-events: none; }

        .btn-alt {
            background: var(--bg);
            color: var(--text);
            box-shadow: 4px 4px 10px var(--sh-dark), -4px -4px 10px var(--sh-light);
        }
        .btn-alt:hover { color: var(--text); }
        .btn-alt:active { box-shadow: inset 2px 2px 6px var(--sh-dark), inset -2px -2px 6px var(--sh-light); }
        .btn-alt span { display: inline-flex; align-items: center; gap: 12px; }

        .row { display: flex; align-items: center; justify-content: space-between; gap: 12px; margin: 20px 0 0; font-size: 14px; }
        .check { display: inline-flex; align-items: center; gap: 10px; cursor: pointer; color: var(--text); }
        .check input {
            appearance: none; -webkit-appearance: none;
            width: 20px; height: 20px; margin: 0;
            border-radius: 6px;
            background: var(--bg);
            box-shadow: inset 2px 2px 4px var(--sh-dark), inset -2px -2px 4px var(--sh-light);
            display: grid; place-items: center;
            cursor: pointer;
        }
        .check input::after {
            content: "";
            width: 10px; height: 6px;
            border-left: 2px solid var(--on-brand);
            border-bottom: 2px solid var(--on-brand);
            transform: rotate(-45deg) translate(1px, -1px) scale(0);
            transition: transform .12s ease;
        }
        .check input:checked { background: var(--brand); box-shadow: none; }
        .check input:checked::after { transform: rotate(-45deg) translate(1px, -1px) scale(1); }

        .small-title { font-size: 13px; color: var(--muted); margin: 0 0 12px; }
        .stack { display: grid; gap: 14px; }

        .alert {
            display: flex; gap: 10px; align-items: flex-start;
            margin-bottom: 20px; padding: 12px 14px;
            border-radius: var(--radius);
            background: var(--danger-bg);
            color: var(--danger);
            font-size: 14px; font-weight: 500;
        }
        .alert.info {
            background: var(--info-bg);
            color: var(--info);
        }
        .alert svg { flex: none; margin-top: 2px; }

        .foot-links { font-size: 14px; color: var(--muted); margin: 0; }

        /* ---------- Art panel (ConnectHub Messaging Graph) ---------- */
        .art-col { padding: 16px 16px 16px 0; display: flex; }
        .art {
            flex: 1;
            border-radius: 28px;
            background: var(--surface);
            box-shadow: inset 5px 5px 12px var(--sh-dark), inset -5px -5px 12px var(--sh-light);
            overflow: hidden;
            min-height: 420px;
        }
        .art svg { width: 100%; height: 100%; display: block; }
        .art .ln { stroke: var(--line); fill: none; stroke-width: 1.5; }
        .art .dotfill { fill: var(--dot); }
        .art .node { fill: var(--brand); }
        .art .node2 { fill: var(--accent2); }
        .art .soft { fill: var(--bg); filter: drop-shadow(5px 5px 8px var(--sh-dark)) drop-shadow(-5px -5px 8px var(--sh-light)); }
        .art .ring { fill: none; stroke: var(--brand); stroke-width: 1.2; opacity: .45; }
        .art .bar { fill: var(--brand); opacity: .85; }
        .art .trail-a { stop-color: var(--accent2); stop-opacity: .35; }
        .art .trail-b { stop-color: var(--accent2); stop-opacity: 0; }
        .art .bubble-fill { fill: var(--card); filter: drop-shadow(4px 4px 10px var(--sh-dark)) drop-shadow(-3px -3px 8px var(--sh-light)); }
        .art .bubble-line { fill: var(--line); }

        /* ---------- Footer (full-width dark bar) ---------- */
        .site-footer {
            background: #141418;
            color: #d4d4d8;
            border-top: 1px solid #27272a;
            flex-shrink: 0;
        }
        .site-footer-in {
            min-height: 54px;
            padding: 12px clamp(20px, 4vw, 50px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px 28px;
            font-size: 14px;
        }
        .site-footer nav { display: flex; flex-wrap: wrap; gap: 8px 26px; }
        .site-footer a { color: #d4d4d8; text-decoration: none; }
        .site-footer a:hover { color: #ffffff; text-decoration: underline; }
        .site-footer a:focus-visible { outline-color: #818cf8; }
        .site-footer .powered { color: #a1a1aa; }
        .site-footer .powered b { color: #ffffff; font-weight: 600; }

        /* ---------- Responsive ---------- */
        @media (max-width: 900px) {
            main { grid-template-columns: 1fr; }
            .art-col { display: none; }
            .form-col { justify-content: center; }
        }
        @media (max-width: 760px) {
            .nav-link, .nav-sep { display: none; }
        }
        @media (max-width: 520px) {
            .site-footer-in { flex-direction: column; align-items: flex-start; }
        }

        @media (prefers-reduced-motion: reduce) {
            * { transition: none !important; animation: none !important; }
            .travel { display: none; }
        }
    </style>
</head>
<body>

    <header class="topbar">
        <a class="logo" href="${pageContext.request.contextPath}/" aria-label="ConnectHub home">
            <svg width="34" height="34" viewBox="0 0 40 40" aria-hidden="true">
                <defs>
                    <linearGradient id="lg" x1="0" y1="0" x2="1" y2="1">
                        <stop offset="0" stop-color="#818cf8"/>
                        <stop offset="1" stop-color="#4338ca"/>
                    </linearGradient>
                </defs>
                <rect width="40" height="40" rx="11" fill="url(#lg)"/>
                <path d="M11 14.5C11 12.567 12.567 11 14.5 11h11c1.933 0 3.5 1.567 3.5 3.5v8c0 1.933-1.567 3.5-3.5 3.5H18l-5 4v-4h1.5C12.567 26 11 24.433 11 22.5v-8z" fill="none" stroke="#fff" stroke-width="2.6" stroke-linejoin="round"/>
                <circle cx="16.5" cy="18.5" r="1.7" fill="#fff"/>
                <circle cx="20.5" cy="18.5" r="1.7" fill="#fff"/>
                <circle cx="24.5" cy="18.5" r="1.7" fill="#c4b5fd"/>
            </svg>
            <span>Connect<b>Hub</b></span>
        </a>

        <div class="nav">
            <a class="nav-link" href="${pageContext.request.contextPath}/">Home</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/#features">Features</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/chat">Workspace</a>
            <span class="nav-sep" aria-hidden="true"></span>
            <a class="nav-link" href="${pageContext.request.contextPath}/login" aria-current="page">Log in</a>
            <a class="nav-cta" href="${pageContext.request.contextPath}/register">Sign up</a>
            <button id="theme-toggle" class="icon-btn" type="button" aria-label="Toggle dark mode">
                <svg class="moon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z"/></svg>
                <svg class="sun" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/></svg>
            </button>
        </div>
    </header>

    <main>
        <!-- ================= FORM ================= -->
        <section class="form-col">
            <div class="form-wrap">
                <h1>Log in to ConnectHub</h1>
                <p class="sub">Don’t have an account? <a href="${pageContext.request.contextPath}/register">Create an account</a></p>

                <hr class="rule" style="margin-top:0">

                <c:if test="${not empty loginError}">
                    <div class="alert" role="alert" id="backend-error">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg>
                        <span><c:out value="${loginError}" /></span>
                    </div>
                </c:if>

                <div class="alert" role="alert" id="client-error" hidden>
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg>
                    <span id="client-error-text"></span>
                </div>

                <div class="alert info" role="status" id="help-notice" hidden>
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 16v-4M12 8h.01"/></svg>
                    <span>Please contact your ConnectHub workspace administrator if you need a password reset.</span>
                </div>

                <form id="login-form" action="${pageContext.request.contextPath}/login" method="POST" novalidate>
                    <div class="field">
                        <label class="lbl" for="login-user">Email address</label>
                        <input class="input" type="email" id="login-user" name="email"
                               placeholder="you@example.com"
                               autocomplete="email" autocapitalize="none" spellcheck="false"
                               required autofocus>
                    </div>

                    <div class="field" id="pw-field" <c:if test="${empty loginError}">hidden</c:if>>
                        <label class="lbl" for="login-pass">Password</label>
                        <div class="pw-wrap">
                            <input class="input" type="password" id="login-pass" name="password"
                                   placeholder="Enter your password"
                                   autocomplete="current-password" required
                                   <c:if test="${empty loginError}">disabled</c:if>>
                            <button class="pw-toggle" id="pw-toggle" type="button" aria-label="Show password">
                                <svg id="eye-open" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/></svg>
                                <svg id="eye-off" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" hidden><path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/></svg>
                            </button>
                        </div>
                    </div>

                    <button type="submit" id="submit-btn" class="btn btn-primary">
                        <span id="btn-label"><c:choose><c:when test="${not empty loginError}">Log in</c:when><c:otherwise>Continue</c:otherwise></c:choose></span>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14M13 6l6 6-6 6"/></svg>
                    </button>

                    <div class="row">
                        <label class="check">
                            <input type="checkbox" id="remember-me">
                            Remember me
                        </label>
                        <a href="#help" id="forgot-link">Forgot password?</a>
                    </div>
                </form>

                <hr class="rule">

                <p class="small-title">Quick navigation</p>
                <div class="stack">
                    <a class="btn btn-alt" href="${pageContext.request.contextPath}/register">
                        <span>Create a new ConnectHub account</span>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="8.5" cy="7" r="4"/><line x1="20" y1="8" x2="20" y2="14"/><line x1="23" y1="11" x2="17" y2="11"/></svg>
                    </a>
                </div>
            </div>
        </section>

        <!-- ================= ART ================= -->
        <aside class="art-col" aria-hidden="true">
            <div class="art">
                <svg viewBox="0 0 800 720" preserveAspectRatio="xMidYMid slice" xmlns="http://www.w3.org/2000/svg">
                    <defs>
                        <pattern id="dots" width="40" height="40" patternUnits="userSpaceOnUse">
                            <circle cx="20" cy="20" r="1.8" class="dotfill"/>
                        </pattern>
                        <linearGradient id="trail" x1="0" x2="1">
                            <stop offset="0" class="trail-a"/>
                            <stop offset="1" class="trail-b"/>
                        </linearGradient>
                    </defs>

                    <rect width="800" height="720" fill="url(#dots)"/>

                    <!-- vertical message rails -->
                    <line class="ln" x1="160" y1="0" x2="160" y2="400"/>
                    <line class="ln" x1="380" y1="260" x2="380" y2="720"/>
                    <line class="ln" x1="600" y1="0" x2="600" y2="720"/>

                    <!-- flowing real-time message route -->
                    <path id="route" class="ln" d="M160 90 V400 A110 110 0 0 0 380 400 V260 A110 110 0 0 1 600 260 V640"/>

                    <!-- soft neumorphic discs -->
                    <circle class="soft" cx="600" cy="170" r="64"/>
                    <circle class="soft" cx="380" cy="520" r="28"/>
                    <circle class="soft" cx="160" cy="560" r="22"/>

                    <!-- floating chat bubble cards -->
                    <g>
                        <rect class="bubble-fill" x="190" y="138" width="164" height="58" rx="16"/>
                        <rect class="bubble-line" x="210" y="156" width="96" height="8" rx="4"/>
                        <rect class="bubble-line" x="210" y="172" width="64" height="8" rx="4"/>
                    </g>

                    <g>
                        <rect class="bubble-fill" x="415" y="458" width="164" height="58" rx="16"/>
                        <rect class="bubble-line" x="435" y="476" width="106" height="8" rx="4"/>
                        <rect class="bubble-line" x="435" y="492" width="72" height="8" rx="4"/>
                    </g>

                    <!-- message capsules -->
                    <rect x="160" y="226" width="150" height="22" rx="11" fill="url(#trail)"/>
                    <circle class="node2" cx="296" cy="237" r="11"/>
                    <circle class="node2" cx="310" cy="237" r="11" opacity=".7"/>

                    <rect x="380" y="576" width="130" height="22" rx="11" fill="url(#trail)"/>
                    <circle class="node2" cx="496" cy="587" r="11"/>
                    <circle class="node2" cx="510" cy="587" r="11" opacity=".7"/>

                    <!-- nodes -->
                    <g class="node">
                        <rect x="150" y="226" width="22" height="22" rx="5" transform="rotate(45 161 237)"/>
                        <rect x="366" y="576" width="22" height="22" rx="5" transform="rotate(45 377 587)"/>
                        <rect x="560" y="330" width="40" height="40" rx="8" transform="rotate(45 580 350)" opacity=".85"/>
                        <rect x="610" y="334" width="32" height="32" rx="6" transform="rotate(45 626 350)"/>
                    </g>

                    <!-- stacked presence dots -->
                    <g class="node">
                        <circle cx="600" cy="48" r="8"/>
                        <circle cx="600" cy="78" r="7" opacity=".75"/>
                        <circle cx="600" cy="106" r="6" opacity=".5"/>
                        <circle cx="160" cy="470" r="8"/>
                        <circle cx="160" cy="498" r="7" opacity=".75"/>
                    </g>

                    <!-- rings -->
                    <circle class="ring" cx="380" cy="420" r="14"/>
                    <circle class="node" cx="380" cy="420" r="5"/>
                    <circle class="ring" cx="600" cy="600" r="14"/>
                    <circle class="node" cx="600" cy="600" r="5"/>

                    <!-- vertical bar -->
                    <rect class="bar" x="720" y="150" width="9" height="110" rx="4.5"/>

                    <!-- quiet moving message packet -->
                    <circle class="travel node2" r="6">
                        <animateMotion dur="10s" repeatCount="indefinite" rotate="auto">
                            <mpath href="#route"/>
                        </animateMotion>
                    </circle>
                </svg>
            </div>
        </aside>
    </main>

    <!-- ================= FOOTER ================= -->
    <footer class="site-footer">
        <div class="site-footer-in">
            <nav aria-label="Footer">
                <a href="${pageContext.request.contextPath}/">Home</a>
                <a href="${pageContext.request.contextPath}/#features">Features</a>
                <a href="${pageContext.request.contextPath}/chat">Workspace</a>
                <a href="${pageContext.request.contextPath}/register">Create Account</a>
            </nav>
            <span class="powered">Powered by <b>ConnectHub Secure Login</b></span>
        </div>
    </footer>

    <script>
        (function () {
            var root = document.documentElement;
            var hasError = <c:choose><c:when test="${not empty loginError}">true</c:when><c:otherwise>false</c:otherwise></c:choose>;

            // ---- Theme toggle (synced with index.jsp via connecthub-theme) ----
            document.getElementById('theme-toggle').addEventListener('click', function () {
                var next = root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
                root.setAttribute('data-theme', next);
                try { localStorage.setItem('connecthub-theme', next); } catch (e) {}
            });

            // ---- Two-step login (email -> password), same single POST ----
            var form        = document.getElementById('login-form');
            var email       = document.getElementById('login-user');
            var pwField     = document.getElementById('pw-field');
            var pass        = document.getElementById('login-pass');
            var btn         = document.getElementById('submit-btn');
            var label       = document.getElementById('btn-label');
            var remember    = document.getElementById('remember-me');
            var clientErr   = document.getElementById('client-error');
            var clientTxt   = document.getElementById('client-error-text');
            var helpNotice  = document.getElementById('help-notice');
            var step        = hasError ? 2 : 1;

            // Restore email on failed login redirect or Remember Me
            try {
                var lastEmail = sessionStorage.getItem('connecthub-last-email');
                var savedEmail = localStorage.getItem('connecthub-remembered-email');
                if (hasError && lastEmail) {
                    email.value = lastEmail;
                } else if (savedEmail) {
                    email.value = savedEmail;
                    remember.checked = true;
                }
                sessionStorage.removeItem('connecthub-last-email');
            } catch (e) {}

            function showClientError(msg, targetInput) {
                clientTxt.textContent = msg;
                clientErr.hidden = false;
                if (targetInput) {
                    targetInput.classList.add('is-invalid');
                    targetInput.focus();
                }
            }

            [email, pass].forEach(function (inp) {
                inp.addEventListener('input', function () {
                    inp.classList.remove('is-invalid');
                    clientErr.hidden = true;
                });
            });

            function showPassword() {
                step = 2;
                pwField.hidden = false;
                pass.disabled = false;
                label.textContent = 'Log in';
                pass.focus();
            }

            var isSubmitting = false;
            form.addEventListener('submit', function (e) {
                if (isSubmitting) {
                    e.preventDefault();
                    return;
                }

                var emailVal = email.value.trim();
                if (!emailVal || !email.checkValidity()) {
                    e.preventDefault();
                    showClientError('Please enter a valid email address.', email);
                    return;
                }

                if (step === 1) {
                    e.preventDefault();
                    showPassword();
                    return;
                }

                if (pass.value.trim() === '') {
                    e.preventDefault();
                    showClientError('Please enter your password.', pass);
                    return;
                }

                try {
                    sessionStorage.setItem('connecthub-last-email', emailVal);
                    if (remember.checked) {
                        localStorage.setItem('connecthub-remembered-email', emailVal);
                    } else {
                        localStorage.removeItem('connecthub-remembered-email');
                    }
                } catch (err) {}

                isSubmitting = true;
                btn.setAttribute('aria-busy', 'true');
                label.textContent = 'Logging in…';
            });

            // Restore button if user returns via back button
            window.addEventListener('pageshow', function (ev) {
                if (ev.persisted) {
                    isSubmitting = false;
                    btn.removeAttribute('aria-busy');
                    label.textContent = step === 2 ? 'Log in' : 'Continue';
                }
            });

            // ---- Show / hide password ----
            var tgl = document.getElementById('pw-toggle');
            var eyeOpen = document.getElementById('eye-open');
            var eyeOff = document.getElementById('eye-off');
            tgl.addEventListener('click', function () {
                var show = pass.type === 'password';
                pass.type = show ? 'text' : 'password';
                eyeOpen.hidden = show;
                eyeOff.hidden = !show;
                tgl.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
            });

            // ---- Forgot password notice ----
            document.getElementById('forgot-link').addEventListener('click', function (e) {
                e.preventDefault();
                helpNotice.hidden = !helpNotice.hidden;
            });
        })();
    </script>
</body>
</html>
