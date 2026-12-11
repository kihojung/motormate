<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.File, java.util.ArrayList, java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    List<String> serverImages = new ArrayList<String>();
    String[] imgFolders = {"/assets/img/hero", "/assets/img/product", "/assets/img/legacy"};
    for (String folder : imgFolders) {
        String realPath = application.getRealPath(folder);
        if (realPath != null) {
            File[] files = new File(realPath).listFiles();
            if (files != null) {
                for (File f : files) {
                    if (f.isFile()) serverImages.add(folder + "/" + f.getName());
                }
            }
        }
    }
    request.setAttribute("serverImages", serverImages);
%>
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
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-clean.css?v=20261211">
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
                            <c:choose>
                                <c:when test="${fn:startsWith(item.key, 'hero_img_')}">
                                    <div style="display:flex; gap:10px; flex-wrap:wrap; align-items:center;">
                                        <input type="text" id="input_${item.key}" name="c_${item.key}" class="form-control" style="flex:1; min-width:260px;" value="${item.val}">
                                        <select class="form-control" style="width:280px;" onchange="if(this.value){ document.getElementById('input_${item.key}').value=this.value; document.getElementById('prev_${item.key}').src='${pageContext.request.contextPath}'+this.value; }">
                                            <option value="">-- 서버 이미지 폴더에서 선택 --</option>
                                            <c:forEach var="img" items="${serverImages}">
                                                <option value="${img}" ${item.val eq img ? 'selected' : ''}>${img}</option>
                                            </c:forEach>
                                        </select>
                                        <img id="prev_${item.key}" src="${pageContext.request.contextPath}${item.val}" onerror="this.style.opacity='0.2';" style="width:68px; height:48px; object-fit:cover; border-radius:6px; border:1px solid var(--border-glass);">
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <textarea name="c_${item.key}" rows="3" class="form-control ${item.key eq 'company_greeting' or item.key eq 'company_history' or item.key eq 'tech_overview_body' ? 'cms-editor' : ''}">${item.val}</textarea>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:forEach>
                    
<%
  int capA = (int)(Math.random() * 8) + 2;
  int capB = (int)(Math.random() * 8) + 1;
  session.setAttribute("MM_CAPTCHA_ANSWER", String.valueOf(capA + capB));
  session.setAttribute("MM_FORM_OPEN_TIME", System.currentTimeMillis());
%>
<!-- 자동등록방지(Honeypot + 보안숫자) -->
<div style="position:absolute; left:-9999px; width:1px; height:1px; overflow:hidden;" aria-hidden="true">
  <label for="hp_homepage">홈페이지 주소(비워두세요)</label>
  <input type="text" id="hp_homepage" name="hp_homepage" tabindex="-1" autocomplete="off" value="">
</div>
<div class="form-group captcha-box" style="margin:18px 0 22px; padding:16px 18px; background:rgba(15,23,42,0.65); border:1px solid rgba(56,189,248,0.28); border-radius:10px;">
  <label for="captchaInput" style="display:block; font-weight:700; color:#38BDF8; margin-bottom:8px; font-size:0.95rem;">
    자동등록방지 보안확인 <span style="color:#F59E0B;">*</span>
  </label>
  <div style="display:flex; flex-wrap:wrap; align-items:center; gap:12px;">
    <span style="display:inline-block; padding:8px 16px; background:#0F172A; border:1px solid rgba(148,163,184,0.3); border-radius:8px; font-size:1.05rem; font-weight:800; color:#F8FAFC; letter-spacing:0.06em; user-select:none;">
      <%= capA %> + <%= capB %> = ?
    </span>
    <input type="number" id="captchaInput" name="captchaInput" required placeholder="정답 숫자 입력"
      style="width:150px; padding:9px 12px; border-radius:8px; border:1px solid rgba(148,163,184,0.35); background:#1E293B; color:#F8FAFC; font-size:0.95rem;">
    <span style="font-size:0.84rem; color:#94A3B8;">스팸 및 자동등록(Bot) 방지를 위해 계산 결과를 입력해 주세요.</span>
  </div>
</div>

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