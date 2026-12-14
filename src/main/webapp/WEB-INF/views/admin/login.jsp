<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html lang="ko">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>관리자 로그인 - (주)모터메이트</title>

    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-clean.css?v=20261211">
</head>

<body style="display:flex; align-items:center; justify-content:center; min-height:100vh;">

    <div class="glass-panel" style="width:100%; max-width:400px; padding:36px;">

        <div style="text-align:center; margin-bottom:24px;">

            <span class="pill-badge">ADMIN CONSOLE</span>

            <h2>MOTORMATE 관리자</h2>

        </div>

        <c:if test="${param.error eq '1'}">

            <div class="alert alert-error">아이디 또는 비밀번호가 일치하지 않습니다.</div>

        </c:if>

        <form action="${pageContext.request.contextPath}/admin/login" method="post">

            <div class="form-group">

                <label class="form-label">관리자 아이디</label>

                <input type="text" name="adminId" class="form-control" required autofocus>

            </div>

            <div class="form-group">

                <label class="form-label">비밀번호</label>

                <input type="password" name="adminPw" class="form-control" required>

            </div>

            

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



        <button type="submit" class="btn btn-primary btn-lg btn-block">로그인</button>

        </form>

        <div style="text-align:center; margin-top:18px;">

            <a href="${pageContext.request.contextPath}/main" style="font-size:0.85rem; color:var(--text-muted);">← 홈페이지 메인으로</a>

        </div>

    </div>

<script src="${pageContext.request.contextPath}/assets/js/admin-edit.js?v=20261211"></script>
</body>

</html>