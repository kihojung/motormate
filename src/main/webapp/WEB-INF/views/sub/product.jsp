<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>${currentProd.tabName} - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .cms-content ul { padding-left: 20px; margin: 12px 0; }
        .cms-content li { margin-bottom: 8px; }
        .cms-content table { width: 100%; border-collapse: collapse; margin: 16px 0; }
        .cms-content th, .cms-content td { border: 1px solid rgba(148,163,184,0.25); padding: 10px 12px; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="product"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">PRODUCTS & SOLUTIONS</span>
            <h1>${currentProd.tabName}</h1>
            <div style="display:flex; gap:8px; flex-wrap:wrap; margin-top:18px;">
                <a href="${pageContext.request.contextPath}/tech" class="btn btn-outline">기술개요</a>
                <c:forEach var="p" items="${productList}">
                    <a href="${pageContext.request.contextPath}/product?tab=${p.tabCode}" class="btn ${tab eq p.tabCode ? 'btn-primary' : 'btn-outline'}">${p.tabName}</a>
                </c:forEach>
            </div>
        </div>
    </section>
    <section class="section">
        <div class="container" style="display:flex; flex-direction:column; gap:24px;">
            <div class="glass-panel">
                <span class="model-badge">${currentProd.badgeText}</span>
                <h2 style="margin-bottom:16px;">${currentProd.title}</h2>
                <c:if test="${not empty currentProd.imagePath}">
                    <div style="margin-bottom:22px; text-align:center; background:rgba(255,255,255,0.95); padding:18px; border-radius:12px;">
                        <img src="${pageContext.request.contextPath}${currentProd.imagePath}" alt="${currentProd.title}"
                             onerror="this.parentElement.style.display='none';" style="max-width:100%; max-height:420px; height:auto;">
                    </div>
                </c:if>
                <div class="cms-content" style="color:#E2E8F0; line-height:1.85;">
                    <c:out value="${currentProd.contentHtml}" escapeXml="false" />
                </div>
            </div>

            <c:if test="${tab eq 'overview'}">
                <div class="product-grid">
                    <c:forEach var="p" items="${productList}">
                        <c:if test="${p.tabCode ne 'overview'}">
                            <div class="product-card">
                                <span class="model-badge">${p.badgeText}</span>
                                <h3 style="margin-bottom:8px;">${p.tabName}</h3>
                                <p style="color:var(--text-muted); font-size:0.9rem; margin-bottom:14px;">${p.summary}</p>
                                <a href="${pageContext.request.contextPath}/product?tab=${p.tabCode}" class="btn btn-outline">상세 보기 →</a>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </c:if>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>