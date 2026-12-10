<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>홈페이지 컨텐츠 관리 - 관리자</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/summernote@0.8.20/dist/summernote-lite.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/summernote@0.8.20/dist/summernote-lite.min.js"></script>
    <style>
        .note-editor.note-frame { border-color: rgba(56,189,248,0.3); background: #fff; color: #111; border-radius: 8px; overflow: hidden; }
        .note-editable { background: #fff; color: #111; min-height: 160px; font-size: 14px; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/admin/admin_nav.jsp" />
    <section class="section">
        <div class="container">
            <h2 style="margin-bottom:16px;">🖥️ 홈페이지 컨텐츠 관리</h2>
            <div style="display:flex; gap:10px; flex-wrap:wrap; margin-bottom:20px;">
                <a href="${pageContext.request.contextPath}/admin/content?grp=MAIN" class="btn ${grp eq 'MAIN' ? 'btn-primary' : 'btn-outline'}">메인 화면</a>
                <a href="${pageContext.request.contextPath}/admin/content?grp=COMPANY" class="btn ${grp eq 'COMPANY' ? 'btn-primary' : 'btn-outline'}">회사소개 · 연락처</a>
                <a href="${pageContext.request.contextPath}/admin/content?grp=TECH" class="btn ${grp eq 'TECH' ? 'btn-primary' : 'btn-outline'}">MIPC 기술개요</a>
                <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline">제품소개 관리 (CMS) →</a>
            </div>
            <div class="glass-panel">
                <c:if test="${param.msg eq 'saved'}">
                    <div class="alert alert-success">수정된 내용이 홈페이지에 즉시 반영되었습니다.</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin/content/save" method="post">
                    <input type="hidden" name="grp" value="${grp}">
                    <c:forEach var="item" items="${contentList}">
                        <div class="form-group">
                            <label class="form-label">${item.label} <small style="color:var(--text-muted);">(${item.key})</small></label>
                            <textarea name="c_${item.key}" rows="3" class="form-control ${item.key eq 'company_greeting' or item.key eq 'tech_overview_body' ? 'cms-editor' : ''}">${item.val}</textarea>
                        </div>
                    </c:forEach>
                    <button type="submit" class="btn btn-primary btn-lg">변경사항 저장 및 홈페이지 즉시 반영</button>
                </form>
            </div>
        </div>
    </section>
    <script>
        $(document).ready(function() {
            $('.cms-editor').summernote({
                height: 200,
                toolbar: [
                    ['font', ['bold', 'underline', 'clear']],
                    ['color', ['color']],
                    ['para', ['ul', 'ol', 'paragraph']],
                    ['table', ['table']],
                    ['view', ['codeview']]
                ]
            });
        });
    </script>
</body>
</html>