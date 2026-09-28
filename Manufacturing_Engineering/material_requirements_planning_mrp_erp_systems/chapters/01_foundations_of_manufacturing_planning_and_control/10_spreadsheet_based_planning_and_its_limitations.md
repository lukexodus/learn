## Spreadsheet Based Planning and Its Limitations

### Definition and Context

Spreadsheet-based planning refers to the use of general-purpose spreadsheet applications (Microsoft Excel, Google Sheets, LibreOffice Calc) as the primary tool for manufacturing planning and control activities — demand forecasting, master production scheduling (MPS), material requirements planning (MRP) calculations, inventory tracking, capacity planning, and production scheduling. It typically represents either the entry point for small manufacturers before adopting dedicated ERP/MRP systems, or a supplementary layer used alongside a formal ERP system for ad-hoc analysis, exception handling, and "what-if" scenarios.

### Historical Role in Manufacturing Planning

Before the widespread adoption of MRP software in the 1970s–1990s and later integrated ERP suites, manual and ledger-based planning was the norm. Spreadsheets, emerging with VisiCalc (1979) and later Lotus 1-2-3 and Excel, became the natural digitization of these manual methods. They allowed planners to:

- Replace paper-based bill of materials (BOM) explosions with formula-driven calculations
- Build simple time-phased requirement tables (period-by-period demand vs. supply)
- Track on-hand inventory and open orders in tabular form
- Perform basic reorder point and economic order quantity (EOQ) calculations

For small-batch or low-SKU-count manufacturers, this remains a viable low-cost entry point today.

### Core Spreadsheet Planning Techniques

**Key Points**

- Time-phased records: Rows represent items/SKUs, columns represent time buckets (weeks/months), with gross requirements, scheduled receipts, projected on-hand, and planned order releases calculated via formulas.
- BOM explosion via lookup formulas: `VLOOKUP`/`INDEX-MATCH`/`XLOOKUP` functions link parent-item demand to component requirements across linked sheets.
- Safety stock and reorder point formulas: Static or semi-dynamic calculations based on average demand and lead time.
- Capacity checks: Simple aggregation of planned order hours against a stated capacity constant per work center.
- Pivot tables: Used for demand aggregation, exception reporting, and variance analysis.

**Example**

A basic single-level time-phased record in spreadsheet form:

| Period | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 100 | 150 | 100 | 200 |
| Scheduled Receipts | 100 | 0 | 0 | 0 |
| Projected On-Hand | 50 | 0 | -100 | -300 |
| Planned Order Receipt | 0 | 0 | 100 | 200 |
| Planned Order Release | 0 | 100 | 200 | 0 |

The "Projected On-Hand" row is typically implemented as a cumulative formula:

$$OnHand_t = OnHand_{t-1} + Receipts_t - GrossReq_t$$

In Excel this might appear as `=C4+C3-C2` dragged across each period column, with a conditional `IF` statement triggering a planned order release when projected on-hand falls below zero or below a safety stock threshold.

### Structural Limitations

**Key Points**

- **No true multi-level BOM explosion engine**: Spreadsheets require manually chained lookups across multiple linked tabs/files to explode a multi-level BOM into component-level requirements. Each additional BOM level multiplies formula complexity and the risk of broken references.
- **Lack of a single source of truth**: Data (inventory counts, lead times, BOM structure) is frequently duplicated across multiple files or tabs maintained by different planners, causing version drift.
- **No transactional integrity**: Unlike a database-backed ERP/MRP system, spreadsheets have no locking, no audit trail, and no atomic transaction guarantees — two people editing the same file can silently overwrite each other's changes.
- **Manual recalculation triggers**: Full explosion of the MRP logic (netting, lot-sizing, offsetting) generally requires the user to manually initiate or verify recalculation; on large sheets this can be slow, and formulas silently reference stale data if a link breaks.
- **No native support for pegging**: Tracing which specific end-item demand generated a given component requirement (pegging) is essentially unautomatable at scale in a spreadsheet.
- **Limited lot-sizing logic**: Implementing lot-for-lot, EOQ, period order quantity, or Wagner-Whitin algorithms requires custom formulas or macros that are rarely validated against standard MRP logic.
- **No real-time integration**: Spreadsheets are disconnected from shop floor data capture, purchasing systems, and financial systems, requiring manual re-entry and creating latency between actual events and planning data.
- **Poor scalability**: Beyond a few hundred SKUs or a handful of BOM levels, spreadsheet files become large, slow, and prone to crashing or corruption.
- **Weak error-checking**: Formula errors (a dragged cell reference pointing to the wrong row, a broken `VLOOKUP` range) are frequently invisible until they produce a materially wrong planning signal.
- **No workflow/approval controls**: There is no structured mechanism for order approval, exception flagging, or role-based access control.
- **Version control chaos**: Files named `MRP_Final_v3_USE_THIS_ONE.xlsx` are a well-documented symptom of the absence of built-in change history and concurrent-access management.

### Comparison: Spreadsheet Planning vs. Dedicated MRP/ERP Systems

| Capability | Spreadsheet-Based Planning | Dedicated MRP/ERP System |
| --- | --- | --- |
| Multi-level BOM explosion | Manual, formula-chained | Automated, recursive engine |
| Data source of truth | Distributed across files | Centralized database |
| Concurrent multi-user editing | Prone to conflicts/overwrites | Transactional, locking |
| Lot-sizing algorithms | Custom, unvalidated | Standardized (LFL, EOQ, POQ, Wagner-Whitin) |
| Pegging/traceability | Not practical | Built-in |
| Audit trail | None by default | Standard feature |
| Real-time shop floor/PO integration | None (manual re-entry) | Native or via interfaces/EDI |
| Scalability (SKU count) | Low-to-moderate | High |
| Exception messaging | Manual review | Automated (e.g., reschedule-in, reschedule-out) |
| Cost | Low (existing software) | Moderate to high (licensing, implementation) |

### Common Failure Modes in Practice

**Key Points**

- **Broken link cascades**: A moved or renamed source file breaks external references across dependent planning sheets without obvious warning.
- **"Fat finger" propagation**: A single incorrect manual override in a formula-driven cell can silently propagate through hundreds of downstream calculations.
- **Shadow IT proliferation**: Individual planners build personal spreadsheet tools that are not shared, documented, or maintained, creating organizational knowledge risk when that person leaves.
- **Reconciliation burden**: Significant planner time is consumed reconciling spreadsheet figures against the "official" ERP or accounting system numbers rather than performing value-added planning analysis.
- **False precision**: Spreadsheets can create an illusion of analytical rigor (decimal-point outputs) while resting on stale or manually-entered input data.

[Inference] The specific point at which spreadsheet-based planning becomes untenable (in terms of SKU count, BOM depth, or number of planners) varies significantly by organization, product complexity, and spreadsheet governance discipline, so no universal numeric threshold should be treated as authoritative.

### When Spreadsheet Planning Remains Appropriate

- Very low SKU count (single-digit to low tens) with shallow (1–2 level) BOM structures
- Single-planner operations without a need for multi-user concurrent access
- Prototype or pilot-stage manufacturing before formal systems are justified
- Supplementary "what-if" scenario modeling layered on top of, not replacing, a system-of-record ERP/MRP (e.g., exporting ERP data to Excel for ad-hoc sensitivity analysis)

### Illustrative Diagram: Spreadsheet Planning Data Flow and Failure Points (svg_diagram)

```mermaid
flowchart TD
    A[Sales Forecast Sheet] -->|manual copy-paste| B[Master Schedule Sheet]
    B -->|VLOOKUP to BOM Sheet| C[BOM Explosion Sheet]
    C -->|manual link, prone to breaking| D[Component Requirements Sheet]
    D -->|manual re-entry| E[Inventory On-Hand Sheet]
    E -->|manual calculation| F[Planned Order Sheet]
    F -->|manual export/email| G[Purchasing]
    F -->|manual export/email| H[Shop Floor Schedule]
    style A fill:#f9f9f9,stroke:#333
    style B fill:#f9f9f9,stroke:#333
    style C fill:#f9f9f9,stroke:#333
    style D fill:#f9f9f9,stroke:#333
    style E fill:#f9f9f9,stroke:#333
    style F fill:#f9f9f9,stroke:#333
    G[Purchasing - no system feedback loop]
    H[Shop Floor - no system feedback loop]
```

The diagram highlights the recurring structural weakness: every arrow represents a manual, unaudited hand-off rather than an automated data pipeline, and there is no feedback loop returning actual purchasing or shop floor execution data back into the planning sheets automatically.

### Transition Path Toward Formal MRP/ERP

**Next Steps**

- Data structure audit: inventory master, BOM master, routing/work center master as a prerequisite for any system migration
- Item master and BOM cleansing prior to system data load (garbage-in/garbage-out risk is amplified in automated MRP logic)
- Evaluation of MRP/ERP systems appropriate to organizational scale (entry-level cloud MRP vs. full ERP suite)
- Change management planning: spreadsheet-based planners often resist migration due to familiarity and perceived flexibility loss
- Parallel-run period: running spreadsheet and new system in parallel to validate output consistency before full cutover

**Related Topics**

- Manual/Card-Based Planning Systems (Kanban, Two-Bin)
- Evolution from Reorder Point Systems to Time-Phased MRP
- Bill of Materials (BOM) Structures and Levels
- Master Production Scheduling (MPS)
- MRP Logic: Netting, Lot-Sizing, and Time-Phasing
- ERP System Selection Criteria for Manufacturers
- Data Governance and Master Data Management in Manufacturing
- Shadow IT Risk in Operations Management