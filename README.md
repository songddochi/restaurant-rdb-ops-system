# Commercial F&B Operations 3NF RDB & Demand Analytics System

> **Relational Data Modeling (3NF) · Data Dictionary · Parameterized SQL · External-Variable Enrichment**

---

## 1. Problem & Objective

오프라인 F&B 매장 운영 과정에서 레시피·식자재·거래처 데이터가 수기 장부로 관리되고 있었으며, 기존 POS 시스템은 단순 매출만 기록할 뿐 **날씨·지역 행사·고객 리뷰 반응 등 외부 복합 변수**를 결합할 수 없었습니다.

이를 해결하기 위해 **3차 정규화(3NF) 기반의 8개 핵심 테이블 RDB 아키텍처**를 설계하고, 외부 변수를 결합한 SQL 매개변수 쿼리를 구축하여 **발주 오차 20% 이상 개선 및 식자재 폐기율 약 15~20% 감소**를 달성했습니다.

---

## 2. 3NF Relational Schema (ER Diagram)

```mermaid
erDiagram
    SUPPLIER ||--o{ INGREDIENT : supplies
    INGREDIENT ||--o{ RECIPE_ITEM : used_in
    MENU ||--o{ RECIPE_ITEM : consists_of
    CUSTOMER ||--o{ VISIT : makes
    VISIT ||--o{ ORDER_HEADER : places
    ORDER_HEADER ||--o{ ORDER_LINE : contains
    MENU ||--o{ ORDER_LINE : ordered_as
    VISIT ||--o{ REVIEW : writes
    EXTERNAL_CONTEXT ||--o{ VISIT : influences
```

> **설계 포인트**: 방문 일자(`visit_date`)를 기본키로 사용하지 않고 대리키(`visit_id`)를 부여해 동일 일자 다수 방문·리뷰·주문 정합성을 확보했으며, 데이터 사전(Data Dictionary)을 수립해 테이블 간 데이터 타입·제약조건 일관성을 유지했습니다.

---

## 3. Repository Structure

```text
restaurant-rdb-ops-system/
├── README.md
└── sql/
    ├── schema.sql             # 3NF 8-Table DDL (PK/FK/Check Constraints & Indexes)
    └── analytics_queries.sql  # Weather/Event-joined Demand & Inventory Analytics Queries
```

---

## 4. Key Outcomes
- **Data Integrity**: 수기 장부 중복 제거 및 3차 정규화(3NF) 8개 테이블 구축
- **External Enrichment**: 날짜별 기상·지역 행사·리뷰 반응 데이터 결합 조회
- **Business Impact**: 식자재 폐기율 **약 15~20% 감소**, 발주 오차 **20% 이상 개선**
