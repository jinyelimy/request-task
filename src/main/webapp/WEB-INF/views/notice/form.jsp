<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="pageTitle" value="${formTitle}" scope="request" />
<c:set var="pageSubtitle" value="운영 공지 제목과 본문을 정리해 전사에 명확하게 전달할 수 있도록 작성합니다." scope="request" />
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-section card form-card">
    <div class="card-header">
        <div>
            <h3 class="card-title">${formTitle}</h3>
            <p class="card-subtitle">정확한 제목과 명확한 본문 구성으로 전달력을 높이세요.</p>
        </div>
    </div>
    <form:form method="post" modelAttribute="noticeForm" action="${pageContext.request.contextPath}${formAction}">
        <div class="form-grid">
            <div class="form-group">
                <label for="title">제목</label>
                <span class="field-help">공지 성격이 바로 드러나도록 요약형 제목을 작성하세요.</span>
                <form:input path="title" id="title" placeholder="예: 시스템 점검 안내" />
                <form:errors path="title" cssClass="field-error" />
            </div>
            <div class="form-group">
                <label for="content">내용</label>
                <span class="field-help">일정, 영향 범위, 요청사항 등을 항목별로 정리하면 가독성이 좋아집니다.</span>
                <form:textarea path="content" id="content" rows="12" placeholder="공지 내용을 입력하세요" />
                <form:errors path="content" cssClass="field-error" />
            </div>
        </div>
        <div class="form-actions">
            <a class="button-like secondary" href="<c:url value='/notices'/>">목록</a>
            <button type="submit" class="primary">저장</button>
        </div>
    </form:form>
</section>
</div>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
