<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>적용사례·인증서 관리 - 관리자</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/admin/admin_nav.jsp" />
    <section class="section">
        <div class="container inquiry-layout">
            <div class="glass-panel">
                <h3 style="margin-bottom:16px;">🖼️ 현장 적용사례 / 인증서 등록</h3>
                <form action="${pageContext.request.contextPath}/admin/portfolio/write" method="post" enctype="multipart/form-data">
                    <div class="form-group">
                        <label class="form-label">등록 구분</label>
                        <select name="itemType" class="form-control">
                            <option value="CASE" ${pType eq 'CASE' ? 'selected' : ''}>현장 적용사례</option>
                            <option value="CERT" ${pType eq 'CERT' ? 'selected' : ''}>인증서 및 특허</option>
                        </select>
                    </div>
                    <div class="form-group"><label class="form-label">제목 / 현장명</label><input type="text" name="title" class="form-control" required></div>
                    <div class="form-group"><label class="form-label">요약 설명</label><input type="text" name="summary" class="form-control"></div>
                    <div class="form-group"><label class="form-label">이미지 파일</label><input type="file" name="thumbFile" accept="image/*" class="form-control" required></div>
                    <button type="submit" class="btn btn-primary btn-block">등록하기</button>
                </form>
            </div>
            <div class="glass-panel">
                <div style="display:flex; gap:8px; margin-bottom:16px;">
                    <a href="${pageContext.request.contextPath}/admin/portfolios?type=CASE" class="btn ${pType eq 'CASE' ? 'btn-primary' : 'btn-outline'}">현장 적용사례</a>
                    <a href="${pageContext.request.contextPath}/admin/portfolios?type=CERT" class="btn ${pType eq 'CERT' ? 'btn-primary' : 'btn-outline'}">인증서 및 특허</a>
                </div>
                <table class="spec-table">
                    <thead><tr><th>제목</th><th>요약</th><th style="width:70px;">관리</th></tr></thead>
                    <tbody>
                        <c:forEach var="p" items="${portfolioList}">
                            <tr>
                                <td><strong>${p.title}</strong></td>
                                <td style="font-size:0.85rem; color:var(--text-muted);">${p.summary}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/portfolio/delete" method="post" onsubmit="return confirm('삭제하시겠습니까?');">
                                        <input type="hidden" name="itemId" value="${p.itemId}">
                                        <input type="hidden" name="type" value="${pType}">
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