<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — User Chat Workspace</title>

  <!-- Google Fonts: Plus Jakarta Sans & Inter -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 CSS & Bootstrap Icons CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <!-- Custom ConnectHub Indigo & Slate Stylesheet -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/chat.css" />
</head>
<body>

  <h2>Session Testing</h2>

<p>User ID: ${sessionScope.userId}</p>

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
              <div class="fw-bold text-truncate brand-font" style="font-size: 0.94rem;">ConnectHub</div>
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
                <ul class="dropdown-menu shadow-sm border-0 rounded-4">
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
            <!-- Friend Requests Modal -->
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

            <!-- Add Friend Modal -->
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

            <!-- Existing Spring MVC New Group Route -->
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
              <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0 rounded-4">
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
                  <a class="dropdown-item d-flex align-items-center gap-2 text-danger" href="${pageContext.request.contextPath}/login">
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
                value="${param.query}"
                placeholder="Search friends..."
                aria-label="Search friends"
              />
              <button type="submit" class="btn btn-sm btn-link text-decoration-none fw-semibold p-0" style="color: #4F46E5;">Find</button>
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
              <i class="bi bi-chat-dots fs-3 d-block mb-2 text-primary opacity-50"></i>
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
                <!-- Mobile Back Button (Returns to Friends List on < 768px) -->
                <a href="${pageContext.request.contextPath}/chat" class="btn btn-light btn-sm rounded-circle d-md-none" aria-label="Back to Friends">
                  <i class="bi bi-arrow-left"></i>
                </a>

                <!-- Active Friend Avatar & Status (Click opens Contact Info Drawer) -->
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
                <!-- Search in Chat Toggle -->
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

                <!-- Contact Info Drawer Trigger -->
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

                <!-- Direct Report / Block Button (matches your working controller route) -->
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
                  <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0 rounded-4">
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
                  <input type="search" name="q" value="${param.q}" placeholder="Search messages in this conversation..." aria-label="Search in chat" />
                </div>
                <button type="submit" class="btn btn-primary btn-sm rounded-pill px-3" style="background-color: #4F46E5; border-color: #4F46E5;">Find</button>
              </form>
            </div>

            <!-- Scrollable Dynamic Message Feed (${messages}) -->
            <div class="message-feed">
              <div class="date-divider">Conversation</div>

              <c:if test="${empty messages}">
                <div class="text-center my-auto py-5 text-secondary small">
                  <i class="bi bi-chat-square-text fs-2 d-block mb-2 text-primary opacity-50"></i>
                  No messages yet. Say hello to <strong><c:out value="${activeFriend.username}" /></strong>!
                </div>
              </c:if>

              <c:forEach var="msg" items="${messages}">
                <c:choose>
                  <c:when test="${msg.senderId == currentUserId}">
                    <!-- Sent Message Bubble -->
                    <div class="msg-wrapper sent">
                      <div class="msg-bubble">
<%--                         <div><c:out value="${msg.content}" /></div>
 --%>                        
 <c:choose>

    <%-- Image message --%>
    <c:when test="${msg.messageType == 'IMAGE'}">
        <img
            src="${pageContext.request.contextPath}${msg.content}"
            alt="Shared image"
            style="max-width: 220px; max-height: 220px; border-radius: 8px;">
    </c:when>

    <%-- File message --%>
    <c:when test="${msg.messageType == 'FILE'}">
        <a href="${pageContext.request.contextPath}${msg.content}"
           target="_blank">
            <i class="bi bi-file-earmark-pdf"></i>
            View attachment
        </a>
    </c:when>

    <%-- Normal text message --%>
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

    <%-- Image message --%>
    <c:when test="${msg.messageType == 'IMAGE'}">
        <img
            src="${pageContext.request.contextPath}${msg.content}"
            alt="Shared image"
            style="max-width: 220px; max-height: 220px; border-radius: 8px;">
    </c:when>

    <%-- File message --%>
    <c:when test="${msg.messageType == 'FILE'}">
        <a href="${pageContext.request.contextPath}${msg.content}"
           target="_blank">
            <i class="bi bi-file-earmark-pdf"></i>
            View attachment
        </a>
    </c:when>

    <%-- Normal text message --%>
    <c:otherwise>
        <c:out value="${msg.content}" />
    </c:otherwise>

</c:choose>                        <div class="msg-meta">
                          <span><c:out value="${activeFriend.username}" /></span>
                        </div>
                      </div>
                    </div>
                  </c:otherwise>
                </c:choose>
              </c:forEach>
            </div>

            <!-- Sticky Bottom Message Composer Bar (100% wired to your existing /chat/send POST handler) -->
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
                  <ul class="dropdown-menu shadow border-0 rounded-4 mb-2">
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
              <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 76px; height: 76px; background: #EEF2FF; color: #4F46E5;">
                <i class="bi bi-chat-square-heart fs-1"></i>
              </div>
              <h3 class="fw-bold mb-2">Select a friend to start chatting</h3>
              <p class="text-secondary mb-4" style="max-width: 42ch;">
                Choose a conversation from the left sidebar, or add a friend to start a real-time private chat.
              </p>
              <button
                type="button"
                class="btn btn-primary rounded-pill px-4"
                style="background-color: #4F46E5; border-color: #4F46E5;"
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
  </div>

  <!-- ==================================================================
       3. RIGHT SLIDE-OVER DRAWER: CONTACT INFO (OFFCANVAS)
       ================================================================== -->
  <div class="offcanvas offcanvas-end" tabindex="-1" id="contactInfoDrawer" aria-labelledby="contactInfoLabel">
    <div class="offcanvas-header border-bottom">
      <h5 class="offcanvas-title fw-bold" id="contactInfoLabel">Contact Info</h5>
      <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    </div>

    <div class="offcanvas-body d-flex flex-column gap-3">
      <c:if test="${not empty conversationId}">
        <div class="drawer-profile-card">
          <img class="drawer-avatar-lg" src="${pageContext.request.contextPath}/images/avatar-2.svg" alt="Contact Avatar" />
          <h6 class="fw-bold mb-1"><c:out value="${activeFriend.username}" /></h6>
          <div class="text-muted small mb-2">ConnectHub Member</div>
          <span class="badge rounded-pill bg-success-subtle text-success fw-semibold px-3 py-2">
            &#9679; Connected
          </span>
        </div>

        <div>
          <ul class="nav nav-pills nav-fill bg-light p-1 rounded-pill small fw-semibold" id="sharedTabs" role="tablist">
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

        <div class="border-top pt-3 mt-auto d-grid gap-2">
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
      <div class="modal-content border-0 rounded-4 shadow">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold" id="addFriendLabel">Add Friend / Start Chat</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/chat/friends/add" method="post">
          <div class="modal-body pt-0">
            <label for="friendUsername" class="form-label small fw-semibold">Enter Username or Email</label>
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
            <button type="button" class="btn btn-light rounded-pill px-3" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-primary rounded-pill px-4" style="background-color: #4F46E5; border-color: #4F46E5;">Send Friend Request</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Friend Requests Modal -->
  <div class="modal fade" id="friendRequestsModal" tabindex="-1" aria-labelledby="friendRequestsLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content border-0 rounded-4 shadow">
        <div class="modal-header">
          <h5 class="modal-title fw-bold" id="friendRequestsLabel">Friend Requests</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center text-secondary small py-4">
          No pending friend requests right now.
        </div>
      </div>
    </div>
  </div>

  <!-- Attach & Send File Modal (Separate endpoint so standard /chat/send stays intact) -->
  <div class="modal fade" id="attachFileModal" tabindex="-1" aria-labelledby="attachFileLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content border-0 rounded-4 shadow">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold" id="attachFileLabel">Send File or Media</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <!--            temp changed send-file  -->
    
    <form action="${pageContext.request.contextPath}/chat/send-file"
      method="post"
      enctype="multipart/form-data">

    <input type="hidden" name="conversationId"
           value="${conversationId}" />

    <input type="file" name="attachment" required />

    <input type="text" name="content"
           placeholder="Add a message (optional)" />

    <button type="submit">Send</button>
</form>
    
    
     <%--    <form action="${pageContext.request.contextPath}/chat/send-file" method="post" enctype="multipart/form-data">
          <input type="hidden" name="conversationId" value="${conversationId}" />
         
 
  <div class="modal-body pt-0 d-grid gap-3">
            <div>
              <label for="fileInput" class="form-label small fw-semibold">Choose Document or Image</label>
              <input id="fileInput" type="file" name="attachment" class="form-control rounded-pill" required />
            </div>
            <div>
              <label for="fileCaption" class="form-label small fw-semibold">Caption (Optional)</label>
              <input id="fileCaption" type="text" name="content" class="form-control rounded-pill px-3" placeholder="Add a note about this file..." />
            </div>
          </div>
          <div class="modal-footer border-top-0">
            <button type="button" class="btn btn-light rounded-pill px-3" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-primary rounded-pill px-4" style="background-color: #4F46E5; border-color: #4F46E5;">Upload &amp; Send</button>
          </div>
        </form> --%>
      </div>
    </div>
  </div>

  <!-- My Profile Modal -->
  <div class="modal fade" id="myProfileModal" tabindex="-1" aria-labelledby="myProfileLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content border-0 rounded-4 shadow">
        <div class="modal-header border-bottom-0">
          <h5 class="modal-title fw-bold" id="myProfileLabel">My Profile</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center pb-4">
          <img src="${pageContext.request.contextPath}/images/avatar-1.svg" alt="User Avatar" class="rounded-circle mb-2" width="72" height="72" />
          <div class="fw-bold">ConnectHub User</div>
          <div class="text-muted small">User ID: <c:out value="${currentUserId}" /></div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap 5.3 JS Bundle (Only Bootstrap attributes used, zero custom JS) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>



















<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ConnectHub — User Chat Workspace</title>

  <!-- Google Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />

  <!-- Bootstrap 5.3 & Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

  <style>
    :root {
      --bg-canvas: #F3F4F8;
      --surface-white: #FFFFFF;
      --primary-indigo: #4F46E5;
      --primary-hover: #4338CA;
      --text-main: #111827;
      --text-muted: #6B7280;
      --border-subtle: #E5E7EB;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: var(--bg-canvas);
      color: var(--text-main);
      height: 100dvh;
      overflow: hidden;
      display: flex;
      flex-direction: column;
    }

    h1, h2, h3, h4, h5, .brand-title {
      font-family: 'Plus Jakarta Sans', sans-serif;
    }

    /* Top User Navbar */
    .user-topbar {
      background-color: var(--surface-white);
      border-bottom: 1px solid var(--border-subtle);
      height: 62px;
      flex-shrink: 0;
    }

    .brand-badge {
      width: 34px;
      height: 34px;
      border-radius: 10px;
      background-color: var(--primary-indigo);
      color: #fff;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.1rem;
    }

    /* Main Full-Height Workspace */
    .workspace-wrapper {
      flex: 1;
      min-height: 0;
      display: flex;
      overflow: hidden;
    }

    /* Left Sidebar: Friends & Channels */
    .sidebar-panel {
      width: 100%;
      background-color: var(--surface-white);
      border-right: 1px solid var(--border-subtle);
      display: flex;
      flex-direction: column;
      height: 100%;
    }

    @media (min-width: 768px) {
      .sidebar-panel {
        width: 340px;
        flex-shrink: 0;
      }
    }

    @media (min-width: 1200px) {
      .sidebar-panel {
        width: 370px;
      }
    }

    .friend-scroll-list {
      flex: 1;
      min-height: 0;
      overflow-y: auto;
    }

    .friend-card {
      display: flex;
      align-items: center;
      gap: 12px;
      padding: 12px 16px;
      text-decoration: none;
      color: var(--text-main);
      border-bottom: 1px solid #F3F4F6;
      transition: background-color 0.15s ease;
    }

    .friend-card:hover {
      background-color: #F9FAFB;
    }

    .friend-card.active {
      background-color: #EEF2FF;
      border-left: 4px solid var(--primary-indigo);
    }

    /* Avatar Initials Circle */
    .avatar-initial {
      width: 44px;
      height: 44px;
      border-radius: 50%;
      background-color: #E0E7FF;
      color: var(--primary-indigo);
      font-weight: 700;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      position: relative;
      text-transform: uppercase;
    }

    .online-indicator {
      width: 11px;
      height: 11px;
      background-color: #10B981;
      border: 2px solid #FFFFFF;
      border-radius: 50%;
      position: absolute;
      bottom: 1px;
      right: 1px;
    }

    /* Right Panel: Active Chat Area */
    .chat-main-panel {
      flex: 1;
      min-width: 0;
      height: 100%;
      display: flex;
      flex-direction: column;
      background-color: #F8FAFC;
    }

    /* Mobile View Toggle: Show chat full-screen when conversationId is active */
    @media (max-width: 767.98px) {
      .has-active-chat .sidebar-panel {
        display: none;
      }
      .no-active-chat .chat-main-panel {
        display: none;
      }
    }

    .chat-header {
      background-color: var(--surface-white);
      border-bottom: 1px solid var(--border-subtle);
      padding: 12px 20px;
      flex-shrink: 0;
    }

    /* Scrollable Messages Feed (Fixes bottom message cutoff) */
    .messages-feed {
      flex: 1;
      min-height: 0;
      overflow-y: auto;
      padding: 20px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    .msg-bubble-received {
      background-color: var(--surface-white);
      color: var(--text-main);
      border: 1px solid var(--border-subtle);
      border-radius: 16px 16px 16px 4px;
      padding: 10px 14px;
      max-width: 72%;
      align-self: flex-start;
      box-shadow: 0 1px 2px rgba(0, 0, 0, 0.03);
    }

    .msg-bubble-sent {
      background-color: var(--primary-indigo);
      color: #FFFFFF;
      border-radius: 16px 16px 4px 16px;
      padding: 10px 14px;
      max-width: 72%;
      align-self: flex-end;
      box-shadow: 0 2px 6px rgba(79, 70, 229, 0.2);
    }

    /* Fixed Bottom Composer */
    .composer-footer {
      background-color: var(--surface-white);
      border-top: 1px solid var(--border-subtle);
      padding: 12px 20px;
      flex-shrink: 0;
    }

    .btn-indigo {
      background-color: var(--primary-indigo);
      color: #fff;
      border: none;
    }

    .btn-indigo:hover {
      background-color: var(--primary-hover);
      color: #fff;
    }
  </style>
</head>
<body>

  <!-- 1. CLEAN USER TOPBAR (No Admin / Super Admin Links) -->
  <header class="user-topbar px-3 px-md-4 d-flex align-items-center justify-content-between">
    <a href="${pageContext.request.contextPath}/" class="d-flex align-items-center gap-2 text-decoration-none text-dark">
      <span class="brand-badge"><i class="bi bi-chat-dots-fill"></i></span>
      <span class="brand-title fw-bold fs-5">ConnectHub</span>
    </a>

    <!-- User Quick Actions -->
    <div class="d-flex align-items-center gap-2 gap-md-3">
      <!-- Add Friend Modal Trigger -->
      <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill px-3" data-bs-toggle="modal" data-bs-target="#addFriendModal">
        <i class="bi bi-person-plus me-1"></i> Add Friend
      </button>

      <!-- Create Group Modal Trigger -->
      <button type="button" class="btn btn-indigo btn-sm rounded-pill px-3" data-bs-toggle="modal" data-bs-target="#newGroupModal">
        <i class="bi bi-people me-1"></i> New Group
      </button>

      <!-- Logged-in User Profile Dropdown -->
      <div class="dropdown">
        <button class="btn btn-light btn-sm border rounded-pill d-flex align-items-center gap-2 px-3 dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
          <i class="bi bi-person-circle text-primary"></i>
          <span class="fw-semibold d-none d-sm-inline">
            <c:out value="${not empty currentUser.username ? currentUser.username : 'My Account'}" />
          </span>
        </button>
        <ul class="dropdown-menu dropdown-menu-end shadow-sm">
          <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile"><i class="bi bi-person me-2"></i>My Profile</a></li>
          <li><a class="dropdown-item" href="${pageContext.request.contextPath}/chat/requests"><i class="bi bi-person-check me-2"></i>Friend Requests</a></li>
          <li><a class="dropdown-item" href="${pageContext.request.contextPath}/chat/blocked"><i class="bi bi-slash-circle me-2"></i>Blocked Users</a></li>
          <li><hr class="dropdown-divider" /></li>
          <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i>Sign Out</a></li>
        </ul>
      </div>
    </div>
  </header>

  <!-- 2. MAIN WORKSPACE -->
  <main class="workspace-wrapper ${not empty conversationId ? 'has-active-chat' : 'no-active-chat'}">

    <!-- LEFT SIDEBAR: FRIENDS & CONVERSATIONS -->
    <aside class="sidebar-panel" aria-label="Friends List">
      <div class="p-3 border-bottom">
        <!-- Search Friends Form -->
        <form action="${pageContext.request.contextPath}/chat/search" method="get" class="input-group input-group-sm mb-2">
          <span class="input-group-text bg-light border-end-0"><i class="bi bi-search text-muted"></i></span>
          <input type="text" name="query" value="${param.query}" class="form-control bg-light border-start-0" placeholder="Search friends or chats..." />
          <button type="submit" class="btn btn-outline-secondary">Find</button>
        </form>

        <!-- Filter Tabs -->
        <div class="d-flex gap-1 pt-1">
          <a href="${pageContext.request.contextPath}/chat?filter=all"
             class="btn btn-sm flex-fill rounded-pill ${empty param.filter or param.filter == 'all' ? 'btn-dark' : 'btn-light'}">All</a>
          <a href="${pageContext.request.contextPath}/chat?filter=unread"
             class="btn btn-sm flex-fill rounded-pill ${param.filter == 'unread' ? 'btn-dark' : 'btn-light'}">Unread</a>
          <a href="${pageContext.request.contextPath}/chat?filter=groups"
             class="btn btn-sm flex-fill rounded-pill ${param.filter == 'groups' ? 'btn-dark' : 'btn-light'}">Groups</a>
        </div>
      </div>

      <!-- Dynamic Friends List -->
      <div class="friend-scroll-list">
        <c:if test="${empty friends}">
          <div class="text-center p-4 text-muted">
            <i class="bi bi-people fs-2 d-block mb-2"></i>
            <p class="small mb-2">No conversations found.</p>
            <button type="button" class="btn btn-sm btn-outline-primary rounded-pill" data-bs-toggle="modal" data-bs-target="#addFriendModal">
              Find Friends
            </button>
          </div>
        </c:if>

        <c:forEach var="friend" items="${friends}">
          <a href="${pageContext.request.contextPath}/chat/conversation?conversationId=${friend.conversationId}"
             class="friend-card ${friend.conversationId == conversationId ? 'active' : ''}">
            <div class="avatar-initial">
              <c:out value="${friend.username.substring(0, 1)}" />
              <span class="online-indicator" title="Online"></span>
            </div>

            <div class="flex-grow-1 min-w-0">
              <div class="d-flex justify-content-between align-items-center">
                <span class="fw-semibold text-truncate"><c:out value="${friend.username}" /></span>
                <span class="small text-muted" style="font-size: 0.72rem;">Active</span>
              </div>
              <div class="small text-muted text-truncate">Click to view messages</div>
            </div>
          </a>
        </c:forEach>
      </div>
    </aside>

    <!-- RIGHT PANEL: ACTIVE CONVERSATION -->
    <section class="chat-main-panel" aria-label="Active Chat">
      <c:choose>
        <c:when test="${not empty conversationId}">

          <!-- Active Friend Header -->
          <header class="chat-header d-flex align-items-center justify-content-between">
            <div class="d-flex align-items-center gap-2 gap-md-3">
              <!-- Back Button for Mobile View -->
              <a href="${pageContext.request.contextPath}/chat" class="btn btn-light btn-sm border d-md-none">
                <i class="bi bi-arrow-left"></i>
              </a>

              <div class="avatar-initial" style="width: 40px; height: 40px;">
                <c:out value="${not empty activeFriend.username ? activeFriend.username.substring(0, 1) : 'U'}" />
                <span class="online-indicator"></span>
              </div>

              <div>
                <h6 class="mb-0 fw-bold"><c:out value="${activeFriend.username}" /></h6>
                <span class="small text-success fw-medium"><i class="bi bi-circle-fill" style="font-size: 0.5rem;"></i> Online</span>
              </div>
            </div>

            <!-- Conversation Actions Dropdown -->
            <div class="dropdown">
              <button class="btn btn-light btn-sm border rounded-pill px-3" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                <i class="bi bi-three-dots-vertical"></i> Options
              </button>
              <ul class="dropdown-menu dropdown-menu-end shadow-sm">
                <li>
                  <a class="dropdown-item" href="${pageContext.request.contextPath}/chat/clear?conversationId=${conversationId}">
                    <i class="bi bi-eraser me-2"></i>Clear Chat History
                  </a>
                </li>
                <li><hr class="dropdown-divider" /></li>
                <li>
                  <button type="button" class="dropdown-item text-danger" data-bs-toggle="modal" data-bs-target="#reportUserModal">
                    <i class="bi bi-flag me-2"></i>Report / Block User
                  </button>
                </li>
              </ul>
            </div>
          </header>

          <!-- Dynamic Messages Feed -->
          <div class="messages-feed" id="messagesFeed">
            <c:if test="${empty messages}">
              <div class="text-center my-auto text-muted">
                <p class="small mb-0">No messages yet. Say hello to <c:out value="${activeFriend.username}" />!</p>
              </div>
            </c:if>

            <c:forEach var="msg" items="${messages}">
              <c:choose>
                <c:when test="${msg.senderId == currentUserId}">
                  <div class="msg-bubble-sent">
                    <div><c:out value="${msg.content}" /></div>
                    <div class="text-end mt-1" style="font-size: 0.7rem; opacity: 0.85;">
                      <i class="bi bi-check2-all"></i>
                    </div>
                  </div>
                </c:when>

                <c:otherwise>
                  <div class="msg-bubble-received">
                    <div><c:out value="${msg.content}" /></div>
                  </div>
                </c:otherwise>
              </c:choose>
            </c:forEach>
          </div>

          <!-- Send Message Composer (Always Pinned at Bottom) -->
          <footer class="composer-footer">
            <form action="${pageContext.request.contextPath}/chat/send" method="post" class="d-flex align-items-center gap-2">
              <input type="hidden" name="conversationId" value="${conversationId}" />
              <input type="text" name="content" class="form-control rounded-pill bg-light px-3" placeholder="Type your message..." autocomplete="off" required />
              <button type="submit" class="btn btn-indigo rounded-pill px-4 fw-semibold">
                Send <i class="bi bi-send-fill ms-1"></i>
              </button>
            </form>
          </footer>

        </c:when>

        <c:otherwise>
          <div class="d-flex flex-column align-items-center justify-content: center; height: 100%; text-align: center; padding: 2rem; margin: auto;">
            <div class="avatar-initial mb-3" style="width: 64px; height: 64px; font-size: 1.75rem;">
              <i class="bi bi-chat-square-text"></i>
            </div>
            <h5 class="fw-bold">Welcome to Your ConnectHub Workspace</h5>
            <p class="text-muted small" style="max-width: 360px;">
              Select a friend from the left panel to start messaging, or click <strong>Add Friend</strong> to start a new conversation.
            </p>
          </div>
        </c:otherwise>
      </c:choose>
    </section>

  </main>

  <!-- ======================================================================
       USER ACTION MODALS (Standard HTML Forms for Your Spring Controllers)
       ====================================================================== -->

  <!-- Modal 1: Add Friend -->
  <div class="modal fade" id="addFriendModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <form action="${pageContext.request.contextPath}/chat/friends/add" method="post" class="modal-content">
        <div class="modal-header">
          <h6 class="modal-title fw-bold"><i class="bi bi-person-plus me-2 text-primary"></i>Add a New Friend</h6>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <label class="form-label small fw-semibold">Enter Friend's Username or Email</label>
          <input type="text" name="targetIdentifier" class="form-control" placeholder="e.g. rohit_dev or friend@example.com" required />
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-light btn-sm" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-indigo btn-sm px-3">Send Request / Start Chat</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Modal 2: Create Group Chat -->
  <div class="modal fade" id="newGroupModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <form action="${pageContext.request.contextPath}/chat/group/create" method="post" class="modal-content">
        <div class="modal-header">
          <h6 class="modal-title fw-bold"><i class="bi bi-people me-2 text-primary"></i>Create Group Channel</h6>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <div class="mb-3">
            <label class="form-label small fw-semibold">Group Name</label>
            <input type="text" name="groupName" class="form-control" placeholder="e.g. Project Team" required />
          </div>
          <div>
            <label class="form-label small fw-semibold">Add Members (Usernames separated by comma)</label>
            <input type="text" name="members" class="form-control" placeholder="e.g. user1, user2" required />
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-light btn-sm" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-indigo btn-sm px-3">Create Group</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Modal 3: Report / Block User -->
  <div class="modal fade" id="reportUserModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <form action="${pageContext.request.contextPath}/chat/report" method="post" class="modal-content">
        <div class="modal-header">
          <h6 class="modal-title fw-bold text-danger"><i class="bi bi-shield-exclamation me-2"></i>Report or Block User</h6>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" name="conversationId" value="${conversationId}" />
          <div class="mb-3">
            <label class="form-label small fw-semibold">Reason</label>
            <select name="reason" class="form-select" required>
              <option value="SPAM">Spam or unwanted messages</option>
              <option value="HARASSMENT">Harassment or abusive language</option>
              <option value="IMPERSONATION">Fake profile / Impersonation</option>
              <option value="OTHER">Other</option>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label small fw-semibold">Additional Details (Optional)</label>
            <textarea name="details" class="form-control" rows="2" placeholder="Describe the issue..."></textarea>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="checkbox" name="blockUser" value="true" id="blockUserCheck" checked />
            <label class="form-check-label small" for="blockUserCheck">
              Also block this user from sending me messages
            </label>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-light btn-sm" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-danger btn-sm px-3">Submit Report</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Bootstrap 5.3 JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> --%>