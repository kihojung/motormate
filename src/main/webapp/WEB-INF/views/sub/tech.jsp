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
            <div style="display:flex; flex-direction:column; gap:32px; color:#E2E8F0; line-height:1.8;">

  <!-- 섹션 1: 유도전동기란? -->
  <section style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:14px; padding:28px 30px;">
    <h3 style="margin:0 0 14px; font-size:1.3rem; color:#38BDF8; display:flex; align-items:center; gap:8px;">
      <span style="display:inline-block; width:8px; height:8px; background:#38BDF8; border-radius:2px;"></span>유도전동기란?
    </h3>
    <p style="margin:0 0 16px; color:#CBD5E1; font-size:0.97rem;">
      유도전동기는 3상 교류전원으로 구동 되며, <strong style="color:#F8FAFC;">회전자(Rotor)는 농형(Squirrel Cage)과 권선형(Wound Rotor)</strong>으로 구분되며 산업현장에서는 구조가 견고하고 보수가 용이한 <strong style="color:#7DD3FC;">농형 유도전동기</strong>가 주로 사용됩니다.
    </p>

    
    <div style="background:#ffffff; border-radius:12px; padding:18px; margin:18px 0; text-align:center; box-shadow:0 6px 18px rgba(2,6,23,0.28);">
      <img src="/assets/img/product/tech_motor_structure.png" alt="농형 유도전동기의 구조" style="max-width:100%; height:auto; display:inline-block;">
      <div style="margin-top:8px; font-size:0.86rem; color:#475569; font-weight:600;">&lt;농형 유도전동기의 구조&gt;</div>
    </div>

    <div style="background:rgba(30,41,59,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:18px 20px; margin-bottom:18px;">
      <div style="font-weight:700; color:#F8FAFC; margin-bottom:10px; font-size:1.02rem;">◈ 농형 유도전동기의 구조 및 기동 특성</div>
      <ul style="margin:0; padding-left:20px; color:#CBD5E1; font-size:0.94rem; display:flex; flex-direction:column; gap:8px;">
        <li><strong style="color:#F8FAFC;">고정자(Stator)와 회전자(Rotor):</strong> 고정자 권선에 3상 교류전압을 인가하면 회전자계가 발생하고, 이 회전자계가 회전자 도체를 끊으면서 유도전류가 흘러 회전 토크가 발생합니다.</li>
        <li><strong style="color:#F8FAFC;">기동 시 돌입전류 문제:</strong> 전동기 기동 순간에는 슬립(s=1)이 최대이므로 정격전류의 <strong style="color:#F59E0B;">6~8배에 달하는 높은 기동전류</strong>가 흐르며, 이로 인해 전원 전압강하, 주변 기기 오동작, 기계적 충격(수격현상·벨트 슬립 등)이 유발됩니다.</li>
      </ul>
    </div>

    <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(260px, 1fr)); gap:14px;">
      <div style="background:rgba(15,23,42,0.6); border:1px solid rgba(148,163,184,0.16); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#7DD3FC; margin-bottom:6px;">• 전전압기동 (직입기동)</div>
        <div style="font-size:0.91rem; color:#CBD5E1;">전동기에 정격전압을 직접 인가하여 기동하는 방식으로 설비비는 저렴하나, 정격전류의 600~800%에 이르는 과대한 기동전류와 강한 기계적 충격이 발생합니다.</div>
      </div>
      <div style="background:rgba(15,23,42,0.6); border:1px solid rgba(148,163,184,0.16); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#7DD3FC; margin-bottom:6px;">• Y-△ 기동</div>
        <div style="font-size:0.91rem; color:#CBD5E1;">기동 시 고정자 권선을 Y결선으로 연결해 기동전류를 1/3로 줄인 뒤 운전 시 △결선으로 전환합니다. 절환 순간 큰 서지 전류와 기계적 충격이 발생하며 6가닥 배선이 필요합니다.</div>
      </div>
      <div style="background:rgba(15,23,42,0.6); border:1px solid rgba(148,163,184,0.16); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#7DD3FC; margin-bottom:6px;">• 리액터 기동</div>
        <div style="font-size:0.91rem; color:#CBD5E1;">전원 측에 직렬로 리액터를 삽입하여 인가전압을 강하시켜 기동한 후 단락시키는 방식입니다. 부피가 크고 기동 토크가 전압의 제곱에 비례해 감소하며 무단계 제어가 어렵습니다.</div>
      </div>
      <div style="background:rgba(15,23,42,0.6); border:1px solid rgba(148,163,184,0.16); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#7DD3FC; margin-bottom:6px;">• 인버터 (VVVF)</div>
        <div style="font-size:0.91rem; color:#CBD5E1;">전압과 주파수를 동시에 제어하여 폭넓은 속도제어가 가능하나, 초기 도입비용이 높고 고조파 발생 및 설치 공간·발열 관리 부담이 큽니다.</div>
      </div>
    </div>
  </section>

  <!-- 섹션 2: SOFT STARTER란? -->
  <section style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:14px; padding:28px 30px;">
    <h3 style="margin:0 0 14px; font-size:1.3rem; color:#38BDF8; display:flex; align-items:center; gap:8px;">
      <span style="display:inline-block; width:8px; height:8px; background:#38BDF8; border-radius:2px;"></span>SOFT STARTER란?
    </h3>

    <div style="margin-bottom:14px;">
      <div style="font-weight:700; color:#F8FAFC; margin-bottom:8px; font-size:1.05rem;">◈ 개요 및 구성 원리</div>
      <p style="margin:0; color:#CBD5E1; font-size:0.96rem;">
        <strong style="color:#F8FAFC;">SOFT STARTER</strong>는 역병렬로 접속된 전력용 반도체 소자(<strong style="color:#7DD3FC;">SCR / Thyristor</strong>)의 점호각(Turn-On Time)을 위상제어하여 전동기에 인가되는 전압을 0V에서 정격전압까지 연속적으로 서서히 상승·하강시키는 전자식 기동·정지 및 보호 제어장치입니다. 과부하·결상·역상·구속·지락 보호 및 경부하 절전(MIPC) 기능을 함께 제공합니다.
      </p>
    </div>

    
<div style="background:#ffffff; border-radius:12px; padding:22px 16px; margin:18px 0; text-align:center; box-shadow:0 6px 18px rgba(2,6,23,0.28);">
  <svg viewBox="0 0 760 220" style="max-width:720px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
    <!-- 좌측: 3상 역병렬 SCR 블록 -->
    <text x="145" y="22" font-size="13" font-weight="bold" fill="#1e293b" text-anchor="middle">역병렬 SCR 주회로</text>
    <rect x="40" y="38" width="210" height="145" rx="8" fill="#f8fafc" stroke="#94a3b8" stroke-width="1.5"/>
    <!-- R, S, T 입력선 -->
    <line x1="85" y1="26" x2="85" y2="196" stroke="#0f172a" stroke-width="2"/>
    <line x1="145" y1="26" x2="145" y2="196" stroke="#0f172a" stroke-width="2"/>
    <line x1="205" y1="26" x2="205" y2="196" stroke="#0f172a" stroke-width="2"/>
    <text x="85" y="20" font-size="11" font-weight="bold" fill="#2563eb" text-anchor="middle">R (U)</text>
    <text x="145" y="20" font-size="11" font-weight="bold" fill="#2563eb" text-anchor="middle">S (V)</text>
    <text x="205" y="20" font-size="11" font-weight="bold" fill="#2563eb" text-anchor="middle">T (W)</text>
    <!-- 각 상 SCR 심볼 박스 -->
    <g transform="translate(65,75)">
      <rect width="40" height="68" rx="4" fill="#eff6ff" stroke="#2563eb" stroke-width="1.5"/>
      <polygon points="10,18 22,18 16,32" fill="#2563eb"/>
      <line x1="10" y1="32" x2="22" y2="32" stroke="#2563eb" stroke-width="2"/>
      <polygon points="20,50 32,50 26,36" fill="#0284c7"/>
      <line x1="20" y1="36" x2="32" y2="36" stroke="#0284c7" stroke-width="2"/>
    </g>
    <g transform="translate(125,75)">
      <rect width="40" height="68" rx="4" fill="#eff6ff" stroke="#2563eb" stroke-width="1.5"/>
      <polygon points="10,18 22,18 16,32" fill="#2563eb"/>
      <line x1="10" y1="32" x2="22" y2="32" stroke="#2563eb" stroke-width="2"/>
      <polygon points="20,50 32,50 26,36" fill="#0284c7"/>
      <line x1="20" y1="36" x2="32" y2="36" stroke="#0284c7" stroke-width="2"/>
    </g>
    <g transform="translate(185,75)">
      <rect width="40" height="68" rx="4" fill="#eff6ff" stroke="#2563eb" stroke-width="1.5"/>
      <polygon points="10,18 22,18 16,32" fill="#2563eb"/>
      <line x1="10" y1="32" x2="22" y2="32" stroke="#2563eb" stroke-width="2"/>
      <polygon points="20,50 32,50 26,36" fill="#0284c7"/>
      <line x1="20" y1="36" x2="32" y2="36" stroke="#0284c7" stroke-width="2"/>
    </g>
    <text x="145" y="212" font-size="11" font-weight="bold" fill="#334155" text-anchor="middle">전동기 (Motor) 출력</text>

    <!-- 우측: 입력전압 / 게이트 펄스 / 출력전압 위상제어 파형 -->
    <text x="515" y="22" font-size="13" font-weight="bold" fill="#1e293b" text-anchor="middle">SCR 점호각 위상제어 파형</text>
    <!-- 1. 입력전압 -->
    <text x="335" y="55" font-size="11" font-weight="bold" fill="#334155" text-anchor="end">입력전압</text>
    <line x1="345" y1="52" x2="710" y2="52" stroke="#cbd5e1" stroke-width="1"/>
    <path d="M355,52 Q400,12 445,52 T535,52 T625,52" fill="none" stroke="#475569" stroke-width="2"/>

    <!-- 2. 게이트 펄스 -->
    <text x="335" y="112" font-size="11" font-weight="bold" fill="#2563eb" text-anchor="end">점호 펄스</text>
    <line x1="345" y1="115" x2="710" y2="115" stroke="#cbd5e1" stroke-width="1"/>
    <polyline points="355,115 390,115 390,92 400,92 400,115 480,115 480,92 490,92 490,115 570,115 570,92 580,92 580,115" fill="none" stroke="#2563eb" stroke-width="2"/>

    <!-- 3. 출력전압 -->
    <text x="335" y="172" font-size="11" font-weight="bold" fill="#0284c7" text-anchor="end">출력전압</text>
    <line x1="345" y1="170" x2="710" y2="170" stroke="#cbd5e1" stroke-width="1"/>
    <path d="M355,170 L390,170 L390,145 Q418,128 445,170 L480,170 L480,195 Q508,212 535,170 L570,170 L570,145 Q598,128 625,170" fill="rgba(2,132,199,0.18)" stroke="#0284c7" stroke-width="2.2"/>
  </svg>
  <div style="margin-top:6px; font-size:0.86rem; color:#475569; font-weight:600;">&lt;소프트스타터 구성 및 원리&gt;</div>
</div>


    <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(280px, 1fr)); gap:16px; margin-bottom:26px;">
      <div style="background:rgba(30,58,138,0.25); border:1px solid rgba(56,189,248,0.3); border-radius:10px; padding:18px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:10px; font-size:1.02rem;">✔ 장점</div>
        <ul style="margin:0; padding-left:18px; color:#E2E8F0; font-size:0.92rem; display:flex; flex-direction:column; gap:6px;">
          <li>기동전류 및 기동토크를 부하 특성에 맞게 무단 연속 제어 가능</li>
          <li>기계적 충격이 없어 동력전달장치(벨트, 기어, 펌프 배관) 수명 연장</li>
          <li>수격현상(Water Hammering) 방지(Soft Stop 기능)</li>
          <li>전자식 모터 보호계전기 기능 내장(과전류, 결상, 역상, 구속 등)</li>
          <li>컴팩트한 외형으로 배전반 공간 절약 및 유지보수 용이</li>
        </ul>
      </div>
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.2); border-radius:10px; padding:18px;">
        <div style="font-weight:700; color:#F59E0B; margin-bottom:10px; font-size:1.02rem;">✔ 단점 및 유의사항</div>
        <ul style="margin:0; padding-left:18px; color:#CBD5E1; font-size:0.92rem; display:flex; flex-direction:column; gap:6px;">
          <li>주파수 변환 기능이 없으므로 연속적인 정속도 가변 운전에는 부적합</li>
          <li>기동 중 SCR 도통 손실로 인한 발열 발생 (Bypass 마그네트 병용 시 해소)</li>
        </ul>
      </div>
    </div>

    <div style="font-weight:700; color:#F8FAFC; margin-bottom:14px; font-size:1.05rem;">◈ 주요 기동 및 정지 방식 (6 Modes) 및 동작 파형</div>
    <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(270px, 1fr)); gap:16px;">
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:6px;">1. Soft Start (전압 램프 기동)</div>
        <div style="font-size:0.89rem; color:#CBD5E1; min-height:48px;">설정한 초기전압에서 정격전압까지 설정 시간 동안 직선적으로 서서히 전압을 상승시켜 부드럽게 가속합니다.</div>
        
    <div style="margin-top:10px; background:#ffffff; border-radius:8px; padding:10px 12px; text-align:center;">
      <svg viewBox="0 0 260 115" style="max-width:240px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
        <line x1="32" y1="92" x2="238" y2="92" stroke="#334155" stroke-width="1.5"/>
        <polygon points="238,89 245,92 238,95" fill="#334155"/>
        <line x1="32" y1="92" x2="32" y2="14" stroke="#334155" stroke-width="1.5"/>
        <polygon points="29,14 32,7 35,14" fill="#334155"/>
        <text x="20" y="18" font-size="11" font-weight="bold" fill="#1e293b">V</text>
        <text x="22" y="104" font-size="10" fill="#475569">0</text>
        <text x="225" y="106" font-size="10" fill="#475569">t(sec)</text>
        <path d="M32,92 L32,68 L145,28 L145,92 Z" fill="rgba(37,99,235,0.14)" stroke="none"/>
        <path d="M32,68 L145,28 L225,28" fill="none" stroke="#2563eb" stroke-width="2.4"/>
        <line x1="145" y1="28" x2="145" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><text x="88" y="84" font-size="10" font-weight="bold" fill="#1d4ed8" text-anchor="middle">SOFT</text>
      </svg>
    </div>
      </div>
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:6px;">2. Slow Start (저속 정전압 유지 기동)</div>
        <div style="font-size:0.89rem; color:#CBD5E1; min-height:48px;">기동 초기 일정 시간 동안 낮은 전압을 유지해 부하의 유격이나 관성을 안정화한 뒤 정격전압까지 가속합니다.</div>
        
    <div style="margin-top:10px; background:#ffffff; border-radius:8px; padding:10px 12px; text-align:center;">
      <svg viewBox="0 0 260 115" style="max-width:240px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
        <line x1="32" y1="92" x2="238" y2="92" stroke="#334155" stroke-width="1.5"/>
        <polygon points="238,89 245,92 238,95" fill="#334155"/>
        <line x1="32" y1="92" x2="32" y2="14" stroke="#334155" stroke-width="1.5"/>
        <polygon points="29,14 32,7 35,14" fill="#334155"/>
        <text x="20" y="18" font-size="11" font-weight="bold" fill="#1e293b">V</text>
        <text x="22" y="104" font-size="10" fill="#475569">0</text>
        <text x="225" y="106" font-size="10" fill="#475569">t(sec)</text>
        <path d="M32,92 L32,72 L85,72 L85,62 L155,28 L155,92 Z" fill="rgba(37,99,235,0.14)" stroke="none"/>
        <path d="M32,72 L85,72 L85,62 L155,28 L225,28" fill="none" stroke="#2563eb" stroke-width="2.4"/>
        <line x1="85" y1="62" x2="85" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><line x1="155" y1="28" x2="155" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><text x="58" y="86" font-size="9" font-weight="bold" fill="#475569" text-anchor="middle">SLOW</text><text x="120" y="86" font-size="9" font-weight="bold" fill="#1d4ed8" text-anchor="middle">SOFT</text>
      </svg>
    </div>
      </div>
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:6px;">3. Kick Start (초기 펄스 기동)</div>
        <div style="font-size:0.89rem; color:#CBD5E1; min-height:48px;">정지 마찰력이 큰 고관성 부하 기동 시 초기 0.1~2초간 높은 전압 펄스를 인가해 회전시킨 후 Soft Start로 전환합니다.</div>
        
    <div style="margin-top:10px; background:#ffffff; border-radius:8px; padding:10px 12px; text-align:center;">
      <svg viewBox="0 0 260 115" style="max-width:240px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
        <line x1="32" y1="92" x2="238" y2="92" stroke="#334155" stroke-width="1.5"/>
        <polygon points="238,89 245,92 238,95" fill="#334155"/>
        <line x1="32" y1="92" x2="32" y2="14" stroke="#334155" stroke-width="1.5"/>
        <polygon points="29,14 32,7 35,14" fill="#334155"/>
        <text x="20" y="18" font-size="11" font-weight="bold" fill="#1e293b">V</text>
        <text x="22" y="104" font-size="10" fill="#475569">0</text>
        <text x="225" y="106" font-size="10" fill="#475569">t(sec)</text>
        <path d="M32,92 L32,32 Q48,22 62,72 L155,28 L155,92 Z" fill="rgba(37,99,235,0.14)" stroke="none"/>
        <path d="M32,32 Q48,22 62,72 L155,28 L225,28" fill="none" stroke="#2563eb" stroke-width="2.4"/>
        <line x1="62" y1="72" x2="62" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><line x1="155" y1="28" x2="155" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><text x="47" y="86" font-size="9" font-weight="bold" fill="#dc2626" text-anchor="middle">KICK</text><text x="110" y="86" font-size="9" font-weight="bold" fill="#1d4ed8" text-anchor="middle">SOFT</text>
      </svg>
    </div>
      </div>
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:6px;">4. Current Limit Start (전류제한 기동)</div>
        <div style="font-size:0.89rem; color:#CBD5E1; min-height:48px;">전원 용량이 제한적인 현장에서 기동전류가 설정된 상한치를 초과하지 않도록 전압을 자동 조절하며 가속합니다.</div>
        
    <div style="margin-top:10px; background:#ffffff; border-radius:8px; padding:10px 12px; text-align:center;">
      <svg viewBox="0 0 260 115" style="max-width:240px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
        <line x1="32" y1="92" x2="238" y2="92" stroke="#334155" stroke-width="1.5"/>
        <polygon points="238,89 245,92 238,95" fill="#334155"/>
        <line x1="32" y1="92" x2="32" y2="14" stroke="#334155" stroke-width="1.5"/>
        <polygon points="29,14 32,7 35,14" fill="#334155"/>
        <text x="20" y="18" font-size="11" font-weight="bold" fill="#1e293b">I</text>
        <text x="22" y="104" font-size="10" fill="#475569">0</text>
        <text x="225" y="106" font-size="10" fill="#475569">t(sec)</text>
        <path d="M32,92 Q45,35 72,35 L135,35 Q155,35 168,72 L222,72 L222,92 Z" fill="rgba(37,99,235,0.14)" stroke="none"/>
        <path d="M32,92 Q45,35 72,35 L135,35 Q155,35 168,72 L222,72" fill="none" stroke="#2563eb" stroke-width="2.4"/>
        <line x1="32" y1="35" x2="165" y2="35" stroke="#dc2626" stroke-dasharray="3,3"/><text x="188" y="32" font-size="9" font-weight="bold" fill="#dc2626" text-anchor="middle">전류제한설정</text>
      </svg>
    </div>
      </div>
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:6px;">5. Soft Stop (전압 램프 감속 정지)</div>
        <div style="font-size:0.89rem; color:#CBD5E1; min-height:48px;">정지 신호 입력 시 설정 시간에 걸쳐 전압을 서서히 낮춰 펌프 배관의 수격현상(Water Hammering)을 방지합니다.</div>
        
    <div style="margin-top:10px; background:#ffffff; border-radius:8px; padding:10px 12px; text-align:center;">
      <svg viewBox="0 0 260 115" style="max-width:240px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
        <line x1="32" y1="92" x2="238" y2="92" stroke="#334155" stroke-width="1.5"/>
        <polygon points="238,89 245,92 238,95" fill="#334155"/>
        <line x1="32" y1="92" x2="32" y2="14" stroke="#334155" stroke-width="1.5"/>
        <polygon points="29,14 32,7 35,14" fill="#334155"/>
        <text x="20" y="18" font-size="11" font-weight="bold" fill="#1e293b">V</text>
        <text x="22" y="104" font-size="10" fill="#475569">0</text>
        <text x="225" y="106" font-size="10" fill="#475569">t(sec)</text>
        <path d="M65,92 L65,28 L165,68 L165,92 Z" fill="rgba(37,99,235,0.14)" stroke="none"/>
        <path d="M32,28 L65,28 L165,68 L165,92" fill="none" stroke="#2563eb" stroke-width="2.4"/>
        <line x1="65" y1="28" x2="65" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><text x="115" y="84" font-size="10" font-weight="bold" fill="#1d4ed8" text-anchor="middle">SOFT</text>
      </svg>
    </div>
      </div>
      <div style="background:rgba(15,23,42,0.65); border:1px solid rgba(148,163,184,0.18); border-radius:10px; padding:16px;">
        <div style="font-weight:700; color:#38BDF8; margin-bottom:6px;">6. Slow Stop (저전압 감속 후 정지)</div>
        <div style="font-size:0.89rem; color:#CBD5E1; min-height:48px;">정지 시 전압을 일정 수준으로 낮춰 감속 구간을 유지한 뒤 최종 차단하여 급정지 충격을 막아줍니다.</div>
        
    <div style="margin-top:10px; background:#ffffff; border-radius:8px; padding:10px 12px; text-align:center;">
      <svg viewBox="0 0 260 115" style="max-width:240px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
        <line x1="32" y1="92" x2="238" y2="92" stroke="#334155" stroke-width="1.5"/>
        <polygon points="238,89 245,92 238,95" fill="#334155"/>
        <line x1="32" y1="92" x2="32" y2="14" stroke="#334155" stroke-width="1.5"/>
        <polygon points="29,14 32,7 35,14" fill="#334155"/>
        <text x="20" y="18" font-size="11" font-weight="bold" fill="#1e293b">V</text>
        <text x="22" y="104" font-size="10" fill="#475569">0</text>
        <text x="225" y="106" font-size="10" fill="#475569">t(sec)</text>
        <path d="M62,92 L62,64 L125,64 L175,80 L175,92 Z" fill="rgba(37,99,235,0.14)" stroke="none"/>
        <path d="M32,28 L62,28 L62,64 L125,64 L175,80 L175,92" fill="none" stroke="#2563eb" stroke-width="2.4"/>
        <line x1="62" y1="28" x2="62" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><line x1="125" y1="64" x2="125" y2="92" stroke="#94a3b8" stroke-dasharray="3,3"/><text x="93" y="85" font-size="9" font-weight="bold" fill="#475569" text-anchor="middle">SLOW</text><text x="150" y="87" font-size="9" font-weight="bold" fill="#1d4ed8" text-anchor="middle">SOFT</text>
      </svg>
    </div>
      </div>
    </div>
  </section>

  <!-- 섹션 3: 유도전동기의 기동방식 비교표 -->
  <section style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:14px; padding:28px 30px;">
    <h3 style="margin:0 0 16px; font-size:1.3rem; color:#38BDF8; display:flex; align-items:center; gap:8px;">
      <span style="display:inline-block; width:8px; height:8px; background:#38BDF8; border-radius:2px;"></span>유도전동기의 기동방식 비교
    </h3>

    
<div style="background:#ffffff; border-radius:12px; padding:18px 12px; margin-bottom:20px; text-align:center; box-shadow:0 6px 18px rgba(2,6,23,0.28);">
  <svg viewBox="0 0 780 175" style="max-width:760px; width:100%; height:auto; font-family:'Malgun Gothic',sans-serif;">
    <!-- 1. 직입 기동 -->
    <g transform="translate(20,10)">
      <text x="75" y="15" font-size="12" font-weight="bold" fill="#1e293b" text-anchor="middle">① 직입 기동</text>
      <line x1="45" y1="30" x2="45" y2="112" stroke="#334155" stroke-width="1.6"/>
      <line x1="75" y1="30" x2="75" y2="112" stroke="#334155" stroke-width="1.6"/>
      <line x1="105" y1="30" x2="105" y2="112" stroke="#334155" stroke-width="1.6"/>
      <rect x="35" y="55" width="80" height="24" rx="3" fill="#eff6ff" stroke="#2563eb" stroke-width="1.5"/>
      <text x="75" y="71" font-size="10" font-weight="bold" fill="#1d4ed8" text-anchor="middle">MC</text>
      <circle cx="75" cy="130" r="18" fill="#f8fafc" stroke="#0f172a" stroke-width="1.8"/>
      <text x="75" y="134" font-size="11" font-weight="bold" fill="#0f172a" text-anchor="middle">IM</text>
    </g>
    <!-- 2. Y-Δ 기동 -->
    <g transform="translate(205,10)">
      <text x="85" y="15" font-size="12" font-weight="bold" fill="#1e293b" text-anchor="middle">② Y-△ 기동</text>
      <line x1="45" y1="30" x2="45" y2="115" stroke="#334155" stroke-width="1.5"/>
      <line x1="75" y1="30" x2="75" y2="115" stroke="#334155" stroke-width="1.5"/>
      <line x1="105" y1="30" x2="105" y2="115" stroke="#334155" stroke-width="1.5"/>
      <rect x="36" y="48" width="78" height="20" rx="3" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
      <text x="75" y="62" font-size="9.5" font-weight="bold" fill="#1d4ed8" text-anchor="middle">MC1 (Main)</text>
      <rect x="122" y="48" width="46" height="20" rx="3" fill="#fef3c7" stroke="#d97706" stroke-width="1.3"/>
      <text x="145" y="62" font-size="9" font-weight="bold" fill="#b45309" text-anchor="middle">MC-△</text>
      <rect x="122" y="78" width="46" height="20" rx="3" fill="#e0f2fe" stroke="#0284c7" stroke-width="1.3"/>
      <text x="145" y="92" font-size="9" font-weight="bold" fill="#0369a1" text-anchor="middle">MC-Y</text>
      <line x1="105" y1="88" x2="122" y2="88" stroke="#334155" stroke-width="1.3"/>
      <circle cx="75" cy="130" r="18" fill="#f8fafc" stroke="#0f172a" stroke-width="1.8"/>
      <text x="75" y="134" font-size="11" font-weight="bold" fill="#0f172a" text-anchor="middle">IM</text>
    </g>
    <!-- 3. 리액터 기동 -->
    <g transform="translate(405,10)">
      <text x="80" y="15" font-size="12" font-weight="bold" fill="#1e293b" text-anchor="middle">③ 리액터 기동</text>
      <line x1="45" y1="30" x2="45" y2="112" stroke="#334155" stroke-width="1.5"/>
      <line x1="75" y1="30" x2="75" y2="112" stroke="#334155" stroke-width="1.5"/>
      <line x1="105" y1="30" x2="105" y2="112" stroke="#334155" stroke-width="1.5"/>
      <rect x="35" y="44" width="80" height="18" rx="3" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
      <text x="75" y="57" font-size="9.5" font-weight="bold" fill="#1d4ed8" text-anchor="middle">MC1</text>
      <rect x="35" y="74" width="80" height="22" rx="3" fill="#f1f5f9" stroke="#475569" stroke-width="1.4"/>
      <text x="75" y="89" font-size="9.5" font-weight="bold" fill="#334155" text-anchor="middle">기동 리액터</text>
      <rect x="122" y="74" width="42" height="22" rx="3" fill="#e0f2fe" stroke="#0284c7" stroke-width="1.3"/>
      <text x="143" y="89" font-size="9" font-weight="bold" fill="#0369a1" text-anchor="middle">MC2</text>
      <circle cx="75" cy="130" r="18" fill="#f8fafc" stroke="#0f172a" stroke-width="1.8"/>
      <text x="75" y="134" font-size="11" font-weight="bold" fill="#0f172a" text-anchor="middle">IM</text>
    </g>
    <!-- 4. 소프트 스타터 -->
    <g transform="translate(595,10)">
      <text x="80" y="15" font-size="12" font-weight="bold" fill="#0284c7" text-anchor="middle">④ 소프트 스타터</text>
      <line x1="50" y1="30" x2="50" y2="112" stroke="#334155" stroke-width="1.6"/>
      <line x1="80" y1="30" x2="80" y2="112" stroke="#334155" stroke-width="1.6"/>
      <line x1="110" y1="30" x2="110" y2="112" stroke="#334155" stroke-width="1.6"/>
      <rect x="32" y="50" width="96" height="44" rx="6" fill="#0284c7" stroke="#0369a1" stroke-width="1.6"/>
      <text x="80" y="70" font-size="10" font-weight="bold" fill="#ffffff" text-anchor="middle">MOTORMATE</text>
      <text x="80" y="84" font-size="8.5" fill="#e0f2fe" text-anchor="middle">SCR 위상제어</text>
      <circle cx="80" cy="130" r="18" fill="#f8fafc" stroke="#0284c7" stroke-width="2"/>
      <text x="80" y="134" font-size="11" font-weight="bold" fill="#0369a1" text-anchor="middle">IM</text>
    </g>
  </svg>
  <div style="margin-top:6px; font-size:0.86rem; color:#475569; font-weight:600;">&lt;기동방식별 주회로 구성 비교&gt;</div>
</div>


    <div style="overflow-x:auto; border-radius:10px; border:1px solid rgba(148,163,184,0.22);">
      <table class="spec-table" style="width:100%; border-collapse:collapse; text-align:center; font-size:0.91rem; min-width:680px;">
        <thead>
          <tr style="background:rgba(30,58,138,0.5); color:#F8FAFC;">
            <th rowspan="2" style="padding:12px 10px; border:1px solid rgba(148,163,184,0.22); width:16%;">구분</th>
            <th colspan="4" style="padding:10px; border:1px solid rgba(148,163,184,0.22);">기동방식</th>
          </tr>
          <tr style="background:rgba(30,58,138,0.35); color:#E2E8F0;">
            <th style="padding:10px 8px; border:1px solid rgba(148,163,184,0.22); width:21%;">직입 기동</th>
            <th style="padding:10px 8px; border:1px solid rgba(148,163,184,0.22); width:21%;">Y-△ 기동</th>
            <th style="padding:10px 8px; border:1px solid rgba(148,163,184,0.22); width:21%;">리액터 기동</th>
            <th style="padding:10px 8px; border:1px solid rgba(148,163,184,0.22); width:21%; color:#38BDF8; background:rgba(56,189,248,0.12);">소프트 스타터 (MOTORMATE)</th>
          </tr>
        </thead>
        <tbody style="color:#E2E8F0;">
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">특징</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">정격전압을 직접 인가하여 기동하는 기본 방식</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">Y결선으로 기동 후 타이머로 △결선 절환</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">직렬 리액터로 감압 기동 후 마그네트로 단락</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#F8FAFC; font-weight:600;">SCR 위상제어로 전압을 연속 가변하여 무충격 기동·정지</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">기동전류</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">정격의 600~800%</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">직입의 1/3 (절환 시 돌입전류 재발생)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">정격의 300~450%</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#7DD3FC; font-weight:600;">정격의 150~400% (임의 설정 가능)</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">기동토크</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">정격의 150~200%</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">직입의 1/3 (고정)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">전압비의 제곱에 비례 (탭 고정)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#7DD3FC; font-weight:600;">부하에 맞게 무단 조절 가능</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">기동충격</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">매우 큼</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">Y→△ 절환 순간 큰 충격 발생</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">단락 순간 충격 발생</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#7DD3FC; font-weight:600;">없음 (연속 무접점 가속)</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">정지제어 (Soft Stop)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">불가능 (관성 정지)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">불가능 (관성 정지)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">불가능 (관성 정지)</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#7DD3FC; font-weight:600;">가능 (수격현상 완벽 방지)</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">배선 및 외형</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">3선식 / 소형</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">6선식 / 전자접촉기 3개 필요</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">3선식 / 리액터 설치 공간 큼</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#7DD3FC; font-weight:600;">3선식 / 일체형 컴팩트 구조</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">모터 보호기능</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">별도 EOCR 필요</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">별도 EOCR 필요</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">별도 EOCR 필요</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#7DD3FC; font-weight:600;">과전류·결상·역상·구속 보호 기본 내장</td>
          </tr>
          <tr>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); font-weight:700; background:rgba(15,23,42,0.4);">적용 분야</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">소용량 일반 부하</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">무부하·경부하 기동 설비</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18);">대용량 팬·블로워</td>
            <td style="padding:10px 8px; border:1px solid rgba(148,163,184,0.18); background:rgba(56,189,248,0.06); color:#F8FAFC; font-weight:600;">펌프, 팬, 압축기, 컨베이어, 파쇄기 등 전 산업설비</td>
          </tr>
        </tbody>
      </table>
    </div>
  </section>

</div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>