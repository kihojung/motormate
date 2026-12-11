USE motormate;
SET NAMES utf8mb4;
UPDATE mm_site_content SET content_key = '<div style="background:rgba(15,23,42,0.55); border:1px solid rgba(56,189,248,0.22); border-radius:14px; padding:32px 34px; color:#E2E8F0; line-height:1.85;">
  <div style="margin-bottom:28px; padding-bottom:20px; border-bottom:1px solid rgba(148,163,184,0.18);">
    <div style="font-size:1.55rem; font-weight:800; color:#F59E0B; letter-spacing:-0.02em; margin-bottom:6px;">
      모터의 새로운 동반자,
    </div>
    <div style="font-size:1.25rem; font-weight:700; color:#F8FAFC; line-height:1.5;">
      <span style="color:#38BDF8;">유연기동 및 정지, 효율개선, 모터보호의</span> 새로운 장을 열겠습니다.
    </div>
  </div>

  <div style="display:flex; flex-wrap:wrap; gap:32px; align-items:center; justify-content:space-between;">
    <div style="flex:1 1 420px; font-size:0.98rem; color:#CBD5E1;">
      <p style="margin:0 0 18px;">
        (주)모터메이트는 산업용 유도전동기에 안전하고 편리한 운전환경을 제공하는 <strong style="color:#F8FAFC;">MOTORMATE</strong>를 생산/공급해 왔으며, 앞으로도 고객의 요구에 부응하여 설계, 시공에서부터 유지, 보수에 이르기까지 종합적인 전동기 운영 솔루션을 제공해 드리겠습니다.
      </p>
      <p style="margin:0 0 18px;">
        세계의 산업구조는 보호 장벽 없는 적자생존의 무한경쟁 속에 직면하고 있습니다. 이러한 세계정세 속에서 생존을 위한 유일한 길은 회사 경쟁력 제고와 신기술 확보에 있다고 할 것입니다. 이에 우리 회사는 세계 유수의 기업들과 경쟁해야 발전할 수 있다는 정신으로 신기술 개발과 품질향상을 위해 끊임없이 노력하고 있습니다.
      </p>
      <p style="margin:0 0 18px;">
        모터의 완벽한 기동과 정지 그리고 보호를 위해 연구개발 및 품질보증에 최선을 다할 것을 약속드리며 앞으로도 지속적인 성원과 관심을 부탁드리겠습니다.
      </p>
      <p style="margin:0;">
        감사합니다.
      </p>
    </div>

    <div style="flex:0 0 320px; max-width:100%; background:#ffffff; border-radius:14px; padding:18px; display:flex; align-items:center; justify-content:center; box-shadow:0 10px 25px rgba(2,6,23,0.35);">
      <img src="/assets/img/company/greeting_visual.png" alt="모터메이트 글로벌 전력제어 솔루션" style="max-width:100%; height:auto; display:block;">
    </div>
  </div>

  <div style="margin-top:34px; padding-top:20px; border-top:1px solid rgba(148,163,184,0.16); text-align:center; font-size:1.12rem; font-weight:700; color:#F8FAFC; letter-spacing:0.04em;">
    (주)모터메이트 임직원 일동
  </div>
</div>' WHERE content_key LIKE '%greet%' OR content_key LIKE '%intro%' OR content_key LIKE '%ceo%' OR content_key LIKE '%인사%';
