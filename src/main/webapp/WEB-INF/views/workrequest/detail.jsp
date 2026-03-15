<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-header">
    <h2>업무요청 상세</h2>
    <a href="<c:url value='/work-requests'/>">목록</a>
</section>
<section class="card detail-card">
    <h3>${workRequest.title}</h3>
    <div class="meta">
        요청자 ${workRequest.requesterName} |
        상태 ${workRequest.status} |
        등록일 ${workRequest.createdAt}
    </div>
    <div class="detail-body">${workRequest.description}</div>
    <div class="actions">
        <a class="button-like" href="<c:url value='/work-requests/${workRequest.id}/edit'/>">수정</a>
        <form action="<c:url value='/work-requests/${workRequest.id}/delete'/>" method="post">
            <button type="submit" class="danger">삭제</button>
        </form>
    </div>
    <form action="<c:url value='/work-requests/${workRequest.id}/status'/>" method="post" class="inline-form">
        <label for="status">상태 변경</label>
        <select id="status" name="status">
            <c:forEach var="status" items="${statuses}">
                <option value="${status}" ${workRequest.status eq status ? 'selected' : ''}>${status}</option>
            </c:forEach>
        </select>
        <button type="submit">변경</button>
    </form>
</section>
<section class="card">
    <h3>댓글</h3>
    <div class="comment-list">
        <c:forEach var="comment" items="${comments}">
            <div class="comment-item">
                <div class="comment-meta">${comment.authorName} | ${comment.createdAt}</div>
                <div>${comment.content}</div>
            </div>
        </c:forEach>
        <c:if test="${empty comments}">
            <div class="empty">등록된 댓글이 없습니다.</div>
        </c:if>
    </div>
    <form:form method="post" modelAttribute="commentForm" action="${pageContext.request.contextPath}/work-requests/${workRequest.id}/comments">
        <div class="form-group">
            <label for="commentContent">댓글 내용</label>
            <form:textarea path="content" id="commentContent" rows="4" />
            <form:errors path="content" cssClass="field-error" />
        </div>
        <button type="submit" class="primary">댓글 등록</button>
    </form:form>
</section>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
