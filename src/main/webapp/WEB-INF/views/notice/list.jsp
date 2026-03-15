<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<c:set var="pageTitle" value="공지사항" scope="request" />
<c:set var="pageSubtitle" value="운영 공지와 정책 안내를 한눈에 확인하고 관리자 권한으로 게시물을 관리할 수 있습니다." scope="request" />
<sec:authorize access="hasRole('ADMIN')">
    <c:set var="pageActionLabel" value="공지사항 등록" scope="request" />
    <c:set var="pageActionHref" value="/notices/new" scope="request" />
</sec:authorize>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-section card">
    <div class="toolbar">
        <form method="get" class="toolbar-form">
            <div class="field">
                <label for="keyword">제목 검색</label>
                <input id="keyword" type="text" name="keyword" value="${keyword}" placeholder="공지 제목으로 검색하세요">
            </div>
            <div class="toolbar-actions">
                <button type="submit" class="primary">검색</button>
                <a class="button-like secondary" href="<c:url value='/notices'/>">초기화</a>
            </div>
        </form>
    </div>
</section>
<section class="page-section card">
    <div class="card-header">
        <div>
            <h3 class="card-title">공지사항 목록</h3>
            <p class="card-subtitle">최신 공지와 운영 안내를 순서대로 확인할 수 있습니다.</p>
        </div>
    </div>
    <div class="table-shell">
        <div class="table-scroll">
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
                        <td>#${notice.id}</td>
                        <td>
                            <a class="table-title" href="<c:url value='/notices/${notice.id}'/>">${notice.title}</a>
                            <span class="table-meta">공지 상세 보기</span>
                        </td>
                        <td>${notice.authorName}</td>
                        <td>${notice.createdAt}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty notices.content}">
                    <tr>
                        <td colspan="4">
                            <div class="empty-state">
                                <strong>등록된 공지사항이 없습니다.</strong>
                                <p>새로운 운영 공지를 등록하면 이 영역에 목록이 표시됩니다.</p>
                            </div>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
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
</div>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
