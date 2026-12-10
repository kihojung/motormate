<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>(주)모터메이트 - 세계 최초 MIPC 유도전동기 전력제어</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp" />
    <section class="hero">
        <div class="container hero-grid">
            <div>
                <span class="pill-badge">WORLD FIRST MIPC TECHNOLOGY</span>
                <h1>${site.hero_title}</h1>
                <p>${site.hero_subtitle}</p>
                <div style="display:flex; gap:12px; flex-wrap:wrap;">
                    <a href="${pageContext.request.contextPath}/product?tab=overview" class="btn btn-primary btn-lg">제품 라인업 보기</a>
                    <a href="${pageContext.request.contextPath}/inquiry?type=BUY" class="btn btn-outline btn-lg">구매·견적 상담</a>
                </div>
            </div>
            <div class="glass-panel">
                <span class="section-eyebrow">KEY PERFORMANCE</span>
                <h3 style="margin:8px 0 18px;">산업 현장 검증 핵심 지표</h3>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
                    <div style="padding:16px; background:rgba(7,14,26,0.6); border-radius:10px;">
                        <div style="font-size:1.8rem; font-weight:800; color:var(--accent-cyan);">${site.stat_1_val}</div>
                        <div style="font-size:0.85rem; color:var(--text-muted);">${site.stat_1_desc}</div>
                    </div>
                    <div style="padding:16px; background:rgba(7,14,26,0.6); border-radius:10px;">
                        <div style="font-size:1.8rem; font-weight:800; color:var(--accent-cyan);">${site.stat_2_val}</div>
                        <div style="font-size:0.85rem; color:var(--text-muted);">${site.stat_2_desc}</div>
                    </div>
                    <div style="padding:16px; background:rgba(7,14,26,0.6); border-radius:10px;">
                        <div style="font-size:1.8rem; font-weight:800; color:var(--accent-cyan);">소프트 기동</div>
                        <div style="font-size:0.85rem; color:var(--text-muted);">돌입전류 억제 및 수명 연장</div>
                    </div>
                    <div style="padding:16px; background:rgba(7,14,26,0.6); border-radius:10px;">
                        <div style="font-size:1.8rem; font-weight:800; color:var(--accent-cyan);">맞춤 라인업</div>
                        <div style="font-size:0.85rem; color:var(--text-muted);">표준형 · 바이패스형 · 정역형</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="section-header">
                <span class="section-eyebrow">PRODUCT LINEUP</span>
                <h2>산업 환경 맞춤형 제어기 라인업</h2>
            </div>
            <div class="product-grid">
                <c:forEach var="p" items="${productList}">
                    <c:if test="${p.tabCode ne 'overview'}">
                        <div class="product-card">
                            <span class="model-badge">${p.badgeText}</span>
                            <h3 style="margin-bottom:10px;">${p.title}</h3>
                            <p style="color:var(--text-muted); font-size:0.92rem; margin-bottom:16px;">${p.summary}</p>
                            <a href="${pageContext.request.contextPath}/product?tab=${p.tabCode}" class="btn btn-outline">상세 스펙 →</a>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="section" style="padding-top:0;">
        <div class="container">
            <div class="glass-panel">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:18px;">
                    <div>
                        <span class="section-eyebrow">NOTICE & NEWS</span>
                        <h3>공지사항</h3>
                    </div>
                    <a href="${pageContext.request.contextPath}/board?cat=NOTICE" class="btn btn-outline">전체보기</a>
                </div>
                <table class="spec-table">
                    <tbody>
                        <c:forEach var="n" items="${noticeList}">
                            <tr>
                                <td style="width:70px;">
                                    <c:if test="${n.isNotice eq 'Y'}"><span class="badge-notice">공지</span></c:if>
                                    <c:if test="${n.isNotice ne 'Y'}">${n.boardId}</c:if>
                                </td>
                                <td><a href="${pageContext.request.contextPath}/board/view?id=${n.boardId}">${n.title}</a></td>
                                <td style="width:90px; color:var(--text-muted); text-align:right;">${n.regDate}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>