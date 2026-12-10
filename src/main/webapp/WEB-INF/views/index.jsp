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
    <style>
        .hero-collage-wrap { position: relative; }
        .hero-collage-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        .hero-collage-card {
            position: relative; border-radius: 14px; overflow: hidden;
            aspect-ratio: 4 / 3; border: 1px solid rgba(56, 189, 248, 0.28);
            background: rgba(15, 28, 52, 0.85); box-shadow: 0 12px 28px rgba(0, 0, 0, 0.38);
        }
        .hero-collage-card img { width: 100%; height: 100%; object-fit: cover; display: block; transition: transform 0.35s ease; }
        .hero-collage-card:hover img { transform: scale(1.04); }
        .hero-saving-badge {
            position: absolute; top: -18px; left: -18px; z-index: 10;
            background: rgba(15, 35, 65, 0.82); backdrop-filter: blur(12px);
            border: 1px solid rgba(56, 189, 248, 0.45); border-radius: 14px;
            padding: 14px 22px; box-shadow: 0 12px 28px rgba(2, 132, 199, 0.28);
        }
        .hero-saving-badge .val { font-size: 1.75rem; font-weight: 800; color: var(--accent-cyan); line-height: 1.1; }
        .hero-saving-badge .lbl { font-size: 0.82rem; color: #CBD5E1; margin-top: 2px; }
        .hero-mipc-emblem {
            position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); z-index: 10;
            width: 72px; height: 72px; border-radius: 50%;
            background: rgba(15, 28, 52, 0.86); backdrop-filter: blur(10px);
            border: 2px solid var(--accent-cyan); box-shadow: 0 0 24px rgba(56, 189, 248, 0.5);
            display: flex; align-items: center; justify-content: center;
            font-weight: 800; font-size: 0.95rem; letter-spacing: 0.06em; color: #fff;
        }
        .feature-strip { display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px; margin-top: 44px; }
        .feature-pill-card {
            display: flex; align-items: center; gap: 14px; padding: 18px 20px;
            background: rgba(15, 28, 52, 0.65); border: 1px solid var(--border-glass);
            border-radius: 12px; backdrop-filter: blur(8px);
        }
        .feature-icon-box {
            width: 42px; height: 42px; border-radius: 10px; flex-shrink: 0;
            background: rgba(56, 189, 248, 0.14); border: 1px solid rgba(56, 189, 248, 0.35);
            display: flex; align-items: center; justify-content: center; color: var(--accent-cyan); font-size: 1.2rem;
        }
        @media (max-width: 900px) {
            .feature-strip { grid-template-columns: 1fr; }
            .hero-saving-badge { top: -10px; left: 8px; padding: 10px 16px; }
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <section class="hero" style="padding: 68px 0 54px;">
        <div class="container">
            <div class="hero-grid" style="grid-template-columns: 1.05fr 1fr; gap: 44px;">
                <div>
                    <span class="pill-badge">WORLD'S FIRST MIPC TECHNOLOGY</span>
                    <h1 style="font-size: 2.55rem; line-height: 1.24; margin-bottom: 16px;">${site.hero_title}</h1>
                    <p style="font-size: 1.05rem; color: #CBD5E1; margin-bottom: 28px; line-height: 1.7;">${site.hero_subtitle}</p>
                    <div style="display:flex; gap:12px; flex-wrap:wrap;">
                        <a href="${pageContext.request.contextPath}/inquiry?type=BUY" class="btn btn-primary btn-lg">제품 문의 및 상담</a>
                        <a href="${pageContext.request.contextPath}/tech" class="btn btn-outline btn-lg">▶ MIPC 기술 개요 보기</a>
                    </div>
                </div>

                <div class="hero-collage-wrap">
                    <div class="hero-saving-badge">
                        <div class="val">+30%</div>
                        <div class="lbl">Energy Saving</div>
                    </div>
                    <div class="hero-mipc-emblem">MIPC</div>
                    <div class="hero-collage-grid">
                        <div class="hero-collage-card">
                            <img src="${pageContext.request.contextPath}${site.hero_img_1}"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/img/legacy/sub2_1_1.jpg'; this.onerror=null;"
                                 alt="터널 환기 설비 적용 현장">
                        </div>
                        <div class="hero-collage-card">
                            <img src="${pageContext.request.contextPath}${site.hero_img_2}"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/img/legacy/sub2_2_1.jpg'; this.onerror=null;"
                                 alt="산업용 모터 제어반">
                        </div>
                        <div class="hero-collage-card">
                            <img src="${pageContext.request.contextPath}${site.hero_img_3}"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/img/legacy/sub2_3_1.jpg'; this.onerror=null;"
                                 alt="MCC 전력 제어 판넬">
                        </div>
                        <div class="hero-collage-card">
                            <img src="${pageContext.request.contextPath}${site.hero_img_4}"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/img/legacy/sub2_4_1.jpg'; this.onerror=null;"
                                 alt="상하수도 가압장 펌프 설비">
                        </div>
                    </div>
                </div>
            </div>

            <div class="feature-strip">
                <div class="feature-pill-card">
                    <div class="feature-icon-box">🌐</div>
                    <div>
                        <div style="font-weight:700; font-size:0.98rem;">세계 최초 MIPC 기술</div>
                        <div style="font-size:0.84rem; color:var(--text-muted);">부하 상태에 맞춘 실시간 전력 최적화 제어</div>
                    </div>
                </div>
                <div class="feature-pill-card">
                    <div class="feature-icon-box">📉</div>
                    <div>
                        <div style="font-weight:700; font-size:0.98rem;">최대 30% 에너지 절감</div>
                        <div style="font-size:0.84rem; color:var(--text-muted);">고효율 유도전동기 운전으로 비용 절감 극대화</div>
                    </div>
                </div>
                <div class="feature-pill-card">
                    <div class="feature-icon-box">🛡️</div>
                    <div>
                        <div style="font-weight:700; font-size:0.98rem;">검증된 산업용 신뢰성</div>
                        <div style="font-size:0.84rem; color:var(--text-muted);">터널 환기, 상하수도, 플랜트 등 주요 인프라 적용</div>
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
        <div class="container inquiry-layout">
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
                                <td style="width:65px;">
                                    <c:if test="${n.isNotice eq 'Y'}"><span class="badge-notice">공지</span></c:if>
                                    <c:if test="${n.isNotice ne 'Y'}">${n.boardId}</c:if>
                                </td>
                                <td><a href="${pageContext.request.contextPath}/board/view?id=${n.boardId}">${n.title}</a></td>
                                <td style="width:85px; color:var(--text-muted); text-align:right;">${n.regDate}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="glass-panel" style="display:flex; flex-direction:column; justify-content:space-between; border-color:rgba(56,189,248,0.4);">
                <div>
                    <span class="section-eyebrow">CUSTOMER CENTER</span>
                    <h3 style="margin:6px 0 12px;">고객지원 및 기술영업센터</h3>
                    <div style="font-size:2rem; font-weight:800; color:var(--accent-cyan); letter-spacing:-0.5px; margin-bottom:10px;">
                        031-577-8008
                    </div>
                    <p style="color:#CBD5E1; font-size:0.92rem; margin-bottom:6px;"><strong>기술영업 직통:</strong> ${site.company_tel}</p>
                    <p style="color:#CBD5E1; font-size:0.92rem; margin-bottom:6px;"><strong>팩스(FAX):</strong> ${site.company_fax}</p>
                    <p style="color:var(--text-muted); font-size:0.86rem; margin-bottom:18px;">평일 09:00 ~ 18:00 (점심 12:00 ~ 13:00)</p>
                </div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:10px;">
                    <a href="${pageContext.request.contextPath}/inquiry?type=BUY" class="btn btn-primary" style="text-align:center;">💼 구매·견적 문의</a>
                    <a href="${pageContext.request.contextPath}/inquiry?type=AS" class="btn btn-outline" style="text-align:center;">🛠️ A/S 접수</a>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>