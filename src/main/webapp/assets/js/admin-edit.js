(function() {
  function getCtx() {
    var script = document.querySelector('script[src*="admin-edit.js"]');
    if (!script) return '';
    var src = script.getAttribute('src') || '';
    var idx = src.indexOf('/assets/js/admin-edit.js');
    return idx > 0 ? src.substring(0, idx) : '';
  }

  function detectMode() {
    var path = (location.pathname + location.search).toLowerCase();
    var bodyText = document.body ? document.body.innerText : '';
    if (path.indexOf('board') !== -1 || path.indexOf('notice') !== -1 || path.indexOf('qna') !== -1 ||
        bodyText.indexOf('공지사항') !== -1 && bodyText.indexOf('현장 적용사례') === -1) {
      return 'board';
    }
    if (path.indexOf('portfolio') !== -1 || path.indexOf('case') !== -1 || path.indexOf('cert') !== -1 ||
        bodyText.indexOf('현장 적용사례') !== -1 || bodyText.indexOf('인증서 및 특허') !== -1) {
      return 'portfolio';
    }
    return '';
  }

  function extractRowId(tr, delBtn) {
    var inp = tr.querySelector('input[name="id"], input[name="boardId"], input[name="board_id"], input[name="portfolioId"], input[name="caseId"], input[name="seq"], input[type="hidden"]');
    if (inp && inp.value) return inp.value.trim();

    var href = delBtn.getAttribute('href') || '';
    if (!href) {
      var a = tr.querySelector('a[href*="id="], a[href*="boardId="], a[href*="seq="]');
      if (a) href = a.getAttribute('href') || '';
    }
    var m = href.match(/[?&](?:id|boardId|board_id|portfolioId|seq)=(\d+)/i);
    if (m) return m[1];

    var onclick = delBtn.getAttribute('onclick') || '';
    var m2 = onclick.match(/\((\d+)\)/);
    if (m2) return m2[1];
    return '';
  }

  function ensureModal(ctx, mode) {
    if (document.getElementById('mmAdminEditModal')) return;
    var actionUrl = ctx + (mode === 'board' ? '/admin/board/update' : '/admin/portfolio/update');
    var contentLabel = mode === 'board' ? '내용' : '요약 설명';
    var titleHeader = mode === 'board' ? '게시글 수정 (공지·Q&A·자료실)' : '적용사례 / 인증서 수정';

    var wrap = document.createElement('div');
    wrap.id = 'mmAdminEditModal';
    wrap.style.cssText = 'display:none; position:fixed; inset:0; background:rgba(2,6,23,0.78); z-index:99999; align-items:center; justify-content:center;';
    wrap.innerHTML =
      '<div style="background:#0F172A; border:1px solid rgba(56,189,248,0.4); border-radius:14px; padding:26px 28px; width:92%; max-width:580px; box-shadow:0 20px 45px rgba(0,0,0,0.6);">' +
        '<h3 style="margin:0 0 18px; color:#38BDF8; font-size:1.15rem;">' + titleHeader + '</h3>' +
        '<form method="post" action="' + actionUrl + '">' +
          '<input type="hidden" id="mmEditId" name="id" value="">' +
          '<div style="margin-bottom:14px;">' +
            '<label style="display:block; font-size:0.88rem; color:#94A3B8; margin-bottom:6px;">제목</label>' +
            '<input type="text" id="mmEditTitle" name="title" required style="width:100%;">' +
          '</div>' +
          '<div style="margin-bottom:14px;">' +
            '<label style="display:block; font-size:0.88rem; color:#94A3B8; margin-bottom:6px;">등록일 (날짜 변경)</label>' +
            '<input type="date" id="mmEditDate" name="regDate" style="width:100%;">' +
          '</div>' +
          '<div style="margin-bottom:18px;">' +
            '<label style="display:block; font-size:0.88rem; color:#94A3B8; margin-bottom:6px;">' + contentLabel + '</label>' +
            '<textarea id="mmEditContent" name="content" rows="6" required style="width:100%; min-height:140px;"></textarea>' +
          '</div>' +
          '<div style="display:flex; justify-content:flex-end; gap:8px;">' +
            '<button type="button" class="btn-secondary" id="mmEditCancelBtn">취소</button>' +
            '<button type="submit">수정 저장</button>' +
          '</div>' +
        '</form>' +
      '</div>';

    document.body.appendChild(wrap);
    document.getElementById('mmEditCancelBtn').addEventListener('click', function() {
      wrap.style.display = 'none';
    });
    wrap.addEventListener('click', function(e) {
      if (e.target === wrap) wrap.style.display = 'none';
    });
  }

  function openModal(ctx, mode, id, tr) {
    ensureModal(ctx, mode);
    var modal = document.getElementById('mmAdminEditModal');
    var tds = tr.querySelectorAll('td');
    document.getElementById('mmEditId').value = id;
    document.getElementById('mmEditTitle').value = tds[0] ? tds[0].innerText.trim() : '';
    document.getElementById('mmEditContent').value = tds[1] ? tds[1].innerText.trim() : '';
    document.getElementById('mmEditDate').value = '';
    modal.style.display = 'flex';

    var fetchUrl = ctx + (mode === 'board' ? '/admin/board/update?id=' : '/admin/portfolio/update?id=') + encodeURIComponent(id);
    fetch(fetchUrl)
      .then(function(r) { return r.ok ? r.json() : null; })
      .then(function(data) {
        if (!data) return;
        if (data.title !== undefined) document.getElementById('mmEditTitle').value = data.title;
        if (data.content !== undefined) document.getElementById('mmEditContent').value = data.content;
        if (data.regDate) document.getElementById('mmEditDate').value = data.regDate.substring(0, 10);
      })
      .catch(function() {});
  }

  document.addEventListener('DOMContentLoaded', function() {
    var mode = detectMode();
    if (!mode) return;
    var ctx = getCtx();

    document.querySelectorAll('table tr').forEach(function(tr) {
      var delBtn = Array.from(tr.querySelectorAll('button, input[type="submit"], a')).find(function(el) {
        return (el.innerText || el.value || '').trim() === '삭제';
      });
      if (!delBtn || tr.querySelector('.mm-btn-edit')) return;

      var id = extractRowId(tr, delBtn);
      if (!id) return;

      var editBtn = document.createElement('button');
      editBtn.type = 'button';
      editBtn.className = 'btn mm-btn-edit';
      editBtn.style.marginRight = '6px';
      editBtn.style.background = '#0284C7';
      editBtn.style.borderColor = '#38BDF8';
      editBtn.innerText = '수정';
      editBtn.addEventListener('click', function() {
        openModal(ctx, mode, id, tr);
      });

      var parentForm = delBtn.closest('form');
      if (parentForm && parentForm.parentNode) {
        parentForm.parentNode.insertBefore(editBtn, parentForm);
      } else if (delBtn.parentNode) {
        delBtn.parentNode.insertBefore(editBtn, delBtn);
      }
    });
  });
})();
