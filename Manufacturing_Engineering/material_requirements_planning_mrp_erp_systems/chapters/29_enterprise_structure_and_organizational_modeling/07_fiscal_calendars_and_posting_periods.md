## Fiscal Calendars and Posting Periods


### Overview

Fiscal calendars and posting periods define the time-based structure within which financial transactions are recorded, closed, and reported. This is a foundational enterprise structure element assigned at the company code level, determining the boundaries within which any MRP-triggered financial posting (goods receipt, invoice, order settlement) must fall. While MRP's own planning calculation runs on a continuous calendar timeline independent of fiscal periods, the financial postings its execution generates are strictly bound by fiscal period rules — making the interaction between MRP-driven activity timing and period-end close processes a recurring operational concern.

### Fiscal Year Variant Structure

```mermaid
flowchart TD
    A[Fiscal Year Variant] --> B[Number of Posting Periods]
    A --> C[Period Start/End Dates]
    A --> D[Special Periods for<br/>Year-End Adjustments]
    E[Company Code] --> A
    A --> F[Calendar Year Variant:<br/>Jan-Dec, 12 periods]
    A --> G[Non-Calendar Variant:<br/>e.g., Apr-Mar fiscal year]
    A --> H[4-4-5 Retail Calendar:<br/>13 periods, week-based]
```

#### Fiscal Year Variant Types

| Variant Type | Structure | Typical Use Case |
| --- | --- | --- |
| Calendar Year | 12 periods matching January–December, period boundaries equal calendar month boundaries | Most common default; simplest reconciliation with external reporting |
| Non-Calendar (Shifted) Fiscal Year | 12 periods but starting in a month other than January (e.g., April–March) | Common in jurisdictions or industries with regulatory/tax year conventions (e.g., UK, Japan, US federal government) |
| 4-4-5 / 4-5-4 Retail Calendar | 13 periods (or 12 periods of varying week-length groupings: 4 weeks, 4 weeks, 5 weeks) aligned to weeks rather than calendar months | Retail and consumer goods, where weekly sales comparability matters more than calendar-month alignment |
| Special Periods | Additional periods (typically periods 13–16) beyond the 12 operational periods, used exclusively for year-end audit adjustments | Appended to any of the above variant types when audit adjustment segregation is required |

$$Period_n = [StartDate_n, EndDate_n], \quad n \in \{1, ..., 12\;(\text{or } 13)\} \cup \{Special_1, ..., Special_4\}$$

**Key Points**

- The fiscal year variant is assigned at the company code level, meaning different company codes within the same corporate group can operate on entirely different fiscal calendars (e.g., a US subsidiary on a calendar year and a UK subsidiary on an April–March year), which is a common source of complexity in cross-company code controlling areas and group consolidation.
- Special periods exist purely for audit/adjustment postings after normal operational activity has concluded for the year; they are not periods in which day-to-day MRP-driven transactions (goods receipts, order confirmations) are expected to post.
- A 4-4-5 retail calendar's non-calendar-month period boundaries can complicate demand forecasting and MRP's period-based reporting views if forecast data is maintained in true calendar months while financial reporting uses retail periods — a reconciliation point often addressed through a mapping table between the two calendar structures.

### Posting Periods and Period Control

A **posting period** is the specific, currently-open time window within a fiscal year variant into which financial documents can be recorded. At any given time, typically one or two periods are open (the current period, and often the prior period during a transition/close window), while all other periods are closed to prevent inadvertent backdated postings.

```mermaid
flowchart LR
    A[Period 8: Closed] --> B[Period 9: Open<br/>Current Period]
    B --> C[Period 10: Open<br/>Transition Window]
    C --> D[Period 11: Closed]
    E[Goods Receipt Posted] --> F{Posting Date<br/>Falls in Open Period?}
    F -->|Yes| G[Posting Successful]
    F -->|No| H[Error: Period Closed<br/>Posting Rejected]
```

#### Period Control by Account Type

Posting period control is often further refined by account type or transaction type, allowing, for example, materials management postings to remain open slightly longer than general ledger postings during a close cycle:

| Control Dimension | Purpose |
| --- | --- |
| Account Type-Specific Period Control | Different open/closed windows for asset postings, materials management postings, vendor/customer postings |
| Posting Period Variant | A reusable period-control configuration assigned to one or more company codes, defining exactly which periods are open for which account types |
| Authorization-Based Period Override | Special authorization allowing designated users (e.g., controllers) to post into an otherwise closed period for correction purposes |

**Key Points**

- MRP-generated purchase requisitions and planned orders carry no fiscal period restriction themselves — they exist purely in operational planning time. It is only the *execution* documents (goods receipt, invoice receipt, order confirmation, order settlement) derived from them that are subject to posting period controls.
- A materials management transaction (e.g., a goods receipt against an MRP-generated purchase order) attempted with a posting date in a closed period will be rejected by the system, forcing either a posting date correction to the current open period or an authorized period reopening — a frequent operational friction point at month-end when physical receipts lag paperwork.
- Because MRP continues generating new planned orders and requisitions in real time regardless of period status, planners must distinguish between "the plan says this should happen on this date" (unconstrained by period control) and "this transaction can actually be posted today" (constrained by period control) — a distinction particularly relevant during extended month-end close windows.

### Interaction Between Fiscal Periods and MRP-Driven Transaction Timing

While MRP's scheduling and netting logic operates on a continuous calendar (dates, not fiscal periods), several practical interactions arise between the two:

| Scenario | Effect |
| --- | --- |
| Period-end goods receipt cutoff | A shipment physically arriving on the last day of a closing period may be posted in the next period if warehouse processing lags, shifting the inventory increase (and MRP's visibility of it) by one fiscal period even though physical receipt occurred earlier |
| Order settlement timing | Production order settlement (which posts actual costs and finished goods value) is typically run as a period-end batch process, meaning MRP-driven production completed mid-period may not reflect final settled costs until the period-end settlement run executes |
| Backdated corrections | A correction to an MRP-relevant master data field (e.g., a retroactive standard cost change) made in a still-open prior period can trigger recalculation of variances for transactions already posted in that period |
| Special period year-end adjustments | Physical inventory count adjustments or valuation corrections posted to a special period do not retroactively alter the planning-relevant stock quantity MRP already used for its operational netting during the year |

**Key Points**

- MRP's netting calculation always reflects the *current, real-time* stock and order situation regardless of fiscal period status — a closed prior period does not "hide" stock or orders from MRP's view of the present.
- The primary point of friction is not MRP's calculation itself but the *execution* of MRP's output at period boundaries: a planner attempting to post a goods receipt or confirm a production order against an MRP-driven document may encounter a closed-period error if the transaction date has not been updated to the newly opened period.
- Standard cost changes and period-end valuation adjustments, while posted for financial reporting purposes, do not retroactively alter the historical net requirements calculation MRP already performed — MRP is not re-run to reflect these financial-only corrections unless a genuine change in quantity or master data planning parameters also occurred.

### Cross-Structure Integration Summary

| Object | Assigned To | MRP-Related Interaction |
| --- | --- | --- |
| Fiscal Year Variant | Company Code | Defines the period structure that governs *when* MRP-triggered financial postings (not the planning calculation itself) can be recorded |
| Posting Period Variant | Company Code (or shared across several) | Controls which periods are currently open for goods receipt, invoice, and settlement postings |
| Special Periods | Fiscal Year Variant | Reserved for audit adjustments, not populated by routine MRP-driven transactional activity |
| Period-End Settlement | Controlling Area (via Cost Objects) | Finalizes actual costs for MRP-generated production/maintenance orders, typically as a batch process aligned to period close |

**Example**

A manufacturing company code operates on a calendar-year fiscal variant with monthly periods, currently in Period 9 (September), with Period 8 already closed.

1. On September 29th, MRP generates a purchase requisition for a critical component with a required delivery date of September 30th.
2. The vendor ships on September 29th, but due to receiving dock backlog, the warehouse team does not process the goods receipt transaction until October 2nd.
3. Although the physical material effectively became "known" to the buyer earlier, the goods receipt posts with an October 2nd date, landing in Period 10 — meaning the inventory increase (and its financial value) appears in October's books, not September's, even though the underlying MRP-driven procurement cycle began and was largely fulfilled within September.
4. Meanwhile, MRP's real-time net requirements calculation, run daily, already reflected the incoming purchase order as a scheduled receipt from the moment it was created — the fiscal period status of Period 8, 9, or 10 had no bearing on MRP's own planning visibility of this supply.
5. At September's period-end close, the controller's team reviews open goods-in-transit and confirms this shipment's late posting is a legitimate timing difference rather than a data error, allowing Period 9 to close without a manual adjustment for this specific transaction.

[Inference] The specific configuration object names (fiscal year variant, posting period variant, special periods, account-type-specific period control) follow SAP ERP/S4HANA financial accounting conventions as a widely referenced implementation pattern; other platforms (Oracle Cloud's "accounting calendar" and "period status," Microsoft Dynamics 365's "fiscal year" and "ledger period") use analogous but differently named constructs, while the underlying separation between MRP's continuous-time planning calculation and fiscal-period-constrained financial posting execution is a general architectural characteristic of ERP systems.

### Next Steps

- **Related Topics**:
  - Period-End Close Processes and Production Order Settlement
  - Goods-in-Transit and Period Cutoff Reconciliation
  - Standard Cost Estimate Release Timing and Fiscal Period Alignment
  - Physical Inventory and Special Period Adjustments
  - 4-4-5 Retail Calendar Demand Forecasting Alignment
  - Authorization Controls for Period-End Posting Overrides