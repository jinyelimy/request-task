<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-header">
    <h2>공지사항</h2>
    <sec:authorize access="hasRole('ADMIN')">
        <a class="primary button-like" href="<c:url value='/notices/new'/>">등록</a>
    </sec:authorize>
</section>
<section class="card">
    <form method="get" class="search-row">
        <input type="text" name="keyword" value="${keyword}" placeholder="제목 검색">
        <button type="submit">검색</button>
    </form>
    <table class="table">
        <thead>
        <tr>
            <th>ID</th>
            <th>제목</th>
            <th>작성자</th>
            <th>등록일</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="notice" items="${notices.content}">
            <tr>
                <td>${notice.id}</td>
                <td><a href="<c:url value='/notices/${notice.id}'/>">${notice.title}</a></td>
                <td>${notice.authorName}</td>
                <td>${notice.createdAt}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty notices.content}">
            <tr>
                <td colspan="4" class="empty">등록된 공지사항이 없습니다.</td>
            </tr>
        </c:if>
        </tbody>
    </table>
    <div class="pagination">
        <c:if test="${!notices.first}">
            <a href="?page=${notices.number - 1}&keyword=${keyword}">이전</a>
        </c:if>
        <span>${notices.number + 1} / ${notices.totalPages == 0 ? 1 : notices.totalPages}</span>
        <c:if test="${!notices.last}">
            <a href="?page=${notices.number + 1}&keyword=${keyword}">다음</a>
        </c:if>
    </div>
</section>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
