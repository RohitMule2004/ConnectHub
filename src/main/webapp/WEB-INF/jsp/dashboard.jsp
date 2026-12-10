<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — Chat Workspace</title>

  <!-- Google Fonts: Plus Jakarta Sans & Inter -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 CSS & Bootstrap Icons CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <!-- Custom ConnectHub Minimalist Dark Stylesheet -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/chat.css" />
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
              <div class="fw-bold text-truncate brand-font text-white" style="font-size: 0.94rem;">ConnectHub</div>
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
                <ul class="dropdown-menu shadow border rounded-4" style="border-color: rgba(255,255,255,0.08) !important;">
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
              <ul class="dropdown-menu dropdown-menu-end shadow border rounded-4" style="border-color: rgba(255,255,255,0.08) !important;">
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
              <i class="bi bi-search text-secondary"></i>
              <input
                type="search"
                name="query"
                value="<c:out value='${param.query}' />"
                placeholder="Search friends..."
                aria-label="Search friends"
              />
              <button type="submit" class="btn btn-sm btn-link text-decoration-none fw-semibold p-0" style="color: #818CF8;">Find</button>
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
        <div class="conversation-list">
          <c:if test="${empty friends}">
            <div class="text-center p-4 text-secondary small">
              <i class="bi bi-chat-dots fs-3 d-block mb-2 opacity-50" style="color: #818CF8;"></i>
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
                <a href="${pageContext.request.contextPath}/chat" class="btn btn-outline-secondary btn-sm rounded-circle d-md-none" aria-label="Back to Friends">
                  <i class="bi bi-arrow-left"></i>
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
                  class="btn btn-outline-danger btn-sm rounded-pill px-3 ms-1 d-none d-sm-inline-flex align-items-center gap-1"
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
                  <ul class="dropdown-menu dropdown-menu-end shadow border rounded-4" style="border-color: rgba(255,255,255,0.08) !important;">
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
                  <i class="bi bi-search text-secondary"></i>
                  <input type="search" name="q" value="<c:out value='${param.q}' />" placeholder="Search messages in this conversation..." aria-label="Search in chat" />
                </div>
                <button type="submit" class="btn btn-primary btn-sm rounded-pill px-3" style="background-color: #6366F1; border-color: #6366F1;">Find</button>
              </form>
            </div>

            <!-- Scrollable Dynamic Message Feed (${messages}) -->
            <div class="message-feed">
              <div class="date-divider">Conversation</div>

              <c:if test="${empty messages}">
                <div class="text-center my-auto py-5 text-secondary small">
                  <i class="bi bi-chat-square-text fs-2 d-block mb-2 opacity-50" style="color: #818CF8;"></i>
                  No messages yet. Say hello to <strong class="text-white"><c:out value="${activeFriend.username}" /></strong>!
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
                  <ul class="dropdown-menu shadow border rounded-4 mb-2" style="border-color: rgba(255,255,255,0.08) !important;">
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
              <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 72px; height: 72px; background: rgba(99, 102, 241, 0.14); color: #A5B4FC; border: 1px solid rgba(99, 102, 241, 0.25);">
                <i class="bi bi-chat-square-text fs-2"></i>
              </div>
              <h3 class="fw-bold mb-2 text-white">Select a friend to start chatting</h3>
              <p class="text-secondary mb-4" style="max-width: 42ch;">
                Choose a conversation from the left sidebar, or add a friend to start a real-time private chat.
              </p>
              <button
                type="button"
                class="btn btn-primary rounded-pill px-4"
                style="background-color: #6366F1; border-color: #6366F1;"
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

    <!-- Compact Minimalist Dark Footer -->
    <footer class="chat-footer">
      <div class="d-flex align-items-center gap-2">
        <strong class="text-white">ConnectHub</strong>
        <span>&copy; 2026</span>
      </div>
      <div class="d-flex align-items-center gap-3">
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/chat">Chats</a>
        <a href="${pageContext.request.contextPath}/logout">Sign Out</a>
      </div>
    </footer>
  </div>

  <!-- ==================================================================
       3. RIGHT SLIDE-OVER DRAWER: CONTACT INFO (OFFCANVAS)
       ================================================================== -->
  <div class="offcanvas offcanvas-end" tabindex="-1" id="contactInfoDrawer" aria-labelledby="contactInfoLabel" style="background: #0F0F12; border-left: 1px solid rgba(255,255,255,0.08);">
    <div class="offcanvas-header border-bottom" style="border-color: rgba(255,255,255,0.08) !important;">
      <h5 class="offcanvas-title fw-bold text-white" id="contactInfoLabel">Contact Info</h5>
      <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    </div>

    <div class="offcanvas-body d-flex flex-column gap-3">
      <c:if test="${not empty conversationId}">
        <div class="drawer-profile-card">
          <img class="drawer-avatar-lg" src="${pageContext.request.contextPath}/images/avatar-2.svg" alt="Contact Avatar" />
          <h6 class="fw-bold mb-1 text-white"><c:out value="${activeFriend.username}" /></h6>
          <div class="text-secondary small mb-2">ConnectHub Member</div>
          <span class="badge rounded-pill bg-success-subtle text-success fw-semibold px-3 py-2">
            &#9679; Connected
          </span>
        </div>

        <div>
          <ul class="nav nav-pills nav-fill p-1 rounded-pill small fw-semibold" style="background: #18181B; border: 1px solid rgba(255,255,255,0.08);" id="sharedTabs" role="tablist">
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

          <div class="tab-content pt-3 small text-secondary text-center">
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

        <div class="border-top pt-3 mt-auto d-grid gap-2" style="border-color: rgba(255,255,255,0.08) !important;">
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
      <div class="modal-content rounded-4 shadow" style="background: #111114; border: 1px solid rgba(255,255,255,0.08);">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold text-white" id="addFriendLabel">Add Friend / Start Chat</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/chat/friends/add" method="post">
          <div class="modal-body pt-0">
            <label for="friendUsername" class="form-label small fw-semibold text-secondary">Enter Username or Email</label>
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
            <button type="submit" class="btn btn-primary rounded-pill px-4" style="background-color: #6366F1; border-color: #6366F1;">Send Friend Request</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Friend Requests Modal -->
  <div class="modal fade" id="friendRequestsModal" tabindex="-1" aria-labelledby="friendRequestsLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow" style="background: #111114; border: 1px solid rgba(255,255,255,0.08);">
        <div class="modal-header" style="border-color: rgba(255,255,255,0.08);">
          <h5 class="modal-title fw-bold text-white" id="friendRequestsLabel">Friend Requests</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center text-secondary small py-4">
          No pending friend requests right now.
        </div>
      </div>
    </div>
  </div>

  <!-- Attach & Send File Modal -->
  <div class="modal fade" id="attachFileModal" tabindex="-1" aria-labelledby="attachFileLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow" style="background: #111114; border: 1px solid rgba(255,255,255,0.08);">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold text-white" id="attachFileLabel">Send File or Media</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/chat/send-file" method="post" enctype="multipart/form-data">
          <input type="hidden" name="conversationId" value="${conversationId}" />
          <div class="modal-body pt-0 d-grid gap-3">
            <div>
              <label for="fileInput" class="form-label small fw-semibold text-secondary">Choose Document or Image</label>
              <input id="fileInput" type="file" name="attachment" class="form-control rounded-pill" required />
            </div>
            <div>
              <label for="fileCaption" class="form-label small fw-semibold text-secondary">Caption (Optional)</label>
              <input id="fileCaption" type="text" name="content" class="form-control rounded-pill px-3" placeholder="Add a message (optional)" />
            </div>
          </div>
          <div class="modal-footer border-top-0">
            <button type="button" class="btn btn-outline-secondary rounded-pill px-3" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-primary rounded-pill px-4" style="background-color: #6366F1; border-color: #6366F1;">Upload &amp; Send</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- My Profile Modal -->
  <div class="modal fade" id="myProfileModal" tabindex="-1" aria-labelledby="myProfileLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content rounded-4 shadow" style="background: #111114; border: 1px solid rgba(255,255,255,0.08);">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold text-white" id="myProfileLabel">My Profile</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center pb-4">
          <img src="${pageContext.request.contextPath}/images/avatar-1.svg" alt="User Avatar" class="rounded-circle mb-2" width="72" height="72" />
          <div class="fw-bold text-white">ConnectHub User</div>
          <div class="text-secondary small">User ID: <c:out value="${currentUserId}" /></div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap 5.3 JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
