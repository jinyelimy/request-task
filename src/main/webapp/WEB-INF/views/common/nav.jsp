<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<header class="topbar">
    <div>
        <h1><a href="<c:url value='/work-requests'/>">사내 업무요청 관리</a></h1>
    </div>
    <nav class="nav">
        <a href="<c:url value='/work-requests'/>">업무요청</a>
        <a href="<c:url value='/notices'/>">공지사항</a>
        <sec:authorize access="isAuthenticated()">
            <form action="<c:url value='/logout'/>" method="post">
                <button type="submit" class="link-button">로그아웃</button>
            </form>
        </sec:authorize>
    </nav>
</header>
<main class="content">
    <c:if test="${not empty message}">
        <div class="alert success">${message}</div>
    </c:if>
