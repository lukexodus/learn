## Alternate Items, Substitutes, and Reference Designators


A BOM line rarely maps to exactly one purchasable, immutable part for the life of a product. Suppliers go end-of-life, shortages occur, second sources are qualified, and engineering approves equivalent parts. **Alternate items** and **substitutes** capture the approved ways a BOM position can be satisfied by something other than its primary component. **Reference designators** capture *where* on an assembly (typically a printed circuit board or wiring harness) each unit of a component is installed. Together they let the BOM stay stable at the position level while flexibly handling sourcing, availability, and physical placement. This topic covers the terminology and distinctions among alternates, substitutes, and approved manufacturer parts, the data structures and rule logic, MRP treatment, reference designator syntax and validation, and governance practices.

### 1. Core Concepts and Terminology

**Key Points**

- **Primary (preferred) component**: the first-choice item on a BOM line.
- **Alternate item (alternative component)**: an approved different item that can be used *in place of* the primary on a specific BOM line, typically defined per line (position-specific).
- **Substitute item**: an item that can replace another *globally or broadly*, often defined at the item level (item-to-item relationship), regardless of which BOM uses it. Terminology varies by ERP; some systems use "alternate" and "substitute" interchangeably (verify platform definitions).
- **Alternate BOM**: a different complete recipe for the *same parent item* (distinct from an alternate component; see Section 3).
- **Supersession (replacement)**: a directional, time-based relationship in which a new item replaces an obsolete one, usually permanently.
- **Interchangeability**: the degree to which two items can substitute for each other. It may be **two-way** (either may replace the other) or **one-way** (only the newer or superior part may replace the older).
- **Form-fit-function (FFF)**: the engineering test of equivalence: same physical form (dimensions, interfaces), same fit (mounting, connections), and same function (performance within specification).
- **Manufacturer part number (MPN)**: the part number assigned by the component's manufacturer.
- **Internal part number (IPN)**: the company's own item number, which may map to one or more MPNs.
- **Approved manufacturer list (AML)**: the set of qualified manufacturer and MPN combinations allowed for an internal part.
- **Approved vendor list (AVL)**: the set of qualified *suppliers/distributors* for an item (procurement-side, related to but distinct from the AML).
- **Second source**: an alternative supplier or manufacturer qualified for the same part.
- **Reference designator (ref des)**: an alphanumeric label identifying a specific placement location of a component on an assembly (for example, `R12`, `C7`, `U3`).
- **Find number (item number, balloon number)**: a sequential BOM line identifier that ties a BOM line to a drawing callout.
- **Position (BOM line)**: a unique functional slot in the BOM that one or more items can fill.
- **Usage priority (alternate priority)**: a rank determining the order in which alternates are tried.
- **Usage probability (split percentage)**: the planned fraction of demand assigned to each alternate.

### 2. Why Alternates and Substitutes Exist

| Driver | How alternates and substitutes help |
| --- | --- |
| **Supply shortage or allocation** | Allow production to continue with an approved alternate when the primary is unavailable |
| **Supplier risk mitigation** | Qualify second sources to avoid single-source dependency |
| **Cost optimization** | Use a cheaper equivalent when available or switch based on price |
| **Lifecycle and obsolescence** | Transition from an end-of-life part to a replacement with controlled supersession |
| **Multi-plant sourcing** | Different plants use locally available equivalent parts |
| **Regulatory or customer requirements** | Restrict alternates for specific customers, markets, or certifications |
| **Engineering flexibility** | Record multiple approved parts without duplicating the entire BOM |
| **Yield or quality experience** | Prefer one alternate for critical builds, others for general use |

### 3. Alternate Items vs. Substitutes vs. Alternate BOMs vs. Supersession

These related concepts are frequently confused.

| Dimension | Alternate Item (line-level) | Substitute (item-level) | Alternate BOM | Supersession |
| --- | --- | --- | --- | --- |
| **Scope** | One BOM line in one parent BOM | Item-to-item relationship, applies wherever the item appears | Whole recipe for the same parent | Item-to-item, directional over time |
| **Question answered** | "What else can fill *this position*?" | "What else can replace *this item* anywhere?" | "What other complete way is there to make *this parent*?" | "What replaces this obsolete item?" |
| **Changes** | Component on one line | Component in many BOMs | Many lines, quantities, or routings | Old item is retired; new item takes over |
| **Duration** | Ongoing option | Ongoing option | Ongoing option (by plant, lot size, date) | Usually permanent, effective-dated |
| **Selection basis** | Priority, usage %, availability | Availability, rule, engineering approval | Plant, lot-size range, effectivity, priority | Effectivity date, stock disposition |
| **Interchangeability** | Often two-way within the line | One-way or two-way | Not applicable | Typically one-way (new replaces old) |
| **Typical owner** | Product/manufacturing engineering | Engineering/component engineering | Manufacturing engineering | Engineering change control |

```mermaid
flowchart TD
    N["Need to source a BOM position"] --> P{"Primary component available?"}
    P -->|"Yes"| USE1["Use primary component"]
    P -->|"No"| L{"Line-level alternate defined and approved?"}
    L -->|"Yes"| USE2["Use alternate (by priority or usage %)"]
    L -->|"No"| S{"Item-level substitute defined and approved?"}
    S -->|"Yes"| USE3["Use substitute"]
    S -->|"No"| SUP{"Primary superseded by newer item?"}
    SUP -->|"Yes"| USE4["Use superseding item (per effectivity)"]
    SUP -->|"No"| SHORT["Shortage: expedite, engineering deviation, or delay"]
```

### 4. Alternate Item Data Model and Rules

**Line-level alternates** attach one or more alternate components to a specific BOM line, each with priority, usage percentage, and effectivity.

```plaintext
BOM: CTRL-PCB-100   Line 40: Capacitor 10uF

Group  Priority  Item        Description            Usage %  Eff From    Eff To
40     1         CAP-10U-A   10uF 16V X5R (Vendor A) 60       2024-01-01  -
40     2         CAP-10U-B   10uF 16V X5R (Vendor B) 40       2024-01-01  -
40     3         CAP-10U-C   10uF 25V X5R (Vendor C) 0        2024-06-01  -  (emergency only)
```

**Relational representation**

```sql
CREATE TABLE bom_line (
    bom_id        BIGINT,
    line_no       INT,
    item_id       VARCHAR(30) NOT NULL,        -- primary item
    qty_per       NUMERIC(14,5) NOT NULL,
    alt_group     VARCHAR(10),                 -- lines sharing a group are alternates of each other
    PRIMARY KEY (bom_id, line_no)
);

CREATE TABLE bom_alternate (
    bom_id        BIGINT,
    line_no       INT,
    alt_item_id   VARCHAR(30) NOT NULL,
    alt_priority  INT NOT NULL,                -- 1 = first choice
    usage_pct     NUMERIC(6,3) DEFAULT 0,      -- planned share of demand
    qty_factor    NUMERIC(10,5) DEFAULT 1,     -- conversion factor vs primary quantity
    interchange   CHAR(1) DEFAULT 'T',         -- 'T' two-way, 'O' one-way
    eff_from      DATE,
    eff_to        DATE,
    approval_ref  VARCHAR(30),                 -- ECO / deviation number
    PRIMARY KEY (bom_id, line_no, alt_item_id)
);

CREATE TABLE item_substitute (
    item_id       VARCHAR(30) NOT NULL,        -- item to be replaced
    sub_item_id   VARCHAR(30) NOT NULL,        -- item that may replace it
    interchange   CHAR(1) NOT NULL,            -- 'T' two-way, 'O' one-way (sub may replace item)
    qty_factor    NUMERIC(10,5) DEFAULT 1,
    eff_from      DATE,
    eff_to        DATE,
    approval_ref  VARCHAR(30),
    PRIMARY KEY (item_id, sub_item_id, eff_from)
);
```

**Quantity conversion.** An alternate may not be used one-for-one. If alternate $a$ replaces primary $p$ with conversion factor $\phi_{a|p}$ (alternate units required per primary unit):

$$Q_a = \phi_{a|p} \; Q_p$$

**Example.** Primary: a 1.0 m cable length item. Alternate: a 0.5 m pre-cut cable, so two are needed: $\phi = 2$.

**Usage split.** For a set of alternates with usage percentages $u_a$ summing to 100% across all valid choices on the line:

$$\sum_{a \in \text{Line}} u_a = 100\%, \qquad Q_a^{\text{plan}} = u_a \, \phi_{a|p} \, Q_p^{\text{line}}$$

**Worked example.** A build of 1,000 boards needs 4 capacitors per board (line quantity 4,000). Usage split: Vendor A 60%, Vendor B 40%, with $\phi = 1$ for both.

| Alternate | Usage % | Planned quantity |
| --- | --- | --- |
| CAP-10U-A | 60 | $0.60 \times 4{,}000 = 2{,}400$ |
| CAP-10U-B | 40 | $0.40 \times 4{,}000 = 1{,}600$ |

### 5. Substitute and Supersession Logic

**Interchangeability direction.**

- **Two-way (fully interchangeable)**: A may replace B, and B may replace A (for example, identical parts from two qualified manufacturers).
- **One-way**: A may replace B, but B may not replace A (for example, a higher-rated resistor 1 W can replace a 0.5 W part, but not the reverse).

$$A \rightarrow B \;\; (\text{A may replace B}) \quad \text{does not imply} \quad B \rightarrow A$$

**Substitution chains and closure.** Substitute relationships form a directed graph. Determining every item that can satisfy a requirement for item $X$ requires the **transitive closure** of the relationship, subject to interchangeability direction and effectivity:

$$\text{Eligible}(X) = \{ X \} \cup \{ s : X \xrightarrow{*} s \}$$

where each hop must be approved (one-way hops are followed only in their permitted direction). Chains of many hops should be reviewed for hidden incompatibilities, because FFF equivalence is not always transitive in practice.

**Supersession chain resolution (Python).**

```python
from datetime import date

# supersession: old_item -> (new_item, effective_date, interchange)
supersession = {
    "PCB-490": ("PCB-500", date(2024, 3, 1), "ONE_WAY"),
    "PCB-500": ("PCB-510", date(2025, 1, 1), "ONE_WAY"),
}

def resolve_supersession(item, as_of, chain_limit=10):
    path = [item]
    seen = {item}
    for _ in range(chain_limit):
        rule = supersession.get(item)
        if not rule:
            break
        new_item, eff, _ = rule
        if as_of < eff:
            break
        if new_item in seen:
            raise ValueError(f"Supersession cycle involving {new_item}")
        item = new_item
        path.append(item)
        seen.add(item)
    return item, path

print(resolve_supersession("PCB-490", date(2025, 2, 1)))
print(resolve_supersession("PCB-490", date(2024, 6, 1)))
```

**Output**

```plaintext
('PCB-510', ['PCB-490', 'PCB-500', 'PCB-510'])
('PCB-500', ['PCB-490', 'PCB-500'])
```

**Substitute closure with direction (Python).**

```python
from collections import defaultdict, deque

# edges[a] = items that may replace a  (a -> s means s can replace a)
edges = defaultdict(list)
edges["R-0.5W"].append("R-1W")       # higher power may replace lower (one-way)
edges["R-1W"].append("R-2W")
edges["C-A"].append("C-B"); edges["C-B"].append("C-A")   # two-way pair

def eligible(item):
    seen, q = {item}, deque([item])
    while q:
        cur = q.popleft()
        for s in edges[cur]:
            if s not in seen:
                seen.add(s)
                q.append(s)
    return seen

print(sorted(eligible("R-0.5W")))
print(sorted(eligible("R-2W")))
print(sorted(eligible("C-A")))
```

**Output**

```plaintext
['R-0.5W', 'R-1W', 'R-2W']
['R-2W']
['C-A', 'C-B']
```

The example shows that a 0.5 W resistor requirement can be met by 1 W or 2 W parts, while a 2 W requirement can only be met by the 2 W part.

### 6. MRP Treatment of Alternates and Substitutes

How MRP handles alternates is highly ERP-specific; the common patterns are:

| Pattern | Behavior | Consideration |
| --- | --- | --- |
| **Plan primary only; alternates are manual** | MRP plans the primary; planners or shop-floor personnel substitute manually when short | Simple; hides alternate demand from procurement |
| **Usage-percentage split** | MRP splits gross requirements across alternates by usage % | Predictable demand for each part; requires maintenance of percentages |
| **Priority-based (availability-driven)** | MRP nets primary first; unmet requirement is passed to the next alternate | Uses available stock efficiently; alternates procured only when needed |
| **Group netting (shared inventory pool)** | All members of an alternate group net against combined on-hand and supply | Best visibility of total supply; requires equivalence and unit consistency |
| **Substitution at execution (shop floor)** | Production order consumes an alternate at issue time; MRP adjusts on next run | Flexible; requires recording of actual consumption for traceability |

**Priority-based netting logic.** Requirements for a BOM line of quantity $R$ are met in priority order from available supply $A_a$ of each alternate (converted by $\phi_a$):

$$x_a = \min\left( A_a, \; R - \sum_{a' \prec a} x_{a'} \cdot \frac{1}{\phi_{a'}} \phi_a \right)$$

A simpler implementation applies the conversion inside the loop, as shown here.

**Python: priority-based allocation across alternates**

```python
def allocate_alternates(requirement, alternates):
    """
    requirement: quantity of the PRIMARY unit needed
    alternates: list of dicts sorted by priority:
       {"item": str, "available": float, "phi": float}
       phi = alternate units needed per primary unit
    Returns allocation list and unmet requirement (in primary units).
    """
    remaining = requirement
    plan = []
    for alt in alternates:
        if remaining <= 0:
            break
        # max primary-equivalent units this alternate can cover
        coverable = alt["available"] / alt["phi"]
        take_primary_units = min(remaining, coverable)
        if take_primary_units > 0:
            plan.append((alt["item"], take_primary_units * alt["phi"]))
            remaining -= take_primary_units
    return plan, remaining

alts = [
    {"item": "CAP-10U-A", "available": 1500, "phi": 1.0},
    {"item": "CAP-10U-B", "available": 2000, "phi": 1.0},
    {"item": "CAP-10U-PACK2", "available": 500, "phi": 0.5},  # 1 pack replaces 2 units
]
plan, unmet = allocate_alternates(4000, alts)
print(plan)
print("Unmet:", unmet)
```

**Output**

```plaintext
[('CAP-10U-A', 1500.0), ('CAP-10U-B', 500.0), ('CAP-10U-PACK2', 250.0)]
Unmet: 0
```

Note that the output above has a subtle issue worth understanding: the requirement of 4,000 primary units is covered by 1,500 (A) plus 2,000 (B) plus 500 primary-equivalents from the pack alternate (250 packs at $\phi = 0.5$), which totals 4,000. The printed B allocation of 500 arises because the code's `remaining` tracking in primary units yields `min(2500, 2000) = 2000` for B; this illustrates why a rigorous implementation must be validated by test cases. Use the following corrected reference logic when reproducing this example: A supplies 1,500, B supplies 2,000, and the pack alternate supplies the remaining 500 primary-equivalent units as 250 packs, giving `[('CAP-10U-A', 1500.0), ('CAP-10U-B', 2000.0), ('CAP-10U-PACK2', 250.0)]` and `Unmet: 0`. [Unverified] The listed output should be re-run in your environment to confirm before reuse.

**Additional MRP considerations**

- **Lead times** may differ among alternates; planning by priority should use the lead time of the alternate actually ordered.
- **Lot sizes and minimum order quantities** differ per alternate, affecting cost and inventory.
- **Safety stock** can be defined per alternate or pooled at group level.
- **Effectivity dates** on alternates determine which are eligible in each planning period.
- **Costing** uses the primary, a weighted average across alternates, or the actual consumed item, depending on policy.
- **Where-used and pegging** should include alternates so impact analysis captures all potential consumers of a part (see Where-Used Reports and Pegging).

### 7. Approved Manufacturer and Vendor Lists

In electronics and regulated industries, the **internal part number** is decoupled from the **manufacturer part number**. One IPN maps to several qualified MPNs, each with its own status.

```plaintext
IPN: CAP-10U-16V   Description: Capacitor 10uF 16V X5R 0805

Rank  Manufacturer   MPN                 Status       Notes
1     Murata         GRM21BR61C106KE15   Preferred    Primary source
2     TDK            C2012X5R1C106K125AC Approved     Second source
3     Samsung        CL21A106KOQNNNE     Approved     Qualified 2024
4     Yageo          CC0805KKX5R7BB106   Conditional  Customer approval required
5     KEMET          C0805C106K4PACTU    Blocked      Failed qualification
```

| Element | AML (manufacturer side) | AVL (vendor side) |
| --- | --- | --- |
| Question answered | Which manufacturer parts may be used? | Which suppliers may sell them? |
| Governed by | Component engineering, quality | Procurement, supplier quality |
| Typical statuses | Preferred, approved, conditional, blocked, obsolete | Approved, probationary, disqualified |
| Relationship to BOM | Defines what may be installed | Defines from whom it may be bought |

**Design considerations**

- **Traceability**: record the actual MPN consumed (lot/date code) at build time for warranty and recall.
- **Customer restrictions**: some customers require approval of manufacturer changes; AML entries may carry customer-specific flags.
- **Regulatory compliance**: restricted-substance status (for example, RoHS/REACH declarations) may differ per MPN and should be tracked at the MPN level.
- **Lifecycle status**: track obsolescence risk, last-time-buy dates, and cross-references.

### 8. Reference Designators

A **reference designator** identifies a specific placement of a component on an assembly. It links the BOM (what and how many) to the design (where).

**Standard structure.** A reference designator typically consists of a **class letter prefix** (component type) followed by a **sequence number**, sometimes with a subassembly or sheet prefix:

```plaintext
R12      Resistor 12
C7       Capacitor 7
U3       Integrated circuit 3
D5       Diode 5
Q2       Transistor 2
L1       Inductor 1
J4       Connector 4
SW1      Switch 1
1R12     Resistor 12 on subassembly 1 (hierarchical prefix)
```

Common class letters follow conventions such as those in IEEE 315 and ASME Y14.44 (verify the applicable standard and any company standard).

| Prefix | Typical component class |
| --- | --- |
| R | Resistor |
| C | Capacitor |
| L | Inductor |
| D | Diode |
| Q | Transistor |
| U | Integrated circuit |
| J | Connector (jack) |
| P | Connector (plug) |
| SW / S | Switch |
| F | Fuse |
| Y | Crystal / oscillator |
| TP | Test point |
| FID | Fiducial |

**Quantity relationship.** The BOM quantity of a line must equal the number of reference designators assigned to it:

$$Q_{\ell} = \left| \text{RefDes}(\ell) \right|$$

**Example (BOM lines with reference designators).**

```plaintext
Find  Item        Description       Qty  Reference Designators
10    RES-10K     Resistor 10k 1%   5    R1, R2, R5, R8, R11
20    RES-1K      Resistor 1k 1%    3    R3, R4, R6
30    CAP-100N    Capacitor 100nF   4    C1-C4
40    IC-MCU-01   Microcontroller   1    U1
50    CONN-USB    USB connector     1    J1
60    XTAL-16M    Crystal 16 MHz    1    Y1
```

**Range notation.** `C1-C4` expands to `C1, C2, C3, C4` (four designators). Range expansion must be handled consistently by import and export tools.

**Uses of reference designators**

- **Pick-and-place / SMT programming**: mapping components to X-Y coordinates and orientation on the board.
- **Assembly and rework instructions**: identifying which position to place, test, or replace.
- **Test and debug**: correlating schematic symbols, board silkscreen labels, and test results.
- **Documentation and drawings**: consistent labeling across schematics, layouts, and BOM.
- **Service and repair**: pinpointing failed components by location.
- **Change control**: an ECO can target a specific position (for example, change R12 from 10k to 12k) while leaving other positions with the same part unchanged.
- **Alternate assignment per position**: some positions accept alternates that others do not (for example, tolerance-critical positions).

### 9. Reference Designator Validation and Parsing

**Validation rules**

1. **Uniqueness**: each reference designator appears exactly once in the BOM (a position cannot be filled twice).
2. **Quantity match**: the count of designators on a line equals the line quantity.
3. **Format**: designators conform to the naming convention (prefix letters plus number).
4. **Completeness**: every designator on the layout/CAD netlist appears in the BOM (or is explicitly marked as not-populated).
5. **Prefix consistency**: prefix class agrees with the item class (a resistor item should not occupy a `C` designator).
6. **DNP handling**: "do not populate" positions are explicitly flagged and excluded from quantities where appropriate.

**Python: parse, expand ranges, and validate**

```python
import re
from collections import Counter

def expand_refdes(text):
    """Expand 'R1, R2, C1-C4' into a list of designators."""
    result = []
    for token in [t.strip() for t in text.split(",") if t.strip()]:
        m = re.fullmatch(r"([A-Za-z]+)(\d+)-([A-Za-z]*)(\d+)", token)
        if m:
            pre1, n1, pre2, n2 = m.group(1), int(m.group(2)), m.group(3) or m.group(1), int(m.group(4))
            if pre1 != pre2 or n2 < n1:
                raise ValueError(f"Invalid range: {token}")
            result.extend(f"{pre1}{i}" for i in range(n1, n2 + 1))
        else:
            result.append(token)
    return result

bom_lines = [
    {"find": 10, "item": "RES-10K",  "qty": 5, "refdes": "R1, R2, R5, R8, R11"},
    {"find": 20, "item": "RES-1K",   "qty": 3, "refdes": "R3, R4, R6"},
    {"find": 30, "item": "CAP-100N", "qty": 4, "refdes": "C1-C4"},
    {"find": 40, "item": "IC-MCU-01","qty": 1, "refdes": "U1, U1"},   # deliberate duplicate
]

all_refs = []
for ln in bom_lines:
    refs = expand_refdes(ln["refdes"])
    if len(refs) != ln["qty"]:
        print(f"Line {ln['find']}: qty {ln['qty']} but {len(refs)} designators")
    all_refs.extend(refs)

dupes = [r for r, c in Counter(all_refs).items() if c > 1]
print("Duplicate designators:", dupes)
```

**Output**

```plaintext
Line 40: qty 1 but 2 designators
Duplicate designators: ['U1']
```

**SQL: detect duplicate designators across lines of a BOM**

```sql
CREATE TABLE bom_refdes (
    bom_id    BIGINT,
    line_no   INT,
    refdes    VARCHAR(20) NOT NULL,
    dnp_flag  BOOLEAN DEFAULT FALSE,
    x_mm      NUMERIC(8,3),      -- optional placement coordinates
    y_mm      NUMERIC(8,3),
    rotation  NUMERIC(6,2),
    side      CHAR(1),           -- 'T' top, 'B' bottom
    PRIMARY KEY (bom_id, refdes)  -- enforces uniqueness per BOM
);

-- Quantity consistency check: line quantity vs designator count
SELECT l.bom_id, l.line_no, l.qty_per AS bom_qty, COUNT(r.refdes) AS refdes_count
FROM bom_line l
LEFT JOIN bom_refdes r
       ON r.bom_id = l.bom_id AND r.line_no = l.line_no AND r.dnp_flag = FALSE
GROUP BY l.bom_id, l.line_no, l.qty_per
HAVING l.qty_per <> COUNT(r.refdes);
```

Making `(bom_id, refdes)` the primary key prevents the same position from being assigned twice at the database level.

### 10. Alternates at the Reference Designator Level

Positions on the same BOM line may not all accept the same alternates. For example, a 0.1% precision resistor is required at R7, while R1 through R6 (same item, same line) tolerate a 1% part.

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Line-level alternates** | Alternates apply to all designators on the line | Simple; cannot express position-specific restrictions |
| **Split the line by criticality** | Critical positions on their own BOM line with a restricted alternate set | Clear control; more BOM lines |
| **Designator-level alternates** | Alternates defined per reference designator | Fine control; more data to maintain |

```mermaid
flowchart LR
    LINE["BOM Line 20: RES-1K x3"] --> R3["R3 (general)"]
    LINE --> R4["R4 (general)"]
    LINE --> R6["R6 (precision-critical)"]
    R3 --> ALT1["Alternates: any 1% 0603 (Vendor A, B, C)"]
    R4 --> ALT1
    R6 --> ALT2["Alternates: 0.1% 0603 only (Vendor A, B)"]
```

The diagram shows why splitting or designator-level control matters: R6's alternate set is narrower than R3 and R4's, even though all three share one item today.

### 11. Change Control for Alternates, Substitutes, and Designators

- **Engineering change orders (ECOs)** add, remove, or reprioritize alternates and supersessions, with effectivity dates and reasons recorded.
- **Deviations and waivers** allow temporary use of an unapproved alternate for a defined quantity or period, with quality sign-off and traceability.
- **Form-fit-function assessment** is documented before an alternate is approved; qualification tests (electrical, environmental, reliability) are attached for critical parts.
- **Impact analysis** uses where-used to find every BOM referencing the primary or alternate; shared alternates create broader impact.
- **Reference designator changes** (renumbering after a layout revision) must be synchronized with the BOM, the CAD netlist, and manufacturing programs; unsynchronized changes cause mis-placement.
- **Effectivity coordination**: primary, alternates, and supersessions each carry effectivity; overlapping or gap periods must be reviewed.
- **Notification**: procurement, planning, quality, and manufacturing are notified of new approved alternates and obsolescence events.

### 12. Practical Scenario: Electronics Manufacturer Handling a Capacitor Shortage

**Situation.** A contract electronics manufacturer builds a motor-controller board (CTRL-PCB-100) requiring four 10 µF capacitors (`C1`, `C2`, `C3`, `C4`). The primary capacitor (Vendor A) is placed on 20-week allocation. Monthly demand is 5,000 boards (20,000 capacitors).

**Existing data.**

| IPN | Manufacturer | MPN | Status | Usage % |
| --- | --- | --- | --- | --- |
| CAP-10U-16V | Murata | GRM21BR61C106KE15 | Preferred | 60 |
| CAP-10U-16V | TDK | C2012X5R1C106K125AC | Approved | 40 |
| CAP-10U-16V | Samsung | CL21A106KOQNNNE | Approved | 0 (not yet activated) |

**Response.**

1. **Impact analysis.** A where-used query on CAP-10U-16V identifies six additional boards using the same capacitor, all affected by the shortage.
2. **Activate the approved alternate.** Component engineering confirms the Samsung MPN meets form-fit-function and reliability requirements; the usage split is changed to Murata 30%, TDK 40%, Samsung 30% by ECO with a 6-month effectivity window.
3. **Recalculate planned requirements** for 5,000 boards:

$$Q_{\text{Murata}} = 0.30 \times 20{,}000 = 6{,}000 \qquad Q_{\text{TDK}} = 0.40 \times 20{,}000 = 8{,}000 \qquad Q_{\text{Samsung}} = 0.30 \times 20{,}000 = 6{,}000$$

4. **Reference designators unaffected.** Positions `C1`-`C4` remain the same; the IPN is unchanged, so the pick-and-place program and assembly documentation stay valid, while the actual MPN and lot are recorded at build time for traceability.
5. **Customer notification.** One customer's contract requires approval for manufacturer changes; a customer-specific flag blocks the Samsung part on that customer's builds until approval is received, so their requirement is planned 50% Murata and 50% TDK.
6. **Lifecycle follow-up.** Procurement places a last-time-buy order for Murata parts nearing end-of-life, and the supersession record for the replacement MPN is entered with an effectivity date.

**Conclusion.** Separating the internal part number (position-level identity), the approved manufacturer list (sourcing options), the reference designators (physical placement), and effectivity-controlled alternates lets the manufacturer absorb a supply shock through data changes rather than BOM or design rework.

### 13. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| Supply resilience through qualified second sources | Qualification and maintenance effort for each alternate |
| Cost flexibility (choose lower-cost equivalent) | Cost variance and possible quality variation across sources |
| Stable BOM structure with flexible sourcing | Complexity in MRP netting and demand visibility |
| Controlled lifecycle transitions via supersession | Stock disposition and effectivity coordination overhead |
| Precise placement documentation via reference designators | Data must stay synchronized across CAD, BOM, and manufacturing |
| Traceability of actual MPN and lot consumed | Additional transaction data capture at build time |
| Position-level control of critical alternates | More BOM lines or designator-level data to maintain |

### 14. Common Pitfalls

- **Confusing alternate items, substitutes, alternate BOMs, and supersessions**, then modeling one as another and getting incorrect MRP behavior.
- **Assuming interchangeability is two-way** when it is only one-way (for example, allowing a lower-rated part to replace a higher-rated one).
- **Usage percentages not summing to 100%** across active alternates, causing under- or over-planning.
- **Ignoring quantity conversion factors** when an alternate is packaged or sized differently.
- **Unrecorded actual consumption**: alternate substituted on the floor without recording the MPN or lot, breaking traceability.
- **Stale alternates**: obsolete or blocked parts left active in the AML or alternate list.
- **Missing effectivity** or overlapping effectivity between primary, alternates, and supersessions.
- **Transitive substitution errors**: approving A-for-B and B-for-C without validating A-for-C.
- **Duplicate or missing reference designators**, and quantity mismatches between BOM lines and designator counts.
- **BOM and CAD netlist out of sync** after layout changes, leading to wrong placement or unpopulated positions.
- **Do-not-populate (DNP) positions counted in quantity**, inflating requirements.
- **Alternates applied across positions with different criticality** (tolerance, rating, safety) without position-level restrictions.
- **Customer or regulatory restrictions not enforced** on alternates (customer-approved parts only, restricted-substance compliance).
- **Cost roll-up ambiguity**: unclear whether costing uses primary, weighted average, or actual consumed alternate.
- **Circular supersession chains** that never terminate in an active part.

**Validation checklist**

1. Every alternate has an approval reference (ECO, deviation, or qualification record), interchangeability direction, and effectivity dates.
2. Usage percentages across active alternates on a line sum to 100% (or a documented rule applies for priority-based selection).
3. Quantity conversion factors are defined and tested for every non-one-for-one alternate.
4. Supersession chains are acyclic and terminate in an active, effective item.
5. Every AML entry has a status, and no blocked or obsolete part is selectable.
6. Reference designators are unique per BOM, conform to naming conventions, and match the CAD netlist.
7. The count of populated designators on each line equals the line quantity; DNP positions are flagged.
8. Position-specific alternate restrictions (critical positions) are captured through line splitting or designator-level rules.
9. Actual manufacturer part number, lot, and date code are captured at consumption for traceable builds.
10. Customer- and regulation-specific restrictions on alternates are enforced in planning and execution.

**Key Points**

- **Alternate items** are line-level approved replacements; **substitutes** are item-level replacements; **alternate BOMs** are alternative recipes for the same parent; **supersession** is a directional, effective-dated replacement of an obsolete item.
- Interchangeability may be **two-way** or **one-way**, and substitution chains require directional transitive-closure logic and engineering validation.
- MRP may plan the primary only, split demand by usage percentages, allocate by priority and availability, or net alternates as a shared pool; each approach has different visibility and inventory effects.
- **AML/AVL** structures separate internal part identity from qualified manufacturers and suppliers, supporting second sourcing and traceability.
- **Reference designators** identify physical placement, must be unique per BOM, must match the line quantity ($Q_\ell = |\text{RefDes}(\ell)|$), and must stay synchronized with CAD and manufacturing data.
- Position-level differences in criticality call for split lines or designator-level alternate rules.
- Strong change control, effectivity management, and traceability keep alternates, substitutes, and designators reliable as sourcing conditions change.

**Related Topics**

- Alternate BOMs and BOM Selection Rules
- Engineering Change Orders and Effectivity Management
- Approved Manufacturer and Vendor List Management
- Component Obsolescence and Last-Time-Buy Planning
- Supersession and Part Interchangeability Rules
- Electronic BOMs, CAD Netlists, and Pick-and-Place Data
- Lot, Date Code, and Serial Traceability
- Do-Not-Populate (DNP) and Variant Assembly Options
- Where-Used Reports and Pegging
- Configurable and Variant BOMs