<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>회사소개 - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="company"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">ABOUT MOTORMATE</span>
            <h1>회사소개</h1>
            <p>세계 최초 MIPC 전력제어 기술로 산업 에너지 효율의 새로운 기준을 만들어갑니다.</p>
        </div>
    </section>
    <section class="section">
        <div class="container" style="display:flex; flex-direction:column; gap:28px;">
            <div class="glass-panel">
                <span class="section-eyebrow">GREETING</span>
                <h2 style="margin:8px 0 16px;">산업용 유도전동기 에너지 절감의 선두주자, (주)모터메이트</h2>
                <p style="color:#CBD5E1; margin-bottom:12px;">당사는 산업 현장의 핵심 동력원인 3상 유도전동기의 불필요한 전력 손실을 획기적으로 줄이기 위해 세계 최초의 <strong>MIPC(최초입력전력제어)</strong> 기술을 독자 개발하였습니다.</p>
                <p style="color:#CBD5E1; margin-bottom:18px;">도로·철도 터널 환기 설비, 상하수도 펌프장, 대형 플랜트에 공급되어 절전 효과와 설비 보호 성능을 입증받았으며, 절연저항측정기능 특허 획득 등 끊임없는 연구개발로 고객사의 원가 절감과 탄소중립에 기여하겠습니다.</p>
                <p style="font-weight:700; color:var(--accent-cyan);">(주)모터메이트 대표이사 오명진</p>
            </div>
            <div class="glass-panel">
                <span class="section-eyebrow">CERTIFICATIONS & PATENTS</span>
                <h2 style="margin:8px 0 18px;">인증 및 특허 현황</h2>
                <div class="product-grid">
                    <c:forEach var="cert" items="${certList}">
                        <div class="product-card" style="text-align:center;">
                            <img src="${pageContext.request.contextPath}${cert.thumbPath}" alt="${cert.title}" style="width:100%; height:200px; object-fit:contain; margin-bottom:12px;">
                            <h3>${cert.title}</h3>
                            <p style="color:var(--text-muted); font-size:0.9rem;">${cert.summary}</p>
                        </div>
                    </c:forEach>
                    <c:if test="${empty certList}">
                        <p style="color:var(--text-muted);">절연저항측정기능 특허 및 주요 인증서 자료는 관리자 콘솔에서 등록 시 자동 연동됩니다.</p>
                    </c:if>
                </div>
            </div>
            <div class="glass-panel">
                <span class="section-eyebrow">LOCATION</span>
                <h2 style="margin:8px 0 14px;">오시는 길</h2>
                <p style="color:#CBD5E1;"><strong>본사 주소:</strong> 경기도 구리시 갈매순환로 166번길 46 금강펜테리움 IX타워 558호, 559호</p>
                <p style="color:#CBD5E1;"><strong>대표전화:</strong> 031-577-8008 &nbsp;|&nbsp; <strong>팩스:</strong> 031-576-0315</p>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>