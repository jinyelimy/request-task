<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<div class="login-page">
    <section class="card login-card">
        <h2>로그인</h2>
        <c:if test="${param.error eq 'true'}">
            <div class="alert error">아이디 또는 비밀번호가 올바르지 않습니다.</div>
        </c:if>
        <c:if test="${param.logout eq 'true'}">
            <div class="alert success">로그아웃되었습니다.</div>
        </c:if>
        <form:form action="${pageContext.request.contextPath}/login" method="post" modelAttribute="loginRequest">
            <div class="form-group">
                <label for="username">아이디</label>
                <form:input path="username" id="username" />
                <form:errors path="username" cssClass="field-error" />
            </div>
            <div class="form-group">
                <label for="password">비밀번호</label>
                <form:password path="password" id="password" />
                <form:errors path="password" cssClass="field-error" />
            </div>
            <button type="submit" class="primary">로그인</button>
        </form:form>
        <div class="sample-box">
            <p>관리자: admin / admin1234</p>
            <p>사용자: user1 / user1234</p>
        </div>
    </section>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
