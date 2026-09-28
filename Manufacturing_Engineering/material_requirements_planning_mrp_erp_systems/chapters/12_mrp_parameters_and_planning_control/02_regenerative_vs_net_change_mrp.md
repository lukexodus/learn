## Regenerative vs Net Change MRP

### Definition and Purpose

Regenerative MRP and Net Change MRP are the two fundamental processing modes by which an MRP system recalculates time-phased net requirements and planned orders in response to changes in demand, supply, or inventory status. They differ in **scope**: Regenerative MRP recalculates the entire plan for every item in the item master from scratch, while Net Change MRP recalculates only the specific items directly or indirectly affected by a detected change since the last planning run. Both approaches produce the same underlying MRP logic (gross-to-net requirements calculation, lot sizing, planned order generation) — the distinction is entirely about **how much of the plan is reprocessed and how often**.

### Regenerative MRP

**Definition**

Regenerative MRP recalculates the complete MRP plan for every item in the system — exploding every Bill of Materials (BOM) level, recalculating every net requirement, and regenerating every planned order — typically run as a **full batch process** on a scheduled cadence (commonly nightly, weekly, or at another fixed interval).

**Processing Characteristics**

- Every item, regardless of whether anything about its demand or supply situation has changed, is fully reprocessed from the top of the BOM structure down through every level.
- The entire planning horizon is recalculated for every item during each regeneration run.
- Because it is a full recalculation, regenerative MRP produces a completely fresh, internally consistent plan every time it runs — there is no risk of stale or partially updated data from a prior run persisting into the current one.

**Typical Cadence**

Regenerative MRP runs are commonly scheduled during off-peak hours (e.g., overnight batch processing) given the significant computational load of recalculating the entire item master, particularly for organizations with large, multi-level BOM structures [Unverified — specific scheduling practices and computational duration vary substantially by organization size, item count, BOM complexity, and system infrastructure].

### Net Change MRP

**Definition**

Net Change MRP recalculates only the items affected by a change that has occurred since the last planning run — new customer orders, forecast revisions, inventory transactions, engineering changes, or supply disruptions. Rather than reprocessing the entire item master, the system identifies the specific items impacted by each change and reprocesses only those items and their dependent (lower-level) components.

**Processing Characteristics**

- Changes are detected and flagged as they occur (e.g., a new sales order is entered, a receipt is posted, a BOM is revised), and the system maintains a list of items requiring reprocessing.
- Only the flagged items — and any lower-level components affected through BOM explosion of the flagged items' revised planned orders — are recalculated.
- Because processing is triggered by specific changes rather than a fixed schedule, net change MRP can, in principle, run more frequently (even continuously or near-real-time) since each run processes a much smaller subset of the total item population.

**Typical Cadence**

Net change MRP is often run more frequently than regenerative MRP — potentially several times per day, or in some system architectures, continuously as changes are detected — since the processing burden per run is proportional to the number of affected items rather than the full item master [Unverified — actual run frequency and whether "continuous" processing is truly real-time or a very frequent batch interval depends on the specific ERP/MRP system architecture].

### Comparative Analysis

| Aspect | Regenerative MRP | Net Change MRP |
| --- | --- | --- |
| Scope of recalculation | Entire item master, every item, full BOM explosion | Only items affected by a detected change, plus their dependents |
| Typical run frequency | Scheduled batch (e.g., nightly, weekly) | More frequent; potentially multiple times per day or near-continuous |
| Computational load per run | High — full recalculation of all items | Lower per run — proportional to number of changed items |
| Data consistency | Fully consistent — entire plan is fresh at every run | Requires careful change-tracking logic to ensure all affected dependents are correctly identified and reprocessed |
| Risk of accumulated inconsistency | Low — full recalculation eliminates drift between runs | Higher — if change-detection logic misses a dependency, inconsistencies can accumulate until the next full regeneration or reconciliation |
| System nervousness exposure | Lower — changes are absorbed in a single comprehensive run, and planners see one consolidated set of updates at a time | Higher — frequent, incremental updates can produce more frequent visible changes to planned orders, a contributing factor to "MRP nervousness" |
| Suitability for large item masters | Can become time-consuming as item count and BOM complexity grow | Scales better in principle, since only a subset of items is processed per run |

**Key Points**

- Regenerative MRP's key strength is *consistency*: because the entire plan is rebuilt from scratch every run, there is no possibility of latent inconsistency between items that were processed at different times with different underlying data.
- Net Change MRP's key strength is *responsiveness*: because only affected items are reprocessed, the system can reflect new information (a new order, a cancelled order, a schedule change) much faster than waiting for the next full regenerative cycle.
- Net Change MRP's frequent, incremental updates are a commonly cited contributor to "MRP nervousness" — the phenomenon where planned orders shift in timing or quantity more often than is operationally desirable, since each change triggers an immediate, visible reprocessing of affected items rather than being absorbed into a single periodic batch update [Unverified — the degree to which net change processing specifically drives nervousness, versus other contributing factors like lot-sizing technique or forecast volatility, is discussed in MRP literature but depends on the specific system and change-management practices in place].
- Many practical MRP implementations use a **hybrid approach**: net change processing for frequent, responsive updates during the operational day, combined with periodic full regenerative runs (e.g., weekly) to ensure complete consistency and catch any accumulated discrepancies that incremental processing might have missed [Unverified — the specific prevalence and configuration of hybrid approaches varies by ERP platform and organizational practice].

### Processing Logic Flow Comparison

```mermaid
flowchart TD
    A[MRP Processing Trigger] --> B{Processing Mode?}
    B -- Regenerative --> C[Recalculate Entire Item Master]
    C --> D[Explode Every BOM Level for Every Item]
    D --> E[Recalculate Net Requirements for All Items]
    E --> F[Regenerate All Planned Orders]
    F --> G[Produce Fully Consistent, Fresh Plan]

    B -- Net Change --> H[Detect Changes Since Last Run]
    H --> I[Identify Directly Affected Items]
    I --> J[Trace Dependent Lower-Level Components via BOM]
    J --> K[Recalculate Net Requirements Only for Affected Items]
    K --> L[Regenerate Planned Orders Only for Affected Items]
    L --> M[Merge Updated Records into Existing Plan]
```

### Advantages and Limitations

**Key Points**

**Regenerative MRP — Advantages:**

- Guarantees full plan consistency, since every item is recalculated using the same current data snapshot at the same time.
- Simpler underlying logic — no need for sophisticated change-detection and dependency-tracing mechanisms.
- Easier to audit and validate, since each run produces a complete, self-contained plan rather than an accumulation of incremental updates.

**Regenerative MRP — Limitations:**

- High computational load, particularly for organizations with large item masters and deep, complex BOM structures, often necessitating off-peak batch scheduling rather than intraday responsiveness.
- Slower to reflect urgent changes (a new rush order, a critical supply disruption) since the update must wait for the next scheduled regeneration run.

**Net Change MRP — Advantages:**

- Faster responsiveness to changes, supporting more agile planning in dynamic demand or supply environments.
- Lower computational load per run, since only a subset of the item master is reprocessed.
- Better suited to environments requiring frequent intraday visibility into the impact of new orders or supply changes.

**Net Change MRP — Limitations:**

- Requires robust, accurate change-detection and dependency-tracing logic; if the system fails to correctly identify all items affected by a given change (particularly complex multi-parent or multi-level dependencies), inconsistencies can silently persist until caught by a subsequent full regeneration or manual review [Inference — this risk follows directly from the incremental nature of net change processing, which depends entirely on correctly identifying the scope of each change's downstream impact].
- More frequent incremental updates can contribute to system nervousness, generating more frequent visible changes to planned order timing and quantity than planners may find operationally manageable.
- Over time, without periodic full regeneration, minor processing discrepancies or edge cases in change-detection logic can accumulate, potentially degrading plan accuracy relative to a freshly regenerated plan.

### Practical Implementation Notes

- **Hybrid Scheduling Pattern:** A common practical configuration combines net change processing for daily operational responsiveness with a scheduled full regenerative run (e.g., weekly or bi-weekly) to reset the plan to a fully consistent baseline and catch any accumulated discrepancies.
- **Change Detection Scope:** When implementing or configuring net change MRP, careful attention should be paid to ensuring the change-detection logic correctly traces all downstream dependencies — including multi-parent components (see Lot Sizing Effects on Lower Level Demand) — since an incompletely traced change can leave affected lower-level items out of sync with their parent's actual current requirements.
- **System Nervousness Mitigation:** Organizations using net change MRP frequently pair it with time fences and firm planned orders to limit how much near-term planned orders can shift as a result of frequent incremental reprocessing, protecting execution-level stability while still benefiting from responsive planning further out in the horizon.
- **Infrastructure Considerations:** The choice between regenerative and net change (or a hybrid) is often influenced by underlying system architecture and computational capacity — modern, higher-performance ERP infrastructure has made frequent or even continuous net change processing more feasible than in earlier generations of MRP systems [Unverified — this reflects general trends in computing capability referenced in production-planning literature rather than a specific benchmarked claim].

### Related Topics

- MRP System Nervousness and Time Fences
- Firm Planned Orders and Order Freezing
- Bill of Materials (BOM) Explosion and Multi-Level MRP Logic
- Planning Horizon and Time Bucket Selection
- Lot Sizing Effects on Lower Level Demand
- Pegging and Where-Used Analysis in MRP
- Rolling Horizon Planning and Re-Planning Cadence
- ERP System Architecture and Batch Processing Design