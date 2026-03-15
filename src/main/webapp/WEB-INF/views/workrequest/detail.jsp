<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="pageTitle" value="업무요청 상세" scope="request" />
<c:set var="pageSubtitle" value="요청 정보, 현재 상태, 협업 댓글을 한 화면에서 확인하고 다음 액션을 수행할 수 있습니다." scope="request" />
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-section card detail-layout">
    <div class="detail-toolbar">
        <div>
            <h3 class="card-title">${workRequest.title}</h3>
            <p class="card-subtitle">요청 번호 #${workRequest.id}</p>
        </div>
        <div class="page-actions">
            <a class="button-like secondary" href="<c:url value='/work-requests'/>">목록</a>
            <a class="button-like secondary" href="<c:url value='/work-requests/${workRequest.id}/edit'/>">수정</a>
            <form action="<c:url value='/work-requests/${workRequest.id}/delete'/>" method="post">
                <button type="submit" class="danger">삭제</button>
            </form>
        </div>
    </div>
    <div class="detail-meta-grid">
        <div class="stat-card">
            <span class="stat-label">현재 상태</span>
            <span class="stat-value">
                <span class="badge
                    ${workRequest.status eq 'REQUESTED' ? 'badge-requested' : ''}
                    ${workRequest.status eq 'IN_PROGRESS' ? 'badge-in-progress' : ''}
                    ${workRequest.status eq 'COMPLETED' ? 'badge-completed' : ''}
                    ${workRequest.status eq 'REJECTED' ? 'badge-rejected' : ''}">
                    ${workRequest.status}
                </span>
            </span>
        </div>
        <div class="stat-card">
            <span class="stat-label">요청자</span>
            <span class="stat-value">${workRequest.requesterName}</span>
        </div>
        <div class="stat-card">
            <span class="stat-label">등록일</span>
            <span class="stat-value">${workRequest.createdAt}</span>
        </div>
        <div class="stat-card">
            <span class="stat-label">마지막 변경</span>
            <span class="stat-value">${workRequest.updatedAt}</span>
        </div>
    </div>
    <div class="card-header">
        <div>
            <h3 class="card-title">요청 내용</h3>
            <p class="card-subtitle">업무 요청의 배경과 상세 설명입니다.</p>
        </div>
    </div>
    <div class="content-card">${workRequest.description}</div>
    <div class="card-header">
        <div>
            <h3 class="card-title">상태 변경</h3>
            <p class="card-subtitle">처리 단계에 맞춰 상태를 업데이트하세요.</p>
        </div>
    </div>
    <form action="<c:url value='/work-requests/${workRequest.id}/status'/>" method="post" class="inline-form">
        <div class="field compact">
            <label for="status">상태</label>
            <select id="status" name="status">
                <c:forEach var="status" items="${statuses}">
                    <option value="${status}" ${workRequest.status eq status ? 'selected' : ''}>${status}</option>
                </c:forEach>
            </select>
        </div>
        <button type="submit" class="primary">상태 변경</button>
    </form>
</section>
<section class="page-section card">
    <div class="card-header">
        <div>
            <h3 class="card-title">댓글 이력</h3>
            <p class="card-subtitle">요청 처리 과정에서 남긴 코멘트와 진행 메모를 확인하세요.</p>
        </div>
    </div>
    <div class="comment-list">
        <c:forEach var="comment" items="${comments}">
            <div class="comment-item">
                <div class="comment-meta">${comment.authorName} | ${comment.createdAt}</div>
                <div>${comment.content}</div>
            </div>
        </c:forEach>
        <c:if test="${empty comments}">
            <div class="empty-state">
                <strong>아직 등록된 댓글이 없습니다.</strong>
                <p>처리 메모나 협업 코멘트를 남겨 요청 흐름을 명확히 관리해 보세요.</p>
            </div>
        </c:if>
    </div>
</section>
<section class="page-section card form-card">
    <div class="card-header">
        <div>
            <h3 class="card-title">댓글 등록</h3>
            <p class="card-subtitle">다음 담당자에게 필요한 정보나 진행 메모를 남겨주세요.</p>
        </div>
    </div>
    <form:form method="post" modelAttribute="commentForm" action="${pageContext.request.contextPath}/work-requests/${workRequest.id}/comments">
        <div class="form-grid">
            <div class="form-group">
                <label for="commentContent">댓글 내용</label>
                <span class="field-help">업무 진행 상황이나 확인 요청 사항을 구체적으로 작성하세요.</span>
                <form:textarea path="content" id="commentContent" rows="5" />
                <form:errors path="content" cssClass="field-error" />
            </div>
        </div>
        <div class="form-actions">
            <span class="muted">등록 즉시 상세 이력에 반영됩니다.</span>
            <button type="submit" class="primary">댓글 등록</button>
        </div>
    </form:form>
</section>
</div>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
