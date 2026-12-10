<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="sec" value="${empty param.sec ? 'greeting' : param.sec}" />
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회사소개 - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .history-list ul { list-style: none; padding: 0; border-left: 2px solid var(--accent-cyan); margin-left: 10px; }
        .history-list li { position: relative; padding: 0 0 22px 24px; color: #E2E8F0; font-size: 1.02rem; }
        .history-list li::before { content: ''; position: absolute; left: -7px; top: 6px; width: 12px; height: 12px; border-radius: 50%; background: var(--accent-cyan); }
        .history-list strong { color: var(--accent-cyan); margin-right: 12px; font-size: 1.08rem; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="company"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">ABOUT MOTORMATE</span>
            <h1>회사소개</h1>
            <div style="display:flex; gap:8px; flex-wrap:wrap; margin-top:18px;">
                <a href="${pageContext.request.contextPath}/company?sec=greeting" class="btn ${sec eq 'greeting' ? 'btn-primary' : 'btn-outline'}">CEO 인사말</a>
                <a href="${pageContext.request.contextPath}/company?sec=history" class="btn ${sec eq 'history' ? 'btn-primary' : 'btn-outline'}">회사 연혁</a>
                <a href="${pageContext.request.contextPath}/company?sec=cert" class="btn ${sec eq 'cert' ? 'btn-primary' : 'btn-outline'}">인증 · 포상</a>
                <a href="${pageContext.request.contextPath}/company?sec=location" class="btn ${sec eq 'location' ? 'btn-primary' : 'btn-outline'}">오시는 길</a>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <c:choose>
                <c:when test="${sec eq 'history'}">
                    <div class="glass-panel">
                        <span class="section-eyebrow">HISTORY · SUB 1-2</span>
                        <h2 style="margin:8px 0 24px;">(주)모터메이트 주요 연혁</h2>
                        <div class="history-list">
                            <c:out value="${site.company_history}" escapeXml="false" />
                        </div>
                    </div>
                </c:when>

                <c:when test="${sec eq 'cert'}">
                    <div class="glass-panel">
                        <span class="section-eyebrow">CERTIFICATIONS & AWARDS · SUB 1-3</span>
                        <h2 style="margin:8px 0 20px;">특허 · 인증 및 포상 현황</h2>
                        <div class="product-grid">
                            <c:forEach var="cert" items="${certList}">
                                <div class="product-card" style="text-align:center;">
                                    <div style="background:rgba(255,255,255,0.95); border-radius:8px; padding:12px; margin-bottom:14px; min-height:200px; display:flex; align-items:center; justify-content:center;">
                                        <img src="${pageContext.request.contextPath}${cert.thumbPath}" alt="${cert.title}"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='block';"
                                             style="max-width:100%; max-height:220px; object-fit:contain;">
                                        <div style="display:none; color:#334155; font-weight:700; font-size:0.95rem;">🏅 특허·인증서 이미지<br><small style="font-weight:400;">(관리자 화면에서 등록)</small></div>
                                    </div>
                                    <h3 style="margin-bottom:8px;">${cert.title}</h3>
                                    <p style="color:var(--text-muted); font-size:0.9rem;">${cert.summary}</p>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </c:when>

                <c:when test="${sec eq 'location'}">
                    <div class="glass-panel">
                        <span class="section-eyebrow">LOCATION · SUB 1-4</span>
                        <h2 style="margin:8px 0 16px;">본사 오시는 길</h2>
                        <div style="margin-bottom:20px; color:#E2E8F0; line-height:1.8;">
                            <p><strong>본사 주소:</strong> ${site.company_address}</p>
                            <p><strong>대표전화:</strong> ${site.company_tel} &nbsp;|&nbsp; <strong>팩스:</strong> ${site.company_fax}</p>
                        </div>
                        <div style="border-radius:12px; overflow:hidden; border:1px solid var(--border-glass); height:400px;">
                            <iframe width="100%" height="100%" frameborder="0" style="border:0;"
                                src="https://maps.google.com/maps?q=%EA%B2%BD%EA%B8%B0%EB%8F%84%20%EA%B5%AC%EB%A6%AC%EC%8B%9C%20%EA%B0%88%EB%A7%A4%EC%88%9C%ED%99%98%EB%A1%9C%20166%EB%B2%88%EA%B8%B8%2046&t=&z=16&ie=UTF8&iwloc=&output=embed"
                                allowfullscreen></iframe>
                        </div>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="glass-panel">
                        <span class="section-eyebrow">CEO GREETING · SUB 1-1</span>
                        <h2 style="margin:8px 0 18px;">산업용 유도전동기 에너지 절감의 선두주자, (주)모터메이트</h2>
                        <div style="color:#CBD5E1; line-height:1.9; margin-bottom:22px;">
                            <c:out value="${site.company_greeting}" escapeXml="false" />
                        </div>
                        <p style="font-weight:700; font-size:1.1rem; color:var(--accent-cyan);">${site.company_ceo}</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>