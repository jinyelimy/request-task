<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="pageTitle" value="${formTitle}" scope="request" />
<c:set var="pageSubtitle" value="업무 요청 제목과 상세 설명을 작성해 담당 부서가 빠르게 검토할 수 있도록 정리합니다." scope="request" />
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-section card form-card">
    <div class="card-header">
        <div>
            <h3 class="card-title">${formTitle}</h3>
            <p class="card-subtitle">필수 정보를 정확히 입력하면 요청 분류와 처리 속도를 높일 수 있습니다.</p>
        </div>
    </div>
    <form:form method="post" modelAttribute="workRequestForm" action="${pageContext.request.contextPath}${formAction}">
        <div class="form-grid">
            <div class="form-group">
                <label for="title">제목</label>
                <span class="field-help">요청 목적이 한눈에 드러나도록 핵심 키워드 중심으로 작성하세요.</span>
                <form:input path="title" id="title" placeholder="예: 노트북 교체 요청" />
                <form:errors path="title" cssClass="field-error" />
            </div>
            <div class="form-group">
                <label for="description">요청 내용</label>
                <span class="field-help">발생 배경, 필요한 작업, 원하는 일정 등을 포함하면 처리에 도움이 됩니다.</span>
                <form:textarea path="description" id="description" rows="12" placeholder="요청 내용을 상세히 입력하세요" />
                <form:errors path="description" cssClass="field-error" />
            </div>
        </div>
        <div class="form-actions">
            <div class="page-actions">
                <a class="button-like secondary" href="<c:url value='/work-requests'/>">목록</a>
            </div>
            <button type="submit" class="primary">저장</button>
        </div>
    </form:form>
</section>
</div>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
