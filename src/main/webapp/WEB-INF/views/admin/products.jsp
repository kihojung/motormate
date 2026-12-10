<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>제품소개 관리 (CMS) - 관리자</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/summernote@0.8.20/dist/summernote-lite.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/summernote@0.8.20/dist/summernote-lite.min.js"></script>
    <style>
        .note-editor.note-frame { border-color: rgba(56,189,248,0.3); background: #fff; color: #111; border-radius: 8px; overflow: hidden; }
        .note-editable { background: #fff; color: #111; min-height: 240px; font-size: 14px; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/admin/admin_nav.jsp" />
    <section class="section">
        <div class="container" style="display:flex; flex-direction:column; gap:28px;">
            <div class="glass-panel">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:16px;">
                    <h2>📦 등록된 제품 / 하위메뉴 목록</h2>
                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-primary">+ 신규 제품/탭 등록</a>
                </div>
                <table class="spec-table">
                    <thead><tr><th style="width:60px;">순서</th><th style="width:120px;">탭 코드</th><th style="width:130px;">메뉴명</th><th>타이틀</th><th>FTP 이미지 경로</th><th style="width:140px;">관리</th></tr></thead>
                    <tbody>
                        <c:forEach var="p" items="${productList}">
                            <tr>
                                <td>${p.sortOrder}</td>
                                <td><code>${p.tabCode}</code></td>
                                <td><strong>${p.tabName}</strong></td>
                                <td>${p.title}</td>
                                <td style="font-size:0.84rem; color:var(--accent-cyan);">${p.imagePath}</td>
                                <td style="display:flex; gap:6px;">
                                    <a href="${pageContext.request.contextPath}/admin/products?edit=${p.tabCode}" class="btn btn-outline" style="padding:4px 10px; font-size:0.8rem;">수정</a>
                                    <c:if test="${p.tabCode ne 'overview'}">
                                        <form action="${pageContext.request.contextPath}/admin/product/delete" method="post" onsubmit="return confirm('삭제하시겠습니까?');">
                                            <input type="hidden" name="prodId" value="${p.prodId}">
                                            <button type="submit" class="btn btn-outline" style="padding:4px 10px; font-size:0.8rem; border-color:#EF4444; color:#FCA5A5;">삭제</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="glass-panel">
                <h3 style="margin-bottom:16px;">${empty editProd ? '🆕 신규 제품소개 등록 (CMS 에디터)' : '✏️ 제품소개 수정: '.concat(editProd.tabName)}</h3>
                <c:if test="${param.msg eq 'saved'}">
                    <div class="alert alert-success">제품 정보가 저장되어 홈페이지에 즉시 반영되었습니다.</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin/product/save" method="post">
                    <input type="hidden" name="prodId" value="${editProd.prodId}">
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">URL 탭 코드 (영문 소문자, 예: standard, bypass, high_volt) <span class="req">*</span></label>
                            <input type="text" name="tabCode" class="form-control" value="${editProd.tabCode}" ${not empty editProd ? 'readonly' : ''} required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">서브 메뉴 표시명 (예: 스탠다드형) <span class="req">*</span></label>
                            <input type="text" name="tabName" class="form-control" value="${editProd.tabName}" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">상단 영문 배지 (예: STANDARD TYPE · MM-S)</label>
                            <input type="text" name="badgeText" class="form-control" value="${editProd.badgeText}">
                        </div>
                        <div class="form-group">
                            <label class="form-label">정렬 순서 (숫자)</label>
                            <input type="number" name="sortOrder" class="form-control" value="${empty editProd ? 5 : editProd.sortOrder}">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label">제품 메인 타이틀 <span class="req">*</span></label>
                        <input type="text" name="title" class="form-control" value="${editProd.title}" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">카드 요약 설명 (메인 및 제품개요 카드에 노출)</label>
                        <input type="text" name="summary" class="form-control" value="${editProd.summary}">
                    </div>

                    <div class="form-group">
                        <label class="form-label">FTP 업로드 이미지 경로 (<code>/assets/img/product/파일명</code>)</label>
                        <div style="display:flex; gap:10px; flex-wrap:wrap;">
                            <input type="text" id="imagePathInput" name="imagePath" class="form-control" style="flex:1; min-width:260px;" value="${editProd.imagePath}" placeholder="/assets/img/product/sample.png">
                            <select class="form-control" style="width:280px;" onchange="if(this.value) document.getElementById('imagePathInput').value=this.value;">
                                <option value="">-- 서버 이미지 폴더에서 선택 --</option>
                                <c:forEach var="img" items="${ftpImages}">
                                    <option value="${img}" ${editProd.imagePath eq img ? 'selected' : ''}>${img}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <small style="color:var(--text-muted); display:block; margin-top:6px;">
                            * FTP로 <code>/assets/img/product/</code> 폴더에 이미지를 올린 뒤 위 목록에서 선택하거나 경로를 직접 입력하세요.
                        </small>
                    </div>

                    <div class="form-group">
                        <label class="form-label">제품 상세 내용 및 스펙표 (CMS 에디터)</label>
                        <textarea id="summernote" name="contentHtml">${editProd.contentHtml}</textarea>
                    </div>

                    <button type="submit" class="btn btn-primary btn-lg">저장 및 홈페이지 즉시 반영</button>
                </form>
            </div>
        </div>
    </section>
    <script>
        $(document).ready(function() {
            $('#summernote').summernote({
                height: 280,
                placeholder: '제품 상세 설명, 특징, 사양표 등을 작성하세요...',
                toolbar: [
                    ['style', ['style']],
                    ['font', ['bold', 'underline', 'clear']],
                    ['color', ['color']],
                    ['para', ['ul', 'ol', 'paragraph']],
                    ['table', ['table']],
                    ['insert', ['link', 'picture']],
                    ['view', ['codeview']]
                ]
            });
        });
    </script>
</body>
</html>