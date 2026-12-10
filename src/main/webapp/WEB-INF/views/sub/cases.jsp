<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>적용사례 - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="cases"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">REFERENCES</span>
            <h1>현장 적용사례</h1>
            <p>도로·철도 터널 환기, 상하수도 펌프장, 산업 플랜트 등 주요 인프라 구축 실적</p>
        </div>
    </section>
    <section class="section">
        <div class="container">
            <div class="product-grid">
                <c:forEach var="item" items="${caseList}">
                    <div class="product-card" style="padding:0; overflow:hidden;">
                        <img src="${pageContext.request.contextPath}${item.thumbPath}" alt="${item.title}" style="width:100%; height:210px; object-fit:cover;">
                        <div style="padding:22px;">
                            <span class="model-badge">${item.regDate}</span>
                            <h3 style="margin-bottom:8px;">${item.title}</h3>
                            <p style="color:var(--text-muted); font-size:0.9rem;">${item.summary}</p>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty caseList}">
                    <div class="glass-panel" style="grid-column:1 / -1; text-align:center; color:var(--text-muted);">
                        등록된 현장 적용사례가 없습니다. 관리자 콘솔에서 현장 사진을 등록하면 이곳에 갤러리로 표시됩니다.
                    </div>
                </c:if>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>