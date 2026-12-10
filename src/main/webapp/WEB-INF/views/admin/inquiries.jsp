<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>고객상담 관리 - 관리자</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/admin/admin_nav.jsp" />
    <section class="section">
        <div class="container">
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
                <h2>${type eq 'AS' ? '🛠️ A/S 접수 내역 관리' : '💼 구매 · 견적 상담 내역 관리'}</h2>
                <div style="display:flex; gap:8px;">
                    <a href="${pageContext.request.contextPath}/admin/inquiries?type=BUY" class="btn ${type eq 'BUY' ? 'btn-primary' : 'btn-outline'}">구매·견적상담</a>
                    <a href="${pageContext.request.contextPath}/admin/inquiries?type=AS" class="btn ${type eq 'AS' ? 'btn-primary' : 'btn-outline'}">A/S 접수관리</a>
                </div>
            </div>
            <div class="glass-panel">
                <table class="spec-table">
                    <thead><tr><th>회사/현장명</th><th>담당자/연락처</th><th>대상모델</th><th>상세내용</th><th>접수일시</th><th>처리상태</th></tr></thead>
                    <tbody>
                        <c:forEach var="inq" items="${inquiryList}">
                            <tr>
                                <td><strong>${inq.companyName}</strong></td>
                                <td>${inq.contactName}<br><span style="color:var(--accent-cyan);">${inq.phone}</span><br><small style="color:var(--text-muted);">${inq.email}</small></td>
                                <td>${inq.productModel}</td>
                                <td style="white-space:pre-line; font-size:0.9rem;">${inq.message}</td>
                                <td style="font-size:0.85rem; color:var(--text-muted);">${inq.createdAt}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/inquiry/status" method="post">
                                        <input type="hidden" name="type" value="${type}">
                                        <input type="hidden" name="inquiryId" value="${inq.inquiryId}">
                                        <input type="hidden" name="status" value="${inq.status eq 'WAIT' ? 'DONE' : 'WAIT'}">
                                        <button type="submit" class="btn ${inq.status eq 'WAIT' ? 'btn-primary' : 'btn-outline'}" style="padding:6px 12px; font-size:0.82rem;">
                                            ${inq.status eq 'WAIT' ? '완료처리' : '✔ 처리완료'}
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty inquiryList}">
                            <tr><td colspan="6" style="text-align:center; padding:32px; color:var(--text-muted);">접수된 내역이 없습니다.</td></tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
</body>
</html>