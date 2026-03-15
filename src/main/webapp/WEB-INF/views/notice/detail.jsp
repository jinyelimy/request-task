<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-header">
    <h2>공지사항 상세</h2>
    <a href="<c:url value='/notices'/>">목록</a>
</section>
<section class="card detail-card">
    <h3>${notice.title}</h3>
    <div class="meta">작성자 ${notice.authorName} | 등록일 ${notice.createdAt}</div>
    <div class="detail-body">${notice.content}</div>
    <sec:authorize access="hasRole('ADMIN')">
        <div class="actions">
            <a class="button-like" href="<c:url value='/notices/${notice.id}/edit'/>">수정</a>
            <form action="<c:url value='/notices/${notice.id}/delete'/>" method="post">
                <button type="submit" class="danger">삭제</button>
            </form>
        </div>
    </sec:authorize>
</section>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
