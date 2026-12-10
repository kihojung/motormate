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
            <button type="submit" class="btn btn-primary btn-lg btn-block">로그인</button>
        </form>
        <div style="text-align:center; margin-top:18px;">
            <a href="${pageContext.request.contextPath}/main" style="font-size:0.85rem; color:var(--text-muted);">← 홈페이지 메인으로</a>
        </div>
    </div>
</body>
</html>