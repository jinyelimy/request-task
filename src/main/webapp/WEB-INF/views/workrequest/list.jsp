<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-header">
    <h2>업무요청</h2>
    <a class="primary button-like" href="<c:url value='/work-requests/new'/>">등록</a>
</section>
<section class="card">
    <form method="get" class="search-row">
        <input type="text" name="keyword" value="${search.keyword}" placeholder="제목 검색">
        <select name="status">
            <option value="">전체 상태</option>
            <c:forEach var="status" items="${statuses}">
                <option value="${status}" ${search.status eq status.name() ? 'selected' : ''}>${status}</option>
            </c:forEach>
        </select>
        <button type="submit">검색</button>
    </form>
    <table class="table">
        <thead>
        <tr>
            <th>ID</th>
            <th>제목</th>
            <th>상태</th>
            <th>요청자</th>
            <th>등록일</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="workRequest" items="${workRequests.content}">
            <tr>
                <td>${workRequest.id}</td>
                <td><a href="<c:url value='/work-requests/${workRequest.id}'/>">${workRequest.title}</a></td>
                <td>${workRequest.status}</td>
                <td>${workRequest.requesterName}</td>
                <td>${workRequest.createdAt}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty workRequests.content}">
            <tr>
                <td colspan="5" class="empty">등록된 업무 요청이 없습니다.</td>
            </tr>
        </c:if>
        </tbody>
    </table>
    <div class="pagination">
        <c:if test="${!workRequests.first}">
            <a href="?page=${workRequests.number - 1}&keyword=${search.keyword}&status=${search.status}">이전</a>
        </c:if>
        <span>${workRequests.number + 1} / ${workRequests.totalPages == 0 ? 1 : workRequests.totalPages}</span>
        <c:if test="${!workRequests.last}">
            <a href="?page=${workRequests.number + 1}&keyword=${search.keyword}&status=${search.status}">다음</a>
        </c:if>
    </div>
</section>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
