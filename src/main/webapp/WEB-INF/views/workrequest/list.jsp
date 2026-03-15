<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="업무요청 관리" scope="request" />
<c:set var="pageSubtitle" value="요청 등록부터 처리 상태 변경, 댓글 협업까지 한 번에 관리하는 운영 워크스페이스입니다." scope="request" />
<c:set var="pageActionLabel" value="새 업무요청 등록" scope="request" />
<c:set var="pageActionHref" value="/work-requests/new" scope="request" />
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/nav.jsp" />
<section class="page-section card">
    <div class="toolbar">
        <form method="get" class="toolbar-form">
            <div class="field">
                <label for="keyword">제목 검색</label>
                <input id="keyword" type="text" name="keyword" value="${search.keyword}" placeholder="요청 제목 또는 키워드를 입력하세요">
            </div>
            <div class="field compact">
                <label for="status">상태 필터</label>
                <select id="status" name="status">
                    <option value="">전체 상태</option>
                    <c:forEach var="status" items="${statuses}">
                        <option value="${status}" ${search.status eq status.name() ? 'selected' : ''}>${status}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="toolbar-actions">
                <button type="submit" class="primary">검색</button>
            </div>
        </form>
        <div class="toolbar-actions">
            <a class="button-like secondary" href="<c:url value='/work-requests'/>">필터 초기화</a>
        </div>
    </div>
</section>
<section class="page-section card">
    <div class="card-header">
        <div>
            <h3 class="card-title">업무요청 목록</h3>
            <p class="card-subtitle">현재 검색 조건에 맞는 요청을 확인하고 상세 화면으로 이동해 처리할 수 있습니다.</p>
        </div>
    </div>
    <div class="table-shell">
        <div class="table-scroll">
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
                        <td>#${workRequest.id}</td>
                        <td>
                            <a class="table-title" href="<c:url value='/work-requests/${workRequest.id}'/>">${workRequest.title}</a>
                            <span class="table-meta">상세 보기 및 상태 변경</span>
                        </td>
                        <td>
                            <span class="badge
                                ${workRequest.status eq 'REQUESTED' ? 'badge-requested' : ''}
                                ${workRequest.status eq 'IN_PROGRESS' ? 'badge-in-progress' : ''}
                                ${workRequest.status eq 'COMPLETED' ? 'badge-completed' : ''}
                                ${workRequest.status eq 'REJECTED' ? 'badge-rejected' : ''}">
                                ${workRequest.status}
                            </span>
                        </td>
                        <td>${workRequest.requesterName}</td>
                        <td>${workRequest.createdAt}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty workRequests.content}">
                    <tr>
                        <td colspan="5">
                            <div class="empty-state">
                                <strong>조건에 맞는 업무 요청이 없습니다.</strong>
                                <p>검색어 또는 상태 필터를 조정하거나 새로운 요청을 등록해 보세요.</p>
                            </div>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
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
</div>
</main>
<jsp:include page="/WEB-INF/views/common/footer.jsp" />
