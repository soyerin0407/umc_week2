# UMC 2주차 DB 미션

## 1. 개요
이번 미션에서는 MySQL을 기반으로 데이터베이스를 구성하고,  
기본 조회, 집계 함수, JOIN, 서브쿼리, 페이징 등을 활용한 SQL 쿼리를 작성하였다.  

또한 실제 서비스에서 SQL이 어떻게 사용되는지 고려하여  
페이지네이션 및 정렬 로직까지 함께 구현하였다.

---

## 2. 사용 환경
- DBMS: MySQL
- Tool: MySQL Workbench
- Database: `umc_week2`

---

## 3. 테이블 구성
다음과 같은 테이블을 설계하였다.

- `Region`: 지역 정보
- `User`: 사용자 정보
- `Store`: 가게 정보
- `Mission`: 가게별 미션
- `UserMission`: 사용자의 미션 수행 기록

각 테이블은 관계를 통해 연결되며,  
특히 `UserMission`은 사용자와 미션 간의 N:M 관계를 표현한다.

---

## 4. 기본 조회

### 전체 미션 조회
```sql
SELECT *
FROM Mission;
