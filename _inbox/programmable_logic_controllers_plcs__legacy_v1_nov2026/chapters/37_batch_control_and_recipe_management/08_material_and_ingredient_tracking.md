## Material and Ingredient Tracking


### Overview

**Material and ingredient tracking** is the discipline of knowing, at every moment of a batch process, which material is where, in what quantity, in what quality status, and which batch consumed it. In a PLC-based batch system it spans the receiving dock, the warehouse, dispensing, charging to vessels, in-process storage in tanks, and the finished product.

The PLC's role is central. It reads the instruments that measure quantity (load cells, flow meters, level transmitters), confirms flow paths through valve and pump feedback, enforces interlocks that stop wrong or unreleased material from being used, and latches the actual amounts consumed. A batch server, MES, or ERP layer holds the master data and inventory ledger and exchanges lot information with the PLC.

This topic covers material identity and master data, lot status control, identification technology, point-of-use verification, measurement of consumption, tank inventory and blending, flow-path control, allergen and cross-contamination controls, inventory reconciliation, data models, integration, failure handling, and validation.

### Foundational Concepts

#### Standards Refresher

- **ISA-88 (IEC 61512)** is the batch control standard. Its recipe model separates the *formula* (the list of materials and quantities, plus process parameters) from the *procedure* (the ordered steps) and from the *equipment* that executes them. A formula entry can name a **material class** (for example, "Sweetener") or a specific **material** (for example, "Sucrose, food grade"). The **actual lot** is normally bound at run time (late binding).
- **ISA-95 (IEC 62264)** defines the enterprise-to-control integration model. Its material model uses a **Material Definition** (what the material is), a **Material Lot** (a specific quantity with uniform identity), and a **Material Sublot** (a subdivision of a lot, such as a container or pallet). ERP and MES systems commonly exchange these objects.

#### Key Terms

| Term | Meaning |
| --- | --- |
| Material definition | Master data describing a type of material: code, description, class, unit of measure, density, shelf life, allergens |
| Lot | A quantity of material with uniform identity, produced or received together, tracked under one lot ID |
| Sublot / container | A physically separate portion of a lot (drum, bag, tote, pallet, IBC) with its own container ID |
| Genealogy | The "consumed by" and "produced by" links between lots and batches |
| FIFO / FEFO | First-In-First-Out / First-Expired-First-Out selection rule |
| Heel | Residual material left in a vessel, line, or feeder after transfer |
| Late binding | Selecting the actual lot at execution time rather than in the recipe |
| Dispensing | Weighing or measuring ingredients into containers before they are charged to the process |
| Tolerance | Allowed deviation between planned and actual quantity |
| Quarantine | A status in which material is physically present but not permitted for use |

#### Why Tracking Matters

| Objective | Mechanism |
| --- | --- |
| Product quality | Block unreleased, expired, or wrong material from being charged |
| Safety and allergen control | Prevent mixing of incompatible or allergenic materials; enforce changeover cleaning |
| Recall readiness | Link every consumed lot to the batches and finished lots that used it |
| Cost and yield accountability | Actual consumption, variance, and mass balance per batch |
| Regulatory compliance | Complete, attributable, contemporaneous records of material use |
| Inventory accuracy | Real-time ledger of receipts, issues, consumption, and adjustments |

[Unverified] Specific regulatory requirements (pharmaceutical cGMP, food traceability rules, and similar) vary by jurisdiction and product class. Confirm applicable requirements with your quality and regulatory organization.

### Material Lifecycle and Status Control

A lot moves through controlled statuses. Only lots in a usable status may be allocated and charged.

```mermaid
stateDiagram-v2
    [*] --> Received : Goods receipt
    Received --> Quarantine : Labeled and stored
    Quarantine --> Released : QA approval
    Quarantine --> Rejected : QA rejection
    Released --> Allocated : Reserved to a batch
    Allocated --> Released : Reservation cancelled
    Allocated --> InUse : Dispensed or charged
    InUse --> Consumed : Fully used
    InUse --> Released : Partial container returned
    Released --> OnHold : Quality concern
    OnHold --> Released : Hold lifted
    OnHold --> Rejected : Disposition reject
    Released --> Expired : Expiry or retest date passed
    Expired --> Released : Retest passed and date extended
    Expired --> Rejected : Retest failed
    Rejected --> Disposed : Return or destroy
    Consumed --> [*]
    Disposed --> [*]
```

**Key Points**

- Status is data, not a physical state. Lot status must be enforced by software at the point of use, because a drum in the wrong place is physically indistinguishable from a good one.
- Status changes are audited events with user, time, and reason.
- Expiry and retest dates should be evaluated at the moment of charging, not only at allocation. A lot allocated yesterday can expire before it is used.

### Material Master Data

The PLC and batch server need consistent material master data. Typical attributes:

| Attribute | Purpose in Tracking |
| --- | --- |
| Material code | Unique identifier matched against the recipe formula |
| Material class | Allows recipes to name a class and equipment to be validated for it |
| Base unit of measure | Consistent units; conversion factors for other units |
| Density (and temperature coefficient) | Converts volumetric flow to mass |
| Shelf life / retest period | Computes expiry; drives FEFO |
| Allergen flags | Drives changeover and sequencing rules |
| Hazard class | Drives segregation and route restrictions |
| Lot-tracking flag | Distinguishes lot-tracked from bulk or utility materials (for example, plant water) |
| Approved suppliers | Supports receiving checks |
| Weigh tolerance defaults | Defaults for formula entries |
| Storage requirements | Temperature or humidity limits |

**Key Points**

- Material codes used by the PLC, the batch server, and the ERP must be reconciled to a single master. Duplicate or mismatched codes break traceability silently.
- Avoid hard-coding material codes in PLC logic. Pass them as recipe parameters so master data changes do not require a code change and revalidation.

### Identification and Labeling Technology

| Technology | Strengths | Limitations |
| --- | --- | --- |
| 1D barcode (Code 128, GS1-128) | Cheap, widely supported | Needs line of sight; limited data |
| 2D codes (GS1 DataMatrix, QR) | Dense data (GTIN, lot, expiry), error correction | Needs imager, print quality control |
| RFID (HF/UHF) | No line of sight, bulk reading, writable tags | Metal and liquid interference, cost, tag lifecycle |
| Manual keying | No hardware | High error rate; avoid for regulated or critical material |
| Weighing-system ID (balance with scanner) | Binds ID to the measurement | Requires integration |

GS1 identifiers commonly used for material tracking are the **GTIN** (product), **lot/batch number**, **expiry date**, and **SSCC** (logistic unit, such as a pallet).

**Key Points**

- Scan the container label, then validate the scan against the system. Printing a label is not verification.
- Where a container label carries both a supplier lot and an internal lot, record both.
- Include a check digit or a lookup against the server so a misread cannot produce a valid-looking but wrong lot.

### System Architecture

```mermaid
flowchart LR
    ERP["ERP: purchase orders, master data"] <--> MES["MES / Batch Server: allocation, lot ledger, recipes"]
    SUP["Supplier ASN / Labels"] --> RCV["Receiving: scan, label, quarantine"]
    RCV --> WMS["Warehouse / Inventory Ledger"]
    WMS <--> MES
    LIMS["LIMS / QA"] -->|"Lot release status"| MES
    MES <-->|"Lot verify request and reply; consumption records"| PLC["PLC: phase logic, interlocks, totalizers"]
    SC["Scanner / HMI"] --> PLC
    PLC --> FD["Field devices: scales, flowmeters, valves, level sensors"]
    PLC --> TANK["Tank lot register (retentive)"]
    MES --> RPT["Batch Report and Genealogy"]
```

Responsibilities are typically split as follows:

| Layer | Responsibility |
| --- | --- |
| ERP | Procurement, master data, financial inventory |
| MES / batch server | Lot status, allocation, authoritative inventory ledger, recipes, genealogy, signatures |
| PLC | Real-time verification interlocks, measurement, latching of actual values, flow-path proof, local tank content registers |
| Field instruments | Mass, volume, level, flow, position feedback |

**Key Points**

- The PLC should not be the only record of material use. It should deliver acknowledged records to a system with audit trails and access control.
- The PLC should still be able to **enforce** critical checks locally (for example, valve path proof) because network loss must not silently disable safety or quality interlocks.

### Receiving, Storage, and Allocation

#### Receiving

1. Scan the supplier label (GTIN, supplier lot, expiry).
2. Create the internal **material lot** and one **container record** per drum, bag, or tote.
3. Print and apply an internal label with the internal lot ID and container ID.
4. Set status to **Quarantine** until incoming inspection and QA release.
5. Record the storage location.

For bulk liquid deliveries received into a silo or tank by tanker, record the tanker and compartment identifiers, the received mass or volume (weighbridge or flow meter), the receiving tank, and the test results before the material is released into the usable inventory of that tank.

#### Allocation and Reservation

When a batch is scheduled, the system selects lots for each formula item according to a rule:

| Rule | Selects |
| --- | --- |
| FIFO | Oldest received released lot |
| FEFO | Released lot with the earliest expiry |
| Single-lot preference | A single lot sufficient for the whole batch, to limit genealogy breadth |
| Supplier or quality restriction | Only lots from approved suppliers or meeting a specification |
| Allergen or segregation rule | Excludes lots that conflict with equipment or sequence |

Allocation reserves quantity so two batches do not plan the same material. A reservation is not consumption. Only a latched, acknowledged consumption record changes the on-hand quantity.

### Point-of-Use Verification

Verification ensures that the material about to be charged is the material the recipe requires, that it is usable, and that enough exists.

#### Verification Checklist

| Check | Source of truth |
| --- | --- |
| Scanned lot exists | Lot ledger |
| Lot belongs to the required material (or class) | Material master |
| Lot status is Released | Lot ledger / QA |
| Lot is not expired or past retest | Lot ledger, current UTC time |
| Lot is not already fully consumed | Inventory ledger |
| Sufficient quantity available | Inventory ledger |
| Material is allowed on this equipment and sequence | Equipment class and allergen matrix |
| Scale or meter is in calibration | Calibration records |
| Container is the one allocated (if strict allocation) | Allocation table |

#### PLC Verification Function Block

The following IEC 61131-3 Structured Text sketch implements the request/reply handshake with a server. Data types such as `DT`, string handling, and timer syntax vary by platform. Adapt the code to your controller documentation.

**Example**

```iecst
TYPE ST_LotReply :
STRUCT
    ReplyValid    : BOOL;            // Set by server when the reply is populated
    LotID         : STRING[32];      // Echo of the requested lot
    MaterialCode  : STRING[24];
    QAStatus      : INT;             // 1=Quarantine 2=Released 3=Hold 4=Rejected
    ExpiryUTC     : DT;              // Platform dependent: DT, DTL, or LDT
    QtyAvailable  : REAL;            // kg
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_LotVerify
VAR_INPUT
    Execute          : BOOL;
    ScannedLot       : STRING[32];
    RequiredMaterial : STRING[24];
    RequiredQty      : REAL;
    SrvReply         : ST_LotReply;
    NowUTC           : DT;
END_VAR
VAR_OUTPUT
    Busy     : BOOL;
    Done     : BOOL;
    Verified : BOOL;
    Reason   : INT;   // 0=OK 1=Timeout 2=No lot 3=Wrong material 4=Not released 5=Expired 6=Insufficient
END_VAR
VAR
    rExec : R_TRIG;
    tWait : TON;
END_VAR

rExec(CLK := Execute);

IF rExec.Q THEN
    Verified := FALSE;
    Done     := FALSE;
    Reason   := 0;
    IF ScannedLot = '' THEN
        Reason := 2;
        Done   := TRUE;
    ELSE
        Busy := TRUE;
    END_IF;
END_IF;

tWait(IN := Busy, PT := T#5S);

IF Busy THEN
    IF SrvReply.ReplyValid AND SrvReply.LotID = ScannedLot THEN
        Busy := FALSE;
        Done := TRUE;
        IF SrvReply.MaterialCode <> RequiredMaterial THEN
            Reason := 3;
        ELSIF SrvReply.QAStatus <> 2 THEN
            Reason := 4;
        ELSIF SrvReply.ExpiryUTC <= NowUTC THEN
            Reason := 5;
        ELSIF SrvReply.QtyAvailable < RequiredQty THEN
            Reason := 6;
        ELSE
            Verified := TRUE;
        END_IF;
    ELSIF tWait.Q THEN
        Busy   := FALSE;
        Done   := TRUE;
        Reason := 1;   // Fail closed: no reply means no charge
    END_IF;
END_IF;
```

**Key Points**

- The block **fails closed**. A timeout results in `Verified = FALSE`, so no charge proceeds without a positive verification.
- The echo check (`SrvReply.LotID = ScannedLot`) prevents a stale reply from a previous request from approving a new scan.
- Every rejection reason should be logged as an event with the scanned lot, the operator, and the time. Rejected scans are valuable evidence.
- The server should reset `ReplyValid` after the PLC consumes the reply, or the PLC should use a request counter echoed in the reply. [Inference] A request-counter handshake is more robust than a flag against repeated scans of the same lot.

#### Override Handling

Some sites allow an authorized override (for example, a QA-approved substitute lot). Controls to consider:

- Require a second user with the appropriate privilege and an electronic signature.
- Capture the reason and the override identity in the batch record.
- Flag overridden charges in the exception report.
- Limit overrides to specific reason codes. Never allow override of a Rejected or Hold lot for production material.

### Measuring Material Consumption

#### Measurement Methods

| Method | Principle | Typical Use | Notes |
| --- | --- | --- | --- |
| Gain-in-weight (vessel on load cells) | Weight increase of the receiving vessel | Liquids and powders charged into a weigh vessel | Accuracy depends on isolation from piping forces |
| Loss-in-weight | Weight decrease of a supply hopper or tank | Powder feeders, bulk liquid supplies | Refill periods need handling |
| Flow meter totalizer | Integrates flow over time | Liquids in pipes (Coriolis, magnetic, turbine) | Mass or volume basis; density needed for volume meters |
| Level-based (tank level, dip) | Volume from level and geometry | Bulk storage, rough transfers | Lower accuracy; temperature and stratification effects |
| Count-based | Count of discrete units | Tablets, caps, bags | Needs reject handling |
| Manual weigh with verified scale | Operator weighs into container | Minor ingredients | Binding of scale value to lot and operator is essential |

#### Core Calculations

Net weight from a gross reading:

$$m_{\text{net}} = m_{\text{gross}} - m_{\text{tare}}$$

Consumption by loss-in-weight over a charge:

$$m_{\text{dispensed}} = m_{\text{start}} - m_{\text{end}}$$

Mass from a volumetric meter, with temperature-compensated density:

$$m = \rho(T) \cdot V, \qquad \rho(T) \approx \rho_0 \left[1 - \beta\,(T - T_0)\right]$$

where $\rho_0$ is the reference density at $T_0$ and $\beta$ is the volumetric thermal expansion coefficient. The linear form is an approximation that is reasonable over modest temperature ranges. Use the supplier or laboratory density tables where accuracy requirements are tight.

Mass from a flow-rate integral:

$$m = \int_{t_0}^{t_1} \dot{m}(t)\,dt$$

Variance and tolerance check:

$$\Delta = \frac{m_{\text{actual}} - m_{\text{planned}}}{m_{\text{planned}}} \times 100, \qquad \text{flag if } |\Delta| > \text{Tol}$$

Cut-off compensation for in-flight material (material still falling or flowing after the valve is commanded closed):

$$SP_{\text{cutoff}} = m_{\text{target}} - m_{\text{inflight}}$$

where $m_{\text{inflight}}$ is commonly estimated as a moving average of previous charges of the same material, computed as $m_{\text{final}} - m_{\text{cutoff}}$ for each. This is a standard auto-tuning approach in many weighing systems, but the averaging window and limits should be defined and validated for your process.

#### Latching and Stability

- Latch the final value **at phase completion or at a stable-weight signal**, not by reading a live tag when the report is generated.
- Use the scale's stability flag (or a software stability check on rate of change) before accepting a manual weigh.
- Record the scale ID and calibration status with each weighment.
- Record both the raw and the derived values when a conversion (such as density) is applied.

[Unverified] The minimum quantity that a scale can weigh reliably depends on its readability, repeatability, and calibration uncertainty. Take the minimum weighable quantity from the scale's calibration documentation or your site procedure.

#### Charging Phase Logic

A typical charge-by-weight phase follows this sequence:

1. Verify the material and lot (point-of-use verification).
2. Verify the flow path: correct source, destination, and valve positions.
3. Check that the scale is in calibration and zeroed or tared.
4. Open the feed at the fast rate until the **slow-down point**, then the slow (trim) rate.
5. Close at the **cut-off setpoint**.
6. Wait for settling and stable weight.
7. Latch the actual quantity, compute variance, and compare to tolerance.
8. If out of tolerance, either trim (add or remove within allowed limits) or raise a deviation.
9. Emit the consumption record with batch, phase, material code, lot ID, container ID, planned and actual quantity, UOM, scale ID, operator, and UTC timestamp.

### Tank and Vessel Inventory Tracking

Tanks complicate lot tracking because material from several lots can be present at once, and the outgoing material depends on how the tank behaves.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img" aria-label="Tank Lot Register (svg_diagram)">
<title>Tank Lot Register (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Tank Lot Register (svg_diagram)</text>
<rect x="60" y="50" width="160" height="230" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="61" y="185" width="158" height="94" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<rect x="61" y="126" width="158" height="59" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<rect x="61" y="90" width="158" height="36" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="140" y="237" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Lot A: 400 kg</text>
<text x="140" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Lot B: 250 kg</text>
<text x="140" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Lot C: 150 kg</text>
<line x1="140" y1="36" x2="140" y2="86" stroke="currentColor" stroke-width="2" marker-end="url(#arrowTank)" />
<text x="150" y="44" font-family="sans-serif" font-size="12" fill="currentColor">Receive: add lot entry</text>
<line x1="222" y1="266" x2="310" y2="266" stroke="currentColor" stroke-width="2" marker-end="url(#arrowTank)" />
<text x="228" y="258" font-family="sans-serif" font-size="12" fill="currentColor">Withdraw</text>
<text x="340" y="70" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Models for outgoing material</text>
<text x="340" y="95" font-family="sans-serif" font-size="12" fill="currentColor">Layer (plug-flow) model: oldest lot leaves first.</text>
<text x="340" y="115" font-family="sans-serif" font-size="12" fill="currentColor">Mixed model: each lot leaves in proportion to its mass.</text>
<text x="340" y="135" font-family="sans-serif" font-size="12" fill="currentColor">Conservative genealogy: every lot present since the last</text>
<text x="340" y="153" font-family="sans-serif" font-size="12" fill="currentColor">empty-and-clean may appear in outgoing material.</text>
<text x="340" y="190" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Example: withdraw 200 kg (mixed model)</text>
<text x="340" y="212" font-family="sans-serif" font-size="12" fill="currentColor">Lot A: 400 to 300 kg (-100.0)</text>
<text x="340" y="230" font-family="sans-serif" font-size="12" fill="currentColor">Lot B: 250 to 187.5 kg (-62.5)</text>
<text x="340" y="248" font-family="sans-serif" font-size="12" fill="currentColor">Lot C: 150 to 112.5 kg (-37.5)</text>
</svg>

#### Choosing a Tank Model

| Model | Assumption | Appropriate When | Risk |
| --- | --- | --- | --- |
| Layer (FIFO / plug-flow) | Material leaves in the order it entered | Tall narrow tanks with minimal mixing, pipelines, some silos | [Inference] Real tanks seldom behave perfectly; the model can mis-attribute lots |
| Fully mixed (proportional) | Contents are homogeneous | Agitated or recirculated tanks | Under-represents recent additions that have not yet mixed |
| Conservative (all lots present) | Any lot present may be in any output | Recall scoping and regulated records | Over-includes affected product |
| Single-lot-per-tank rule | Tank holds one lot until empty and cleaned | Highest-risk materials | Reduces flexibility |

For recall and regulatory purposes the **conservative** view is usually the safe default for genealogy. The proportional or layered models are useful for inventory accounting and cost allocation, but they should not be used to *exclude* lots from a recall scope without a documented, validated justification.

The proportion of lot $i$ in a mixed tank and the amount removed from it for a withdrawal of $W$:

$$f_i = \frac{m_i}{\sum_j m_j}, \qquad \Delta m_i = f_i \cdot W$$

When material is added, the new lot's mass is added to its entry. After a blend the tank concentration of an attribute (for example, a potency or solids percentage) can be tracked with a mass-weighted average:

$$\bar{x} = \frac{\sum_i m_i\, x_i}{\sum_i m_i}$$

#### Tank Lot Register in the PLC

The following function block maintains a retentive register of lots in a tank using the proportional model, and it keeps a genealogy flag for every lot that has been present since the last empty-and-clean.

**Example**

```iecst
TYPE ST_TankLotEntry :
STRUCT
    LotID  : STRING[32];   // Empty string = unused slot
    Qty_kg : REAL;         // Mass of this lot presently in the tank
    EverIn : BOOL;         // TRUE for any lot present since last empty-and-clean
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_TankLotRegister
VAR_INPUT
    AddReq      : BOOL;              // Rising edge: add AddQty_kg of AddLot
    AddLot      : STRING[32];
    AddQty_kg   : REAL;
    WdrReq      : BOOL;              // Rising edge: withdraw WdrQty_kg
    WdrQty_kg   : REAL;
    EmptyClean  : BOOL;              // Rising edge: tank emptied and cleaned; clear register
    NegTol_kg   : REAL;              // Allowed over-withdrawal before a fault is raised
END_VAR
VAR_OUTPUT
    LotCount    : UINT;
    Total_kg    : REAL;
    Fault       : INT;               // 0=OK 1=Register full 2=Withdraw exceeds content 3=Bad quantity
END_VAR
VAR RETAIN
    Entries : ARRAY[1..8] OF ST_TankLotEntry;
END_VAR
VAR
    rAdd, rWdr, rClr : R_TRIG;
    i      : INT;
    idx    : INT;
    tot    : REAL;
    frac   : REAL;
END_VAR

rAdd(CLK := AddReq);
rWdr(CLK := WdrReq);
rClr(CLK := EmptyClean);

// Clear on empty-and-clean
IF rClr.Q THEN
    FOR i := 1 TO 8 DO
        Entries[i].LotID  := '';
        Entries[i].Qty_kg := 0.0;
        Entries[i].EverIn := FALSE;
    END_FOR;
    Fault := 0;
END_IF;

// Add a lot
IF rAdd.Q THEN
    IF AddQty_kg <= 0.0 OR AddLot = '' THEN
        Fault := 3;
    ELSE
        idx := 0;
        FOR i := 1 TO 8 DO
            IF Entries[i].LotID = AddLot THEN
                idx := i;
            END_IF;
        END_FOR;
        IF idx = 0 THEN                       // Not present: find an unused slot
            FOR i := 8 TO 1 BY -1 DO
                IF Entries[i].LotID = '' THEN
                    idx := i;
                END_IF;
            END_FOR;
        END_IF;
        IF idx = 0 THEN
            Fault := 1;                       // Register full: alarm and block further additions
        ELSE
            Entries[idx].LotID  := AddLot;
            Entries[idx].Qty_kg := Entries[idx].Qty_kg + AddQty_kg;
            Entries[idx].EverIn := TRUE;
        END_IF;
    END_IF;
END_IF;

// Withdraw proportionally
IF rWdr.Q THEN
    tot := 0.0;
    FOR i := 1 TO 8 DO
        tot := tot + Entries[i].Qty_kg;
    END_FOR;
    IF WdrQty_kg <= 0.0 THEN
        Fault := 3;
    ELSIF WdrQty_kg > tot + NegTol_kg OR tot <= 0.0 THEN
        Fault := 2;                           // Inventory would go negative: investigate
    ELSE
        IF WdrQty_kg > tot THEN
            WdrQty_kg := tot;
        END_IF;
        FOR i := 1 TO 8 DO
            IF Entries[i].Qty_kg > 0.0 THEN
                frac := Entries[i].Qty_kg / tot;
                Entries[i].Qty_kg := MAX(0.0, Entries[i].Qty_kg - frac * WdrQty_kg);
            END_IF;
        END_FOR;
    END_IF;
END_IF;

// Outputs
Total_kg := 0.0;
LotCount := 0;
FOR i := 1 TO 8 DO
    Total_kg := Total_kg + Entries[i].Qty_kg;
    IF Entries[i].EverIn THEN
        LotCount := LotCount + 1;
    END_IF;
END_FOR;
```

**Output**

For the register state in the diagram above (A = 400 kg, B = 250 kg, C = 150 kg) and a 200 kg withdrawal:

```text
Before:  A 400.0   B 250.0   C 150.0   Total 800.0
Withdraw 200.0 kg
After:   A 300.0   B 187.5   C 112.5   Total 600.0
Lots flagged EverIn: 3  (all remain in genealogy for the outgoing 200 kg)
```

**Key Points**

- Add the lot only on a **confirmed, latched** transfer or charge quantity. Adding a planned quantity corrupts the register.
- Withdrawals should also write a **consumption record** to the batch record, listing each contributing lot and its apportioned mass, so the downstream batch inherits the genealogy.
- A register that fills (Fault 1) should alarm and inhibit further additions. Do not overwrite the oldest entry.
- Retentive memory preserves the register through power cycles, but retention capacity and behavior vary by controller. Also mirror the register to the server so it can be reconstructed after a controller replacement or memory loss.
- A level-derived inventory should be cross-checked against the register. A persistent mismatch indicates a measurement fault, an unrecorded transfer, or a leak.

### Flow Path and Route Control

When many sources can feed many destinations through shared piping, material identity depends on the **route**.

| Control | Purpose |
| --- | --- |
| Source selection | The selected source (tank, silo, dispensing station) matches the allocated lot or material |
| Valve matrix and position feedback | Confirm that only the intended path is open (open/closed limit switches or proximity sensors) |
| Double-block-and-bleed or mix-proof valves | Prevent leakage between incompatible streams where required |
| Route reservation | A line in use cannot be commanded for another transfer |
| Line-clear / flush / blow-down | Remove residue before a different material uses a shared line |
| Pump and flow proof | Confirm flow occurs only after the path is proven, and stops if the path changes |
| Destination readiness | Destination vessel is clean, correct status, with capacity available |

**Key Points**

- Path proof should use **feedback** signals, not command signals. A valve that was commanded open but did not move is a common source of misrouted material.
- Treat a route change during a transfer as an event. Stop the transfer, record the quantity transferred to that point, and require confirmation before resuming.
- A transfer is not complete until the quantity is latched, the source register is decremented, and the destination register is incremented (a paired transaction).

### Cross-Contamination and Allergen Management

| Technique | Description |
| --- | --- |
| Allergen matrix | A table of which material or product follows which on each piece of equipment, and what cleaning is required |
| Sequence enforcement | The scheduler or batch server rejects an order that violates the matrix without the required clean |
| Cleaning status tracking | Equipment carries a status such as Clean, In Use, Dirty, Cleaned-Verified, with the last product and the clean type |
| Dedicated equipment | Specific lines and tanks reserved for specific classes of material |
| Residual (heel) accounting | Heels are recorded and attributed, or flushed to waste with a recorded quantity |
| Changeover verification | Rinse sample results or a documented cleaning step must be recorded before the status returns to Clean |

The PLC enforces the equipment status interlock (a unit that is Dirty cannot start a batch), while the server holds the matrix and cleaning history. [Unverified] Allergen control requirements and cleaning validation expectations depend on jurisdiction, product, and risk assessment.

### Continuous and Semi-Continuous Processes

In continuous blending or in-line dosing, there may be no discrete charge to bind to a lot.

- Define the **lot as a time window** or a production interval, for example one shift or one hour of production.
- Track consumed mass per interval using flow totalizers, and the lot of each feed source active during the interval.
- Log **source changeovers** (for example, a supply tank swapped on a pump) as events with time and totalizer values.
- Account for **residence time** between the dosing point and the exit: material consumed at one time appears in output later.

The approximate residence time of a plug-flow section is:

$$\tau = \frac{V}{Q}$$

where $V$ is the hold-up volume and $Q$ the volumetric flow. A source change at time $t$ affects output roughly in the interval starting at $t + \tau$. [Inference] In a section with significant back-mixing, the affected interval extends beyond this estimate, so recall scoping should add a safety margin.

**Key Points**

- Time-sliced lots allow traceability with finite precision. State the precision of the model (for example, "one-hour windows") in the documentation.
- Totalizers should be read and stored at every interval boundary and event. Never rely on a single end-of-run reading.

### Inventory Accounting and Reconciliation

#### Ledger Principle

Maintain on-hand inventory as an **append-only transaction ledger**. On-hand is the sum of transactions, not a field that is overwritten.

$$I_{\text{end}} = I_{\text{start}} + R - C - W - T_{\text{out}} + T_{\text{in}} \pm A$$

where $R$ is receipts, $C$ is consumption, $W$ is waste or scrap, $T$ is transfers, and $A$ is adjustments (cycle count corrections).

#### Batch Mass Balance

$$\Delta m = \sum m_{\text{in}} - \left(m_{\text{out}} + m_{\text{waste}} + m_{\text{sample}} + m_{\text{loss}}\right)$$

Yield:

$$Y = \frac{m_{\text{out}}}{m_{\text{theoretical}}} \times 100$$

For a formulation with an active component of assay $a$ (as a fraction), potency-adjusted charge quantity is:

$$m_{\text{charge}} = \frac{m_{\text{label claim}}}{a}$$

Use of potency or assay adjustment depends on the product's approved formula. Do not apply it unless the recipe specifies it.

A reconciliation residual $\Delta m$ outside the approved limit should trigger a deviation or investigation.

#### Cycle Counting and Adjustments

- Count physical quantities periodically and compare to the ledger.
- Post differences as **adjustment transactions** with reason, user, and approval. Do not edit historical transactions.
- Investigate recurring variance by material, location, or scale. It often points to a calibration drift, a mis-scanned container, or an unrecorded partial return.

#### Partial Containers, Returns, and Rework

| Situation | Handling |
| --- | --- |
| Partial container returned to stock | Weigh and record the remaining quantity; update container and lot; re-label; record the opening time and any in-use expiry |
| Material returned from the process | Quarantine and QA disposition before reuse |
| Rework (reprocessing a previous batch's material as an ingredient) | Treat the source batch as a **material lot**; the rework batch inherits its genealogy |
| Spill or waste | Record quantity and reason as a waste transaction |
| Sample removal | Record quantity as a sample transaction so the mass balance closes |

**Key Points**

- Rework and returns create genealogy loops if modeled carelessly. Use recursion limits in trace queries and record the origin of every reworked lot.
- In-use (open-container) shelf life can be shorter than unopened shelf life. Record open time if applicable.

### Data Model

The schema below (PostgreSQL-style syntax) is a minimal design that supports lot control, containers, an append-only ledger, and tank content tracking.

**Example**

```sql
CREATE TABLE material_definition (
    material_code        VARCHAR(32) PRIMARY KEY,
    description          VARCHAR(128) NOT NULL,
    material_class       VARCHAR(32)  NOT NULL,
    base_uom             VARCHAR(8)   NOT NULL,
    density_kg_per_l     NUMERIC(8,4),
    shelf_life_days      INTEGER,
    allergen_flags       VARCHAR(64),
    lot_tracked          BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE material_lot (
    lot_id           VARCHAR(32) PRIMARY KEY,
    material_code    VARCHAR(32) NOT NULL REFERENCES material_definition(material_code),
    supplier_id      VARCHAR(32),
    supplier_lot     VARCHAR(32),
    received_utc     TIMESTAMP,
    expiry_utc       TIMESTAMP,
    retest_utc       TIMESTAMP,
    qa_status        VARCHAR(16) NOT NULL
                     CHECK (qa_status IN ('QUARANTINE','RELEASED','HOLD','REJECTED')),
    produced_by_batch VARCHAR(32)             -- NULL for purchased material
);

CREATE TABLE material_container (
    container_id   VARCHAR(40) PRIMARY KEY,
    lot_id         VARCHAR(32) NOT NULL REFERENCES material_lot(lot_id),
    location_id    VARCHAR(32),
    initial_qty    NUMERIC(14,4) NOT NULL,
    uom            VARCHAR(8)    NOT NULL,
    opened_utc     TIMESTAMP
);

CREATE TABLE inventory_txn (
    txn_id        BIGSERIAL PRIMARY KEY,
    ts_utc        TIMESTAMP   NOT NULL,
    txn_type      VARCHAR(16) NOT NULL
                  CHECK (txn_type IN ('RECEIPT','CONSUME','TRANSFER','WASTE','SAMPLE','RETURN','ADJUST','PRODUCE')),
    lot_id        VARCHAR(32) NOT NULL REFERENCES material_lot(lot_id),
    container_id  VARCHAR(40) REFERENCES material_container(container_id),
    location_id   VARCHAR(32) NOT NULL,          -- warehouse bin, tank, or unit
    qty_delta     NUMERIC(14,4) NOT NULL,        -- signed: negative for removal
    uom           VARCHAR(8)    NOT NULL,
    batch_id      VARCHAR(32),
    phase_name    VARCHAR(32),
    scale_id      VARCHAR(32),
    user_id       VARCHAR(16),
    reason        VARCHAR(256),
    source_seq    BIGINT,                         -- PLC sequence number
    source_id     VARCHAR(32),                    -- PLC identifier
    UNIQUE (source_id, source_seq)                -- Idempotent PLC re-delivery
);

CREATE TABLE tank_lot_event (
    event_id     BIGSERIAL PRIMARY KEY,
    tank_id      VARCHAR(32) NOT NULL,
    ts_utc       TIMESTAMP   NOT NULL,
    event_type   VARCHAR(16) NOT NULL,           -- ADD, WITHDRAW, EMPTY_CLEAN
    lot_id       VARCHAR(32),
    qty_kg       NUMERIC(14,3),
    batch_id     VARCHAR(32)
);

CREATE VIEW lot_on_hand AS
SELECT lot_id, location_id, SUM(qty_delta) AS on_hand
FROM inventory_txn
GROUP BY lot_id, location_id;
```

A query that finds every batch that consumed from a given lot and the quantity used (forward trace, first level):

```sql
SELECT batch_id, SUM(-qty_delta) AS consumed_qty, MIN(ts_utc) AS first_use, MAX(ts_utc) AS last_use
FROM inventory_txn
WHERE lot_id = 'RM-B-5678'
  AND txn_type = 'CONSUME'
GROUP BY batch_id
ORDER BY first_use;
```

A query that finds every lot that has been present in a tank since its last empty-and-clean (conservative genealogy scope):

```sql
WITH last_clean AS (
    SELECT COALESCE(MAX(ts_utc), TIMESTAMP '1970-01-01') AS t0
    FROM tank_lot_event
    WHERE tank_id = 'TK-101' AND event_type = 'EMPTY_CLEAN'
)
SELECT DISTINCT e.lot_id
FROM tank_lot_event e, last_clean c
WHERE e.tank_id = 'TK-101'
  AND e.event_type = 'ADD'
  AND e.ts_utc > c.t0;
```

**Key Points**

- The unique key on `(source_id, source_seq)` makes retransmission from the PLC safe, so an acknowledged-queue design cannot double-count consumption.
- The ledger is append-only. Corrections are new rows with a reason, never updates or deletes of old rows.
- Constrain statuses with `CHECK` constraints or reference tables so invalid values cannot enter.

### PLC and Higher-Level Integration

| Interface Item | Direction | Content |
| --- | --- | --- |
| Lot verify request | PLC to server | Scanned lot, required material, required quantity, request counter |
| Lot verify reply | Server to PLC | Lot status, material code, expiry, quantity available, echoed counter |
| Material allocation | Server to PLC | Allocated lots or sources for each formula item |
| Consumption record | PLC to server | Batch, phase, lot, container, actual quantity, UOM, scale, UTC timestamp, sequence number |
| Transfer record | PLC to server | Source, destination, lot contributions, quantity, start and end times |
| Equipment status | PLC to server | Clean status, last product, calibration state |
| Inventory snapshot | Server to PLC | Tank content register for reconstruction |

Practical points:

- **Transport:** OPC UA is widely used for structured exchange, and vendor-specific drivers and message brokers are also common. Business-level payloads are often modeled with ISA-95 / B2MML objects. [Unverified] Support and object mapping vary by vendor and version.
- **Handshake:** Use request and acknowledge counters rather than single-bit flags, and design for repeated or lost messages.
- **Time:** Time-stamp consumption at the source in UTC with a sequence number.
- **Timeouts:** Define timeout behavior explicitly for every interlock. Critical checks fail closed.
- **Degraded mode:** Decide whether the plant is allowed to operate when the server is unavailable (for example, with pre-loaded allocations and later reconciliation) and ensure that such operation is logged, authorized, and validated.

### Reporting and Traceability Outputs

| Report | Content |
| --- | --- |
| Material consumption report | Per batch: material, lot, container, planned vs. actual, variance, scale, operator |
| Lot usage (forward trace) | All batches and finished lots that used a given lot |
| Ingredient genealogy (backward trace) | All material lots, equipment, and recipe versions behind a finished lot |
| Inventory status | On-hand by material, lot, status, location, expiry |
| Expiry and retest report | Lots approaching expiry or retest |
| Variance and yield report | Material variance trends, yield, and mass balance |
| Override and exception report | Overrides, rejected scans, out-of-tolerance charges |
| Tank content report | Lots present in each tank, with quantities |
| Mock recall report | Time to identify scope and quantities affected |

**Output**

```text
==============================================================
 MATERIAL CONSUMPTION  -  Batch B-2026-0417
==============================================================
 Material  Lot         Container  Plan(kg)  Act(kg)  Var(%)  Scale   Result
 Sugar     RM-A-1234   C-00871     500.0     501.2   +0.24   SC-01   PASS
 Water     (utility)   -          1200.0    1198.4   -0.13   FM-07   PASS
 Citric    RM-C-9012   C-00912       8.0       8.1   +1.25   SC-03   PASS
 Flavor    RM-F-3310   C-01044       2.5       2.5    0.00   SC-03   PASS  (override: none)
--------------------------------------------------------------
 Rejected scans : 1  (RM-C-9005, Reason: NOT RELEASED, 06:11:42 UTC)
 Tank TK-101 contents at batch end:
   RM-W-0099 (Syrup base)  Lot A 300.0 kg | Lot B 187.5 kg | Lot C 112.5 kg
 Reconciliation residual: -0.4 kg (limit +/- 3.0 kg)  OK
==============================================================
```

### Failure Handling and Reliability

| Failure Scenario | Recommended Design |
| --- | --- |
| Server or network unavailable during verification | Fail closed for critical materials; allow only pre-authorized degraded mode with logging |
| Scanner failure | Block charge, allow supervised manual entry only under a controlled override with a second check |
| Wrong lot scanned | Interlock and event log; the charge phase cannot start |
| Scale drift or out of calibration | Block weighing, flag affected batches since the last good check for review |
| Power loss mid-charge | Retentive batch state; on restart, log a restart event, compare the latched quantity and live scale value, and require operator and supervisor confirmation |
| Duplicate consumption message | Unique `(source_id, source_seq)` key makes the insert idempotent |
| Tank register mismatch with level | Alarm; investigate; post an adjustment transaction with approval |
| Register full | Alarm and inhibit additions until the tank is emptied or the register is reviewed |
| Clock jump | Use UTC, source timestamps, and sequence numbers; log clock changes |
| Container used after expiry during the batch | Re-check expiry at the moment of charging, not only at allocation |
| Abort mid-transfer | Latch the quantity transferred so far, update both registers, and keep the partial consumption in the genealogy |

### Validation and Testing

| Test Case | Expected Result |
| --- | --- |
| Correct lot, released, in date, sufficient quantity | Verification succeeds; charge proceeds |
| Unknown lot ID scanned | Verification fails with the "no lot" reason; event logged |
| Lot of a different material scanned | Failure with "wrong material" reason |
| Quarantine, hold, or rejected lot scanned | Failure with "not released" reason |
| Expired lot or retest date passed | Failure with "expired" reason |
| Insufficient lot quantity | Failure with "insufficient" reason |
| No server reply | Timeout; fails closed; event logged |
| Stale reply for a previous scan | Echo check rejects it |
| Charge out of tolerance | Flagged as FAIL, appears in the exception report |
| Manual override | Requires authorization and signature; flagged in report |
| Valve feedback does not confirm path | Transfer inhibited and alarm raised |
| Tank add and withdraw sequence | Register quantities match hand calculation |
| Register overflow | Fault raised; additions inhibited |
| Controller power cycle | Register and batch state recovered; no lost or duplicate transactions |
| Replay of PLC messages after reconnection | Ledger totals unchanged (idempotent) |
| Forward and backward trace on a known test genealogy | Results match the expected lots and batches |
| Mass balance for a test batch | Residual within limit and matches calculation |
| Allergen sequence violation | Batch start refused |

### Best Practices and Common Pitfalls

**Best Practices**

- Define material tracking requirements (granularity, identification, verification, overrides, retention) in the design phase, not after commissioning.
- Use scanning with server verification for every lot-tracked ingredient, and bind the lot to the measurement in one record.
- Keep material codes in recipes and master data, not hard-coded in PLC logic.
- Latch actual values at the event, and time-stamp at the source in UTC with a sequence number.
- Keep the inventory ledger append-only, and post corrections as new transactions with reasons.
- Model tank contents explicitly, and use a conservative genealogy for recall scoping.
- Prove flow paths using position feedback, and treat route changes as logged events.
- Design every interlock to fail closed, and test the failure modes deliberately.
- Make every PLC-to-server transfer acknowledged and idempotent.
- Run periodic mock recalls and cycle counts to verify that the data actually supports the intended trace.

**Common Pitfalls**

- Verifying the lot at allocation but not at the moment of charge.
- Allowing manual keying of lot numbers without validation.
- Treating planned quantities as consumed quantities.
- Reading a live weight tag at report time rather than latching it.
- Ignoring in-flight material, heels, and line hold-up in the mass balance.
- Assuming a tank behaves as perfect plug-flow and using that to narrow a recall.
- Overwriting inventory values instead of posting transactions.
- Using command signals instead of feedback signals for route proof.
- Not logging rejected scans and overrides.
- Allowing a silent register overflow or queue overflow.
- Failing to treat reworked material and returns as tracked lots.
- Mixing units (kg, L, lb) or applying density without temperature compensation.

**Conclusion**

Effective material and ingredient tracking joins master data, lot status control, physical identification, real-time verification, accurate measurement, tank and route accounting, and an auditable ledger. The PLC provides fast, enforceable checks and latched measurements at the source. The batch server or MES provides authoritative lot status, allocation, and genealogy. Design choices such as failing closed, using idempotent acknowledged transfers, keeping an append-only ledger, and defaulting to conservative genealogy determine whether the resulting records are trustworthy under both normal operation and failure.

**Related Topics**

- ISA-88 Recipe Model: Formula, Procedure, and Equipment Requirements
- ISA-95 Material Model and B2MML Messaging
- Weigh and Dispense System Design and Scale Calibration
- Flow Metering: Coriolis, Magnetic, and Density Compensation
- Valve Matrix, Route Control, and Mix-Proof Valve Design
- Allergen Management and Changeover Validation
- Batch Reports and Electronic Batch Records
- Lot Genealogy, Recall Management, and Mock Recalls
- Barcode, RFID, and GS1 Identification Standards
- Inventory Management, Cycle Counting, and Warehouse Integration
- OPC UA Information Models for Batch and Material Data
- Data Integrity (ALCOA+) and Computerized System Validation
- Continuous Process Lot Definition and Time-Slice Traceability