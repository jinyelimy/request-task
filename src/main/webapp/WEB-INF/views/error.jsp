<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<div class="login-page">
    <section class="card login-card">
        <h2>오류</h2>
        <p>${errorMessage}</p>
        <a class="button-like" href="<c:url value='/work-requests'/>">목록으로 이동</a>
    </section>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
