<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html lang="ko">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>관리자 대시보드 - (주)모터메이트</title>

    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-clean.css?v=20261211">
</head>

<body>

    <header class="gnb">

        <div class="container gnb-inner">

            <a href="${pageContext.request.contextPath}/admin/dashboard" class="logo"><span>⚙️</span><span>MOTORMATE ADMIN</span></a>

            <div style="display:flex; gap:12px;">

                <a href="${pageContext.request.contextPath}/main" target="_blank" class="btn btn-outline">사이트 바로가기</a>

                <a href="${pageContext.request.contextPath}/admin/logout" class="btn btn-primary">로그아웃</a>

            </div>

        </div>

    </header>

    <section class="section">

        <div class="container" style="display:flex; flex-direction:column; gap:32px;">

            <div class="glass-panel">

                <h2 style="margin-bottom:16px;">📩 고객 구매 및 A/S 문의 접수 현황</h2>

                <table class="spec-table">

                    <thead>

                        <tr><th>구분</th><th>회사/담당자</th><th>연락처</th><th>관심모델</th><th>문의내용</th><th>접수일</th><th>상태</th></tr>

                    </thead>

                    <tbody>

                        <c:forEach var="inq" items="${inquiryList}">

                            <tr>

                                <td><span class="badge-notice">${inq.inquiryType}</span></td>

                                <td><strong>${inq.companyName}</strong><br>${inq.contactName}</td>

                                <td>${inq.phone}<br>${inq.email}</td>

                                <td>${inq.productModel}</td>

                                <td style="white-space:pre-line; font-size:0.88rem;">${inq.message}</td>

                                <td>${inq.createdAt}</td>

                                <td>

                                    <form action="${pageContext.request.contextPath}/admin/inquiry/status" method="post">

                                        <input type="hidden" name="inquiryId" value="${inq.inquiryId}">

                                        <input type="hidden" name="status" value="${inq.status eq 'WAIT' ? 'DONE' : 'WAIT'}">

                                        

<%

  int capA = (int)(Math.random() * 8) + 2;

  int capB = (int)(Math.random() * 8) + 1;

  session.setAttribute("MM_CAPTCHA_ANSWER", String.valueOf(capA + capB));

  session.setAttribute("MM_FORM_OPEN_TIME", System.currentTimeMillis());

%>

<!-- 자동등록방지(Honeypot + 보안숫자) -->

<div style="position:absolute; left:-9999px; width:1px; height:1px; overflow:hidden;" aria-hidden="true">

  <label for="hp_homepage">홈페이지 주소(비워두세요)</label>

  <input type="text" id="hp_homepage" name="hp_homepage" tabindex="-1" autocomplete="off" value="">

</div>

<div class="form-group captcha-box" style="margin:18px 0 22px; padding:16px 18px; background:rgba(15,23,42,0.65); border:1px solid rgba(56,189,248,0.28); border-radius:10px;">

  <label for="captchaInput" style="display:block; font-weight:700; color:#38BDF8; margin-bottom:8px; font-size:0.95rem;">

    자동등록방지 보안확인 <span style="color:#F59E0B;">*</span>

  </label>

  <div style="display:flex; flex-wrap:wrap; align-items:center; gap:12px;">

    <span style="display:inline-block; padding:8px 16px; background:#0F172A; border:1px solid rgba(148,163,184,0.3); border-radius:8px; font-size:1.05rem; font-weight:800; color:#F8FAFC; letter-spacing:0.06em; user-select:none;">

      <%= capA %> + <%= capB %> = ?

    </span>

    <input type="number" id="captchaInput" name="captchaInput" required placeholder="정답 숫자 입력"

      style="width:150px; padding:9px 12px; border-radius:8px; border:1px solid rgba(148,163,184,0.35); background:#1E293B; color:#F8FAFC; font-size:0.95rem;">

    <span style="font-size:0.84rem; color:#94A3B8;">스팸 및 자동등록(Bot) 방지를 위해 계산 결과를 입력해 주세요.</span>

  </div>

</div>



        <button type="submit" class="btn ${inq.status eq 'WAIT' ? 'btn-primary' : 'btn-outline'}" style="padding:5px 10px; font-size:0.8rem;">

                                            ${inq.status eq 'WAIT' ? '답변완료 처리' : '✔ 처리완료'}

                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty inquiryList}">

                            <tr><td colspan="7" style="text-align:center; padding:24px; color:var(--text-muted);">접수된 문의가 없습니다.</td></tr>

                        </c:if>

                    </tbody>

                </table>

            </div>



            <div class="inquiry-layout">

                <div class="glass-panel">

                    <h3 style="margin-bottom:16px;">📝 게시판 / 자료실 새 글 등록</h3>

                    <form action="${pageContext.request.contextPath}/admin/board/write" method="post" enctype="multipart/form-data">

                        <div class="form-row">

                            <div class="form-group">

                                <label class="form-label">분류</label>

                                <select name="category" class="form-control">

                                    <option value="NOTICE">공지사항</option>

                                    <option value="QNA">Q&A</option>

                                    <option value="TECH_DOC">기술자료실</option>

                                    <option value="FORM">각종 서식</option>

                                    <option value="CATALOG">제품 카다로그</option>

                                </select>

                            </div>

                            <div class="form-group">

                                <label class="form-label">상단 고정</label>

                                <select name="isNotice" class="form-control"><option value="N">일반글</option><option value="Y">상단 공지</option></select>

                            </div>

                        </div>

                        <div class="form-group"><label class="form-label">제목</label><input type="text" name="title" class="form-control" required></div>

                        <div class="form-group"><label class="form-label">내용</label><textarea name="content" rows="4" class="form-control" required></textarea></div>

                        <div class="form-group"><label class="form-label">첨부파일</label><input type="file" name="attachFile" class="form-control"></div>

                        <button type="submit" class="btn btn-primary btn-block">게시글 등록하기</button>

                    </form>

                </div>



                <div class="glass-panel">

                    <h3 style="margin-bottom:16px;">🖼️ 현장 적용사례 / 인증서 등록</h3>

                    <form action="${pageContext.request.contextPath}/admin/portfolio/write" method="post" enctype="multipart/form-data">

                        <div class="form-group">

                            <label class="form-label">구분</label>

                            <select name="itemType" class="form-control"><option value="CASE">현장 적용사례</option><option value="CERT">인증서 및 특허</option></select>

                        </div>

                        <div class="form-group"><label class="form-label">제목 / 현장명</label><input type="text" name="title" class="form-control" required></div>

                        <div class="form-group"><label class="form-label">요약 설명</label><input type="text" name="summary" class="form-control"></div>

                        <div class="form-group"><label class="form-label">대표 이미지</label><input type="file" name="thumbFile" accept="image/*" class="form-control" required></div>

                        <button type="submit" class="btn btn-primary btn-block">갤러리 / 인증서 등록</button>

                    </form>

                </div>

            </div>

        </div>

    </section>


<!-- 적용사례/인증서 수정 모달 (제목·요약·날짜 수정) -->
<div id="caseEditModal" style="display:none; position:fixed; inset:0; background:rgba(2,6,23,0.75); z-index:9999; align-items:center; justify-content:center;">
  <div style="background:#0F172A; border:1px solid rgba(56,189,248,0.35); border-radius:14px; padding:26px 28px; width:92%; max-width:540px; box-shadow:0 20px 40px rgba(0,0,0,0.5);">
    <h3 style="margin:0 0 18px; color:#38BDF8; font-size:1.15rem;">적용사례 / 인증서 수정</h3>
    <form method="post" action="${pageContext.request.contextPath}/admin/portfolio/update">
      <input type="hidden" id="editCaseId" name="id" value="">
      <div style="margin-bottom:14px;">
        <label style="display:block; font-size:0.88rem; color:#94A3B8; margin-bottom:6px;">제목</label>
        <input type="text" id="editCaseTitle" name="title" required style="width:100%;">
      </div>
      <div style="margin-bottom:14px;">
        <label style="display:block; font-size:0.88rem; color:#94A3B8; margin-bottom:6px;">등록일 (날짜 변경, 비워두면 기존 유지)</label>
        <input type="date" id="editCaseDate" name="regDate" style="width:100%;">
      </div>
      <div style="margin-bottom:18px;">
        <label style="display:block; font-size:0.88rem; color:#94A3B8; margin-bottom:6px;">요약 / 내용</label>
        <textarea id="editCaseSummary" name="summary" rows="4" required style="width:100%; min-height:110px;"></textarea>
      </div>
      <div style="display:flex; justify-content:flex-end; gap:8px;">
        <button type="button" class="btn-secondary" onclick="closeCaseEditModal()">취소</button>
        <button type="submit">수정 저장</button>
      </div>
    </form>
  </div>
</div>

<script>
function openCaseEditModal(btn) {
  var tr = btn.closest('tr');
  var idInput = tr.querySelector('input[name="id"], input[name="portfolioId"], input[name="caseId"], input[type="hidden"]');
  var idVal = btn.getAttribute('data-id') || (idInput ? idInput.value : '');
  if (!idVal) {
    var delLink = tr.querySelector('a[href*="id="]');
    if (delLink) {
      var m = delLink.getAttribute('href').match(/[?&]id=(\d+)/);
      if (m) idVal = m[1];
    }
  }
  var tds = tr.querySelectorAll('td');
  var titleVal = tds[0] ? tds[0].innerText.trim() : '';
  var summaryVal = tds[1] ? tds[1].innerText.trim() : '';

  document.getElementById('editCaseId').value = idVal;
  document.getElementById('editCaseTitle').value = titleVal;
  document.getElementById('editCaseSummary').value = summaryVal;
  document.getElementById('editCaseDate').value = '';
  document.getElementById('caseEditModal').style.display = 'flex';
}
function closeCaseEditModal() {
  document.getElementById('caseEditModal').style.display = 'none';
}

document.addEventListener('DOMContentLoaded', function() {
  document.querySelectorAll('table tbody tr').forEach(function(tr) {
    var delBtn = Array.from(tr.querySelectorAll('button, input[type="submit"], a')).find(function(el) {
      return (el.innerText || el.value || '').trim() === '삭제';
    });
    if (delBtn && !tr.querySelector('.btn-case-edit')) {
      var editBtn = document.createElement('button');
      editBtn.type = 'button';
      editBtn.className = 'btn btn-case-edit';
      editBtn.style.marginRight = '6px';
      editBtn.style.background = '#0284C7';
      editBtn.style.borderColor = '#38BDF8';
      editBtn.innerText = '수정';
      editBtn.onclick = function() { openCaseEditModal(this); };
      var parentForm = delBtn.closest('form');
      if (parentForm && parentForm.parentNode) {
        parentForm.parentNode.insertBefore(editBtn, parentForm);
      } else if (delBtn.parentNode) {
        delBtn.parentNode.insertBefore(editBtn, delBtn);
      }
    }
  });
});
</script>

<script src="${pageContext.request.contextPath}/assets/js/admin-edit.js?v=20261211"></script>
</body>

</html>