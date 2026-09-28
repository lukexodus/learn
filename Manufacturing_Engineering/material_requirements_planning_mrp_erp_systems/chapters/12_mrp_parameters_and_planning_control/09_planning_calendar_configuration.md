## Planning Calendar Configuration

### Overview

Planning Calendar Configuration defines the time-phased structure that an MRP engine uses to bucket demand, supply, and planned orders into discrete periods. Rather than treating time as a continuous axis, MRP systems segment the planning horizon into calendar periods (days, weeks, periods/4-4-5, or months) against which all requirements, receipts, and planned order releases are aggregated and offset. The planning calendar is the substrate on which lead time offsetting, time-phased netting, and order due-date calculations are performed.

Distinct from a generic Gregorian calendar, a planning calendar in ERP/MRP systems is typically a **manufacturing calendar** — it identifies which days are valid working days (excluding weekends, plant shutdowns, and holidays), and assigns each valid day or date range to a **planning bucket** (period) that the MRP run will use for aggregation and reporting.

### Key Points

- **Calendar vs. Planning Calendar**: A factory/shop calendar identifies working vs. non-working days. A planning calendar builds on this to define bucket boundaries (daily, weekly, periodic) used for MRP netting and reporting.
- **Bucket types**:
  - *Bucketless (continuous/date-driven)*: Every transaction carries an exact date; no aggregation into periods. Offers maximum precision but higher data volume and computational cost.
  - *Bucketed*: Demand/supply aggregated into calendar buckets (day, week, period). Reduces granularity but simplifies planner review and reporting (e.g., time-phased MRP grids).
- **Period types commonly configured**:
  - Daily buckets — high precision, used in short-horizon or JIT-adjacent environments.
  - Weekly buckets — common default for the near-to-mid term (e.g., first 4–13 weeks).
  - 4-4-5 (or 4-5-4) periods — a manufacturing/retail calendar convention where each quarter is split into two 4-week periods and one 5-week period, keeping periods aligned to whole weeks while approximating months.
  - Monthly/calendar-month buckets — typical for the far-out horizon (rough-cut and long lead-time planning).
- **Zoom/rolling structure**: Many systems configure a "zoom" calendar — fine granularity (daily) near-term, transitioning to coarser granularity (weekly, then monthly) as the horizon extends. This balances computational load against planning precision where it matters most (near-term execution).
- **Fiscal alignment**: Planning calendars are frequently tied to the organization's fiscal calendar (fiscal year start, period-end close dates) rather than the pure Gregorian calendar, since MRP outputs often feed financial and S&OP (Sales & Operations Planning) reporting.
- **Working day determination**: The calendar configuration determines which dates are eligible for scheduling planned order start/due dates. Lead-time offsetting (e.g., "start 5 working days before due date") is computed by walking backward through valid working days only, skipping holidays/non-working days.
- **Shift and capacity linkage**: In more granular configurations, the planning calendar links to shift calendars and capacity calendars, since available capacity per bucket depends on which shifts are active on a given working day.

### Standard Configuration Elements

**1. Calendar Identifier and Assignment**

Every plant, work center, or planning facility is typically assigned a calendar ID. In multi-plant environments, each plant may have its own calendar to reflect local holidays and shift patterns (e.g., SAP's "Factory Calendar" assigned at plant level via table/transaction such as `OY05`/`SCAL`).

**2. Base Calendar (Working/Non-Working Days)**

- Weekly workday pattern (e.g., Monday–Friday = working, Saturday–Sunday = non-working).
- Public holiday calendar overlay (fixed and movable holidays).
- Plant-specific shutdown periods (annual maintenance, collective leave).

**3. Bucket/Period Definition**

- Bucket size per horizon segment (e.g., Day 1–28: daily; Week 5–13: weekly; Month 4–12: monthly).
- Period start-of-week convention (e.g., week starts Monday vs. Sunday) — this affects how weekly demand is aggregated and can shift due dates by several days if misconfigured.
- Period boundary alignment to fiscal periods vs. calendar periods.

**4. Horizon Segmentation**

Most MRP configurations divide the planning horizon into distinct zones, each of which may use a different bucket size and different planning logic:

| Horizon Zone | Typical Bucket | Purpose |
| --- | --- | --- |
| Frozen/Firm Zone | Daily | No automatic replanning; changes require manual override |
| Slushy/Trading Zone | Daily or Weekly | Limited automatic replanning within constraints |
| Liquid/Free Zone | Weekly or Monthly | Full automatic MRP replanning |

**5. Time Fence Integration**

Planning calendars intersect with time fences (Demand Time Fence, Planning Time Fence) — the calendar defines *when* boundaries fall in absolute date terms, while time fence policies define *what planning behavior* is allowed inside each zone.

### Example

Consider a mid-sized discrete manufacturer configuring its planning calendar in an ERP system:

- **Plant calendar**: Assigned holiday calendar excludes Philippine regular holidays and Sundays; Saturdays are half-working days (0.5 capacity factor).
- **Bucket structure**:
  - Weeks 1–6: daily buckets (execution-critical, tied to the frozen zone)
  - Weeks 7–13: weekly buckets (trading zone)
  - Months 4–12: monthly buckets (rough-cut, liquid zone)
- **Effect on MRP run**: A purchase requisition with a calculated need date falling on a configured holiday is automatically pushed to the prior (or next, depending on policy) valid working day during lead-time offsetting.
- **Effect of misconfiguration**: If the calendar's week-start convention doesn't match the supplier's shipping schedule assumptions, planned order due dates can silently shift by a full week, causing chronic false shortages or excess-flagged exceptions in the MRP exception report.

### Configuration Process (Typical Steps)

1. **Define the base factory calendar** — specify standard workweek pattern and assign a holiday calendar variant.
2. **Assign holiday list(s)** — enter fixed-date and movable holidays for the relevant fiscal year(s); many systems require this to be extended annually or it silently defaults to "no holidays" beyond the last configured year.
3. **Define planning bucket profile** — specify bucket size per horizon segment (daily/weekly/monthly boundaries).
4. **Assign calendar to planning objects** — link the calendar to plants, MRP areas, work centers, and/or resources.
5. **Validate against time fences** — confirm bucket boundaries do not conflict with configured demand/planning time fence day-counts.
6. **Extend calendar horizon periodically** — factory calendars typically must be extended (often annually) to cover future years; failure to do so is a common operational defect that causes MRP date calculations to fail or default incorrectly for out-of-range dates.

### Diagram: Calendar-to-Bucket Mapping Flow (svg_diagram)

```mermaid
flowchart LR
    A[Base Factory Calendar] --> B[Holiday Calendar Overlay]
    B --> C[Working Day Determination]
    C --> D[Planning Bucket Profile]
    D --> E{Horizon Zone}
    E -->|Frozen/Near-term| F[Daily Buckets]
    E -->|Trading/Mid-term| G[Weekly Buckets]
    E -->|Liquid/Long-term| H[Monthly Buckets]
    F --> I[MRP Netting & Lead Time Offsetting]
    G --> I
    H --> I
    I --> J[Planned Order Due Dates]
```

### Common Pitfalls

- **Stale holiday calendars**: Not extending the calendar into future fiscal years causes date calculation errors or unplanned defaults on any MRP run whose horizon crosses the uncovered boundary.
- **Week-start misalignment**: Mismatched week-start day (Sunday vs. Monday) between the planning calendar and supplier/customer calendars causes systematic one-period offset errors.
- **Bucket-size mismatch with lead times**: If a supplier lead time (e.g., 3 days) is smaller than the bucket size (e.g., weekly), MRP may generate imprecise due dates that round to bucket boundaries rather than exact dates, causing premature or delayed release signals. [Inference — the precise rounding behavior is implementation-dependent and varies by system]
- **Ignoring shift capacity nuance**: Treating all "working days" as equal-capacity when partial shifts (e.g., half-day Saturdays) exist can distort capacity requirements planning (CRP) even if the MRP date logic itself is correct.

### Related Topics

- Time Fence Policies (Demand Time Fence, Planning Time Fence)
- Lead Time Offsetting and Order Due Date Calculation
- Bucketed vs. Bucketless MRP Processing
- Master Production Schedule (MPS) Time Buckets
- Capacity Requirements Planning (CRP) and Shift Calendars
- Multi-Plant Calendar Synchronization in Global Supply Chains
- Fiscal Period Alignment for S&OP Reporting