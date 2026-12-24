## Low Level Codes and Processing Sequence

### Definition

A low-level code (LLC) is an integer assigned to every item in the item master, representing the **deepest level at which that item appears across every Bill of Materials in which it is used**. Low-level codes exist to solve a single structural problem: when a component is used in multiple parent assemblies at different depths within the overall product structure, MRP must not calculate that component's net requirement until *all* of its parent-level demand — from every assembly, at every depth — has been fully determined. The low-level code is the mechanism that guarantees this.

### Why Processing Sequence Matters

MRP does not explode and net one complete product structure at a time, in isolation. Real manufacturing environments have extensive **component commonality** — the same fastener, bracket, or sub-assembly appears across dozens or hundreds of different finished goods, often at different depths within each one's individual BOM. If MRP processed items in an arbitrary or single-BOM-at-a-time order, a shared component could be netted after receiving demand from only some of its parents, producing an artificially low (understated) gross requirement and a resulting shortage that MRP itself failed to detect.

### Formal Definition

$$\text{LowLevelCode}(i) = \max_{\text{all BOMs containing } i} \left(\text{depth of } i \text{ in that BOM structure}\right)$$

By convention, top-level (independently demanded, end) items are assigned **level 0**. Each subsequent level of the deepest product structure increments the code by 1.

**Example**: If Component X appears at depth 1 in Finished Good A's BOM (a direct component of A) but at depth 3 in Finished Good B's BOM (nested three levels deep, e.g., inside a sub-assembly that is itself inside another sub-assembly of B), Component X is assigned low-level code **3** — its deepest occurrence — regardless of how shallow its position is in any other single BOM.

### Low-Level Code Assignment Process

```mermaid
flowchart TD
    A["Scan Every BOM in the System"] --> B["For Each Item, Record Its Depth in Each BOM It Appears In"]
    B --> C["Assign Item's Low-Level Code = Maximum Depth Found Across All BOMs"]
    C --> D["Recalculate Whenever Any BOM Structure Changes"]
    D --> E["Sort Master Item List by Ascending Low-Level Code"]
    E --> F["MRP Processes Items Strictly in This Sorted Order"]
```

Low-level codes are **recalculated automatically** whenever a BOM structure changes (a component added, removed, or moved to a different level) — they are a derived attribute, not something a planner manually assigns or maintains directly.

### Worked Example: Multi-Product Commonality

| Item | Appears In | Depth in That BOM | Resulting Low-Level Code |
| --- | --- | --- | --- |
| Finished Good A | — | 0 | 0 |
| Finished Good B | — | 0 | 0 |
| Sub-Assembly S1 | A (direct) | 1 | — |
| Sub-Assembly S1 | B (inside S2) | 2 | **2** (deepest occurrence) |
| Sub-Assembly S2 | B (direct) | 1 | 1 |
| Bolt-M6 | A (direct) | 1 | — |
| Bolt-M6 | S1 (inside A at depth 1, and inside S1 at depth 2/3) | up to 3 | **3** (deepest occurrence) |

Sub-Assembly S1 is used directly by Finished Good A (depth 1) but is also nested inside Sub-Assembly S2 within Finished Good B's structure (depth 2). Its low-level code is set to **2**, ensuring MRP does not net S1's total requirement until *both* A's and B's (via S2's) explosion have completed and contributed their full demand.

### Processing Sequence: Strict Ascending Order

MRP processes the entire item master strictly in ascending low-level code order:

```mermaid
flowchart TD
    A["LLC 0: Process ALL Level-0 Items - Net, Lot-Size, Offset, Explode"] --> B["LLC 1: Aggregate Gross Req. from ALL Level-0 Parents"]
    B --> C["LLC 1: Process ALL Level-1 Items - Net, Lot-Size, Offset, Explode"]
    C --> D["LLC 2: Aggregate Gross Req. from ALL Level-0 and Level-1 Parents"]
    D --> E["LLC 2: Process ALL Level-2 Items"]
    E --> F["Continue Through Maximum LLC in the Item Master"]
    F --> G["Every Item Netted Exactly Once, Against Complete Demand"]
```

Every item at a given low-level code is fully processed — netted, lot-sized, offset, and (if a "Make" item) exploded — **before** MRP moves on to the next low-level code. This guarantees that by the time any item is netted, every possible source of demand for it (from every parent, at every depth, across the entire item master) has already been calculated and aggregated into its gross requirement.

### SVG Diagram: Low-Level Code Across Product Structures (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 320" font-family="Helvetica, Arial, sans-serif">
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold">Low-Level Code Determined by Deepest Occurrence (svg_diagram)</text>
<rect x="60" y="50" width="120" height="35" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="120" y="72" text-anchor="middle" font-size="11">Product A (LLC 0)</text>
<rect x="440" y="50" width="120" height="35" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="500" y="72" text-anchor="middle" font-size="11">Product B (LLC 0)</text>
<line x1="120" y1="85" x2="200" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arr7)" />
<line x1="500" y1="85" x2="420" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arr7)" />
<rect x="160" y="130" width="120" height="35" fill="#d6ecd6" stroke="#2e7d4f" />
<text x="220" y="152" text-anchor="middle" font-size="11">Sub-Assy S1 (LLC 1 via A)</text>
<rect x="360" y="130" width="120" height="35" fill="#d6ecd6" stroke="#2e7d4f" />
<text x="420" y="152" text-anchor="middle" font-size="11">Sub-Assy S2 (LLC 1 via B)</text>
<line x1="420" y1="165" x2="220" y2="220" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arr7)" />
<text x="330" y="200" font-size="10" fill="#c0392b">S1 also nested inside S2</text>
<rect x="160" y="220" width="120" height="45" fill="#f5c6c6" stroke="#c0392b" />
<text x="220" y="240" text-anchor="middle" font-size="11">Sub-Assy S1</text>
<text x="220" y="256" text-anchor="middle" font-size="11">FINAL LLC = 2</text>
<text x="220" y="270" text-anchor="middle" font-size="9">(deepest occurrence wins)</text>
</svg>

### What Happens Without Correct Low-Level Coding

If Sub-Assembly S1 in the example above were incorrectly assigned low-level code **1** (its shallowest occurrence, via Product A) rather than **2** (its true deepest occurrence, via nested use in Product B's structure), MRP would net S1's requirement immediately after processing all level-0 and level-1 items — but Product B's demand for S1 (routed through S2, itself a level-1 item) would not yet have been exploded and added to S1's gross requirement at that point. The result: S1's calculated net requirement would be understated by the full quantity Product B actually needs, and this shortage would go undetected until it surfaced as a physical stockout — precisely the failure mode low-level coding is designed to prevent.

### Low-Level Codes and BOM Maintenance

Because low-level codes are **derived, not manually maintained**, any structural BOM change — adding a component at a new depth, restructuring an assembly, introducing a new shared sub-assembly — requires the system to **recalculate low-level codes across the entire item master** before the next MRP run, not just for the directly affected items. Most systems perform this recalculation automatically as part of the regular MRP regeneration cycle, or immediately upon BOM save, depending on configuration. [Inference — the exact trigger point (immediate recalculation vs. batched into the next MRP run) is implementation-dependent across ERP platforms.]

### Relationship to Regenerative vs. Net Change Processing

Low-level code processing sequence applies identically under both regenerative and net-change MRP modes: even a net-change run, which recalculates only items affected by recent transactions, still respects the low-level code ordering among the affected items — a changed level-2 item is still processed only after all level-0 and level-1 items that might affect its demand have been (re)calculated, if they too fall within the net-change scope.

### Key Points

- Low-level code equals an item's **deepest occurrence** across every BOM it appears in, not its shallowest or average depth.
- MRP processes the entire item master in **strict ascending low-level code order**, fully completing all processing at one level before advancing to the next.
- This sequencing guarantees that any shared component accumulates **complete gross requirement from every parent** before it is netted — the core purpose of low-level coding.
- Low-level codes are a **derived, system-calculated attribute**, automatically recalculated whenever BOM structure changes, not manually assigned by planners.
- Incorrect or stale low-level codes produce **understated net requirements** for shared components — a failure mode that is often silent until it manifests as an unexpected shortage.

### Common Pitfalls

- Assuming low-level code reflects an item's "typical" or "primary" BOM position rather than its absolute deepest occurrence across all structures.
- Failing to trigger a full low-level code recalculation after a significant BOM restructuring, leaving stale codes that cause premature netting of shared components.
- Treating low-level coding as a cosmetic sorting convenience rather than a functional prerequisite for correct multi-parent netting.
- Overlooking those items whose low-level code changes as a *side effect* of an unrelated BOM change elsewhere in the product structure — a new nesting relationship introduced anywhere in the system can deepen a shared component's low-level code even if that component's own BOM lines were never directly touched.

### Related Topics

- BOM Explosion and Requirements Netting
- MRP Processing Logic Overview (Netting, Lot Sizing, Offsetting, Explosion)
- Where-Used Analysis and Common Parts Reporting
- Regenerative vs. Net Change MRP Processing
- Bill of Materials Structure and Multi-Level Product Structures
- Phantom Assemblies and Configure-to-Order BOMs
- Item Master Maintenance and Data Governance
- Pegging and Requirement Traceability