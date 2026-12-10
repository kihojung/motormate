<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>공지·자료실 관리 - 관리자</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/admin/admin_nav.jsp" />
    <section class="section">
        <div class="container inquiry-layout">
            <div class="glass-panel">
                <h3 style="margin-bottom:16px;">📝 새 게시물 / 자료 등록</h3>
                <form action="${pageContext.request.contextPath}/admin/board/write" method="post" enctype="multipart/form-data">
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">게시판 분류</label>
                            <select name="category" class="form-control">
                                <option value="NOTICE" ${cat eq 'NOTICE' ? 'selected' : ''}>공지사항</option>
                                <option value="QNA" ${cat eq 'QNA' ? 'selected' : ''}>Q&A</option>
                                <option value="TECH_DOC" ${cat eq 'TECH_DOC' ? 'selected' : ''}>기술자료실</option>
                                <option value="FORM" ${cat eq 'FORM' ? 'selected' : ''}>각종 서식</option>
                                <option value="CATALOG" ${cat eq 'CATALOG' ? 'selected' : ''}>제품 카다로그</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label class="form-label">상단 고정</label>
                            <select name="isNotice" class="form-control"><option value="N">일반글</option><option value="Y">상단 공지</option></select>
                        </div>
                    </div>
                    <div class="form-group"><label class="form-label">제목</label><input type="text" name="title" class="form-control" required></div>
                    <div class="form-group"><label class="form-label">내용</label><textarea name="content" rows="5" class="form-control" required></textarea></div>
                    <div class="form-group"><label class="form-label">첨부파일 (PDF, DOC, ZIP 등)</label><input type="file" name="attachFile" class="form-control"></div>
                    <button type="submit" class="btn btn-primary btn-block">등록하기</button>
                </form>
            </div>
            <div class="glass-panel">
                <div style="display:flex; gap:6px; flex-wrap:wrap; margin-bottom:16px;">
                    <a href="${pageContext.request.contextPath}/admin/boards?cat=NOTICE" class="btn ${cat eq 'NOTICE' ? 'btn-primary' : 'btn-outline'}" style="padding:6px 12px;">공지</a>
                    <a href="${pageContext.request.contextPath}/admin/boards?cat=QNA" class="btn ${cat eq 'QNA' ? 'btn-primary' : 'btn-outline'}" style="padding:6px 12px;">Q&A</a>
                    <a href="${pageContext.request.contextPath}/admin/boards?cat=TECH_DOC" class="btn ${cat eq 'TECH_DOC' ? 'btn-primary' : 'btn-outline'}" style="padding:6px 12px;">기술자료</a>
                    <a href="${pageContext.request.contextPath}/admin/boards?cat=FORM" class="btn ${cat eq 'FORM' ? 'btn-primary' : 'btn-outline'}" style="padding:6px 12px;">서식</a>
                    <a href="${pageContext.request.contextPath}/admin/boards?cat=CATALOG" class="btn ${cat eq 'CATALOG' ? 'btn-primary' : 'btn-outline'}" style="padding:6px 12px;">카다로그</a>
                </div>
                <table class="spec-table">
                    <thead><tr><th>제목</th><th style="width:95px;">작성일</th><th style="width:70px;">관리</th></tr></thead>
                    <tbody>
                        <c:forEach var="b" items="${boardList}">
                            <tr>
                                <td>${b.title}</td>
                                <td style="font-size:0.85rem;">${b.regDate}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/board/delete" method="post" onsubmit="return confirm('삭제하시겠습니까?');">
                                        <input type="hidden" name="boardId" value="${b.boardId}">
                                        <input type="hidden" name="cat" value="${cat}">
                                        <button type="submit" class="btn btn-outline" style="padding:4px 8px; font-size:0.78rem;">삭제</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
</body>
</html>