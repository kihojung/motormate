<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${post.title} - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp" />
    <section class="section">
        <div class="container">
            <div class="glass-panel">
                <div style="border-bottom:1px solid var(--border-glass); padding-bottom:16px; margin-bottom:22px;">
                    <span class="model-badge">${post.category}</span>
                    <h1 style="font-size:1.65rem; margin:6px 0 8px;">${post.title}</h1>
                    <div style="font-size:0.88rem; color:var(--text-muted);">작성자: ${post.writer} &nbsp;|&nbsp; 등록일: ${post.regDate} &nbsp;|&nbsp; 조회수: ${post.viewCnt}</div>
                </div>
                <c:if test="${not empty post.filePath}">
                    <div style="background:rgba(7,14,26,0.7); border:1px solid var(--border-glass); border-radius:8px; padding:12px 16px; margin-bottom:22px;">
                        📎 첨부파일: <a href="${pageContext.request.contextPath}${post.filePath}" download="${post.fileOrigName}" style="color:var(--accent-cyan); font-weight:600;">${post.fileOrigName}</a>
                    </div>
                </c:if>
                <div style="min-height:200px; line-height:1.8; color:#E2E8F0; white-space:pre-line;">${post.content}</div>
                <div style="margin-top:28px; padding-top:18px; border-top:1px solid var(--border-glass); text-align:right;">
                    <a href="${pageContext.request.contextPath}/board?cat=${post.category}" class="btn btn-outline">목록으로</a>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>