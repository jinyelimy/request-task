<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<c:set var="pageTitle" value="공지사항 상세" scope="request" />
<c:set var="pageSubtitle" value="운영 공지의 상세 내용과 게시 이력을 읽기 편한 레이아웃으로 확인할 수 있습니다." scope="request" />
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-section card detail-layout">
    <div class="detail-toolbar">
        <div>
            <h3 class="card-title">${notice.title}</h3>
            <p class="card-subtitle">공지 번호 #${notice.id}</p>
        </div>
        <div class="page-actions">
            <a class="button-like secondary" href="<c:url value='/notices'/>">목록</a>
        </div>
    </div>
    <div class="detail-meta-grid">
        <div class="stat-card">
            <span class="stat-label">작성자</span>
            <span class="stat-value">${notice.authorName}</span>
        </div>
        <div class="stat-card">
            <span class="stat-label">등록일</span>
            <span class="stat-value">${notice.createdAt}</span>
        </div>
        <div class="stat-card">
            <span class="stat-label">최종 수정</span>
            <span class="stat-value">${notice.updatedAt}</span>
        </div>
        <div class="stat-card">
            <span class="stat-label">문서 유형</span>
            <span class="stat-value">운영 공지</span>
        </div>
    </div>
    <div class="content-card">${notice.content}</div>
    <sec:authorize access="hasRole('ADMIN')">
        <div class="page-actions">
            <a class="button-like secondary" href="<c:url value='/notices/${notice.id}/edit'/>">수정</a>
            <form action="<c:url value='/notices/${notice.id}/delete'/>" method="post">
                <button type="submit" class="danger">삭제</button>
            </form>
        </div>
    </sec:authorize>
</section>
</div>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
