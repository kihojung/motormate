<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${boardTitle} - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="board"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">BOARD & ARCHIVE</span>
            <h1><c:choose><c:when test="${param.type eq 'data' or param.type eq 'tech' or param.type eq 'pds' or param.board eq 'data' or param.board eq 'tech'}">기술자료</c:when><c:when test="${param.type eq 'catalog' or param.board eq 'catalog'}">카다로그</c:when><c:otherwise>${boardTitle}</c:otherwise></c:choose></h1>
            <p>(주)모터메이트의 최신 소식과 제품 기술자료·카다로그를 확인하실 수 있습니다.</p>
        </div>
    </section>
    <section class="section">
        <div class="container">
            <div style="display:flex; gap:10px; flex-wrap:wrap; margin-bottom:20px;">
                <a href="${pageContext.request.contextPath}/board?cat=NOTICE" class="btn ${cat eq 'NOTICE' ? 'btn-primary' : 'btn-outline'}">공지사항</a>
                <a href="${pageContext.request.contextPath}/board?cat=QNA" class="btn ${cat eq 'QNA' ? 'btn-primary' : 'btn-outline'}">Q&A</a>
                <a href="${pageContext.request.contextPath}/board?cat=TECH_DOC" class="btn ${cat eq 'TECH_DOC' ? 'btn-primary' : 'btn-outline'}">기술자료</a>
                <a href="${pageContext.request.contextPath}/board?cat=FORM" class="btn ${cat eq 'FORM' ? 'btn-primary' : 'btn-outline'}">각종 서식</a>
                <a href="${pageContext.request.contextPath}/board?cat=CATALOG" class="btn ${cat eq 'CATALOG' ? 'btn-primary' : 'btn-outline'}">카다로그</a>
            </div>
            <div class="glass-panel">
                <table class="spec-table">
                    <thead>
                        <tr><th style="width:8%;">번호</th><th>제목</th><th style="width:12%;">첨부</th><th style="width:14%;">작성일</th><th style="width:10%;">조회</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="row" items="${boardList}">
                            <tr>
                                <td><c:if test="${row.isNotice eq 'Y'}"><span class="badge-notice">공지</span></c:if><c:if test="${row.isNotice ne 'Y'}">${row.boardId}</c:if></td>
                                <td><a href="${pageContext.request.contextPath}/board/view?id=${row.boardId}">${row.title}</a></td>
                                <td><c:if test="${not empty row.filePath}">📎 첨부</c:if></td>
                                <td>${row.regDate}</td>
                                <td>${row.viewCnt}</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty boardList}">
                            <tr><td colspan="5" style="text-align:center; padding:32px; color:var(--text-muted);">등록된 게시물이 없습니다.</td></tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>