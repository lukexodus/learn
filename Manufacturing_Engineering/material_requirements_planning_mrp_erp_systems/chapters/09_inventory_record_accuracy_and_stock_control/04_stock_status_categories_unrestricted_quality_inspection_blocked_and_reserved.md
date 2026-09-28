## Stock Status Categories: Unrestricted, Quality Inspection, Blocked, and Reserved


Stock status categories (also called stock types, stock segments, or inventory statuses) classify the physical inventory of an item by its *availability and usability*, independent of *where* it is stored. A single item in a single storage location can simultaneously hold quantities in several statuses: some available to promise, some awaiting inspection, some quarantined, and some earmarked for a specific demand. In an MRP/ERP environment, status determines what MRP nets against available supply, what pickers may issue, what the financial ledger values, and what the auditor sees as usable inventory.

The terminology and exact behavior differ between vendors (SAP uses *unrestricted-use*, *quality inspection*, and *blocked* stock; Oracle uses *material status* and *subinventory* attributes; Microsoft Dynamics uses *inventory status* and *reservation hierarchy*; others use *hold codes*). The definitions below describe the widely applicable concepts. Confirm exact behavior against your specific system and version.

### Why Stock Status Matters

The MRP netting relationship uses available on-hand quantity:

$$NR_t = GR_t - SR_t - POH_{t-1} + SS$$

The value of $POH_{t-1}$ used by MRP is not the total physical quantity; it is the portion of stock designated as *plannable available*. Inflating $POH$ with quarantined or reserved material creates phantom availability and causes shortages; deflating it with available material creates unnecessary orders.

A useful decomposition of physical stock for an item at a location:

$$Q_{physical} = Q_{unrestricted} + Q_{inspection} + Q_{blocked} + Q_{other}$$

where $Q_{other}$ includes special stocks such as consignment, in-transit, returns, or subcontractor stock, depending on the system. Reservations are usually *not* a physical partition of $Q_{physical}$; they are a *claim* against a status quantity (see the Reserved section below).

**Key Points**

- Status answers "*can this stock be used, and for what?*"; location answers "*where is it?*".
- Only certain statuses are available for general issue, sale, and MRP netting.
- Status changes are inventory transactions and must be authorized, logged, and (where the system supports it) reason-coded.
- Status affects valuation and reporting differently across systems: some value all statuses, some exclude certain ones from available-to-promise, and some carry different valuation treatment for blocked stock.

### Overview of the Four Categories

| Category | Meaning | Usable for general issue/sale | Included in MRP available quantity | Typical trigger |
| --- | --- | --- | --- | --- |
| Unrestricted | Accepted, conforming, freely usable | Yes | Yes | Receipt without inspection, inspection pass, release from block |
| Quality Inspection | Held pending inspection or test | No (until released) | Configuration-dependent (often No) | Receipt of inspection-relevant material, in-process inspection lot |
| Blocked | Held out of use, not disposed of | No | No | Failed inspection, damage, recall, dispute, expiry, audit hold |
| Reserved | Earmarked for a specific demand | Only for the reserving demand | Excluded from *free* availability | Sales order, production order, project, or manual reservation |

### Unrestricted Stock

**Definition:** Stock that has been accepted, conforms to specification, and is available for any valid use: production issue, sales shipment, transfer, or sampling.

**Characteristics**

- Counted as available supply by MRP and available-to-promise (ATP) logic.
- Freely issuable to production orders, deliveries, and cost objects.
- The default destination for goods receipts of materials that do not require inspection.
- Fully valued in inventory, and its movements typically post to the general ledger.

**Common Entry Paths**

- Goods receipt of a non-inspection-relevant item.
- Usage decision "accepted" on an inspection lot (transfers stock from quality inspection to unrestricted).
- Release from blocked status after investigation or rework.
- Return of unused production material to stock.
- Finished goods confirmation from a production order.

**Common Exit Paths**

- Goods issue to production, sales, or scrap.
- Transfer to another plant or location.
- Status change to blocked or quality inspection (for example, re-inspection due to shelf-life).
- Allocation via a reservation (which restricts use but does not change the physical status in many systems).

**Example**

A distributor receives 500 units of a catalog item that is not inspection-relevant. The goods receipt posts directly to unrestricted stock, and MRP immediately counts the 500 units as available supply against open demand.

### Quality Inspection Stock

**Definition:** Stock that has been received or produced and is held pending a quality decision. It is physically on hand and owned, but it is not yet cleared for general use.

**Characteristics**

- Created automatically when an item is flagged as inspection-relevant (via an inspection type, inspection plan, or quality management setting) and a receipt or production confirmation occurs.
- Linked to an inspection lot or quality order that records the sample size, characteristics tested, and results.
- Usually excluded from general issue and shipment; some systems allow controlled exceptions (for example, issue to production under a documented "use-on-risk" or "conditional release" concession).
- Whether MRP counts quality-inspection stock as available depends on configuration. Many organizations exclude it by default to avoid planning against unproven material; others include it for items with a high pass rate and short inspection time. This is a planning policy decision, not a fixed rule.

**Inspection Lot Lifecycle**

```mermaid
flowchart TD
    A[Goods receipt or production confirmation] --> B{Inspection relevant?}
    B -- No --> U[Unrestricted stock]
    B -- Yes --> C[Create inspection lot]
    C --> D[Stock posted to Quality Inspection]
    D --> E[Sample, test, record results]
    E --> F{Usage decision}
    F -- Accept --> U
    F -- Reject --> BL[Blocked stock or return to vendor / scrap]
    F -- Accept with deviation --> UD[Unrestricted with concession record]
    F -- Rework required --> RW[Rework then re-inspect]
    RW --> D
```

**Sampling Considerations**

Inspection often uses acceptance sampling. A single-sampling plan is defined by sample size $n$ and acceptance number $c$. A lot is accepted if the number of defective units found in the sample, $d$, satisfies:

$$d \le c$$

The probability of accepting a lot with true defect rate $p$ (under a binomial approximation) is:

$$P_a(p) = \sum_{d=0}^{c} \binom{n}{d} p^{d} (1-p)^{n-d}$$

**Example**

A sampling plan with $n = 50$ and $c = 1$ applied to a lot with a true defect rate $p = 0.02$:

$$P_a = (0.98)^{50} + 50(0.02)(0.98)^{49} \approx 0.364 + 0.372 = 0.736$$

The lot has roughly a 74% chance of acceptance. Actual plans are drawn from standards such as ANSI/ASQ Z1.4 or ISO 2859; consult the applicable standard and your quality procedures for the correct plan.

**Key Points**

- Quality inspection stock is a *temporary* status; aging inspection stock is a control issue and should be reported.
- The stock is still on the balance sheet in most systems even though it is not usable.
- Inspection status should be tracked at lot/batch and, where applicable, serial level.

### Blocked Stock

**Definition:** Stock that is physically on hand but withheld from all normal use, pending a decision. It is not yet scrapped or returned; it is held in limbo under management control.

**Characteristics**

- Excluded from availability for issue, sale, and MRP netting.
- Typically requires a specific authorization to move into or out of the status.
- Remains part of the inventory valuation in most systems until scrapped, returned, or reworked. Some organizations apply a valuation reserve or write-down for blocked stock that is unlikely to be recovered; the accounting treatment depends on the applicable framework and company policy.
- Should always carry a reason code and an owner responsible for disposition.

**Common Reasons for Blocking**

| Reason | Example |
| --- | --- |
| Failed inspection | Dimension out of tolerance |
| Damage | Forklift damage or water exposure |
| Supplier recall or quality alert | Vendor notifies of contaminated lot |
| Regulatory hold | Customs, compliance, or safety investigation |
| Shelf-life expiry or near-expiry | Lot past best-before date |
| Customer or internal dispute | Returned goods awaiting evaluation |
| Audit or count investigation | Variance under review |
| Engineering change | Old revision to be withdrawn |

**Disposition Options**

- **Release to unrestricted:** After rework, re-inspection, or investigation concludes the stock is acceptable.
- **Rework:** Return to production or an inspection process (often via re-entry to quality inspection).
- **Return to vendor:** Post a return delivery and pursue a credit.
- **Scrap:** Post a scrap transaction with the associated cost to the appropriate expense account.
- **Sell as second-grade or donate:** Where allowed and properly documented.

**Accounting Pattern (Conceptual)**

A scrap posting from blocked stock under standard costing typically follows this pattern:

| Account | Debit | Credit |
| --- | --- | --- |
| Scrap / Inventory Write-off (expense) | $V$ |  |
| Inventory (asset) |  | $V$ |

where $V = Q_{scrapped} \times C_{std}$. Actual account determination is configuration-specific.

**Example**

A pallet of 200 units (standard cost $8.00) is blocked after water damage is discovered. The blocked value is:

$$V = 200 \times 8.00 = \$1{,}600$$

After insurance review, the pallet is scrapped, posting a $1,600 write-off. If instead 40 units are salvaged and re-inspected, 40 units move back to quality inspection, and 160 units are scrapped for $1,280.

**Key Points**

- Blocked stock is a control category: unmanaged blocked stock hides losses and inflates apparent inventory.
- A blocked-stock aging report should be reviewed regularly.
- Blocked and quarantine practices may be governed by regulatory frameworks in regulated industries (for example, pharmaceutical and medical device good manufacturing practice); confirm the applicable requirements for your industry.

### Reserved Stock

**Definition:** Reserved stock is inventory that has been *earmarked* to satisfy a specific future demand. A reservation is a claim that reduces the quantity available to other demands, without necessarily moving the stock or changing its physical status.

**Important Distinction**

In many ERP systems, reserved is *not* a physical stock category like unrestricted or blocked. It is a **soft allocation** (a reservation record) against stock that is in an available status, usually unrestricted. Some systems (for example, those with inventory-status hierarchies or hard allocation to a location or lot) can also implement *hard* reservations that pin specific lots or bins to a demand. Terminology and behavior vary, so determine how your system models it.

The relationship between physical and free stock is:

$$Q_{free} = Q_{unrestricted} - Q_{reserved}$$

where $Q_{reserved}$ is the sum of open reservations against that stock. Available-to-promise logic often extends this by including scheduled receipts and future demand:

$$ATP_t = Q_{free} + SR_{\le t} - GR_{committed,\le t}$$

**Types of Reservation**

- **Sales order reservation/allocation:** Ties stock to a customer order line.
- **Production order (component) reservation:** Earmarks components for a specific work order.
- **Project or WBS reservation:** Reserves stock for a project.
- **Manual reservation:** Placed by planners or warehouse staff.
- **Lot or serial-specific reservation:** Pins particular batches (for example, to satisfy a customer's lot requirement or FEFO/FIFO policy).
- **Soft vs. hard:** Soft reservations reduce free availability but can be overridden or reallocated by priority; hard reservations lock the specific stock.

**Reservation Lifecycle**

```mermaid
flowchart TD
    A[Demand created: sales order / production order / project] --> B[Reservation created]
    B --> C{Sufficient unrestricted stock?}
    C -- Yes --> D[Free stock reduced by reserved qty]
    C -- No --> E[Partial reservation and shortage signal to MRP]
    D --> F[Pick / issue against reservation]
    F --> G[Reservation consumed or fulfilled]
    B --> H[Demand cancelled or changed]
    H --> I[Reservation released back to free stock]
    E --> J[MRP creates planned order or purchase requisition]
```

**Example**

An item has 1,000 units in unrestricted stock. A production order reserves 300 and a sales order reserves 450:

$$Q_{free} = 1000 - (300 + 450) = 250$$

A new sales order for 400 units cannot be fully satisfied from free stock. Available supply is 250, so MRP is signaled to cover the 150-unit shortfall (unless a scheduled receipt within the promise horizon covers it).

**Expiry and Stale Reservations**

Reservations that are never consumed, or that remain after demand is cancelled, silently reduce free stock and cause false shortages. Controls include:

- Reservation expiry dates or requirement dates with automatic release.
- Regular reports of reservations with no matching open demand.
- Priority rules for reallocation when a higher-priority order arrives.

### Status Transitions and Control

Status changes are stock transfers or transfer postings. A representative transition matrix (permitted paths vary by system and company policy):

| From \ To | Unrestricted | Quality Inspection | Blocked | Reserved (claim) |
| --- | --- | --- | --- | --- |
| Unrestricted | n/a | Allowed (re-inspection) | Allowed | Allowed (reservation) |
| Quality Inspection | Allowed (accept) | n/a | Allowed (reject/hold) | Usually not allowed |
| Blocked | Allowed (release, authorized) | Allowed (re-inspect) | n/a | Not allowed |
| Reserved | Reservation released | Depends on system | Usually blocked until reservation resolved | n/a |

**Key Controls**

- **Authorization:** Blocking and releasing typically require role-based approval, and release from blocked often requires quality or supervisory sign-off.
- **Reason codes:** Every transition should carry a coded reason.
- **Audit trail:** Who, when, from-status, to-status, quantity, and document reference.
- **Segregation of duties:** The person who blocks should not unilaterally release without oversight, particularly for high-value or regulated stock.
- **Physical segregation:** Blocked and quality-inspection stock should be physically identified, and often physically isolated, in a marked area so that the physical reality matches the system status.

### Impact on MRP and Planning

MRP typically considers as available supply:

- Unrestricted stock (net of reservations, if the MRP configuration nets reservations as requirements or as reduced availability)
- Scheduled receipts (open purchase orders, production orders, transfer orders)
- Optionally, quality-inspection stock (configuration-dependent)

MRP typically excludes:

- Blocked stock
- Stock in special statuses, unless explicitly included (for example, returns, consignment not owned)

A conceptual plannable-availability formula (the inclusion flags are configuration choices):

$$Q_{plan} = Q_{unrestricted} + \alpha \, Q_{inspection} + \beta \, Q_{other}$$

where $\alpha, \beta \in \{0, 1\}$ indicate whether inspection and other statuses are included in the planning calculation for the given plant or item. Blocked stock is generally excluded.

**Example**

For item `PN-8800`: unrestricted = 400, quality inspection = 150, blocked = 60, reserved = 200 (claims against unrestricted). With $\alpha = 0$:

$$Q_{free} = 400 - 200 = 200 \qquad Q_{plan} = 400 + 0(150) = 400 \text{ (before reservation netting)}$$

If MRP nets reservations as requirements, the reserved 200 appears as gross requirement while 400 is on-hand supply. If reservations reduce availability directly, the net available is 200. The two views yield the same net result; the difference is how the data is presented in the MRP list.

### Impact on Inventory Record Accuracy and Counting

- **Count by status:** Physical counts must record the quantity by status (and by lot where relevant). A single "total quantity" count cannot be reconciled to a status-segmented book balance.
- **Cross-status errors:** A common variance pattern is stock physically counted in the right place but sitting in the wrong status (for example, an accepted lot never released from quality inspection). This produces a shortage in unrestricted and an overage in quality inspection, with zero total variance.
- **Reconciliation:** Reconcile both totals and status splits; investigate status-shift variances as process failures.
- **Location and status alignment:** Blocked and inspection stock should reside in designated locations or zones so that counters can verify status physically.

### Data Model (Conceptual)

```plaintext
STOCK_BALANCE(item_id, plant, location, lot_no, serial_no, status,
              qty_on_hand, uom)
  -- status IN ('UNRESTRICTED','QUALITY_INSPECTION','BLOCKED', ...)

RESERVATION(res_id, item_id, plant, location, lot_no, demand_type, demand_ref,
            qty_reserved, qty_withdrawn, requirement_date, hard_flag, status)

STATUS_TRANSFER(txn_id, item_id, plant, location, lot_no, from_status, to_status,
                qty, reason_code, requested_by, approved_by, posted_at)

INSPECTION_LOT(lot_id, item_id, source_doc, qty, status, usage_decision,
               decided_by, decided_at)
```

**Sample SQL: Availability by Status**

```sql
SELECT
    b.item_id,
    b.plant,
    SUM(CASE WHEN b.status = 'UNRESTRICTED'       THEN b.qty_on_hand ELSE 0 END) AS unrestricted,
    SUM(CASE WHEN b.status = 'QUALITY_INSPECTION' THEN b.qty_on_hand ELSE 0 END) AS in_inspection,
    SUM(CASE WHEN b.status = 'BLOCKED'            THEN b.qty_on_hand ELSE 0 END) AS blocked,
    COALESCE(r.reserved_qty, 0)                                                   AS reserved,
    SUM(CASE WHEN b.status = 'UNRESTRICTED'       THEN b.qty_on_hand ELSE 0 END)
        - COALESCE(r.reserved_qty, 0)                                             AS free_stock
FROM stock_balance b
LEFT JOIN (
    SELECT item_id, plant, SUM(qty_reserved - qty_withdrawn) AS reserved_qty
    FROM reservation
    WHERE status = 'OPEN'
    GROUP BY item_id, plant
) r ON r.item_id = b.item_id AND r.plant = b.plant
GROUP BY b.item_id, b.plant, r.reserved_qty
ORDER BY b.item_id;
```

**Sample Python: Status Transfer Validation**

```python
from dataclasses import dataclass

ALLOWED = {
    ("UNRESTRICTED", "QUALITY_INSPECTION"),
    ("UNRESTRICTED", "BLOCKED"),
    ("QUALITY_INSPECTION", "UNRESTRICTED"),
    ("QUALITY_INSPECTION", "BLOCKED"),
    ("BLOCKED", "UNRESTRICTED"),
    ("BLOCKED", "QUALITY_INSPECTION"),
}

REQUIRES_APPROVAL = {("BLOCKED", "UNRESTRICTED")}

@dataclass
class StatusTransfer:
    item_id: str
    qty: float
    from_status: str
    to_status: str
    reason_code: str
    approved_by: str | None = None

def validate(t: StatusTransfer, on_hand_by_status: dict[str, float]) -> list[str]:
    errors = []
    pair = (t.from_status, t.to_status)
    if pair not in ALLOWED:
        errors.append(f"Transition {pair} not permitted")
    if t.qty <= 0:
        errors.append("Quantity must be positive")
    if on_hand_by_status.get(t.from_status, 0) < t.qty:
        errors.append("Insufficient stock in source status")
    if not t.reason_code:
        errors.append("Reason code required")
    if pair in REQUIRES_APPROVAL and not t.approved_by:
        errors.append("Approval required for this transition")
    return errors

stock = {"UNRESTRICTED": 400, "QUALITY_INSPECTION": 150, "BLOCKED": 60}

t1 = StatusTransfer("PN-8800", 60, "BLOCKED", "UNRESTRICTED", "REWORK_OK")
t2 = StatusTransfer("PN-8800", 50, "UNRESTRICTED", "BLOCKED", "DAMAGE")

for t in (t1, t2):
    errs = validate(t, stock)
    print(t.item_id, t.from_status, "->", t.to_status, "OK" if not errs else errs)
```

**Output**

```plaintext
PN-8800 BLOCKED -> UNRESTRICTED ['Approval required for this transition']
PN-8800 UNRESTRICTED -> BLOCKED OK
```

### Industry and Regulatory Considerations

- **Food, pharmaceutical, and medical device:** Quarantine and release status controls are often mandatory, with documented status labeling and traceability. Requirements vary by regulator and jurisdiction.
- **Automotive and aerospace:** Nonconforming material control and containment procedures are commonly required by quality standards and customer requirements.
- **Recall management:** Status changes must be executable at lot/serial level and traceable both forward (to customers) and backward (to suppliers).
- **Financial reporting:** Whether blocked or inspection stock is reported in current inventory, and whether provisions are needed, depends on accounting standards and auditor judgment.

### Metrics and Monitoring

| Metric | Purpose |
| --- | --- |
| Aging of quality-inspection stock | Detect inspection bottlenecks and forgotten lots |
| Aging and value of blocked stock | Detect unresolved losses and write-off exposure |
| Percentage of stock in non-unrestricted status | Indicator of quality or process problems |
| Stale reservation count and quantity | Detect reservations without live demand |
| Status-transition volume by reason code | Root-cause analysis for blocks and rejections |
| Inspection lead time | Time from receipt to usage decision |
| Free-stock accuracy vs. physical availability | Validate that system availability matches what can actually be issued |

### Best Practices

- Define and document each status, who may set it, who may release it, and what planning and financial treatment it receives.
- Physically segregate blocked and inspection stock, and label it clearly.
- Set explicit policy on whether inspection stock counts toward MRP availability, and apply it consistently by item class.
- Review blocked and inspection aging weekly, and set escalation thresholds.
- Automate expiry and stale-reservation cleanup, with exception reports for human review.
- Require reason codes and approvals on status changes, especially releases from blocked.
- Include status splits in cycle counts and reconciliations, not just total quantity.
- Keep reservation logic transparent to planners, so they understand the difference between physical stock and free stock.
- Validate configuration behavior in a test environment, since freeze, availability-check, and reservation behavior varies by vendor and version.

### Conclusion

Stock status categories turn raw physical quantity into decision-grade availability. Unrestricted stock is the plannable, issuable pool; quality inspection stock is provisional and awaits a usage decision; blocked stock is quarantined pending disposition; and reserved stock represents claims that reduce free availability for competing demands. Accurate status management prevents planning against unusable material, protects customers from nonconforming product, exposes hidden losses, and keeps the book balance consistent with physical reality. Strong controls over status transitions, aging, and reservation hygiene are essential to inventory record accuracy in any MRP/ERP implementation.

### Related Topics

- Quality Management Integration: Inspection Plans, Lots, and Usage Decisions
- Available-to-Promise (ATP) and Capable-to-Promise Logic
- Lot and Batch Management, Shelf-Life, and FEFO/FIFO Picking
- Nonconforming Material Control and Material Review Board (MRB)
- Reservation and Allocation Strategies (Soft vs. Hard, Priority Rules)
- Special Stock Types: Consignment, Subcontracting, Project, and Returns
- Recall Management and Traceability
- Inventory Valuation and Write-Down of Blocked Stock
- Cycle Counting by Status and Location
- Warehouse Zoning for Quarantine and Inspection Areas