# E-Commerce Data Warehouse Star Schema & ETL System Specification

> **Category:** System & Business Analysis (CBAP® / BPMN 2.0 / SQL / UAT)  
> **Summary:** Functional and data architecture spec bridging raw CSV/transactional feeds via Python (Pandas, PyODBC) into SQL Server Star Schema and Power BI.

## Architecture & Process Flow (BPMN 2.0 / State Flow)

```mermaid
flowchart LR
  A["Raw Transactional CSVs"] --> B["Python Pandas Cleansing & Type Normalization"]
  B --> C["PyODBC Batch Staging Load"]
  C --> D["T-SQL Stored Procedures & Deduplication"]
  D --> E["SQL Server Star Schema (FactSales + DimCustomer + DimProduct)"]
  E --> F["Power BI Executive Dashboards"]
```

## Repository Structure
- `docs/BRD_FRD_Specification.md` — Business & functional requirements, stakeholder scope, NFRs, and acceptance criteria
- `docs/RTM_Traceability_Matrix.csv` — Requirement-to-UAT test case traceability matrix
- `sql/schema.sql` — Relational data model & integrity constraints

## Key Requirements Snapshot

| Req ID | Requirement | Priority | UAT Reference |
|---|---|---|---|
| `DW-FR-01` | Reject and quarantine records missing mandatory CustomerID during ingestion | Critical | `UAT-DW-01` |
| `DW-FR-02` | Guarantee idempotent batch re-runs without duplicating fact rows | Critical | `UAT-DW-02` |
| `DW-FR-03` | Achieve 100% reconciliation match between staging totals and Power BI KPIs | High | `UAT-DW-04` |

---

**Author:** Mohamed Shams Marghany, CBAP®  
**Focus:** Senior System & Business Analyst | Software Project Manager | Solution Architect | BI & Data Engineering  
**Contact:** shamseye@gmail.com | [LinkedIn](https://www.linkedin.com/in/mohamed-shams-pm/)
