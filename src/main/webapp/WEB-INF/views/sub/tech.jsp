<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>기술개요 (MIPC) - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="tech"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">TECHNOLOGY</span>
            <h1>기술개요 (MIPC 전력제어)</h1>
            <div style="display:flex; gap:8px; flex-wrap:wrap; margin-top:18px;">
                <a href="${pageContext.request.contextPath}/tech" class="btn btn-primary">기술개요</a>
                <c:forEach var="p" items="${productList}">
                    <a href="${pageContext.request.contextPath}/product?tab=${p.tabCode}" class="btn btn-outline">${p.tabName}</a>
                </c:forEach>
            </div>
        </div>
    </section>
    <section class="section">
        <div class="container">
            <div class="glass-panel">
                <span class="section-eyebrow">MIPC PRINCIPLE</span>
                <h2 style="margin:8px 0 16px;">${site.tech_overview_title}</h2>
                <div style="color:#CBD5E1; line-height:1.85;"><c:out value="${site.tech_overview_body}" escapeXml="false" /></div>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>