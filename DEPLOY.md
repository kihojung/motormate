# (주)모터메이트(MOTORMATE) 홈페이지 서버 설치 및 배포 가이드

## 1. 권장 서버 환경
- **JDK**: Java 8 이상 / **WAS**: Apache Tomcat 8.5.x
- **DBMS**: MySQL 8.0.x (`utf8mb4`) / **Build**: Maven 3.6+

## 2. 데이터베이스 구축
1. DB 및 계정 생성: `mysql -u root -p --default-character-set=utf8mb4 < sql/01_init_db_user.sql`
2. 스키마·데이터 임포트: `mysql -u motormate_user -pmotormate1234 --default-character-set=utf8mb4 motormate < sql/02_motormate_schema_data.sql`
3. 운영 백업 시 일반 계정 권한 오류 방지를 위해 `--no-tablespaces` 옵션을 사용합니다.

## 3. 빌드 및 Tomcat 배포
1. 빌드: `mvn clean package -Dproject.build.sourceEncoding=UTF-8 -DskipTests`
2. Tomcat `conf/server.xml` HTTP Connector에 `URIEncoding="UTF-8"` 추가
3. `target/` 빌드 결과물을 `<TOMCAT_HOME>/webapps/ROOT/`에 복사하고 `work/` 캐시 삭제 후 재기동
4. 첨부파일 저장 경로(`webapps/ROOT/upload` 또는 `uploads`) 쓰기 권한 확인
