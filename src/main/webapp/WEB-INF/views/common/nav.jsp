<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<c:set var="currentPath" value="${not empty requestScope['jakarta.servlet.forward.request_uri'] ? requestScope['jakarta.servlet.forward.request_uri'] : pageContext.request.requestURI}" />
<c:set var="workRequestNavActive" value="${fn:contains(currentPath, '/work-requests')}" />
<c:set var="noticeNavActive" value="${fn:contains(currentPath, '/notices')}" />
<header class="app-topbar">
    <div class="app-topbar-inner">
        <a href="<c:url value='/work-requests'/>" class="brand">
            <span class="brand-mark">RQ</span>
            <span class="brand-copy">
                <strong>Request Desk</strong>
                <span>사내 업무요청 관리툴</span>
            </span>
        </a>
        <nav class="app-nav">
            <a class="nav-link ${workRequestNavActive ? 'active' : ''}" href="<c:url value='/work-requests'/>">업무요청</a>
            <a class="nav-link ${noticeNavActive ? 'active' : ''}" href="<c:url value='/notices'/>">공지사항</a>
        </nav>
        <div class="app-userbar">
            <sec:authorize access="isAuthenticated()">
                <span class="user-chip">
                    <span>Secure Workspace</span>
                </span>
                <form action="<c:url value='/logout'/>" method="post">
                    <button type="submit" class="link-button">로그아웃</button>
                </form>
            </sec:authorize>
        </div>
    </div>
</header>
<main class="content">
    <div class="app-shell">
        <section class="page-hero">
            <div class="page-hero-copy">
                <span class="eyebrow">Enterprise Workflow</span>
                <h2 class="page-header-title">${not empty pageTitle ? pageTitle : '사내 업무요청 관리'}</h2>
                <p class="page-subtitle">${not empty pageSubtitle ? pageSubtitle : '업무 현황과 공지 흐름을 한곳에서 안정적으로 관리하세요.'}</p>
            </div>
            <c:if test="${not empty pageActionLabel and not empty pageActionHref}">
                <div class="page-hero-actions">
                    <a class="button-like primary" href="${pageContext.request.contextPath}${pageActionHref}">${pageActionLabel}</a>
                </div>
            </c:if>
        </section>
        <c:if test="${not empty message}">
            <div class="flash-stack">
                <div class="alert success">${message}</div>
            </div>
        </c:if>
    </div>
    <div class="app-shell">
    
