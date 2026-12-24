## Long Lead Item Planning

### Overview

Long Lead Item Planning addresses the ERP/MRP mechanisms for identifying, prioritizing, and accelerating procurement of materials whose lead time is disproportionately long relative to the overall project schedule — often long enough that, if not ordered early, the item alone would push out the entire project completion date. In Engineer-to-Order (ETO) environments, long lead items (LLIs) frequently sit on or near the critical path, making their planning treatment materially different from standard MRP-driven procurement.

### Defining Long Lead Items

#### What Qualifies

An item is typically classified as "long lead" when its procurement/manufacturing lead time:

- Exceeds a defined threshold relative to total project duration (e.g., lead time > 12 weeks, or lead time consuming more than some percentage of total project float)
- Is comparable to or exceeds the time available before the item is needed at the current planning point
- Comes from a limited or sole-source supplier with constrained capacity (forgings, castings, large transformers, specialty alloys, custom-engineered components)

#### Common Characteristics

| Characteristic | Example |
| --- | --- |
| Complex/custom manufacturing | Large forged shafts, custom gearboxes, pressure vessels |
| Limited supplier base | Sole-source electronics, certified aerospace castings |
| Raw material scarcity/constraints | Specialty alloys, rare-earth components |
| Regulatory/certification lead time | Items requiring third-party inspection/certification before shipment |
| High engineering content | Items requiring supplier design collaboration before manufacture begins |

### Identification: Lead Time vs. Schedule Float Analysis

The core planning logic compares each component's cumulative lead time against the **time available** before it's needed, as derived from the network schedule (see Work Breakdown Structure and Network Planning):

$$\text{Lead Time Risk} = \text{Component Lead Time} - \text{Time Until Required Date}$$

A positive result indicates the item, if not expedited or pre-ordered, will delay the network activity that consumes it — and potentially the entire project if that activity sits on the critical path.

```mermaid
flowchart TD
    BOM[Project BOM /<br/>Component List] --> LT[Extract Cumulative<br/>Lead Time per Item]
    NET[Network Schedule] --> RD[Required Date<br/>per Component]
    LT --> CMP{Lead Time vs.<br/>Time Available}
    RD --> CMP
    CMP -->|Lead Time exceeds<br/>available time| FLAG[Flag as Long<br/>Lead Item]
    CMP -->|Sufficient time| STD[Standard MRP<br/>Procurement]
    FLAG --> EXP[Expedited/Early<br/>Procurement Action]
```

**Example**

| Component | Cumulative Lead Time | Required Date (from network) | Days Until Required | Lead Time Risk |
| --- | --- | --- | --- | --- |
| Standard bearing | 2 weeks | Week 20 | 140 days | Negative (safe) |
| Custom forged shaft | 22 weeks | Week 18 | 126 days | +28 days (LLI — at risk) |
| Control panel PLC | 8 weeks | Week 10 | 70 days | −14 days (safe) |
| Large casting | 26 weeks | Week 24 | 168 days | +14 days (LLI — at risk) |

The custom forged shaft and large casting both require procurement action *before* the network's calculated required date would normally trigger a purchase requisition under standard time-phased MRP logic.

### Planning Treatment: Departures from Standard MRP

#### 1. Early/Preliminary Procurement Release

Rather than waiting for the network activity's dependent requirement to reach the planning time fence, long lead items are often released for procurement based on **preliminary/rough specifications**, sometimes before final engineering design is complete.

- **Long-lead procurement package**: A subset of specifications sufficient for the supplier to begin (material grade, envelope dimensions, key interfaces) issued ahead of the complete engineering release
- **Risk**: Ordering against incomplete specs risks costly rework/change orders if final design deviates (see Engineering Change Impact on Projects) — this is a deliberate schedule-vs-risk trade-off, not a standard MRP behavior

#### 2. Advance Purchase Requisition / Direct PO Creation

Standard MRP creates a planned order that converts to a requisition only when the requirement falls within the planning horizon. For LLIs, planners often **manually pull forward** the requisition — issuing a purchase requisition or PO directly at project kickoff or design-freeze, independent of the network's calculated requirement date, specifically to consume the lead time in parallel with early engineering rather than sequentially after it.

#### 3. Long Lead Item Register / Watch List

Many ETO planning processes maintain (either as a formal ERP report or an auxiliary tracking tool) a **dedicated long lead item list**, separate from the standard MRP exception report, containing:

- Item description and specification status
- Supplier and confirmed/quoted lead time
- Required-on-site date (derived from network)
- Current order status (RFQ issued, PO placed, in production, in transit)
- Risk flag/buffer remaining

This register is typically reviewed in dedicated project status meetings at a cadence tighter than the standard MRP exception review, given the outsized schedule risk each item carries.

### Integration with Network Planning

Long lead procurement activities are often modeled as **explicit network activities** in their own right (not just material components attached to a fabrication activity), so their duration and float are visible directly in the critical path calculation:



```
Activity: "Procure Custom Forged Shaft"
  Duration: 22 weeks (supplier-confirmed lead time)
  Predecessor: Preliminary Design Freeze (not full engineering release)
  Successor: Machining Operation (network activity consuming the shaft)
```

By modeling procurement as a scheduled activity with its own duration, the network's forward/backward pass (see Work Breakdown Structure and Network Planning) naturally surfaces whether the item is critical or has float — removing the need for a separate ad hoc lead-time comparison once this modeling is in place.

### Supplier Engagement Strategies for LLIs

| Strategy | Description |
| --- | --- |
| **Letter of Intent (LOI) / Advance Commitment** | Formal commitment to a supplier to reserve capacity/slot before final PO terms are settled, compressing effective lead time |
| **Blanket/Framework Agreements** | Pre-negotiated terms with a long-lead supplier for a product family, allowing faster release-against-agreement rather than full RFQ cycles per project |
| **Capacity Reservation** | Paying a premium or providing a forecast commitment to reserve supplier production slots ahead of firm order |
| **Design Collaboration** | Early supplier involvement in design (DFM/DFS input) to avoid late-stage spec changes that would restart the lead-time clock |

[Inference] The specific mix of these strategies is generally driven by supplier relationship maturity and category strategy rather than the ERP system itself — the ERP's role is primarily to flag the risk and track the resulting commitment, not to select the mitigation strategy.

### Risk Buffering and Schedule Protection

Because LLIs frequently sit on the critical path, project schedules often build in explicit protection:

- **Schedule buffer/reserve** placed after the long-lead procurement activity and before its consuming activity, sized to the confidence level of the supplier's quoted lead time
- **Critical Chain-style buffer management** [Inference — this reflects Critical Chain Project Management practice, which is a distinct scheduling methodology from standard CPM and may or may not be implemented depending on the organization's chosen methodology]: monitoring buffer consumption rate rather than just the raw date, to give earlier warning of schedule erosion
- **Dual-sourcing evaluation**: For especially critical LLIs, assessing whether a second, faster (if costlier) supplier justifies the premium against project-level schedule risk

### Cost Implications

Long lead procurement carries specific costing considerations layered on top of standard project costing (see Project Costing and Revenue Recognition):

- **Cancellation/termination liability**: Ordering ahead of finalized design means exposure to cancellation charges if the item is later deemed unnecessary or must be significantly reworked
- **Expediting premiums**: Rush fees or capacity-reservation premiums paid specifically to compress lead time count as direct project cost, distinct from the item's base price
- **Commitment tracking**: Even before goods receipt, LLI purchase requisitions/POs represent significant **committed cost** against the WBS element's budget — critical for accurate cost-to-complete and EAC visibility, since these commitments can represent a disproportionate share of total project value relative to their line-item count

**Example**

A project with a $750,000 total EAC has $60,000 in actual costs posted to date but has already committed $310,000 via long-lead purchase orders for the forged shaft and large casting. A cost report showing only $60,000 "spent" dramatically understates the project's true financial exposure and remaining budget flexibility — commitment reporting is what surfaces the full $370,000 exposure.

### Key Points

- Long lead items are identified by comparing cumulative procurement/manufacturing lead time against the time available per the network schedule, not by a fixed universal threshold
- Standard MRP time-phased logic is often insufficient for LLIs — planners frequently pull requisitions/POs forward manually or via a dedicated long-lead procurement process, ahead of final engineering release
- Modeling long-lead procurement as explicit network activities (rather than only as material components) integrates lead-time risk directly into the critical path calculation
- Ordering against preliminary specifications trades schedule protection against engineering-change/rework risk
- Committed cost from LLI purchase orders is essential to track separately from actuals, since it often represents disproportionate project financial exposure relative to line-item count
- A dedicated long lead item register/watch list, reviewed at tighter cadence than standard MRP exceptions, is common practice given the outsized schedule impact of these items

**Conclusion**

Long Lead Item Planning exists because standard time-phased MRP logic — which triggers procurement action based on calculated requirement dates — is structurally too late for items whose lead time rivals or exceeds the schedule slack available to absorb them. By explicitly flagging these items, modeling their procurement as schedule-visible network activities, and often authorizing early release against preliminary specifications, ETO planners convert a passive MRP exception into an actively managed schedule-protection strategy, at the accepted cost of increased rework/cancellation risk and disproportionate early commitment exposure against the project budget.

**Related Topics**

- Work Breakdown Structure and Network Planning (critical path and float)
- Engineering Change Impact on Projects (risk of ordering against preliminary specs)
- Project Costing and Revenue Recognition (committed cost and EAC visibility)
- Supplier Capacity Reservation and Blanket Agreement Strategies
- Critical Chain Project Management and Buffer Management
- Advanced Planning Systems (APS) for Constraint-Based Scheduling
- Should-Cost Analysis for Long-Lead Custom Components