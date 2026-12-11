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
      <div style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:12px; padding:24px 28px; margin-bottom:28px; line-height:1.85; color:#E2E8F0; font-size:0.97rem;">
        <p style="font-size:1.12rem; font-weight:700; color:#F8FAFC; margin:0 0 14px;">
          (주)모터메이트는 국내 <span style="color:#38BDF8;">전자식 SOFT STARTER의 선도자적인 역할</span>을 충실히 해오고 있습니다.
        </p>
        <p style="margin:0 0 12px;">
          지난 1987년 11월 미 CCI사의 MOTOR 제어장치인 <strong style="color:#7DD3FC;">『POWER COMMANDER』</strong> 을 OEM방식으로 미·일 중심의 수출을 시작으로 이 땅에 MOTOR SOFT STARTER시장의 문을 열었으며, 1990년 7월 <strong style="color:#7DD3FC;">『MOTORMATE』</strong> 로 상표 등록하여 본격적인 국내 시판에 나섰습니다.
        </p>
        <p style="margin:0 0 12px;">
          1992년 6월 국내 최초로 Q마크를 획득했으며, <strong style="color:#7DD3FC;">『93에너지 절약 기술 개발 사업』</strong> 의 일환으로 채택된 과제인 <strong style="color:#7DD3FC;">『유도전동기 최적 효율 운전을 위한 교류 전압제어 장치의 개발』</strong> 을 산학협동(광운대, 단국대 전력전자연구팀)으로 수행하여 마침내 세계최초로 MIPC 방식의 MOTOR고효율 제어장치를 개발했습니다.
        </p>
        <p style="margin:0; color:#CBD5E1;">
          MOTORMATE와 함께 귀사의 MOTOR가 최적의 상태로 운전되어 생산성 향상의 극대화를 가져오길 기원하며 아낌없는 지도 편달을 부탁드립니다.
        </p>
      </div>
      <div style="background:rgba(15,23,42,0.45); border:1px solid rgba(148,163,184,0.2); border-radius:12px; padding:22px 24px;">
        <h3 style="margin:0 0 16px; text-align:center; font-size:1.2rem; color:#38BDF8; letter-spacing:0.06em;">주요연혁</h3>
        <div style="border-top:2px solid rgba(56,189,248,0.4);">
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">2023. 02.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">사업장이전 구리시 갈매동</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">2013. 08.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">연구개발전담부서 설립</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">2008. 07.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">상품명으로 사업자 변경 “주식회사 모터메이트”</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">2008. 06.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">사업장 이전 남양주시 와부읍 덕소리</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">2000. 11.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">2000 서울국제종합전기기기전 출품(주최 : 산업자원부, 후원 : 한국전력공사)</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">2000. 04.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">정부조달 우수제품 전시회(주최 : 조달청) / 일본특허획득</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1999. 09.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">‘99에너지 전시회 출품 (주최 : 산업자원부, 후원 : 에너지 관리공단)</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1998. 06.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">기계류 우수품질 인증서 (EM마크) 획득</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1998. 05.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">국내특허 획득</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1997. 11.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">미국특허 획득</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1997. 04.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">신기술인증서(KT마크) 획득</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1994. 11.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">MOTORMATE 기술개발 완료 / 국내 최초 Digital 제어기 국산화 성공</span></div>
          <div style="display:flex; align-items:baseline; gap:20px; padding:13px 16px; border-bottom:1px solid rgba(148,163,184,0.16);"><span style="min-width:92px; font-weight:700; color:#38BDF8; font-size:0.96rem;">1993. 08.</span><span style="color:#F1F5F9; font-size:0.96rem; line-height:1.6;">MOTORMATE 통상산업부 “에너지절약 기술개발 사업과제”로 선정</span></div>
        </div>
      </div>
    </c:when>
    <c:when test="${sec eq 'cert'}">
      <div class="content-card" style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:14px; padding:28px;">
        <h3 style="margin:0 0 16px; color:#38BDF8;">주요 인증 및 특허 · 포상 현황</h3>
        <ul style="color:#E2E8F0; line-height:2.0; padding-left:20px;">
          <li>1992. 06. 국내 최초 Q마크 획득</li>
          <li>1997. 04. 신기술인증서 (KT마크) 획득</li>
          <li>1997. 11. 미국 특허 획득</li>
          <li>1998. 05. 국내 특허 획득</li>
          <li>1998. 06. 기계류 우수품질 인증서 (EM마크) 획득</li>
          <li>2000. 04. 일본 특허 획득 및 정부조달 우수제품 선정</li>
          <li>2013. 08. 기업부설 연구개발전담부서 설립 인정</li>
        </ul>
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
      <div class="content-card" style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:14px; padding:32px 34px;">
        <div style="margin-bottom:28px; padding-bottom:20px; border-bottom:1px solid rgba(148,163,184,0.18);">
          <div style="font-size:1.55rem; font-weight:800; color:#F59E0B; letter-spacing:-0.02em; margin-bottom:6px;">
            모터의 새로운 동반자,
          </div>
          <div style="font-size:1.25rem; font-weight:700; color:#F8FAFC; line-height:1.5;">
            <span style="color:#38BDF8;">유연기동 및 정지, 효율개선, 모터보호의</span> 새로운 장을 열겠습니다.
          </div>
        </div>

        <div style="display:flex; flex-wrap:wrap; gap:32px; align-items:center; justify-content:space-between;">
          <div style="flex:1 1 420px; font-size:0.98rem; color:#CBD5E1; line-height:1.85;">
            <p style="margin:0 0 18px;">
              (주)모터메이트는 산업용 유도전동기에 안전하고 편리한 운전환경을 제공하는 <strong style="color:#F8FAFC;">MOTORMATE</strong>를 생산/공급해 왔으며, 앞으로도 고객의 요구에 부응하여 설계, 시공에서부터 유지, 보수에 이르기까지 종합적인 전동기 운영 솔루션을 제공해 드리겠습니다.
            </p>
            <p style="margin:0 0 18px;">
              세계의 산업구조는 보호 장벽 없는 적자생존의 무한경쟁 속에 직면하고 있습니다. 이러한 세계정세 속에서 생존을 위한 유일한 길은 회사 경쟁력 제고와 신기술 확보에 있다고 할 것입니다. 이에 우리 회사는 세계 유수의 기업들과 경쟁해야 발전할 수 있다는 정신으로 신기술 개발과 품질향상을 위해 끊임없이 노력하고 있습니다.
            </p>
            <p style="margin:0 0 18px;">
              모터의 완벽한 기동과 정지 그리고 보호를 위해 연구개발 및 품질보증에 최선을 다할 것을 약속드리며 앞으로도 지속적인 성원과 관심을 부탁드리겠습니다.
            </p>
            <p style="margin:0;">감사합니다.</p>
          </div>

          <div style="flex:0 0 340px; max-width:100%; background:#ffffff; border-radius:14px; padding:16px; display:flex; align-items:center; justify-content:center; box-shadow:0 10px 25px rgba(2,6,23,0.35);">
            <img src="/assets/img/company/sub1_1_globe.png" alt="모터메이트 글로벌 전동기 제어 네트워크" style="max-width:100%; height:auto; display:block;">
          </div>
        </div>

        <div style="margin-top:34px; padding-top:20px; border-top:1px solid rgba(148,163,184,0.16); text-align:center; font-size:1.12rem; font-weight:700; color:#F8FAFC; letter-spacing:0.04em;">
          (주)모터메이트 임직원 일동
        </div>
      </div>
    </c:otherwise>
  </c:choose>
</div>
<%@ include file="/WEB-INF/views/common/footer.jsp" %>
