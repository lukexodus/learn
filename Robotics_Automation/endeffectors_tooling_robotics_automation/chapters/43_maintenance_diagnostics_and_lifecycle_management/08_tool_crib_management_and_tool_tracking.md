## Tool Crib Management and Tool Tracking


### Scope and Purpose

In a robotic cell or automation plant, the tool crib is the controlled storage, issue, inspection, and return point for end-effectors and their consumables: grippers, fingers and jaws, suction cups, tool-changer tool units, welding tips, dispensing nozzles, calibration fixtures, and spare sensors, seals, and cables. Tool tracking is the data layer that records where each item is, what condition it is in, how many cycles it has run, and which robot, program, and product it served.

Poorly managed tooling produces recurring losses: the wrong end-effector mounted for a product, a worn gripper returned to service, an uncalibrated tool center point (TCP), a missing spare during a failure, and no history with which to analyze failures. A well-run crib turns tooling into a managed asset with traceable lifecycle data.

This reference covers:

- Crib organization and storage design
- Asset identification and tagging technologies
- Tool master data and lifecycle states
- Check-in/check-out workflows and controls
- Usage, cycle, and condition tracking
- Inventory control, min/max, and spare-parts strategy
- Calibration and inspection records
- Software architecture, a data model, and example code
- Metrics, auditing, and common failure modes

**Key Points**

- Every end-effector and every consumable family should have a unique identity, a defined location, a status, and a history.
- Track usage (cycles, hours, tool changes) and condition, not only location. Location-only tracking cannot support predictive replacement.
- Tool state must be verified at the robot: the identity of the mounted tool should be confirmed against the program and product recipe before production begins.
- Identification and data-integrity practices matter as much as the storage hardware. Errors typically originate from missed transactions, not from the tagging technology.
- Specific regulatory, customer, and quality-system requirements (for example, traceability obligations in automotive, aerospace, medical device, or food sectors) vary, so confirm the obligations that apply to your operation.

---

### Tool Crib Organization

#### Physical Layout and Storage Principles

| Principle | Practice |
| --- | --- |
| Protect functional surfaces | Store tool units with coupling faces covered or seated in protective stands. Keep fingers, cups, and sensors from contacting hard surfaces |
| Fixed locations | Assign every item a defined bin, shelf, rack position, or tool-stand slot and label the slot as well as the item |
| Segregation by status | Physically separate serviceable, awaiting inspection, under repair, quarantined, and scrap items |
| Environmental control | Keep consumables such as elastomer cups and seals away from heat, ozone, direct sunlight, and solvents. Control humidity where corrosion is a concern. Follow manufacturer storage guidance |
| Ergonomics and safety | Store heavy end-effectors at waist height or on a handling cart or lift. Provide lifting aids, and mark weight on the rack |
| Cleanliness | Provide a cleaning station adjacent to the crib so tools are cleaned on return before storage |
| Access control | Restrict who can issue or modify tool records. Use badge, PIN, or role-based permissions |

#### Crib Zones

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Tool Crib Zones and Tool Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Tool Crib Zones and Tool Flow (svg_diagram)</text>
<rect x="20" y="60" width="150" height="80" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="95" y="90" text-anchor="middle" font-weight="bold" fill="#222222">Receiving</text>
<text x="95" y="110" text-anchor="middle" fill="#222222">Identify, tag,</text>
<text x="95" y="126" text-anchor="middle" fill="#222222">register</text>
<rect x="205" y="60" width="150" height="80" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="280" y="90" text-anchor="middle" font-weight="bold" fill="#222222">Serviceable Stock</text>
<text x="280" y="110" text-anchor="middle" fill="#222222">Racks, bins,</text>
<text x="280" y="126" text-anchor="middle" fill="#222222">kitted sets</text>
<rect x="390" y="60" width="150" height="80" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="465" y="90" text-anchor="middle" font-weight="bold" fill="#222222">Issue / Return</text>
<text x="465" y="110" text-anchor="middle" fill="#222222">Scan, verify,</text>
<text x="465" y="126" text-anchor="middle" fill="#222222">transact</text>
<rect x="575" y="60" width="150" height="80" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="650" y="90" text-anchor="middle" font-weight="bold" fill="#222222">Robot Cell</text>
<text x="650" y="110" text-anchor="middle" fill="#222222">Production use,</text>
<text x="650" y="126" text-anchor="middle" fill="#222222">cycle counting</text>
<rect x="390" y="210" width="150" height="80" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="465" y="240" text-anchor="middle" font-weight="bold" fill="#222222">Clean / Inspect</text>
<text x="465" y="260" text-anchor="middle" fill="#222222">Condition grade,</text>
<text x="465" y="276" text-anchor="middle" fill="#222222">measurement</text>
<rect x="205" y="210" width="150" height="80" rx="6" fill="#fde8e8" stroke="#a33" stroke-width="2" />
<text x="280" y="240" text-anchor="middle" font-weight="bold" fill="#222222">Repair / Quarantine</text>
<text x="280" y="260" text-anchor="middle" fill="#222222">Rework, calibrate,</text>
<text x="280" y="276" text-anchor="middle" fill="#222222">scrap decision</text>
<line x1="170" y1="100" x2="203" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="355" y1="100" x2="388" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="540" y1="100" x2="573" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<path d="M650,140 L650,250 L542,250" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="250" x2="357" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<path d="M280,210 L280,142" fill="none" stroke="#444444" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arrow)" />
<text x="380" y="330" text-anchor="middle" fill="#222222" font-size="11">Solid arrows: standard flow. Dashed arrow: passed inspection returns to serviceable stock.</text>
</svg>

---

### Asset Identification and Tagging

#### Identification Technologies

| Technology | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- |
| 1D barcode | Cheap, universal scanners | Needs line of sight, labels can be damaged or contaminated | Bins, shelves, consumable packs |
| 2D codes (Data Matrix, QR) | High density, error correction, readable when partly damaged | Needs an imager, label still needs surface suitability | Small parts, tool bodies, direct part marking |
| Direct part marking (laser etch, dot peen, chemical etch) | Survives cleaning, coolant, heat | Requires a marking process and a suitable surface. Mark placement must not impair function | Metal tool bodies, fingers, fixtures |
| RFID (LF, HF, UHF) | No line of sight, can be read in bulk, can store data on the tag | Metal and liquids affect read range, so on-metal tags are needed. Cost per tag is higher | Tool units, carts, cabinets |
| NFC (HF, short range) | Handheld reads, smartphone compatible | Very short range | Inspection tags, operator check-ins |
| Embedded identity (smart tool units) | The tool reports its own ID and parameters over the interface, for example via an IO-Link device identity or a dedicated tool-ID chip | Depends on the tool and controller supporting it | Automatic tool verification at the robot |
| Bluetooth or UWB location tags | Real-time location of mobile assets | Infrastructure cost, battery maintenance | Large plants with mobile tooling |

**Selection Guidance**

1. Choose the identification method for the worst-case environment the tag will see (coolant, heat, weld spatter, solvent cleaning, abrasion).
2. Use redundancy for critical tooling: for example, a laser-marked Data Matrix plus an RFID tag.
3. Standardize the identifier format across the plant. A structured ID scheme avoids duplicates and supports sorting and reporting.
4. Where regulated traceability applies, use identification and marking standards required by the relevant industry or customer.

#### Identifier Structure Example

A readable, structured ID might follow the form:

```text
EE-GRP-PAR-0042
|   |   |    |
|   |   |    +-- Sequence number
|   |   +------- Subtype (PAR = parallel gripper)
|   +----------- Family (GRP = gripper)
+--------------- Class (EE = end-effector)
```

Keep identifiers unique and stable. Do not reuse the ID of a scrapped item. If an item is rebuilt into a different configuration, record the change in its history instead of silently reusing its identity.

---

### Tool Master Data and Lifecycle States

#### Master Data Fields

| Field Group | Example Fields |
| --- | --- |
| Identity | Asset ID, serial number, manufacturer, model, revision |
| Classification | Class, family, subtype, compatible robots and tool changers |
| Specifications | Rated payload, stroke, force range, pressure or voltage, mass, center-of-mass offsets, TCP definition |
| Compatibility | Compatible products and recipes, interface type, finger sets, required air or power |
| Procurement | Supplier, part number, lead time, cost, warranty terms |
| Maintenance | Maintenance plan reference, interval basis, last service date, next due |
| Usage | Cycle count, run hours, tool-change count, installation history |
| Condition | Latest inspection grade, wear measurements, open defects |
| Location and status | Current location, custodian, lifecycle state |
| Documents | Drawings, datasheets, SDS, calibration certificates |

#### Lifecycle State Model

| State | Meaning | Allowed Next States |
| --- | --- | --- |
| Ordered | On order, not yet received | Received |
| Received | Arrived, awaiting registration and incoming inspection | Serviceable, Quarantined, Returned to supplier |
| Serviceable | Inspected and ready for issue | Issued, Reserved, Quarantined |
| Reserved | Allocated to a job or kit | Issued, Serviceable |
| Issued | In use at a robot, station, or bench | Awaiting inspection, Serviceable (unused return) |
| Awaiting inspection | Returned, needs cleaning and inspection | Serviceable, Under repair, Quarantined |
| Under repair | Being repaired, rebuilt, or recalibrated | Awaiting inspection, Scrap |
| Quarantined | Suspected defect or nonconformance, held for decision | Under repair, Serviceable (after disposition), Scrap |
| Scrap | Removed from service permanently | None (record is retained) |

The state machine blocks illegal transitions. For example, an item in the Quarantined state cannot be issued without a recorded disposition.

```mermaid
stateDiagram-v2
    [*] --> Ordered
    Ordered --> Received
    Received --> Serviceable: Incoming inspection passed
    Received --> Quarantined: Nonconforming
    Serviceable --> Reserved
    Reserved --> Issued
    Serviceable --> Issued
    Issued --> AwaitingInspection: Returned
    Issued --> Serviceable: Returned unused
    AwaitingInspection --> Serviceable: Passed
    AwaitingInspection --> UnderRepair: Defect found
    AwaitingInspection --> Quarantined: Suspect
    UnderRepair --> AwaitingInspection: Repair complete
    UnderRepair --> Scrap
    Quarantined --> UnderRepair
    Quarantined --> Serviceable: Disposition approved
    Quarantined --> Scrap
    Scrap --> [*]
```

---

### Issue, Return, and Mounting Workflows

#### Check-Out (Issue) Procedure

1. Identify the requester, job, robot or station, and the product recipe.
2. Scan the tool or kit identifier.
3. The system validates that the item is in the Serviceable state, is compatible with the target robot and recipe, has no overdue maintenance or calibration, and has sufficient remaining life for the planned run.
4. Record the transaction with the user, timestamp, destination, and expected return.
5. Verify the physical condition at hand-off (covers, fingers, sensors, hoses).

#### Check-In (Return) Procedure

1. Scan the item and record the source location.
2. Capture the usage data: cycle count, hours, and any fault events during use. This should be automated from the controller where possible.
3. Record the operator's observations (damage, unusual noise, drops).
4. Route the item to cleaning and inspection. Set the state to Awaiting inspection.
5. After inspection, set the state to Serviceable, Under repair, or Quarantined.

#### Tool Verification at the Robot

Mount verification closes the loop between the crib records and the production process.

- **Identity check**: Read the mounted tool's ID (RFID, embedded chip, or fieldbus identity) and compare it to the identity the program or recipe expects. Block the cycle start on a mismatch.
- **Configuration check**: Confirm that the loaded TCP, payload, and center-of-mass parameters correspond to the identified tool. A wrong payload setting can degrade motion performance and may trigger collision or overload detection.
- **Condition check**: Confirm that the tool is within its cycle or maintenance limit before production begins.
- **Finger-set check**: Where changeable fingers or cups are used, verify the finger-set ID against the product.

---

### Usage and Condition Tracking

#### What to Track

| Metric | Source | Use |
| --- | --- | --- |
| Grip or actuation cycle count | Robot controller or PLC counter, sensor pulses | Wear-item replacement by count |
| Tool-change count | Tool changer lock events | Changer service intervals |
| Run hours | Controller time under power or in production | Motor, drive, and lubrication intervals |
| Fault events by type | Alarm logs | Reliability trend |
| Process parameters per cycle | Pressure, vacuum, current, close time | Drift detection |
| Inspection grade and measurements | Inspection records | Condition-based decisions |
| Product and batch served | MES or recipe data | Traceability and root-cause correlation |

#### Remaining Useful Life (Simple Count-Based Estimate)

A basic planning formula for a wear item with a cycle limit:

$$L_{remaining} = C_{limit} - C_{used}$$

and the projected time until replacement:

$$T_{replace} = \frac{L_{remaining}}{f_{cycle}}$$

where $C_{limit}$ is the replacement cycle limit, $C_{used}$ is the accumulated cycle count, and $f_{cycle}$ is the average cycles per unit time. The limit value should come from the manufacturer's rating or your own failure data. Actual life depends on the load, the environment, and the part, so treat the count-based limit as a planning figure and apply condition checks as well.

**Example**

A suction-cup set has a replacement limit of 300,000 cycles. It has used 255,000 cycles, and the cell averages 6,000 cycles per day:

$$L_{remaining} = 300000 - 255000 = 45000$$



$$T_{replace} = \frac{45000}{6000} = 7.5\ \text{days}$$

The replacement should be scheduled within about 7 days. The figures are illustrative only.

#### Condition Grading

A simple, consistent inspection grade helps standardize decisions:

| Grade | Description | Action |
| --- | --- | --- |
| A | Like new, within all limits | Return to stock |
| B | Minor wear, within limits | Return to stock, monitor |
| C | Wear near the limit or minor damage | Repair or replace consumables before reuse |
| D | Out of limits or damaged | Quarantine or scrap |

Define measurable criteria for each tool family (for example, pad thickness, cup lip condition, finger play, seal condition) so that grades are consistent between inspectors.

---

### Inventory Control and Spare-Parts Strategy

#### Classification of Items

| Category | Examples | Control Approach |
| --- | --- | --- |
| Serialized assets | Grippers, tool units, tool changers, fixtures | Individual tracking, full history |
| Batch-tracked consumables | Seals, cups, pads (lot-traceable where required) | Lot tracking, count-based replacement |
| Bulk consumables | Fasteners, tubing, fittings, cable ties | Min/max bins, periodic replenishment |
| Critical spares | Items whose failure stops production and has a long lead time | Dedicated stock, higher safety stock |

An ABC analysis (by annual value) combined with a criticality ranking (by impact on downtime) helps focus the control effort.

#### Reorder Point and Safety Stock

A commonly used reorder-point relation:

$$ROP = d \cdot L + SS$$

where $d$ is the average demand per unit time, $L$ is the replenishment lead time, and $SS$ is the safety stock. A frequently used safety-stock estimate under approximately normal demand variation is:

$$SS = z \cdot \sigma_d \cdot \sqrt{L}$$

where $z$ is the service-level factor (for example, about 1.65 for roughly 95% service level under a normal assumption) and $\sigma_d$ is the standard deviation of demand per unit time. These formulas assume stable and independent demand, which may not hold for intermittent spare-part usage. For slow-moving critical spares, [Inference] a risk-based approach (cost of downtime versus cost of holding) is often more suitable than a statistical formula.

**Example**

Cups are consumed at an average of 4 per week, with a standard deviation of 1.5 per week. The lead time is 3 weeks, and the target service level is about 95% ($z = 1.65$):

$$SS = 1.65 \times 1.5 \times \sqrt{3} \approx 4.3$$



$$ROP = 4 \times 3 + 4.3 \approx 16.3$$

Reorder when stock falls to about 17 units, rounded up.

#### Kitting

Kits assemble the complete tooling set for a product or changeover: the end-effector, the matching fingers, a cup set, spare consumables, and the setup sheet. Kitting reduces changeover errors and shortens setup time. Each kit should have its own ID, a contents list, and a verification checklist, and the kit status should be updated when components are replaced.

---

### Calibration and Inspection Records

Some tool-related measurements require traceable calibration, such as TCP calibration artifacts, force gauges and load cells, torque tools used on tool fasteners, pressure and vacuum gauges, and dial indicators or gauge blocks.

| Record | Contents |
| --- | --- |
| Calibration register | Instrument ID, range, calibration date, due date, calibrating lab, certificate reference, result |
| TCP and tool-frame records | Tool ID, TCP values, calibration method, date, calibrating technician, verification result |
| Inspection record | Tool ID, date, inspector, measurements, grade, findings, disposition |

Instruments past their due date must be flagged and, where required by the quality system, removed from use. The calibration intervals and the traceability requirements depend on the quality standard that applies to the plant.

---

### Software Architecture for Tool Tracking

#### Typical Architecture

```mermaid
flowchart LR
    A["Scanners, RFID readers, smart tool IDs"] --> B["Edge gateway / PLC"]
    C["Robot controllers and PLCs: cycles, alarms, parameters"] --> B
    B --> D["Tool tracking service / API"]
    E["Crib terminals and mobile apps"] --> D
    D --> F[("Tool database")]
    D --> G["CMMS / maintenance system"]
    D --> H["MES / recipe system"]
    D --> I["ERP / purchasing"]
    F --> J["Dashboards and reports"]
```

Integration points depend on the plant's systems. Common patterns include:

- **MES and recipe integration**: The recipe defines the required tool and finger-set IDs. The tracking service validates the mounted tool against them.
- **CMMS integration**: Usage thresholds create maintenance work orders automatically.
- **ERP integration**: Min/max triggers create purchase requisitions.
- **Controller integration**: Counters and alarms are read through the plant's supported protocols (for example, OPC UA, MQTT, or vendor APIs). The specific interfaces vary by controller and vendor.

#### Example Relational Data Model

```sql
-- Illustrative schema (PostgreSQL-style). Adapt types and constraints to your system.

CREATE TABLE tool_asset (
    asset_id        TEXT PRIMARY KEY,           -- e.g. 'EE-GRP-PAR-0042'
    serial_number   TEXT,
    manufacturer    TEXT,
    model           TEXT,
    family          TEXT NOT NULL,
    state           TEXT NOT NULL CHECK (state IN
                    ('ORDERED','RECEIVED','SERVICEABLE','RESERVED','ISSUED',
                     'AWAITING_INSPECTION','UNDER_REPAIR','QUARANTINED','SCRAP')),
    location        TEXT,
    cycle_count     BIGINT NOT NULL DEFAULT 0,
    cycle_limit     BIGINT,                     -- replacement or service limit
    last_service_at TIMESTAMPTZ,
    next_due_at     TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE tool_transaction (
    txn_id        BIGSERIAL PRIMARY KEY,
    asset_id      TEXT NOT NULL REFERENCES tool_asset(asset_id),
    txn_type      TEXT NOT NULL CHECK (txn_type IN
                  ('ISSUE','RETURN','MOVE','STATE_CHANGE','MOUNT','UNMOUNT')),
    from_state    TEXT,
    to_state      TEXT,
    user_id       TEXT NOT NULL,
    station       TEXT,
    recipe_id     TEXT,
    cycles_delta  BIGINT DEFAULT 0,
    note          TEXT,
    occurred_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE tool_inspection (
    inspection_id BIGSERIAL PRIMARY KEY,
    asset_id      TEXT NOT NULL REFERENCES tool_asset(asset_id),
    inspector_id  TEXT NOT NULL,
    grade         CHAR(1) NOT NULL CHECK (grade IN ('A','B','C','D')),
    measurements  JSONB,
    findings      TEXT,
    inspected_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_txn_asset_time ON tool_transaction (asset_id, occurred_at DESC);
```

Keep transactions append-only. The current state in `tool_asset` is a convenience view of the latest transaction history, and corrections should be new records instead of edits, which preserves the audit trail.

#### Example Python: State Machine and Issue Validation

The example below is vendor-neutral and uses an in-memory model. In production, persist to a database and run each transaction atomically.

```python
from dataclasses import dataclass, field
from datetime import datetime, timezone
from enum import Enum


class State(str, Enum):
    ORDERED = "ORDERED"
    RECEIVED = "RECEIVED"
    SERVICEABLE = "SERVICEABLE"
    RESERVED = "RESERVED"
    ISSUED = "ISSUED"
    AWAITING_INSPECTION = "AWAITING_INSPECTION"
    UNDER_REPAIR = "UNDER_REPAIR"
    QUARANTINED = "QUARANTINED"
    SCRAP = "SCRAP"


ALLOWED = {
    State.ORDERED: {State.RECEIVED},
    State.RECEIVED: {State.SERVICEABLE, State.QUARANTINED},
    State.SERVICEABLE: {State.ISSUED, State.RESERVED, State.QUARANTINED},
    State.RESERVED: {State.ISSUED, State.SERVICEABLE},
    State.ISSUED: {State.AWAITING_INSPECTION, State.SERVICEABLE},
    State.AWAITING_INSPECTION: {State.SERVICEABLE, State.UNDER_REPAIR, State.QUARANTINED},
    State.UNDER_REPAIR: {State.AWAITING_INSPECTION, State.SCRAP},
    State.QUARANTINED: {State.UNDER_REPAIR, State.SERVICEABLE, State.SCRAP},
    State.SCRAP: set(),
}


@dataclass
class Tool:
    asset_id: str
    family: str
    state: State
    cycle_count: int = 0
    cycle_limit: int | None = None
    compatible_stations: set[str] = field(default_factory=set)
    history: list[dict] = field(default_factory=list)

    def transition(self, new_state: State, user: str, note: str = "") -> None:
        if new_state not in ALLOWED[self.state]:
            raise ValueError(
                f"{self.asset_id}: illegal transition {self.state.value} -> {new_state.value}"
            )
        self.history.append({
            "at": datetime.now(timezone.utc).isoformat(),
            "from": self.state.value,
            "to": new_state.value,
            "user": user,
            "note": note,
        })
        self.state = new_state


def validate_issue(tool: Tool, station: str, planned_cycles: int) -> list[str]:
    """Return a list of blocking reasons. An empty list means issue is allowed."""
    problems: list[str] = []
    if tool.state not in (State.SERVICEABLE, State.RESERVED):
        problems.append(f"State is {tool.state.value}, not issuable")
    if tool.compatible_stations and station not in tool.compatible_stations:
        problems.append(f"Not approved for station {station}")
    if tool.cycle_limit is not None:
        remaining = tool.cycle_limit - tool.cycle_count
        if remaining < planned_cycles:
            problems.append(
                f"Insufficient remaining life: {remaining} cycles left, {planned_cycles} planned"
            )
    return problems


def issue(tool: Tool, user: str, station: str, planned_cycles: int) -> None:
    problems = validate_issue(tool, station, planned_cycles)
    if problems:
        raise PermissionError("; ".join(problems))
    tool.transition(State.ISSUED, user, note=f"Issued to {station}")
```

**Example**

```python
gripper = Tool(
    asset_id="EE-GRP-PAR-0042",
    family="gripper",
    state=State.SERVICEABLE,
    cycle_count=1_850_000,
    cycle_limit=2_000_000,
    compatible_stations={"CELL-3", "CELL-5"},
)

try:
    issue(gripper, user="tech01", station="CELL-3", planned_cycles=300_000)
except PermissionError as e:
    print("Blocked:", e)

issue(gripper, user="tech01", station="CELL-3", planned_cycles=100_000)
print(gripper.state.value)
```

**Output**

```text
Blocked: Insufficient remaining life: 150000 cycles left, 300000 planned
ISSUED
```

The first request is blocked because the planned run exceeds the remaining life. The second succeeds because 100,000 planned cycles fit within the 150,000 remaining.

#### Example: Mount Verification Logic (IEC 61131-3 Structured Text)

```iecst
(* Compare the tool ID read at the robot with the ID the recipe requires.
   sToolIdRead comes from an RFID reader or smart-tool identity;
   sToolIdRequired comes from the active recipe. *)

IF xToolDetected THEN
    IF sToolIdRead = '' THEN
        iToolFault := 201;      (* Tool present but ID unreadable *)
    ELSIF sToolIdRead <> sToolIdRequired THEN
        iToolFault := 202;      (* Wrong tool mounted for this recipe *)
    ELSIF diCycleCount >= diCycleLimit THEN
        iToolFault := 203;      (* Tool beyond its service limit *)
    ELSE
        iToolFault := 0;
    END_IF;
END_IF;

xProductionEnable := (iToolFault = 0) AND xToolDetected;
```

The fault codes are placeholders. Set the handling (alarm, hold, or operator override with a logged reason) according to your plant's rules.

---

### Metrics and Auditing

| Metric | Definition | Purpose |
| --- | --- | --- |
| Tool availability | Share of tooling in a Serviceable state when needed | Detects stock or turnaround problems |
| Stockout rate | Requests that could not be fulfilled from stock | Evaluates spare strategy |
| Inventory accuracy | Match between physical counts and records | Evaluates data integrity |
| Mean time between tooling failures | Operating time or cycles per failure by family | Reliability and life planning |
| Mean turnaround time | Time from return to serviceable status | Process efficiency |
| Overdue maintenance or calibration count | Items beyond their due date | Compliance |
| Wrong-tool incidents | Mounts blocked or detected by verification | Process control |
| Unexplained loss | Items missing without a recorded transaction | Control weakness |

**Auditing Practices**

- Run periodic cycle counts: high-value and critical spares more often than low-value bulk items.
- Investigate every discrepancy to its root cause (a missed transaction, a mislabeled bin, an unrecorded transfer) instead of only adjusting the number.
- Review the transaction log for overrides and for items that remain Issued for unusually long periods.
- Verify that the quarantine area contains only items with open dispositions.

---

### Common Failure Modes in Crib Management

| Failure Mode | Consequence | Countermeasure |
| --- | --- | --- |
| Tools taken without scanning | Inaccurate location and usage records | Make scanning the only path to access, with cabinet or cage control |
| Labels damaged or unreadable | Lost identity | Direct part marking, redundant tags, scheduled label audits |
| Usage data entered manually and late | Wrong life estimates | Automate cycle capture from the controller |
| Worn tools returned directly to stock | Defective tools issued | Mandatory inspection state before re-entry |
| Shared or generic accounts | No accountability | Individual credentials and role-based rights |
| Stale master data (wrong TCP or payload) | Poor motion, collision risk | Version-controlled master data with change approval |
| Min/max levels never updated | Stockouts or overstock | Review levels on a schedule using actual consumption data |
| Informal "hidden stock" at stations | Distorted inventory and no traceability | Define and track authorized satellite locations |
| No disposition for quarantined items | Items languish or are reused unsafely | Assign ownership and a time limit for disposition |

---

### Implementation Roadmap

1. **Inventory baseline**: Physically count and identify all tooling and spares. Assign unique IDs.
2. **Define master data and states**: Agree on the fields, identifier format, lifecycle states, and inspection grades.
3. **Select identification technology**: Match to the environment, and pilot on a small set of tools.
4. **Establish workflows**: Issue, return, inspection, and quarantine procedures with defined roles.
5. **Integrate with the cell**: Add mount verification and automatic cycle capture.
6. **Connect to maintenance and purchasing**: Trigger work orders and replenishment from thresholds.
7. **Train and audit**: Train users, and then audit the transactions and counts regularly.
8. **Review and improve**: Use the metrics to adjust the intervals, the stock levels, and the procedures.

---

### Conclusion

Effective tool crib management treats end-effectors and their consumables as tracked, lifecycle-managed assets. Unique identification, a controlled state model, enforced issue and return transactions, and automated usage capture provide the data needed for condition-based maintenance and reliable changeovers. Verification at the robot closes the gap between records and reality, and disciplined inventory control keeps critical spares available without excess stock. The quality of the data depends on process discipline, so the workflow must make the correct action the easiest one.

---

**Next Steps**

- Perform a baseline inventory and assign unique, durable identifiers to all end-effectors and tool units.
- Define the lifecycle states, the inspection grades, and the measurable acceptance criteria for each tool family.
- Pilot mount verification (ID read versus recipe) on one robot cell, then extend to others.
- Automate cycle and fault data capture from controllers into the tracking system.
- Set min/max and safety-stock levels for consumables from actual consumption data and review them regularly.

**Related Topics**

- Predictive Maintenance and Condition Monitoring for End-Effectors
- Tool Changer Cleaning and Lubrication Practices
- Troubleshooting Common Gripper Faults
- TCP Calibration and Tool Frame Verification
- RFID and Industrial Identification Systems
- CMMS Integration and Maintenance Work-Order Automation
- Spare Parts Strategy and Lifecycle Cost Analysis
- Traceability Requirements in Regulated Manufacturing