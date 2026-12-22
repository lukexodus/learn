## Genealogy and Lot Traceability


### Introduction

**Lot traceability** is the ability to identify which lot of a material, intermediate, or finished product was used, produced, stored, and shipped, and where it went. **Genealogy** is the complete parent-child record behind that ability. It links every produced lot or unit to the material lots consumed, the equipment and tooling used, the process conditions, the people, and the time window in which it was made.

Two directions of inquiry matter:

- **Backward trace (trace-back, where-from):** from a finished lot or unit, find every component lot, supplier lot, machine, and process record that contributed to it.
- **Forward trace (trace-forward, where-used):** from a suspect material lot, find every intermediate lot, finished lot, shipment, and customer that received it.

Programmable Logic Controllers (PLCs) are where physical reality becomes data. They read lot labels, weigh and meter material, count units, timestamp events, and enforce "wrong material" interlocks at the point of use. The MES (Manufacturing Execution System) or MOM (Manufacturing Operations Management) layer assembles those events into a genealogy graph, and the ERP (Enterprise Resource Planning) system holds the batch master data and the supplier and customer documents.

**Key Points**

- Genealogy is only as accurate as its weakest capture point. Any step that records "planned" consumption instead of "actual" consumption breaks the chain.
- Lot-level genealogy is the baseline. Serial-level genealogy is added where product risk, regulation, or warranty cost justifies the data volume.
- The core data structure is a directed graph of lots (and units), linked by consume, produce, split, merge, and rework relationships.
- The PLC's responsibilities are identification, verification, quantity capture, accurate timestamps, and safe behavior when upstream systems are unavailable.
- Recall scope is the forward closure of the suspect lots. Quantity-weighted calculations help prioritize investigation but do not replace worst-case holds.
- Regulatory and standards expectations vary by industry, region, and edition. Verify the current requirements that apply to each product.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Lot / batch | A defined quantity of material produced or received under uniform conditions and identified by a lot number |
| Sublot | A portion of a lot tracked separately (a container, tote, reel, pallet) |
| Serial number | Identifier unique to one unit |
| Supplier lot | The lot number assigned by the supplier, linked to the internal lot at receiving |
| WIP lot | An intermediate lot produced inside the plant and consumed by a later step |
| Finished lot | The lot of saleable product |
| Genealogy | The parent-child record linking produced items to the items consumed to make them |
| Where-used | Forward trace from a component to everything it went into |
| Where-from | Backward trace from a product to its components |
| One-up, one-down | Minimum supply chain record: the immediate supplier and immediate customer for each lot |
| As-built record | The record of what was actually installed and measured on a specific unit |
| Consumption | Material actually used in an operation |
| Backflush | Posting consumption from the planned bill of materials (BOM) quantity rather than measured quantity |
| Hold / quarantine | Status that blocks use or shipment of a lot |
| Mass balance | Comparison of material in against material out, scrap, loss, and stock |

---

### Traceability Granularity

| Level | What is tracked | Strengths | Limitations | Typical use |
| --- | --- | --- | --- | --- |
| Lot-to-lot | Component lots to produced lots | Low data volume, simple | Recall scope can be large | Food, chemicals, bulk goods |
| Lot-to-lot plus time window | Lot links plus equipment and time stamps | Narrows scope in continuous processes | Needs good time sync and process model | Continuous and semi-continuous processes |
| Lot-to-unit | Component lots linked to serial ranges or individual units | Narrow recall scope | More data and capture hardware | Electronics, devices, automotive |
| Serial-to-serial | Individual component serials to individual unit serials | Exact genealogy | Highest cost and data volume | Safety-critical parts, aerospace, implants |

The granularity decision balances recall cost, regulatory requirement, and data capture cost. A hybrid is common: serialized safety-critical components, lot-controlled commodity components.

**Industry examples**

| Industry | Typical genealogy pattern |
| --- | --- |
| Pharmaceutical | Batch genealogy of ingredients, intermediates, and packaging components, plus unit serialization on the pack |
| Food and beverage | Ingredient lot to production lot to shipment, with critical tracking events recorded |
| Automotive | Component lot or serial to unit serial, with torque and test data bound to the VIN or part serial |
| SMT electronics | Reel ID to feeder to placement log to board serial, by reference designator |
| Steel and metals | Heat number to coil or slab ID to finished product |
| Battery cells | Electrode roll and electrolyte lots to cell serial to module and pack |

---

### Lot Definition and Numbering

#### Lot Formation Rules

A lot boundary is a business and quality decision, written as a rule so the MES and PLC apply it consistently.

| Rule type | Example |
| --- | --- |
| Time-based | New lot every shift or every 24 h |
| Quantity-based | New lot every 10,000 units or 5,000 kg |
| Event-based | New lot at each changeover, material change, or equipment cleaning |
| Source-based | New lot when a new component or supplier lot is loaded |
| Hybrid | The earliest of the above triggers a new lot |

A lot boundary should never straddle a changeover, a recipe change, or a contamination-relevant event.

#### Numbering Scheme

A readable, collision-free scheme encodes plant, line, date, and sequence. The Julian day-of-year form is common.

**Example**

Lot `P1-L03-26321-007` means plant 1, line 3, year 2026, day 321 (17 November 2026), sequence 007.

| Guideline | Reason |
| --- | --- |
| Never reuse a lot number | Reuse corrupts the graph |
| Keep within 20 characters when it will appear in a GS1 batch/lot field (AI 10) | Barcode standard limit for that field |
| Avoid ambiguous characters (O/0, I/1) and spaces | Scanner and operator errors |
| Generate numbers centrally (MES or ERP), not on the line | Uniqueness across lines and sites |
| Map supplier lot to internal lot at receiving | Preserves one-up, one-down |

---

### The Genealogy Graph

Genealogy is a directed acyclic graph (DAG) in which nodes are lots or units and edges represent material flow.

| Transformation | Pattern | Example |
| --- | --- | --- |
| Consume (1:1) | One input lot becomes one output lot | Coil to cut sheets |
| Assembly / merge (N:1) | Several inputs combine | Components assembled into one unit |
| Split (1:N) | One lot divided | Bulk batch filled into several pack lots |
| Blend (N:M, continuous) | Inputs mix, outputs draw from the mix | Continuous mixing tank |
| Partial consumption | Only part of a lot used | Open bag returned to stock |
| Rework | A finished or WIP lot is reprocessed into a new lot | Reblending nonconforming product |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Lot Genealogy Graph and Forward Trace (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" stroke="#999999" />
<text x="20" y="26" font-size="16" font-weight="bold" fill="#111111">Lot Genealogy Graph and Forward Trace (svg_diagram)</text>
<text x="40" y="54" font-size="12" font-weight="bold" fill="#111111">Raw material lots</text>
<text x="320" y="54" font-size="12" font-weight="bold" fill="#111111">WIP / batch lots</text>
<text x="600" y="54" font-size="12" font-weight="bold" fill="#111111">Finished lots</text>
<line x1="180" y1="92" x2="318" y2="92" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="180" y1="92" x2="318" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="180" y1="252" x2="318" y2="92" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="180" y1="172" x2="318" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="180" y1="172" x2="318" y2="252" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="460" y1="92" x2="598" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="460" y1="92" x2="598" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="460" y1="172" x2="598" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="460" y1="172" x2="598" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="460" y1="252" x2="598" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<line x1="460" y1="252" x2="598" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#gah)" />
<rect x="40" y="70" width="140" height="44" rx="6" fill="#f8c9c9" stroke="#444444" />
<text x="110" y="97" font-size="12" fill="#111111" text-anchor="middle">R1 resin (suspect)</text>
<rect x="40" y="150" width="140" height="44" rx="6" fill="#eeeeee" stroke="#444444" />
<text x="110" y="177" font-size="12" fill="#111111" text-anchor="middle">R2 resin</text>
<rect x="40" y="230" width="140" height="44" rx="6" fill="#eeeeee" stroke="#444444" />
<text x="110" y="257" font-size="12" fill="#111111" text-anchor="middle">R3 dye</text>
<rect x="320" y="70" width="140" height="44" rx="6" fill="#ffe0a3" stroke="#444444" />
<text x="390" y="97" font-size="12" fill="#111111" text-anchor="middle">B1 batch</text>
<rect x="320" y="150" width="140" height="44" rx="6" fill="#ffe0a3" stroke="#444444" />
<text x="390" y="177" font-size="12" fill="#111111" text-anchor="middle">B2 batch</text>
<rect x="320" y="230" width="140" height="44" rx="6" fill="#eeeeee" stroke="#444444" />
<text x="390" y="257" font-size="12" fill="#111111" text-anchor="middle">B3 batch</text>
<rect x="600" y="70" width="140" height="40" rx="6" fill="#ffe0a3" stroke="#444444" />
<text x="670" y="95" font-size="12" fill="#111111" text-anchor="middle">F1</text>
<rect x="600" y="130" width="140" height="40" rx="6" fill="#ffe0a3" stroke="#444444" />
<text x="670" y="155" font-size="12" fill="#111111" text-anchor="middle">F2</text>
<rect x="600" y="190" width="140" height="40" rx="6" fill="#ffe0a3" stroke="#444444" />
<text x="670" y="215" font-size="12" fill="#111111" text-anchor="middle">F3</text>
<rect x="600" y="250" width="140" height="40" rx="6" fill="#eeeeee" stroke="#444444" />
<text x="670" y="275" font-size="12" fill="#111111" text-anchor="middle">F4</text>
<rect x="40" y="320" width="16" height="12" fill="#f8c9c9" stroke="#444444" />
<text x="62" y="331" font-size="11" fill="#111111">Suspect lot</text>
<rect x="170" y="320" width="16" height="12" fill="#ffe0a3" stroke="#444444" />
<text x="192" y="331" font-size="11" fill="#111111">In forward closure (affected scope)</text>
<rect x="430" y="320" width="16" height="12" fill="#eeeeee" stroke="#444444" />
<text x="452" y="331" font-size="11" fill="#111111">Not reachable from the suspect lot</text>
<text x="40" y="358" font-size="11" fill="#333333">Backward trace of F2 follows the arrows in reverse: F2, then B1 and B2, then R1, R3, and R2.</text>
</svg>

**Key Points**

- Forward trace from R1 reaches B1, B2, F1, F2, and F3. It does not reach B3 or F4.
- Backward trace from F2 reaches B1 and B2, and through them R1, R3, and R2. A single finished lot can have a large set of ancestors.
- Each edge should carry quantity, unit of measure, event time, order and operation, and equipment, so the graph can be queried by time, place, and amount.

---

### ISA-95 Mapping

ISA-95 (IEC 62264) is the standard that defines the information models exchanged between enterprise and manufacturing systems. Its material-related objects map directly onto genealogy.

| ISA-95 object | Genealogy meaning |
| --- | --- |
| Material Definition | The product or component type (material number) |
| Material Lot | A lot instance with an ID, quantity, and properties |
| Material Sublot | A container or portion of a lot |
| Material Requirement | Planned material for a segment (BOM line) |
| Material Actual (in production performance) | What was actually consumed or produced, with the lot IDs |
| Material Use | Consumed, produced, or consumable, which gives the edge direction |
| Equipment Actual / Personnel Actual | Equipment and operators used in the segment |

B2MML (an XML implementation of ISA-95 maintained by MESA International) carries these objects in ERP-MES messages. Element names and required fields vary by schema version and vendor profile, so validate against the schema your platforms support.

---

### Data Captured at the Shop Floor

| Data item | Typical PLC-side source | Purpose |
| --- | --- | --- |
| Component lot ID | Barcode or 2D scanner, RFID reader, vision | Identify what is being loaded |
| Container or reel ID | Scanner or RFID | Link lot to physical sublot |
| Consumed quantity | Weigh scale, flow meter totalizer, piece counter | Actual quantity per lot |
| Produced quantity | Output counter, check-weigher, vision count | Yield per lot |
| Timestamp | Synchronized controller clock | Order events, time-window reconstruction |
| Equipment and tool ID | Station configuration, tool controller | Equipment genealogy |
| Process values | Analog inputs, drives, torque tools, test stands | As-built process record |
| Operator ID | Login, badge reader | Attributability |
| Result | Test or inspection verdict | Quality status |
| Deviation | Alarm, override, manual entry | Nonconformance linkage |

Three event types form the minimum record:

1. **Consumption event:** lot X, quantity q, station S, start and end time.
2. **Production event:** output lot Y, quantity q, station S, time.
3. **Transformation record:** the set of consumption events that belong to a production event.

---

### PLC Role and Interface Design

#### Responsibilities

| Function | PLC role |
| --- | --- |
| Identification capture | Receive scan data, validate length and format, hand off to the MES |
| Point-of-use verification | Permit feeding or assembly only when the lot is verified |
| Quantity capture | Maintain free-running totalizers and counters |
| Lot change handling | Snapshot totalizers at the moment of lot change |
| Timestamping | Stamp events with synchronized UTC time |
| Unit tracking | Carry unit identity and results along the line |
| Local buffering | Hold events if the upstream connection is lost |
| Safe fallback | Stop or run in a defined local mode when verification is unavailable |

#### Design Principles

- **Free-running totalizers and counters.** Expose monotonically increasing values and let the consumer compute per-lot deltas from snapshots. Resetting counters per lot can lose quantity if a reset coincides with a read.
- **Snapshot at the boundary.** The lot change event carries the totalizer value at the instant of change, not the value when the message was sent.
- **Handshake the verdict.** The PLC requests verification and waits for a permit or deny, with a timeout. Single-scan pulse signals can be missed.
- **Deny by default.** If verification cannot be completed, the PLC does not permit use.
- **Buffer and acknowledge events.** Events are removed from the PLC buffer only after acknowledgment by sequence number.
- **Keep business rules out of the PLC.** FEFO or FIFO ordering, expiry checks, and BOM comparisons live in the MES. The PLC enforces the verdict.
- **Retain state across power cycles.** Persist the active lot and starting snapshot in retentive memory, and define restart behavior [Inference: behavior depends on the controller's retentive memory configuration].
- **Never let upper layers override safety.** A material permit does not bypass machine interlocks.

#### Material Verification Sequence

```mermaid
sequenceDiagram
    participant OP as Operator
    participant SCN as Scanner
    participant PLC
    participant MES
    participant ERP
    OP->>SCN: Scan component lot label
    SCN->>PLC: Lot ID and material ID
    PLC->>MES: Verification request with order and station
    MES->>MES: Check BOM match, lot status, expiry, FEFO
    MES-->>PLC: Permit or deny with reason code
    PLC-->>OP: Show verdict on HMI and enable or block feed
    OP->>PLC: Confirm lot physically loaded
    PLC->>MES: Lot start event with totalizer snapshot
    MES->>ERP: Actual consumption posting with lot ID
```

#### Lot Change Tracking in the PLC

**Example**

The following IEC 61131-3 Structured Text sketch tracks the active component lot at a feeder, requests an MES verdict on each new scan, and emits a closing event with totalizer snapshots at each lot change. Data types, string handling, and timer behavior vary by platform, so verify against your controller's documentation.

```iecst
TYPE ST_LotEvent :
STRUCT
    Seq        : UDINT;
    StationId  : UINT;
    LotId      : STRING[30];
    StartUtcMs : ULINT;
    EndUtcMs   : ULINT;
    TotStart   : LREAL;    // totalizer snapshot at lot start (kg)
    TotEnd     : LREAL;    // totalizer snapshot at lot end (kg)
    EndReason  : UINT;     // 1=replaced, 2=depleted
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_LotConsumption
VAR_INPUT
    StationId     : UINT;
    ScanEdge      : BOOL;          // one-cycle pulse when a new scan arrives
    ScanData      : STRING[30];
    MesPermit     : BOOL;          // level, held by MES until MesReq drops
    MesDeny       : BOOL;
    LoadedConfirm : BOOL;          // operator confirms the new lot is loaded
    HopperEmpty   : BOOL;
    Totalizer     : LREAL;         // free-running, monotonic (kg)
    NowUtcMs      : ULINT;         // synchronized UTC time
    EventAck      : BOOL;
END_VAR
VAR_OUTPUT
    MesReq        : BOOL;
    ReqLot        : STRING[30];
    FeedPermitted : BOOL;
    ActiveLot     : STRING[30];
    Event         : ST_LotEvent;
    EventPending  : BOOL;
    Alarm         : UINT;          // 0=none, 10=denied, 11=verdict timeout, 20=event not acknowledged
END_VAR
VAR
    State          : INT := 0;
    HaveActive     : BOOL;
    ActiveStartMs  : ULINT;
    ActiveTotStart : LREAL;
    NextSeq        : UDINT := 1;
    tmrVerdict     : TON;
END_VAR

IF EventPending AND EventAck THEN
    EventPending := FALSE;
END_IF;

tmrVerdict(IN := (State = 10), PT := T#10s);

CASE State OF
    0:  // no active lot
        FeedPermitted := FALSE;
        IF ScanEdge THEN
            ReqLot := ScanData;  MesReq := TRUE;  Alarm := 0;
            State := 10;
        END_IF;

    10: // waiting for MES verdict
        IF MesDeny THEN
            Alarm := 10;  MesReq := FALSE;
            State := SEL(HaveActive, 0, 20);
        ELSIF tmrVerdict.Q THEN
            Alarm := 11;  MesReq := FALSE;
            State := SEL(HaveActive, 0, 20);
        ELSIF MesPermit THEN
            State := 15;
        END_IF;

    15: // permitted, waiting for physical load confirmation
        IF LoadedConfirm THEN
            IF HaveActive AND EventPending THEN
                Alarm := 20;               // previous event not yet acknowledged
            ELSE
                IF HaveActive THEN         // close the outgoing lot
                    Event.Seq        := NextSeq;
                    NextSeq          := NextSeq + 1;
                    Event.StationId  := StationId;
                    Event.LotId      := ActiveLot;
                    Event.StartUtcMs := ActiveStartMs;
                    Event.EndUtcMs   := NowUtcMs;
                    Event.TotStart   := ActiveTotStart;
                    Event.TotEnd     := Totalizer;
                    Event.EndReason  := 1;
                    EventPending     := TRUE;
                END_IF;
                ActiveLot      := ReqLot;
                ActiveStartMs  := NowUtcMs;
                ActiveTotStart := Totalizer;
                HaveActive     := TRUE;
                FeedPermitted  := TRUE;
                MesReq         := FALSE;
                Alarm          := 0;
                State          := 20;
            END_IF;
        END_IF;

    20: // active lot feeding
        FeedPermitted := TRUE;
        IF HopperEmpty THEN
            FeedPermitted := FALSE;
            IF EventPending THEN
                Alarm := 20;
            ELSE
                Event.Seq        := NextSeq;
                NextSeq          := NextSeq + 1;
                Event.StationId  := StationId;
                Event.LotId      := ActiveLot;
                Event.StartUtcMs := ActiveStartMs;
                Event.EndUtcMs   := NowUtcMs;
                Event.TotStart   := ActiveTotStart;
                Event.TotEnd     := Totalizer;
                Event.EndReason  := 2;
                EventPending     := TRUE;
                HaveActive       := FALSE;
                ActiveLot        := '';
                State            := 0;
            END_IF;
        ELSIF ScanEdge THEN
            ReqLot := ScanData;  MesReq := TRUE;  Alarm := 0;
            State := 10;
        END_IF;
END_CASE;
```

The consumer computes the lot's consumed quantity as `TotEnd - TotStart`.

**Key Points**

- The old lot keeps feeding while the new lot's verdict is pending, and the switch happens only after the operator confirms the physical load. This matches how hoppers and reels are refilled.
- The single-event output is a simplification. Production code uses a ring buffer with sequence numbers so no event is lost while an earlier one awaits acknowledgment.
- Add detection for a negative or implausible totalizer delta (counter reset or controller replacement) and flag the record.
- A wrong-lot scan, an expired lot, or a quarantined lot is rejected by the MES verdict, so the PLC logic stays unchanged when business rules change.

---

### Lot Status and Holds

```mermaid
stateDiagram-v2
    [*] --> Quarantine : Received or produced
    Quarantine --> Released : QA disposition approves
    Quarantine --> Rejected : QA disposition rejects
    Released --> InUse : Loaded at a station
    InUse --> Consumed : Fully used
    InUse --> Released : Partial lot returned to stock
    Released --> Blocked : Hold from quality or supplier issue
    InUse --> Blocked : Hold during use
    Blocked --> Released : Hold lifted after investigation
    Blocked --> Rejected : Disposition rejects
    Released --> Expired : Shelf life ends
    Consumed --> [*]
    Rejected --> [*]
    Expired --> [*]
```

**Hold propagation rules** (defined by the MES, enforced at the PLC through verification verdicts):

| Event | Typical action |
| --- | --- |
| Raw lot placed on hold | Block new use. Identify descendant lots. Hold descendants still in the plant. Flag shipped descendants for recall assessment |
| Finished lot placed on hold | Block shipment. Block use as rework input without authorization |
| Lot expires | Block loading at the station through a deny verdict |
| Partial container returned | Record remaining quantity and open-container time limit |

---

### Splits, Merges, Rework, and Partial Use

| Operation | Genealogy handling |
| --- | --- |
| Split | Create child lots or sublots, each linked to the parent with its quantity |
| Merge | Link each input lot to the output lot with its quantity |
| Partial consumption | Record the consumed quantity. The remainder keeps the parent lot ID with an updated quantity, or becomes a sublot |
| Return to stock | Update quantity and add an open-container timestamp |
| Rework | Link the reworked lot as an input to the new lot, with link type REWORK, and keep the original lot identity visible |
| Repack or relabel | Create a new lot or sublot ID linked to the original, and never overwrite the original label data |
| Sample removal | Record a sample event with quantity and destination |
| Scrap | Record scrap with reason and quantity so the mass balance closes |

---

### Quantity-Weighted Exposure

When a suspect lot is blended into downstream lots, the share of suspect material in each descendant can be estimated, assuming each child draws its content proportionally from its parents. For a child lot $c$ with parent inputs $q_{p,c}$:

$$f_c = \sum_{p} \frac{q_{p,c}}{Q_c} f_p, \qquad Q_c = \sum_{p} q_{p,c}$$

with $f = 1$ for the suspect lot itself. A value of $f_c = 0$ means the lot is not reachable from the suspect lot.

**Example**

Edges for the graph shown earlier (quantities in kg):

- R1 to B1 500, R3 to B1 5, R1 to B2 300, R2 to B2 200, R2 to B3 400
- B1 to F1 480, B1 to F2 100, B2 to F2 200, B2 to F3 150, B3 to F3 150, B3 to F4 300

With R1 suspect:

- $f_{B1} = 500/505 \approx 0.990$
- $f_{B2} = 300/500 = 0.600$
- $f_{F1} = 0.990$
- $f_{F2} = (100/300)(0.990) + (200/300)(0.600) \approx 0.730$
- $f_{F3} = (150/300)(0.600) + (150/300)(0) = 0.300$

```python
from collections import defaultdict, deque
from functools import lru_cache

EDGES = [
    ("R1", "B1", 500.0), ("R3", "B1", 5.0),
    ("R1", "B2", 300.0), ("R2", "B2", 200.0),
    ("R2", "B3", 400.0),
    ("B1", "F1", 480.0),
    ("B1", "F2", 100.0), ("B2", "F2", 200.0),
    ("B2", "F3", 150.0), ("B3", "F3", 150.0),
    ("B3", "F4", 300.0),
]

children = defaultdict(list)
parents = defaultdict(list)
for p, c, q in EDGES:
    children[p].append(c)
    parents[c].append((p, q))

def closure(start, graph):
    seen, queue = set(), deque([start])
    while queue:
        node = queue.popleft()
        for nxt in graph.get(node, []):
            nxt = nxt if isinstance(nxt, str) else nxt[0]
            if nxt not in seen:
                seen.add(nxt)
                queue.append(nxt)
    return seen

def exposure_fn(suspect):
    @lru_cache(maxsize=None)
    def f(node):
        if node == suspect:
            return 1.0
        ps = parents.get(node, [])
        total = sum(q for _, q in ps)
        if total == 0:
            return 0.0
        return sum(q / total * f(p) for p, q in ps)
    return f

suspect = "R1"
f = exposure_fn(suspect)
affected = sorted(closure(suspect, children))
print("Forward closure:", affected)
for n in affected:
    print(f"{n}: {f(n):.3f}")
print("Backward closure of F2:", sorted(closure("F2", parents)))
```

**Output**

```plaintext
Forward closure: ['B1', 'B2', 'F1', 'F2', 'F3']
B1: 0.990
B2: 0.600
F1: 0.990
F2: 0.730
F3: 0.300
Backward closure of F2: ['B1', 'B2', 'R1', 'R2', 'R3']
```

Exposure fractions rank lots for sampling and investigation priority. They rest on a perfect-mixing, proportional-flow assumption that real processes only approximate, so a recall or hold decision uses the full forward closure unless testing or process evidence justifies a narrower scope.

---

### Continuous and Semi-Continuous Processes

Where material flows through tanks, mixers, extruders, or reactors, lot boundaries blur. Genealogy then relies on process time windows and a residence-time model.

#### Well-Mixed Vessel Flush

For a well-mixed vessel of volume $V$ with throughput $Q$, the mean residence time is $\tau = V/Q$. After the feed of a material stops, the fraction remaining decays as:

$$\frac{C(t)}{C_0} = e^{-t/\tau}, \qquad t_x = \tau \ln\!\left(\frac{1}{x}\right)$$

where $t_x$ is the time to fall to fraction $x$.

**Example**

$V = 5000$ L and $Q = 100$ L/min, so $\tau = 50$ min.

- To 1% ($x = 0.01$): $t = 50 \times 4.605 \approx 230$ min
- To 0.1% ($x = 0.001$): $t = 50 \times 6.908 \approx 345$ min

**Output**

Product leaving the vessel can carry traces of the previous material for roughly 3.8 h (to 1%) or 5.8 h (to 0.1%) after changeover, if the mixing assumption holds. This sets the conservative width of a lot boundary window and the volume of transition product to divert or hold.

#### Time-Window Linking

When quantity-level links are not captured, finished lots are linked to feed lots by overlapping a feed interval with a lagged output window.

**Example**

Raw lot R1 was fed from 06:00 to 10:00. With $\tau = 50$ min and a 1% threshold, the conservative output window runs from 06:00 to $10{:}00 + 230\text{ min} = 13{:}50$.

```sql
-- Finished lots whose production interval overlaps the conservative window for R1
-- (interval syntax varies by database)
SELECT f.lot_id AS finished_lot
FROM finished_lot f
JOIN feed_interval fi
  ON fi.lot_id = 'R1'
 AND f.produced_start_utc <= fi.feed_end_utc + INTERVAL '230 minutes'
 AND f.produced_end_utc   >= fi.feed_start_utc;
```

**Key Points**

- Time-window genealogy depends on accurate, synchronized timestamps from the PLC and on a validated residence-time estimate. [Inference: real vessels deviate from the well-mixed model, so the window is typically validated with tracer tests or product testing.]
- Record equipment state (cleaning, changeover) as events so windows can be bounded by physical resets.

---

### Data Model and Queries

An illustrative relational model for lots, links, and shipments:

```sql
CREATE TABLE material_lot (
    lot_id        VARCHAR(40)   PRIMARY KEY,
    material_id   VARCHAR(18)   NOT NULL,
    lot_type      VARCHAR(8)    NOT NULL,   -- RAW, WIP, FG
    qty           NUMERIC(13,3),
    uom           VARCHAR(3),
    status        VARCHAR(12)   NOT NULL,   -- QUARANTINE, RELEASED, BLOCKED, INUSE, CONSUMED, REJECTED, EXPIRED
    supplier_lot  VARCHAR(40),
    expiry_date   DATE,
    created_utc   TIMESTAMP     NOT NULL
);

CREATE TABLE lot_link (
    link_id       BIGINT        PRIMARY KEY,
    parent_lot    VARCHAR(40)   NOT NULL REFERENCES material_lot(lot_id),
    child_lot     VARCHAR(40)   NOT NULL REFERENCES material_lot(lot_id),
    qty           NUMERIC(13,3) NOT NULL,
    uom           VARCHAR(3)    NOT NULL,
    link_type     VARCHAR(10)   NOT NULL,   -- CONSUME, SPLIT, MERGE, REWORK
    order_id      VARCHAR(20),
    operation_no  VARCHAR(4),
    equipment_id  VARCHAR(24),
    event_utc     TIMESTAMP     NOT NULL,
    source_seq    BIGINT                    -- PLC/MES event sequence for deduplication
);

CREATE UNIQUE INDEX ux_link_source ON lot_link (equipment_id, source_seq);

CREATE TABLE shipment_line (
    shipment_id   VARCHAR(20)   NOT NULL,
    lot_id        VARCHAR(40)   NOT NULL REFERENCES material_lot(lot_id),
    customer_id   VARCHAR(20)   NOT NULL,
    qty           NUMERIC(13,3) NOT NULL,
    ship_utc      TIMESTAMP     NOT NULL
);
```

**Example**

Forward trace with a depth guard, followed by a customer impact summary (recursive syntax varies by database):

```sql
WITH RECURSIVE fwd AS (
    SELECT child_lot AS lot_id, 1 AS depth
    FROM lot_link
    WHERE parent_lot = 'R1'
    UNION
    SELECT l.child_lot, f.depth + 1
    FROM lot_link l
    JOIN fwd f ON l.parent_lot = f.lot_id
    WHERE f.depth < 20
)
SELECT s.customer_id, s.shipment_id, s.ship_utc, SUM(s.qty) AS shipped_qty
FROM shipment_line s
WHERE s.lot_id IN (SELECT lot_id FROM fwd)
GROUP BY s.customer_id, s.shipment_id, s.ship_utc
ORDER BY s.ship_utc;
```

Backward trace for one finished lot:

```sql
WITH RECURSIVE back AS (
    SELECT parent_lot AS lot_id, 1 AS depth
    FROM lot_link
    WHERE child_lot = 'F2'
    UNION
    SELECT l.parent_lot, b.depth + 1
    FROM lot_link l
    JOIN back b ON l.child_lot = b.lot_id
    WHERE b.depth < 20
)
SELECT m.lot_id, m.lot_type, m.material_id, m.supplier_lot, b.depth
FROM back b
JOIN material_lot m ON m.lot_id = b.lot_id
ORDER BY b.depth, m.lot_id;
```

**Output**

The forward query returns one row per shipment containing any descendant of R1, which is the customer notification list. The backward query returns every ancestor lot of F2 with its supplier lot, which is the investigation list for a complaint. The depth guard and the `UNION` (not `UNION ALL`) protect against runaway queries if corrupted data introduces a cycle.

---

### Unit-Level Genealogy and As-Built Records

For serialized products, each unit has an as-built record assembled from station events.

**Example**

An illustrative record (field names are examples, not a standard):

```json
{
  "unitSerial": "ENG-000123",
  "productId": "E-2200",
  "orderId": "1000046120",
  "operations": [
    {
      "operation": "0030",
      "stationId": "ASSY-03",
      "startedUtc": "2026-11-17T08:12:05Z",
      "endedUtc": "2026-11-17T08:12:41Z",
      "components": [
        { "materialId": "C-5521", "lotId": "SUP77-AB12", "serial": null, "qty": 1, "uom": "EA" },
        { "materialId": "C-6102", "lotId": "SUP31-ZX90", "serial": "BRG-889120", "qty": 1, "uom": "EA" }
      ],
      "process": [
        { "name": "torque_Nm", "value": 48.2, "limitLow": 45.0, "limitHigh": 52.0, "result": "PASS" }
      ],
      "tool": { "id": "TQ-114", "calibrationDueUtc": "2027-03-01T00:00:00Z" },
      "operatorId": "OP-2041"
    }
  ],
  "result": "PASS"
}
```

#### Compressing Lot-to-Unit Links

Linking every component lot to every unit produces enormous tables. When a component lot is consumed in sequence, one row can cover a serial range.

**Example**

A line makes 300 units/min for 16 h/day, with 10 traced components per unit.

- Units per day: $300 \times 60 \times 16 = 288{,}000$
- Per-unit link rows per day: $288{,}000 \times 10 = 2{,}880{,}000$
- Per year: about $1.05 \times 10^9$ rows
- At roughly 100 bytes per row: about 105 GB per year, so about 1 TB for a 10-year retention

If a 50,000-piece component lot feeds serials 100000 to 149999 in order, a single range row replaces 50,000 rows.

```sql
CREATE TABLE lot_unit_range (
    component_lot  VARCHAR(40) NOT NULL,
    product_id     VARCHAR(18) NOT NULL,
    serial_from    BIGINT      NOT NULL,
    serial_to      BIGINT      NOT NULL,
    station_id     VARCHAR(16) NOT NULL,
    start_utc      TIMESTAMP   NOT NULL,
    end_utc        TIMESTAMP   NOT NULL
);

CREATE TABLE lot_unit_exception (
    component_lot  VARCHAR(40) NOT NULL,
    serial         BIGINT      NOT NULL,
    reason         VARCHAR(16) NOT NULL   -- SCRAPPED, SKIPPED, REWORKED
);
```

Range compression works only if the sequence is trustworthy. Scrapped, skipped, and reworked units must be recorded as exceptions, and interrupted sequences must start a new range.

---

### Identification and Labeling

| Item | Practice |
| --- | --- |
| Component containers | Label with GTIN or material ID, lot, expiry, and quantity, in a scannable code (for example a GS1-128 or 2D code) |
| WIP containers | Internal label with lot ID, material, quantity, creation time, status |
| Finished goods | Lot and expiry encoded in the code (GS1 AIs 10 and 17 are common), plus human-readable text |
| Reels, totes, IBCs | Container ID linked to lot and quantity as a sublot |
| RFID | Useful for returnable containers and tunnel reading, subject to metal and liquid interference |
| Reprints | Controlled and logged. Never reissue a lot number to different material |

Scanner reads should be validated against expected format (length, character set, check digits where defined) before being accepted.

---

### ERP and MES Integration

| Topic | Practice |
| --- | --- |
| Batch master | The ERP holds batch records and status. The MES reports actual lot consumption and production against them |
| Actual vs. backflushed consumption | Backflush assumes BOM quantities and lot choices. It cannot show which lot was actually used. Post actual lot-level consumption where genealogy matters |
| Receiving | Map supplier lot to internal lot, record certificate of analysis references, and set the initial status to quarantine |
| Confirmations | Production confirmations carry produced lot IDs, yield, and scrap |
| Shipments | Shipment documents reference lot IDs (and SSCC or container IDs where used) so forward trace reaches customers |
| Master data | Material numbers, units of measure, and lot rules must match across systems. Convert units at the interface boundary |
| Message reliability | Use unique message IDs and idempotent processing so retries do not double-post consumption |

ERP batch management features, such as where-used reports, vary by product and release, so verify capabilities against your system's documentation.

---

### Recall and Investigation Workflow

```mermaid
flowchart TD
    A[Trigger: complaint, test failure, supplier notice] --> B[Identify suspect lots]
    B --> C[Place suspect lots on hold]
    C --> D[Forward trace: all descendant lots]
    D --> E[Locate inventory: WIP, warehouse, in transit, shipped]
    E --> F[Hold in-plant lots and block shipment]
    E --> G[Identify customers and shipments]
    F --> H[Investigate root cause and assess exposure]
    G --> H
    H --> I[Disposition: release, rework, destroy, recall]
    I --> J[Document actions and verify effectiveness]
```

#### Scope and Precision

Recall scope is the sum of the quantities in the forward closure:

$$N_{scope} = \sum_{l \in \text{closure}} N_l$$

**Example**

Lot-level tracing flags 20,000 units. Serial-range and time-window evidence shows only 6,500 units truly contain the suspect component.

- Over-scope ratio: $20{,}000 / 6{,}500 \approx 3.08$

**Output**

Finer genealogy reduces the units pulled by roughly a factor of three in this example, which is the economic argument for hybrid or serial-level capture on high-value or high-risk products. Narrowing scope requires evidence that holds up to review, so the data must be trustworthy.

#### Mass Balance

For each batch, material in should reconcile with material out, scrap, measured losses, samples, and stock:

$$\Delta = m_{in} - m_{out} - m_{scrap} - m_{loss} - m_{sample} - m_{stock}$$

**Example**

A batch consumes 1,000 kg. Finished product is 940 kg, scrap 35 kg, measured process loss 12 kg, retained samples 5 kg, and remaining stock 0 kg.

- $\Delta = 1000 - 940 - 35 - 12 - 5 - 0 = 8$ kg, which is 0.8% of input

If the internal tolerance is 1.0%, the batch reconciles. A variance outside tolerance triggers investigation for unrecorded consumption, wrong lot assignment, unrecorded scrap, or a measurement error.

#### Traceability KPIs

| KPI | Definition |
| --- | --- |
| Trace time | Elapsed time to complete a forward and backward trace |
| Trace completeness | Share of lots or units with a complete genealogy chain |
| Trace accuracy | Share of mock-recall results confirmed by physical check |
| Mass balance variance | Percentage variance per batch against tolerance |
| Unlinked consumption rate | Share of consumption posted without a lot ID |
| Over-scope ratio | Units in recall scope divided by units truly affected |

[Inference: Internal trace-time targets are commonly set in hours rather than days, and some regulations or customers specify required response times, so confirm the applicable requirement.]

---

### Standards and Regulatory Context

| Framework | Relevance to traceability |
| --- | --- |
| ISO 9001 (clause on identification and traceability) | General requirement to identify outputs and control traceability where required |
| IATF 16949 | Automotive identification and traceability requirements, often with defined recall-scope expectations |
| AS9100 | Aerospace identification and traceability |
| ISO 13485 | Medical device traceability, with stricter expectations for implantable devices |
| FDA current good manufacturing practice (drugs) and device quality system rules | Batch records, device history records, and component control |
| Food traceability regulations (for example the FDA food traceability rule and EU General Food Law one-step-back, one-step-forward) | Lot-level records at defined critical tracking events |
| ISO 22005 | Traceability in the feed and food chain |
| ISA-95 (IEC 62264) | Information model for material lots and actuals |
| GS1 standards | Identification keys and data carriers for lots and units |

Requirements, scope, editions, and compliance dates change and differ by product category and market. Verify current requirements with your quality and regulatory organizations.

---

### Data Integrity and Security

- **Append-only records:** Corrections are new records that reference the original, never overwrites, so the history stays reconstructable.
- **Audit trail:** Record who, what, when, and why for lot status changes, manual lot assignments, quantity edits, and overrides.
- **Access control:** Role-based permissions separate scanning, disposition, hold release, and record correction.
- **Time:** Synchronize controller and server clocks (for example with NTP or PTP) and store UTC.
- **Idempotent ingestion:** Deduplicate events by equipment and sequence number so retries do not create duplicate links.
- **Retention:** Keep genealogy for at least the product's regulatory and warranty horizon, with tested backup and restore.
- **Network:** Segment according to IEC 62443 zones and conduits, use authenticated and encrypted transport, and prefer outbound-initiated connections from plant networks.
- **Manual entry:** Flag manually entered lot IDs, require a reason, and reconcile them. Manual entry is a leading source of genealogy errors.

---

### Testing and Commissioning

| Test | Method | Expected result |
| --- | --- | --- |
| Nominal genealogy | Run an order with known lots and compare to the physical record | Links and quantities match |
| Wrong lot | Scan a lot that is not on the BOM | Deny verdict, feed blocked |
| Quarantined or expired lot | Scan a blocked or expired lot | Deny verdict with reason |
| Lot change during run | Replace a lot mid-order | Closing and opening events with correct totalizer snapshots |
| Partial lot return | Return an open container | Remaining quantity and open-container time recorded |
| Split and merge | Split a batch into several lots and merge lots | All links present, quantities balance |
| Rework | Reprocess a lot | REWORK link created, original identity preserved |
| Communication loss | Disconnect the MES mid-order | PLC buffers events, defined fallback behavior, no loss or duplicates on recovery |
| Controller restart | Power-cycle the PLC | Active lot and snapshot restored, or the run requires re-verification per design |
| Counter reset | Simulate a totalizer reset | Negative delta detected and flagged |
| Clock skew | Offset a controller clock | Skew alarm, timestamps flagged |
| Mock recall | Select a suspect lot and trace forward and backward | Result matches physical inventory and shipment records within the agreed time |
| Mass balance | Reconcile several batches | Variances inside tolerance |

Run mock recalls on a schedule, because they test the whole chain: data capture, links, queries, inventory location, and people.

---

### Common Pitfalls

- Backflushing consumption and assuming the planned lot was the actual lot.
- Resetting counters or totalizers per lot, which loses quantity at the boundary.
- Capturing the lot at order release instead of at point of use.
- Allowing free-text lot entry without scanning or validation.
- Letting a lot boundary straddle a changeover or recipe change.
- Reusing or overwriting lot numbers.
- Ignoring partial consumption and returns, so remaining quantities drift.
- Missing time synchronization, which breaks time-window genealogy.
- No handling of rework, so reprocessed material appears from nowhere.
- Storing genealogy only in the PLC or only in a database that is not backed up.
- Never testing a recall end to end.
- Treating hold status as informational instead of enforcing it through verification.

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Finished lot has no component links | Consumption not captured, event lost, backflush only | Check scanner events, buffer acknowledgments, posting method |
| Consumed quantity differs from totalizer | Snapshot taken at the wrong moment, totalizer reset, manual adjustment | Compare event snapshots with raw totalizer history |
| Mass balance outside tolerance | Unrecorded scrap or samples, wrong lot assignment, measurement error | Review scrap and sample events and calibration records |
| Forward trace returns too many lots | Lot boundaries too wide, blending without windows | Review lot rules and consider time-window or range data |
| Forward trace misses lots | Missing links, manual lot edits, unmapped supplier lot | Audit link completeness and receiving mapping |
| Duplicate consumption postings | Retry without idempotency | Check message and sequence IDs |
| Operators bypass scanning | Scanner reliability, awkward label placement, slow verdicts | Review read rates, response time, and fallback procedure |
| Wrong timestamps on lot changes | Clock drift or time zone handling | Verify UTC handling and time synchronization |
| Hold not stopping use | Verification verdict not enforced, offline fallback too permissive | Test deny path and review fallback design |

---

### Best Practices Checklist

- Define lot boundaries as written rules aligned with changeovers and quality events.
- Generate lot numbers centrally, never reuse them, and keep them scannable.
- Capture actual consumption at point of use with scanned identification, not planned consumption.
- Use free-running totalizers and counters, and snapshot them at lot boundaries.
- Verify lots through the MES (BOM match, status, expiry, FEFO) and enforce the verdict in the PLC with a deny-by-default posture.
- Record splits, merges, partial use, returns, rework, samples, and scrap so mass balance closes.
- Choose granularity by risk and regulation, and use serial ranges with exceptions to control data volume.
- Make records append-only with audit trails, unique event IDs, and idempotent ingestion.
- Synchronize clocks and store UTC.
- Define fallback behavior for communication loss and test it.
- Run scheduled mock recalls and track trace time, completeness, and mass balance variance.
- Reverify regulatory and customer requirements periodically.

---

**Conclusion**

Genealogy and lot traceability turn production into an auditable graph of what went into what, where, when, and how much. The PLC supplies trustworthy identification, point-of-use verification, accurate quantities, and timestamps, and it behaves safely when upstream systems fail. The MES and ERP assemble the graph, enforce lot status, and answer forward and backward queries that scope recalls and investigations. The quality of the answers depends on capturing actual consumption, recording every split, merge, rework, and loss, protecting record integrity, and testing the whole chain through mock recalls. Regulatory expectations and platform behavior differ, so verify the requirements and the PLC, MES, and database semantics for your specific products and versions.

**Related Topics**

- ISA-95 (IEC 62264) material lot and production performance models, and B2MML messages
- Serialization, aggregation, and unit-level track and trace
- Electronic batch records and review by exception
- Warehouse and material management, FEFO and FIFO control
- Weighing and dispensing systems with lot verification
- Barcode, 2D code, and RFID identification technologies
- Residence time distribution and continuous process lot definition
- Statistical sampling and release testing by lot
- Nonconformance, deviation, and CAPA management
- Recall management and mock recall design
- Graph databases and genealogy query performance
- Data integrity frameworks (ALCOA+) and computerized system validation
- ERP batch management and goods movement integration
- Time synchronization (NTP, PTP) for industrial event data