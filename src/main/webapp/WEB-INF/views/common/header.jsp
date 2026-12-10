<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<header class="gnb">
    <div class="container gnb-inner">
        <a href="${pageContext.request.contextPath}/main" class="logo">
            <span style="background:rgba(248, 250, 252, 0.92); padding:4px 10px; border-radius:8px; box-shadow:0 2px 8px rgba(56, 189, 248, 0.25); display:inline-flex; align-items:center;"><img src="${pageContext.request.contextPath}/assets/img/logo_mtm.png" alt="MTM" style="height:26px; width:auto;"></span>
            <span>MOTORMATE</span>
        </a>
        <ul class="nav-menu">
            <li><a href="${pageContext.request.contextPath}/company" class="${param.active eq 'company' ? 'active' : ''}">회사소개</a></li>
            <li><a href="${pageContext.request.contextPath}/tech" class="${param.active eq 'tech' ? 'active' : ''}">기술개요</a></li>
            <li><a href="${pageContext.request.contextPath}/product?tab=overview" class="${param.active eq 'product' ? 'active' : ''}">제품소개</a></li>
            <li><a href="${pageContext.request.contextPath}/cases" class="${param.active eq 'cases' ? 'active' : ''}">적용사례</a></li>
            <li><a href="${pageContext.request.contextPath}/board?cat=NOTICE" class="${param.active eq 'board' ? 'active' : ''}">자료실/공지</a></li>
            <li><a href="${pageContext.request.contextPath}/inquiry?type=BUY" class="${param.active eq 'inquiry' ? 'active' : ''}">고객상담</a></li>
        </ul>
        <div style="display:flex; gap:8px;">
            <a href="${pageContext.request.contextPath}/inquiry?type=BUY" class="btn btn-primary" style="padding:9px 16px;">구매상담</a>
            <a href="${pageContext.request.contextPath}/inquiry?type=AS" class="btn btn-outline" style="padding:9px 16px;">A/S 접수</a>
        </div>
    </div>
</header>