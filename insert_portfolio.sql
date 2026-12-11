USE motormate;
SET NAMES utf8mb4;
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', '회사소개', '인사말 회사연혁 인증 및 포상 오시는 길 <img src', '/assets/img/legacy/cert_1.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_1.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', '제품소개', '기술개요 제품개요 스탠다드형 바이패스형 정역형 <a href="', '/assets/img/legacy/cert_2.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_2.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', '자료실', '기술자료 서식 카다로그', '/assets/img/legacy/cert_3.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_3.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', '고개상담', '구매 A/S <dd cla', '/assets/img/legacy/cert_4.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_4.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', '공지사항', '공지사항 Q&amp;A', '/assets/img/legacy/cert_5.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_5.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', 'img_sub_visual', '인사말 회사연혁 인증 및 포상 <a href=', '/assets/img/legacy/cert_6.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_6.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT 'CERT', '회사소개', '인사말 회사연혁 인증 및 포상 오시는 길 <', '/assets/img/legacy/cert_7.png' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '/assets/img/legacy/cert_7.png');
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path)
SELECT 'CASE', '援?룄 諛?怨좎냽?꾨줈 ?곕꼸 ?쒗듃??Jet Fan) ?섍린 ?ㅻ퉬', '?곕꼸 ?섍린?????3???좊룄?꾨룞湲??뺤뿭??MM-R) ?꾨젰?쒖뼱湲??곸슜 諛??뚮퉬?꾨젰 ?덇컧', '/assets/img/hero/hero_1.png'
WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE item_type = 'CASE');

INSERT INTO mm_portfolio (item_type, title, summary, thumb_path)
SELECT 'CASE', '愿묒뿭 ?곹븯?섎룄 媛?뺤옣 諛??뺤닔??????뚰봽 ?ㅻ퉬', '媛???뚰봽 湲곕룞 ?뚯엯?꾨쪟 ?듭젣 諛?遺???곕룞 MIPC ?꾨젰 理쒖쟻???댁쟾 ?곸슜', '/assets/img/hero/hero_4.png'
WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE item_type = 'CASE' AND title LIKE '%?곹븯?섎룄%');

INSERT INTO mm_portfolio (item_type, title, summary, thumb_path)
SELECT 'CASE', '????곗뾽 ?뚮옖??쨌 怨듭“(HVAC) ?≫뭾湲?諛?吏묒쭊 ?ㅻ퉬', '24?쒓컙 ?곗냽 ?댁쟾 ??룸툝濡쒖썙 ?ㅻ퉬 諛붿씠?⑥뒪??MM-B) ?꾨젰?쒖뼱 ?쒖뒪??援ъ텞', '/assets/img/hero/hero_3.png'
WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE item_type = 'CASE' AND title LIKE '%?뚮옖??');
