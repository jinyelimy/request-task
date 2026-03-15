<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<div class="login-page">
    <div class="auth-shell">
        <section class="auth-hero">
            <span class="eyebrow">Internal Operations</span>
            <h1>안정적인 업무 요청 프로세스를 위한 내부 포털</h1>
            <p>공지사항, 업무 요청, 진행 상태, 협업 댓글을 한 화면에서 관리하는 사내 운영용 워크스페이스입니다.</p>
            <div class="auth-highlights">
                <div class="auth-highlight">
                    <strong>업무 요청 추적</strong>
                    <span>REQUESTED부터 COMPLETED까지 상태 흐름을 명확하게 확인할 수 있습니다.</span>
                </div>
                <div class="auth-highlight">
                    <strong>공지와 실행 관리</strong>
                    <span>운영 공지와 처리 이력을 분리해 실무 커뮤니케이션을 단정하게 유지합니다.</span>
                </div>
            </div>
        </section>
        <section class="card login-card">
            <h2>로그인</h2>
            <p class="card-subtitle">계정으로 접속해 요청 현황과 공지사항을 확인하세요.</p>
            <c:if test="${param.error eq 'true'}">
                <div class="alert error">아이디 또는 비밀번호가 올바르지 않습니다.</div>
            </c:if>
            <c:if test="${param.logout eq 'true'}">
                <div class="alert success">정상적으로 로그아웃되었습니다.</div>
            </c:if>
            <form:form action="${pageContext.request.contextPath}/login" method="post" modelAttribute="loginRequest">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="username">아이디</label>
                        <span class="field-help">사내에서 발급된 로그인 아이디를 입력하세요.</span>
                        <form:input path="username" id="username" placeholder="아이디를 입력하세요" />
                        <form:errors path="username" cssClass="field-error" />
                    </div>
                    <div class="form-group">
                        <label for="password">비밀번호</label>
                        <span class="field-help">비밀번호는 대소문자를 구분합니다.</span>
                        <form:password path="password" id="password" placeholder="비밀번호를 입력하세요" />
                        <form:errors path="password" cssClass="field-error" />
                    </div>
                </div>
                <div class="form-actions">
                    <span class="muted">보안 연결로 인증됩니다.</span>
                    <button type="submit" class="primary">로그인</button>
                </div>
            </form:form>
            <div class="sample-box">
                <strong>테스트 계정</strong>
                <p>관리자: <b>admin</b> / <b>admin1234</b></p>
                <p>사용자: <b>user1</b> / <b>user1234</b></p>
            </div>
        </section>
    </div>
</div>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
