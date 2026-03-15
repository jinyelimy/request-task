<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-header">
    <h2>${formTitle}</h2>
    <a href="<c:url value='/work-requests'/>">목록</a>
</section>
<section class="card form-card">
    <form:form method="post" modelAttribute="workRequestForm" action="${pageContext.request.contextPath}${formAction}">
        <div class="form-group">
            <label for="title">제목</label>
            <form:input path="title" id="title" />
            <form:errors path="title" cssClass="field-error" />
        </div>
        <div class="form-group">
            <label for="description">요청 내용</label>
            <form:textarea path="description" id="description" rows="10" />
            <form:errors path="description" cssClass="field-error" />
        </div>
        <div class="actions">
            <button type="submit" class="primary">저장</button>
        </div>
    </form:form>
</section>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
