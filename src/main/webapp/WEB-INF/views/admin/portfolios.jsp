<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html lang="ko">

<head>

    <meta charset="UTF-8">

    <title>적용사례·인증서 관리 - 관리자</title>

    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-clean.css?v=20261211">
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

<script src="${pageContext.request.contextPath}/assets/js/admin-edit.js?v=20261211"></script>
</body>

</html>