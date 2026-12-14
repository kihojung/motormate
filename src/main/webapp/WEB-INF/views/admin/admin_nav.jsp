<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-clean.css?v=20261211">
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<header class="gnb">
    <div class="container gnb-inner">
        <a href="${pageContext.request.contextPath}/admin/inquiries?type=BUY" class="logo"><span>⚙️</span><span>MOTORMATE 관리자</span></a>
        <ul class="nav-menu">
            <li><a href="${pageContext.request.contextPath}/admin/inquiries?type=BUY" class="${activeMenu eq 'inq_buy' ? 'active' : ''}">구매·견적상담</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/inquiries?type=AS" class="${activeMenu eq 'inq_as' ? 'active' : ''}">A/S 접수관리</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products" class="${activeMenu eq 'products' ? 'active' : ''}">제품소개 관리</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/content?grp=MAIN" class="${activeMenu eq 'content' ? 'active' : ''}">컨텐츠 관리</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/boards?cat=NOTICE" class="${activeMenu eq 'boards' ? 'active' : ''}">공지·자료실</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/portfolios?type=CASE" class="${activeMenu eq 'portfolios' ? 'active' : ''}">적용사례·인증</a></li>
        </ul>
        <div style="display:flex; gap:8px;">
            <a href="${pageContext.request.contextPath}/main" target="_blank" class="btn btn-outline" style="padding:8px 14px;">홈페이지</a>
            <a href="${pageContext.request.contextPath}/admin/logout" class="btn btn-primary" style="padding:8px 14px;">로그아웃</a>
        </div>
    </div>
</header>
<script src="${pageContext.request.contextPath}/assets/js/admin-edit.js?v=20261211"></script>