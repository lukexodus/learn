## Packaging and Labeling


Packaging and labeling cover the machine operations that contain, protect, identify, and prepare products for distribution: filling, sealing, capping, forming, wrapping, case packing, palletizing, and the application, printing, and verification of labels and codes. PLCs coordinate these high-speed, repetitive, discrete operations. They synchronize product flow with motion axes, trigger inspection devices and printers, manage recipes for many formats and Stock Keeping Units (SKUs), enforce safety, and report production and traceability data. This reference covers the machine types, control architecture, programming patterns, label and code handling, serialization, verification, safety, and lifecycle practices specific to packaging and labeling lines.

**Key Points**

- Packaging machines are **timing-critical and position-critical**. Product detection, label dispense, print, and rejection are commonly synchronized to an encoder or a virtual master axis, not to the PLC scan alone.
- Lines are made of many machines from different vendors, so **integration** (handshakes, standard state models, shared data formats, and line-level coordination) matters as much as single-machine control.
- A standard **machine state model and tag set** (for example, PackML, ISA-TR88.00.02) is widely used to make machines from different suppliers report status consistently and to support OEE.
- **Format and SKU changeover** is a defining challenge. Fast, repeatable changeover depends on recipe management, position verification, and error-proofing.
- **Labeling errors are a major cause of product recalls** in regulated sectors, so label presence, content, position, and code readability should be verified automatically, with a defined reject path. Fail-safe handling means that a missing verification result is treated as a failure.
- Regulated sectors (pharmaceutical, medical device, food, beverage, tobacco, cosmetics) add **serialization, lot and expiry coding, aggregation, and electronic record** requirements, and the specific rules vary by jurisdiction and change over time. Confirm the current requirements for the target markets.
- Machine safety is implemented with certified safety devices and logic, separate from standard control logic.

### Terminology and Refreshers

| Term | Meaning |
| --- | --- |
| Primary packaging | Packaging in direct contact with the product (bottle, blister, pouch, vial) |
| Secondary packaging | Groups primary packs (carton, shrink bundle, tray) |
| Tertiary packaging | Logistics-level packaging (case, pallet, stretch wrap) |
| SKU | Stock Keeping Unit: a unique product and pack variant |
| Format change | Mechanical and parameter changes to run a different product size or pack type |
| Pitch | Distance between consecutive products or pockets on a conveyor, chain, or web |
| Registration mark | A printed mark on a film web used to align cutting, sealing, or printing |
| Web | A continuous strip of film, paper, or label material |
| Label liner / carrier | The backing material that carries pressure-sensitive labels |
| Label gap | The space between adjacent labels on the liner, detected by a gap or label sensor |
| Dispense edge (peel plate) | The sharp edge over which the liner turns so the label separates and transfers to the product |
| Thermal transfer (TT) / direct thermal (DT) | Print technologies using heat, with or without a ribbon |
| Inkjet / laser coding | Non-contact marking of dates, lots, and codes directly on the product or pack |
| Print and apply | A system that prints a label and transfers it to the product, often by a tamp, blow, or wipe applicator |
| Vision / OCR / OCV | Camera systems that read (OCR) or verify (OCV) printed characters and codes |
| Serialization | Assigning a unique identifier to each saleable unit |
| Aggregation | Recording the parent-child relationship between units, cases, and pallets |
| GS1 / GTIN / SSCC | Global standards organization / Global Trade Item Number / Serial Shipping Container Code |
| Virtual master / electronic line shaft | A software-generated master position to which axes are synchronized |
| Giveaway | Excess product put into a pack above the declared quantity |
| Checkweigher | An in-line scale that weighs each pack and rejects out-of-tolerance packs |

### Packaging Line Overview

A packaging line is a chain of machines connected by conveyors and buffers.

```mermaid
flowchart LR
    A["Infeed: product or container supply"] --> B["Filling or forming"]
    B --> C["Closing: cap, seal, crimp"]
    C --> D["Inspection: fill level, cap, leak"]
    D --> E["Primary labeling and coding"]
    E --> F["Label and code verification"]
    F --> G{"Pass?"}
    G -- "Yes" --> H["Cartoning or wrapping"]
    G -- "No" --> R["Reject station and bin"]
    H --> I["Case packing"]
    I --> J["Case labeling and aggregation"]
    J --> K["Palletizing"]
    K --> L["Stretch wrapping and pallet label"]
    L --> M["Warehouse or dispatch"]
```

| Stage | Typical machines | Main control concerns |
| --- | --- | --- |
| Infeed and handling | Unscramblers, conveyors, star wheels, feed screws, orienters | Product spacing, accumulation, jam detection, speed matching |
| Filling | Volumetric, gravimetric, level, piston, or auger fillers | Dose accuracy, recipe parameters, drip and foam control |
| Closing | Cappers, seamers, heat sealers, ultrasonic sealers | Torque, temperature and dwell control, seal integrity |
| Forming | Form-fill-seal (FFS), thermoforming, blister, carton erector | Web tracking, registration, temperature, jaw timing |
| Inspection | Vision, checkweighers, metal detectors, X-ray, leak testers | Trigger timing, result handshake, reject tracking |
| Labeling and coding | Wrap-around, front/back, sleeve, top labelers, print and apply, inkjet, laser | Synchronization, label feed, print data, verification |
| Secondary packing | Cartoners, wrap-around casers, pick-and-place, shrink wrappers | Pitch and timing, robot or servo motion, product grouping |
| End of line | Case labelers, palletizers, stretch wrappers, pallet labelers | Layer patterns, aggregation, pallet data, safety zones |

### Common Machine Types and Their Control Characteristics

| Machine | Operating principle | Key PLC functions |
| --- | --- | --- |
| Rotary filler | Containers move on a rotating carousel with many filling heads | Rotary position, fill valve timing, level feedback, recipe, CIP interlocks |
| Form-fill-seal (vertical or horizontal) | Film is formed into a bag or pouch, filled, and sealed | Film pull servo, registration, jaw temperature and timing, product synchronization |
| Cartoner | Carton blanks are erected, loaded, and closed | Flight bar timing, carton magazine, product infeed, glue and tuck control |
| Case packer | Products are grouped and placed in cases | Robot or servo pick-and-place, group formation, case erection |
| Palletizer | Cases are stacked in layers | Pattern generation, layer forming, pallet dispenser, safety zones |
| Shrink or stretch wrapper | Film is applied and shrunk with heat or tension | Film carriage servo, tension, tunnel temperature, rotation speed |
| Capper | Closures are applied with controlled torque | Cap feeding, chuck or spindle torque, cap presence check |
| Labeler | Labels are dispensed and applied to products | Product detection, label feed servo, application, verification |

### Labeling Technologies

| Technology | Description | Control considerations |
| --- | --- | --- |
| Pressure-sensitive (self-adhesive) | Labels on a liner are dispensed and pressed onto the product | Label feed servo, gap sensor, dispense speed matched to product speed |
| Wet-glue (cut-and-stack) | Labels are cut from stacks and glue is applied | Glue temperature, pallet and vacuum drum timing |
| Roll-fed wrap-around (hot melt) | Labels are cut from a roll and wrapped around containers | Cutter timing, glue application, container rotation |
| Shrink sleeve | Sleeve is placed on the container and shrunk in a steam or hot-air tunnel | Sleeve feed and cut length, tunnel temperature, registration of print |
| Print and apply | Label is printed on demand, then applied | Print data timing, applicator stroke, label verification |
| Direct marking | Inkjet, laser, or thermal inkjet applied directly to the product or pack | Trigger and speed signals, content updates, verification |
| In-mold labeling | Labels placed in the mold before molding | Robot placement, label presence verification |

#### Pressure-Sensitive Labeler: Operating Sequence

```mermaid
sequenceDiagram
    participant PS as Product sensor
    participant PLC as PLC / labeler controller
    participant LS as Label feed servo
    participant GS as Gap sensor
    participant VS as Verification vision
    PS->>PLC: Product detected (position captured)
    PLC->>PLC: Calculate delay from product speed and position offset
    PLC->>LS: Start label dispense, synchronized to product speed
    LS->>GS: Label advances, gap detected
    GS->>PLC: Stop position confirmed for next label
    PLC->>VS: Trigger inspection after label application
    VS->>PLC: Result: label present, position OK, code OK
    PLC->>PLC: Update product record, set reject flag if NOK
```

#### Timing and Synchronization

The label must be applied at the correct position on a moving product. The dispense speed is matched to the product speed:

$$v_{label} = v_{product}$$

The delay from the product sensor to the start of dispense is determined by the distance from the sensor to the application point, $d$, and the conveyor speed, $v$, less the machine's own response times:

$$t_{delay} = \frac{d}{v} - t_{response} - t_{offset}$$

where $t_{response}$ is the sum of internal delays in the label start chain, and $t_{offset}$ is the desired position shift of the label on the product expressed as time ($t_{offset} = \Delta x / v$).

**Example**

A product sensor is 300 mm upstream of the application point, the conveyor runs at 0.5 m/s (500 mm/s), the label start chain has a total response of 20 ms, and the label should be placed 15 mm later than the nominal position:

$$t_{delay} = \frac{300}{500} - 0.020 - \frac{15}{500} \cdot (-1)$$

The sign convention depends on whether the offset increases or decreases the distance, so define it explicitly in the machine specification. For an offset that places the label further along the product (a longer travel before the label starts), add the offset time to the delay:

$$t_{delay} = 0.600 - 0.020 + 0.030 = 0.610\ \text{s}$$

Because the delay depends on speed, controllers normally measure the actual product position with an encoder and trigger by **distance**, not by fixed time, so that labels remain correctly placed during acceleration and deceleration. The distance-based trigger is:

$$x_{trigger} = x_{detect} + d - v \cdot t_{response} + \Delta x$$

#### Label Feed Servo Profile

During dispense, the label feed axis follows the product speed. After the label has been applied, it advances or retracts the next label to the dispense edge, based on gap-sensor detection and the label pitch.

For a label pitch $p$ (label length plus gap) and an axis with drive roller diameter $D$:

$$\theta_{label} = \frac{p}{\pi D} \times 360^\circ$$

**Example:** With $p = 60\ \text{mm}$ and $D = 40\ \text{mm}$:

$$\theta_{label} = \frac{60}{\pi \times 40} \times 360^\circ \approx 171.9^\circ$$

Slip, liner thickness, and tension affect the real feed, so the gap sensor provides the final positioning reference, and the PLC should supervise a maximum feed distance without a gap detection to detect label-out or label-jam conditions.

#### Label Dispensing Rate Limit

The maximum production rate is limited by the label length, gap, and the feed axis capability. For a line speed $v$ and a product pitch $P$ (distance between product leading edges), the rate is:

$$R = \frac{v}{P}$$

With $v = 500\ \text{mm/s}$ and $P = 100\ \text{mm}$, $R = 5$ products per second (300 per minute). The label axis must complete dispense, return, and reposition within $1/R = 0.2\ \text{s}$. If it cannot, the product pitch must increase or a faster axis is needed.

### Label and Code Data Management

| Data element | Examples | Source |
| --- | --- | --- |
| Product identification | Product name, GTIN, SKU, variant | Recipe, MES, ERP |
| Batch/lot | Lot number, manufacturing date | MES, operator entry, PLC |
| Dates | Expiration date, best-before date | Calculated from the production date and shelf life |
| Serial number | Unique unit identifier | Serialization system |
| Regulatory text | Warnings, ingredients, symbols | Controlled label template |
| Variable data | Weight, price, counters | Checkweigher or scale, price system |
| Graphics and layout | Logo, barcodes | Label template |

#### Template and Content Control

- Store label templates in a **controlled repository**, with versions and approvals. Operators should select a product, and not edit label content freely.
- Send variable data to the printer or marker from a single authoritative source (MES or recipe), and use confirmed transactions.
- **Verify the content that was actually printed**, not just the data that was sent. Reading back with a camera or scanner closes the loop.
- Keep an **audit trail** of template version, content, operator, and time for regulated products.

#### Date Calculation

Expiration date from the production date $D_{prod}$ and shelf life $S$ in days:

$$D_{exp} = D_{prod} + S$$

Many formats use the end of the month or a rounded date, and the date format rules vary by market and product. The calculation rule should be defined in the product specification and tested at boundaries (month ends, leap years, year ends).

### Barcodes, 2D Codes, and Print Quality

| Symbology | Typical use |
| --- | --- |
| EAN-13 / UPC-A | Retail point-of-sale (GTIN encoding) |
| GS1-128 | Logistic units (cases, pallets), carrying application identifiers |
| GS1 DataMatrix | Serialized units, pharmaceutical products, small items |
| QR Code | Consumer engagement, product information (including GS1 digital link formats) |
| Code 128 / Code 39 | General identification |
| ITF-14 | Case-level GTINs on corrugated packaging |
| Data Matrix / PDF417 | Industrial marking, identity documents |

**Print quality grading:** barcode verification standards (for example, the ISO/IEC 15416 series for linear symbols and ISO/IEC 15415 for 2D symbols) grade symbols using parameters such as decode, symbol contrast, modulation, defects, and decodability. Grades are typically reported from 4.0 (A) down to 0.0 (F), and the minimum required grade is set by the customer or the applicable standard. Verification grading is different from a simple "read or no read" check: a code that scans today may still be a poor-quality symbol that will fail later in the supply chain.

| Check | Purpose | Typical device |
| --- | --- | --- |
| Read verification | Confirms the code can be decoded and matches the expected data | Fixed scanner or camera |
| Quality grading | Measures print quality against the standard | Barcode verifier or grading-capable vision system |
| OCR/OCV | Confirms human-readable text content and legibility | Vision system |
| Presence and position | Confirms the label or code is present and located correctly | Vision system or sensors |

**GTIN check digit (GS1 modulo-10)**

For a GTIN data string, the check digit is calculated by multiplying alternate digits (counting from the right of the data digits, starting with the first digit to the left of the check digit position) by 3 and 1, summing, and finding the difference to the next multiple of 10:

$$CD = \left(10 - \left(\sum_{i} w_i d_i \bmod 10\right)\right) \bmod 10$$

with weights $w_i = 3$ for the rightmost data digit and alternating $3, 1, 3, 1, \dots$ moving left.

**Example:** For the 12-digit data string `400638133393` (GTIN-13 without its check digit), the weights from the right are 3, 1, 3, 1, ...

| Digit position from right | Digit | Weight | Product |
| --- | --- | --- | --- |
| 1 | 3 | 3 | 9 |
| 2 | 9 | 1 | 9 |
| 3 | 3 | 3 | 9 |
| 4 | 3 | 1 | 3 |
| 5 | 3 | 3 | 9 |
| 6 | 1 | 1 | 1 |
| 7 | 8 | 3 | 24 |
| 8 | 3 | 1 | 3 |
| 9 | 6 | 3 | 18 |
| 10 | 0 | 1 | 0 |
| 11 | 0 | 3 | 0 |
| 12 | 4 | 1 | 4 |

$$\sum = 9 + 9 + 9 + 3 + 9 + 1 + 24 + 3 + 18 + 0 + 0 + 4 = 89$$



$$CD = (10 - (89 \bmod 10)) \bmod 10 = (10 - 9) \bmod 10 = 1$$

The complete GTIN-13 is `4006381333931`. This is a well-known example GTIN used in GS1 documentation. Validate GTIN logic in the PLC or higher-level system, so that a wrongly entered product code cannot reach the printer.

### Serialization and Aggregation

Serialization assigns a unique identifier to each saleable unit, and aggregation records which units are inside which cases and pallets. Regulations in several jurisdictions require it for specific products, for example certain pharmaceuticals, and requirements, timelines, data formats, and reporting channels differ by region and change over time. Confirm the current rules for each market.

```mermaid
flowchart TD
    A["Serial numbers from serialization system"] --> B["Printer or marker receives unique data"]
    B --> C["Unit marked with GTIN, serial, lot, expiry"]
    C --> D["Vision grades and reads each code"]
    D --> E{"Readable and correct?"}
    E -- "No" --> F["Reject unit, mark serial as unused or destroyed"]
    E -- "Yes" --> G["Commission serial number to the unit"]
    G --> H["Units grouped into case"]
    H --> I["Case code printed with SSCC"]
    I --> J["Aggregation: case linked to its unit serials"]
    J --> K["Pallet built, pallet SSCC linked to case SSCCs"]
    K --> L["Data reported to the higher-level system"]
```

| Level | Identifier | Typical content |
| --- | --- | --- |
| Unit | GTIN + serial number (+ lot, expiry) | Printed as a 2D code and human-readable text |
| Bundle/inner pack | Optional parent code | Groups of units |
| Case | SSCC or case GTIN + serial | Printed on the case label |
| Pallet | SSCC | Printed on the pallet label |

#### Serialization Control Design

- **Number provisioning:** Serial numbers are supplied in blocks, and the system should handle block exhaustion and low-stock conditions gracefully.
- **Tracking through the line:** Each unit's serial and verification result must follow the unit to the reject point. Tracking logic must handle product jams and manual removals.
- **Reject handling:** Rejected serials must be reported as not-commissioned, and rejected units must be physically segregated and controlled.
- **Aggregation accuracy:** Case contents must match the recorded children exactly. For example, a case that was scanned with 24 units must have been filled with 24 units. Count checks, weight checks, and vision verification can all be combined.
- **Rework and manual intervention:** Define controlled procedures for disaggregation, re-aggregation, and unit replacement with authorization and audit trail.
- **Data transmission:** Use confirmed handshakes with the line and site server layers, with store-and-forward buffering for network interruptions.
- **Electronic records:** Where regulations apply (for example, electronic records and signatures rules such as 21 CFR Part 11 or EU Annex 11), the system requires access control, audit trails, and validated software and procedures.

### Control Architecture

| Level | Typical systems | Function |
| --- | --- | --- |
| Enterprise | ERP | Orders, product master data |
| Site / operations | MES, serialization server, label management | Work orders, serial numbers, label templates, batch records |
| Line | Line controller PLC or SCADA | Line coordination, state, speeds, OEE |
| Machine | Machine PLCs, motion controllers, drives | Real-time machine control |
| Devices | Printers, vision, scanners, checkweighers, robots, drives, sensors | Specific functions, linked via industrial Ethernet or serial |

```mermaid
flowchart TD
    ERP["ERP"] --> MES["MES and label management"]
    MES --> SER["Serialization server"]
    MES --> LINE["Line controller / SCADA"]
    SER --> LINE
    LINE --> FILL["Filler PLC"]
    LINE --> LAB["Labeler PLC"]
    LINE --> CASE["Case packer PLC"]
    LINE --> PAL["Palletizer PLC"]
    LAB --> PRN["Printer / marker"]
    LAB --> VIS["Vision verification"]
    LAB --> SAF["Safety controller"]
    CASE --> ROB["Robot"]
    PAL --> ROB2["Palletizing robot"]
```

**Line-level coordination:** The line controller sets the line speed, starts and stops machines in the correct order, manages buffers, and consolidates the state of all machines, using a common state model.

#### Network and Device Communication

| Interface | Typical technologies | Notes |
| --- | --- | --- |
| PLC to drives, I/O, and safety | Industrial Ethernet protocols (for example PROFINET, EtherNet/IP, EtherCAT) | Cyclic deterministic exchange |
| PLC to printer / marker | Ethernet (vendor protocols, TCP/IP, OPC UA), serial interfaces, digital I/O handshakes | Content update, status feedback |
| PLC to vision | Ethernet, fieldbus, digital I/O | Trigger, result, job selection |
| PLC to scanners/RFID | Serial, Ethernet, fieldbus | Read string, validation |
| Machine to machine (line) | Ethernet, OPC UA, discrete handshake | Product flow and status |
| Machine to MES | OPC UA, SQL, MQTT, vendor connectors | Data exchange, outside the real-time domain |
| Standard machine interface | OPC UA companion specifications such as OPC UA for Machinery and the Weihenstephan Standards (WS Pack) in the beverage sector | Availability depends on the equipment vendor |

Specific protocols and capabilities depend on the vendor ecosystem, so verify them in the product documentation.

### Machine State Model (PackML-Style)

PackML defines a common state machine and modes for packaging machinery so that every machine reports the same states.

| State type | Examples |
| --- | --- |
| Wait | Stopped, Idle, Held, Suspended, Complete |
| Acting | Resetting, Starting, Execute, Completing, Holding, Unholding, Suspending, Unsuspending, Stopping, Clearing, Aborting |
| Modes | Production, Maintenance, Manual, and user-defined modes such as Clean or Changeover |

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting: Reset
    Resetting --> Idle: Reset complete
    Idle --> Starting: Start
    Starting --> Execute: Start complete
    Execute --> Suspending: Downstream blocked or upstream starved
    Suspending --> Suspended: Suspend complete
    Suspended --> Unsuspending: Condition cleared
    Unsuspending --> Execute: Unsuspend complete
    Execute --> Holding: Hold
    Holding --> Held: Hold complete
    Held --> Unholding: Unhold
    Unholding --> Execute: Unhold complete
    Execute --> Completing: Order quantity reached
    Completing --> Complete: Complete done
    Complete --> Resetting: Reset
    Execute --> Stopping: Stop
    Stopping --> Stopped: Stop complete
    Execute --> Aborting: Fault or E-stop
    Aborting --> Aborted: Abort complete
    Aborted --> Clearing: Clear
    Clearing --> Stopped: Clear complete
```

**Suspended** is particularly useful in packaging lines, since it separates "the machine is healthy but waiting on neighbors" (starved or blocked) from "the machine is down." This gives accurate OEE categories and more useful line diagnostics. The exact state definitions and tag names should follow the adopted standard or the project template.

### PLC Programming Patterns

#### Software Structure

| Layer | Contents |
| --- | --- |
| Line/machine coordination | State model, mode manager, recipe handler, speed reference |
| Unit/sequence control | Infeed, filling, labeling, and other unit sequences |
| Equipment modules | Conveyor, servo axis, valve, heater, reject gate, printer interface |
| Device I/O | Mapping, scaling, diagnostics |
| Communication | Printer, vision, MES, serialization, line interfaces |
| Safety | Separate safety program |

#### Tracking with a Queue (Shift Register)

Product tracking between a detection point and an action point (rejection, label verification, or gate) is commonly done with a position-based queue. Each entry stores a position and the result for one product.

```iecst
TYPE ST_Product :
STRUCT
    Position : LREAL;     (* mm from a reference point *)
    Valid    : BOOL;
    Reject   : BOOL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RejectTracker
VAR_INPUT
    ProductDetected : BOOL;     (* rising edge: new product at the detection sensor *)
    NokResult       : BOOL;     (* verification result for the product at the check point *)
    CheckPos        : LREAL;    (* position of the verification point, mm *)
    RejectPos       : LREAL;    (* position of the reject gate, mm *)
    EncPos          : LREAL;    (* conveyor position from the encoder, mm *)
    GateTime        : TIME := T#80ms;
END_VAR
VAR_OUTPUT
    RejectGate      : BOOL;
    QueueOverflow   : BOOL;
END_VAR
VAR
    Queue     : ARRAY[0..31] OF ST_Product;
    Count     : INT;
    PrevEnc   : LREAL;
    Delta     : LREAL;
    i         : INT;
    k         : INT;
    rDetect   : R_TRIG;
    tmrGate   : TON;
END_VAR

rDetect(CLK := ProductDetected);
Delta := EncPos - PrevEnc;      (* encoder wrap handling is required in real code *)
PrevEnc := EncPos;

(* Advance all tracked products *)
FOR i := 0 TO Count - 1 DO
    Queue[i].Position := Queue[i].Position + Delta;
END_FOR;

(* Insert new product at position 0 *)
IF rDetect.Q THEN
    IF Count < 32 THEN
        Queue[Count].Position := 0.0;
        Queue[Count].Valid := TRUE;
        Queue[Count].Reject := FALSE;
        Count := Count + 1;
    ELSE
        QueueOverflow := TRUE;
    END_IF;
END_IF;

(* Assign a verification result to the product at the check point (first unresolved one). *)
(* In real systems the inspection result carries an ID or is matched by trigger position. *)
IF NokResult THEN
    FOR i := 0 TO Count - 1 DO
        IF Queue[i].Position >= CheckPos AND NOT Queue[i].Reject THEN
            Queue[i].Reject := TRUE;
            EXIT;
        END_IF;
    END_FOR;
END_IF;

(* Trigger the gate when a flagged product arrives at the reject position *)
FOR i := 0 TO Count - 1 DO
    IF Queue[i].Reject AND Queue[i].Position >= RejectPos THEN
        tmrGate(IN := TRUE, PT := GateTime);
        RejectGate := TRUE;
        (* remove the entry and close the gap *)
        FOR k := i TO Count - 2 DO
            Queue[k] := Queue[k + 1];
        END_FOR;
        Count := Count - 1;
        EXIT;
    END_IF;
END_FOR;

IF NOT tmrGate.Q AND tmrGate.IN THEN
    ;  (* keep the gate active until the timer completes *)
END_IF;
tmrGate(IN := RejectGate, PT := GateTime);
IF tmrGate.Q THEN
    RejectGate := FALSE;
    tmrGate(IN := FALSE, PT := GateTime);
END_IF;
END_FUNCTION_BLOCK
```

This is a simplified teaching example. Production code handles encoder rollover, products that leave the queue without reaching the gate, jams and manual removal (which require the line to be cleared and the queue reset), and result-to-product matching using IDs or trigger positions. Confirm that a **missing verification result leads to a reject**, and not to a pass. Queue behavior and scan-time sensitivity depend on the platform, so confirm the task timing and use hardware-based time stamping or position latching (for example, a probe or registration input on the drive) for high-speed products.

#### Verification Handshake with Fail-Safe Behavior

```iecst
FUNCTION_BLOCK FB_VisionCheck
VAR_INPUT
    Trigger      : BOOL;              (* start inspection *)
    ResultReady  : BOOL;              (* from vision system *)
    ResultOK     : BOOL;              (* from vision system *)
    Timeout      : TIME := T#300ms;
END_VAR
VAR_OUTPUT
    Busy         : BOOL;
    Done         : BOOL;
    Pass         : BOOL;
    FailReason   : INT;               (* 0=none, 1=NOK result, 2=timeout *)
END_VAR
VAR
    tmr   : TON;
    state : INT := 0;
END_VAR

CASE state OF
    0: (* Idle *)
        Done := FALSE; Pass := FALSE; Busy := FALSE; FailReason := 0;
        IF Trigger THEN
            Busy := TRUE;
            state := 1;
        END_IF;

    1: (* Wait for result *)
        tmr(IN := TRUE, PT := Timeout);
        IF ResultReady THEN
            Pass := ResultOK;                 (* only a valid result can pass *)
            IF NOT ResultOK THEN FailReason := 1; END_IF;
            state := 2;
        ELSIF tmr.Q THEN
            Pass := FALSE;                    (* no result = fail *)
            FailReason := 2;
            state := 2;
        END_IF;

    2: (* Report and wait for trigger to drop *)
        tmr(IN := FALSE, PT := Timeout);
        Busy := FALSE;
        Done := TRUE;
        IF NOT Trigger THEN state := 0; END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

The block shows the core principle: a **timeout is treated as a failure**, so a camera fault never lets an unverified product through.

### Motion Control for Packaging

| Technique | Packaging use |
| --- | --- |
| Electronic gearing | Following a conveyor or master axis (labelers, flow wrappers) |
| Electronic camming | Non-linear motions (cross-sealing jaws, pushers, flight bars) |
| Virtual master axis | Line-wide synchronization, with smooth speed changes |
| Registration / print mark correction | Adjusting cut or seal position from a registration sensor |
| Flying shear / flying knife | Cutting on the fly in a continuously moving web |
| Pick-and-place | Product transfer with servos or delta robots, tracking on a moving conveyor |
| Torque control | Cap tightening, web tension |

Motion function blocks are often based on the PLCopen Motion Control specification, and block names and capabilities depend on the platform.

#### Registration Control

For a film web with printed registration marks, the cut or seal should occur at a consistent position relative to the mark. The registration error is:

$$e_{reg} = x_{mark,measured} - x_{mark,target}$$

A corrective offset $\Delta x_{corr}$ is applied to the film feed with a limited-gain correction, to avoid reacting to noise:

$$\Delta x_{corr,k} = K_{reg} \cdot e_{reg,k}, \qquad 0 < K_{reg} \le 1$$

**Example:** With $K_{reg} = 0.5$ and a measured error of $+1.2\ \text{mm}$:

$$\Delta x_{corr} = 0.5 \times 1.2 = 0.6\ \text{mm}$$

The correction is applied over the next bag, and the following cycle measures the new error. Use filtering and limits, and ignore missing marks for a defined count before raising an alarm.

#### Flow Wrapper / FFS Length Setting

The bag length $L_{bag}$ and a film feed roller of diameter $D$ define the required axis rotation per bag:

$$\theta_{feed} = \frac{L_{bag}}{\pi D} \times 360^\circ$$

For $L_{bag} = 200\ \text{mm}$ and $D = 80\ \text{mm}$, $\theta_{feed} \approx 286.5^\circ$ per bag. At 120 bags per minute, the axis average speed is:

$$n = \frac{120 \times 200}{\pi \times 80} \cdot \frac{1}{60} \times 60\ \text{(rpm)} = \frac{120 \times 200}{\pi \times 80} \approx 95.5\ \text{rpm}$$

Confirm the dynamic limits (acceleration, jerk, and motor torque) for the actual move profile, because the axis does not run at constant speed in an intermittent-motion machine.

### Filling, Dosing, and Checkweighing

| Method | Principle | Control notes |
| --- | --- | --- |
| Volumetric (piston, positive displacement) | A fixed volume is displaced | Stroke setting from the recipe, product temperature and density effects |
| Time-pressure | Valve open time at controlled pressure | Pressure and temperature control, valve timing |
| Flow meter | Mass or volume flow totalized | Totalizer accuracy, flow-rate dynamics, cutoff anticipation |
| Net-weight (gravimetric) | The container or product is weighed | Load cell signal filtering, tare, in-flight compensation |
| Level fill | Filled to a defined level | Sensor placement, foam and temperature effects |
| Auger / vibratory | Dry products by auger turns or vibration | Calibration against weight, product bulk density changes |

#### Weight Statistics

For $n$ weighed packs, the mean and sample standard deviation are:

$$\bar{w} = \frac{1}{n}\sum_{i=1}^{n} w_i \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(w_i - \bar{w})^2}$$

The target fill weight is typically set above the declared quantity by a margin that depends on process variation, so that the required proportion of packs meets the legal minimum. Rules differ by jurisdiction (for example, average-weight and minimum-individual-weight criteria in legal metrology regimes), so confirm the applicable ones.

**Example:** With a declared net weight of 500 g, a legal individual minimum of 485 g, and a process standard deviation of 3 g, a target mean of $\bar{w} = 500 + k \cdot s$ with $k = 2$ gives:

$$\bar{w} = 500 + 2 \times 3 = 506\ \text{g}$$

Reducing $s$ (better filler control) lowers the giveaway directly, since the target can be moved closer to the declared weight. A control strategy that applies feedback from the checkweigher to the filler (feedback trim), with filtering and limits, is common. Use averaged data, and limit the correction per step to avoid hunting.

#### Checkweigher Reject Logic

A product is rejected if:

$$w < w_{low} \quad \text{or} \quad w > w_{high}$$

Include a **stability check** (reject or flag if the reading is not stable), tracking from the weighing position to the reject device, and a **statistics output** to the filler for trend and trim control.

### Capping and Sealing Control

| Process | Controlled variables | Verification |
| --- | --- | --- |
| Screw capping | Torque or angle, cap presence, cap orientation | Torque result per spindle, cap height inspection |
| Crimping/seaming | Seam geometry, roller position | Offline seam inspection and in-line checks |
| Heat sealing | Temperature, pressure, dwell time | Seal integrity tests, temperature monitoring, leak testing |
| Induction sealing | Power, time, foil presence | Detection of missing foil or seal |
| Ultrasonic sealing | Amplitude, force, time | Process monitoring windows |

For temperature control (jaws, tunnels, hot-melt units), a PID loop is typical, and the PLC supervises overtemperature, sensor fault, heater-on without temperature rise, and film-stop interlocks. Where the sealing quality depends on temperature, block production until all zones are within tolerance, and stop or retract the jaws on a machine halt to prevent film burn-through.

### Case Packing and Palletizing

| Function | Considerations |
| --- | --- |
| Product grouping | Counting and gating, accumulating the correct product pattern |
| Case erecting and sealing | Blank feed, glue or tape application, jam detection |
| Pick-and-place | Robot or servo tracking, gripper release verification |
| Layer forming and pallet building | Pattern selection from the recipe, layer sensing, pallet dispenser handshake |
| Stretch wrapping | Rotation speed, film carriage ratio, film tension, top sheet and corner board |
| Pallet labeling | SSCC print, application, scan verification, and link with pallet data |

#### Palletizing Pattern Calculation

For a pallet of area $A_p$ and cases with footprint $A_c$, the theoretical maximum cases per layer is bounded by:

$$N_{layer,max} = \left\lfloor \frac{A_p}{A_c} \right\rfloor$$

The real number is lower because of the geometry of the pattern, overhang limits, and stability requirements.

**Example:** A pallet of 1200 mm × 1000 mm (1,200,000 mm²) and cases of 400 mm × 300 mm (120,000 mm²):

$$N_{layer,max} = \left\lfloor \frac{1{,}200{,}000}{120{,}000} \right\rfloor = 10$$

A pattern with 10 cases per layer fits exactly in this case (for example, a 3 × 4 arrangement would not, but a mixed pattern could). With 6 layers, a pallet holds 60 cases. The total height and weight limits then determine whether the pallet is acceptable. The pattern should be validated with the palletizing software or mechanical check, and the PLC or robot program selects it from the recipe.

#### Palletizing Cycle Rate

With a robot cycle time $t_c$ per pick (cases or layers per pick $n_p$), the throughput is:

$$R = \frac{n_p}{t_c}$$

For $n_p = 2$ cases and $t_c = 6\ \text{s}$, $R = 0.333$ cases/s (20 cases per minute). Check that it exceeds the line rate with margin.

### Safety

Packaging machinery is guarded against hazards from moving parts, cutting and sealing tools, hot surfaces, pinch points on conveyors, and robot motion.

| Function | Typical implementation |
| --- | --- |
| Emergency stop | E-stop devices with a safety relay or safety PLC |
| Guard door interlocking | Coded non-contact or locking interlock switches |
| Access to palletizer zones | Light curtains, laser scanners, and gate interlocks with a controlled restart |
| Safe torque off and safe motion | Drive-integrated safety functions on servo axes |
| Hot surface and tunnel guards | Temperature-related guards and interlocks |
| Maintenance and cleaning modes | Restricted-speed and enabling-switch access with defined controls |

General principles are given in ISO 12100. Safety performance is expressed as a Performance Level (ISO 13849-1) or a Safety Integrity Level (IEC 62061), and packaging-machine-specific requirements are addressed in standards such as the ISO 11111 series for textile machines and the EN 415 series for packaging machines, among others. Applicable standards and editions vary by region and machine type, so confirm them in the project requirements.

**Design rules**

- Keep the safety program independent of the standard program, and do not let standard logic reset or override safety functions.
- Provide a deliberate, monitored reset, and ensure that restart after an emergency stop never occurs automatically.
- Consider **residual hazards** at a restart: for example, a half-filled pallet layer, a cutting tool stopped mid-stroke, or a hot film jaw near a stopped web.
- Validate the safety functions on the finished machine, and verify the stopping time with measurement.

### Recipes, Format Changeover, and Error-Proofing

| Recipe content | Examples |
| --- | --- |
| Product and pack data | SKU, GTIN, pack size, units per case |
| Machine settings | Speeds, axis positions, guide rail positions, film length |
| Process parameters | Fill volume, torque, seal temperature and time |
| Label and code settings | Label template ID, print content, vision job |
| Tolerance limits | Checkweigher limits, inspection thresholds |
| Pallet and case pattern | Layers, case orientation, stacking pattern |

#### Changeover Practices

- **Verify the physical format:** Use sensors, RFID format parts, or position feedback to confirm that the correct change parts and guide positions are installed.
- **Interlock the start** on a validated recipe, and require operator confirmation of the new product.
- **Read back** values from the drives, printers, and vision systems to prove that they were applied.
- **Line clearance:** Before a new batch, confirm that all prior-product packaging, labels, and products have been removed. Labels of the previous product are a recognized cause of mix-ups, so control reconciliation of label rolls (issue, use, return, destroy).
- **First-article check:** Hold or verify the first units after a changeover.
- **Version-controlled recipes** with approval status, and an audit trail of changes.

**Changeover time** is commonly measured from the last good unit of the previous product to the first good unit of the next. Reductions come from tool-free adjustments, motorized or position-indexed format parts, and parallel preparation of the next format (SMED-style methods).

### Performance Metrics

#### OEE

$$OEE = A \times P \times Q$$

with availability $A$, performance $P$, and quality $Q$.

**Example:** A line has 480 min planned time, 72 min of stops (including changeover), an ideal rate of 200 units/min, and 76,000 units produced, of which 74,480 are good.

$$A = \frac{408}{480} = 0.850$$



$$P = \frac{76{,}000 / 200}{408} = \frac{380}{408} = 0.931$$



$$Q = \frac{74{,}480}{76{,}000} = 0.980$$



$$OEE = 0.850 \times 0.931 \times 0.980 \approx 0.776 = 77.6\%$$

In packaging, the **suspended** state (starved or blocked) is often treated separately from true downtime, so line-level OEE analysis distinguishes the losses at each machine from the losses that originate elsewhere.

#### Line Efficiency and Buffering

A line of machines in series operates at a rate limited by its slowest or least reliable machine. Buffers decouple them. For a machine rate $r$ (units per second) and an expected downstream stop time $t_s$, the buffer needed to avoid stopping upstream is approximately:

$$N_{buffer} \approx r \cdot t_s$$

At $r = 3.33$ units/s (200 per minute) and a 60-second stop, $N_{buffer} \approx 200$ units. Practical sizing considers the recovery rate (the downstream machine must run faster than the upstream to empty the buffer), so a machine with 10% rate margin empties the buffer slowly, and the time to recover is long. Simulation helps.

### Inspection and Reject Systems

| Inspection | Detects | Notes |
| --- | --- | --- |
| Fill level (optical, X-ray, gamma, or capacitive) | Under- or overfilled containers | Method depends on the container and product |
| Cap and closure inspection | Missing, skewed, or loose caps | Vision or sensors |
| Seal and leak testing | Defective seals | Pressure decay, vacuum, or dye methods |
| Foreign body detection | Metal and other contaminants | Metal detector or X-ray |
| Label and code verification | Missing, wrong, skewed, or unreadable labels | Vision with OCR/OCV and barcode grading |
| Checkweighing | Weight out of tolerance | Dynamic scale |
| Carton and case inspection | Missing items, open flaps | Sensors or vision |

#### Reject Design Principles

- Provide a **reject confirmation sensor** (the rejected unit was actually diverted), and stop the line or raise an alarm if confirmation fails.
- Use a **locked reject bin** with a full sensor, and require authorized emptying for regulated products.
- Define a **consecutive reject limit** that stops the machine, since a run of rejects usually indicates a process problem.
- Verify the inspection equipment periodically with **challenge test samples** (known-bad products), and record the test. Some regulated industries expect documented challenge tests at defined intervals and shift starts.
- Treat any of the following as a reject: no result, a timeout, an unreadable code, a conflicting result, or a missing tracking entry.

### Material and Consumable Management

| Item | Control concerns |
| --- | --- |
| Film, foil, and web | Splice detection, reel-out warnings, tension and tracking, automatic reel changeover |
| Label rolls | Roll-end detection, remaining length estimation, splice handling, correct label type verification |
| Ink, solvent, and ribbon | Level warnings, consumable consumption tracking, compatibility |
| Closures and components | Hopper levels, feeding jam detection |
| Cartons and cases | Magazine levels, blank quality, jam recovery |
| Adhesives (hot melt, cold glue) | Temperature, level, nozzle blockage monitoring |
| Pallets and stretch film | Pallet dispenser stock, film roll status |

**Remaining label length estimate:** with roll outer diameter $D_o$, core diameter $D_c$, and liner plus label thickness $t$, the approximate roll length is:

$$L \approx \frac{\pi \left(D_o^2 - D_c^2\right)}{4\,t}$$

**Example:** $D_o = 200\ \text{mm}$, $D_c = 76\ \text{mm}$, $t = 0.15\ \text{mm}$:

$$L \approx \frac{\pi (200^2 - 76^2)}{4 \times 0.15} = \frac{\pi (40{,}000 - 5{,}776)}{0.6} \approx \frac{107{,}517}{0.6} \approx 179{,}195\ \text{mm} \approx 179\ \text{m}$$

With a label pitch of 60 mm, this is about 2,986 labels. Manufacturers' stated roll lengths are more accurate, and an estimate is useful for early low-roll warnings from an ultrasonic or optical diameter sensor, with tolerances because thickness and winding tightness vary.

### Label Control: Practical Design Points

- **Label-out and label-jam detection:** Supervise feed distance without a gap detection, label presence at the dispense edge, and liner break.
- **Label presence after application:** Verify with a sensor or vision, since a label that fails to transfer is a common failure.
- **Product and label match:** Confirm that the label template and the product recipe are consistent. Scan a **label roll identifier** or the printed code at changeover and compare it to the active product.
- **Print quality monitoring:** Print head temperature and wear, ribbon-out, and ribbon wrinkle detection for thermal transfer printers.
- **Skew and wrinkles:** Applicator pressure and product guide setting. Verify position with vision.
- **Application timing:** Use encoder-based triggering and speed-tracking, and confirm that the label dispenses with the correct speed ratio at all line speeds.
- **Print-and-apply latency:** The time to receive data, render, print, and present the label is limited. At high speeds, pre-print the next label while the current one is applied.
- **Variable data timing:** The PLC must send the data early enough, and confirm that the printer has acknowledged it, before the label is needed.

### Practical Example: Label Data Packaging and Validation (Structured Text)

This example builds a GS1-style human-readable data string and checks the GTIN check digit before releasing data to the printer. The check-digit routine follows the modulo-10 rule shown above. Platform string functions vary, so this example uses basic operations and should be adapted.

```iecst
FUNCTION F_Gtin13CheckDigit : INT
VAR_INPUT
    Digits12 : ARRAY[1..12] OF INT;   (* data digits, index 1 = leftmost *)
END_VAR
VAR
    i     : INT;
    sum   : INT := 0;
    w     : INT;
END_VAR

(* Weights from the right: 3,1,3,1... The rightmost data digit (index 12) has weight 3. *)
FOR i := 1 TO 12 DO
    IF ((12 - i) MOD 2) = 0 THEN
        w := 3;
    ELSE
        w := 1;
    END_IF;
    sum := sum + Digits12[i] * w;
END_FOR;

F_Gtin13CheckDigit := (10 - (sum MOD 10)) MOD 10;
END_FUNCTION

FUNCTION_BLOCK FB_LabelDataRelease
VAR_INPUT
    Request      : BOOL;
    Digits12     : ARRAY[1..12] OF INT;
    GivenCheck   : INT;                (* the check digit entered in the recipe *)
    LotValid     : BOOL;               (* lot format validated upstream *)
    ExpiryValid  : BOOL;               (* expiry calculation validated upstream *)
    PrinterReady : BOOL;
END_VAR
VAR_OUTPUT
    ReleaseToPrinter : BOOL;
    Error            : INT;            (* 0=none, 1=bad GTIN check digit, 2=lot, 3=expiry, 4=printer *)
END_VAR
VAR
    expected : INT;
END_VAR

ReleaseToPrinter := FALSE;
Error := 0;

IF Request THEN
    expected := F_Gtin13CheckDigit(Digits12 := Digits12);
    IF expected <> GivenCheck THEN
        Error := 1;
    ELSIF NOT LotValid THEN
        Error := 2;
    ELSIF NOT ExpiryValid THEN
        Error := 3;
    ELSIF NOT PrinterReady THEN
        Error := 4;
    ELSE
        ReleaseToPrinter := TRUE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Passing arrays by value to functions, array bounds, and function-call syntax vary between platforms, so adapt the example to the programming system in use.

### Practical Example: Verification Result Logging and Rate Analysis (Python)

The script below summarizes inspection logs from a labeling line: it computes reject rates by reason and flags runs of consecutive rejects. It requires `pandas`, and assumes a CSV with columns `timestamp`, `serial`, `result` (OK/NOK), and `reason`. Adapt the columns to the real export format.

```python
import pandas as pd

CONSEC_LIMIT = 5   # example consecutive reject alarm threshold

def analyze(path):
    df = pd.read_csv(path, parse_dates=["timestamp"]).sort_values("timestamp")
    total = len(df)
    nok = df[df["result"] == "NOK"]

    print(f"Total units       : {total}")
    print(f"Rejected units    : {len(nok)} ({100 * len(nok) / total:.2f}%)")

    print("\nRejects by reason:")
    for reason, n in nok["reason"].value_counts().items():
        print(f"  {reason:<20} {n:>5}  ({100 * n / total:.2f}% of all units)")

    # Longest run of consecutive NOK results
    is_nok = (df["result"] == "NOK").astype(int)
    run_id = (is_nok != is_nok.shift()).cumsum()
    runs = is_nok.groupby(run_id).agg(["first", "size"])
    nok_runs = runs[runs["first"] == 1]["size"]
    longest = int(nok_runs.max()) if len(nok_runs) else 0
    print(f"\nLongest consecutive NOK run: {longest}")
    if longest >= CONSEC_LIMIT:
        print("  -> Exceeds consecutive-reject limit: investigate the process")

    # Duplicate serials suggest a tracking or serialization problem
    dupes = df[df.duplicated("serial", keep=False)]
    print(f"\nDuplicate serial records: {len(dupes)}")

if __name__ == "__main__":
    analyze("label_verification_log.csv")
```

**Output**

```text
Total units       : 12000
Rejected units    : 96 (0.80%)

Rejects by reason:
  Code unreadable        41  (0.34% of all units)
  Label missing          33  (0.28% of all units)
  Label skewed           22  (0.18% of all units)

Longest consecutive NOK run: 7
  -> Exceeds consecutive-reject limit: investigate the process

Duplicate serial records: 0
```

The output is illustrative. A run of seven consecutive rejects suggests a systematic cause, such as a depleted label roll or a printer fault, not random defects.

### Illustration: Labeling Station Signal Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 360" width="880" height="360" role="img">
<title>Labeling Station Signal Flow (svg_diagram)</title>
<rect x="0" y="0" width="880" height="360" fill="#ffffff" />
<text x="440" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Labeling Station Signal Flow (svg_diagram)</text>
<rect x="20" y="60" width="180" height="50" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="110" y="90" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Product sensor + encoder</text>
<rect x="20" y="140" width="180" height="50" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="110" y="170" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Label gap / presence sensors</text>
<rect x="20" y="220" width="180" height="50" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="110" y="250" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Verification vision / scanner</text>
<rect x="20" y="295" width="180" height="45" rx="6" fill="#fdeaea" stroke="#c0392b" stroke-width="2" />
<text x="110" y="322" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#c0392b">Safety controller</text>
<rect x="340" y="110" width="200" height="130" rx="8" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="440" y="148" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1f3a6e">Labeler PLC</text>
<text x="440" y="172" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">State model, recipe,</text>
<text x="440" y="188" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">product tracking,</text>
<text x="440" y="204" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">reject logic</text>
<rect x="680" y="55" width="180" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="770" y="85" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">Label feed servo drive</text>
<rect x="680" y="125" width="180" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="770" y="155" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">Printer / marker</text>
<rect x="680" y="195" width="180" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="770" y="225" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">Reject gate / applicator</text>
<rect x="680" y="265" width="180" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="770" y="295" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">MES / line controller</text>
<line x1="200" y1="85" x2="338" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="200" y1="165" x2="338" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="200" y1="245" x2="338" y2="195" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="200" y1="317" x2="338" y2="225" stroke="#c0392b" stroke-width="2" marker-end="url(#pl)" />
<line x1="540" y1="140" x2="678" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="540" y1="160" x2="678" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="540" y1="190" x2="678" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="540" y1="215" x2="678" y2="285" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
</svg>

### Alarm Management and Diagnostics

| Practice | Description |
| --- | --- |
| Alarm classification | Distinguish faults that stop production from warnings (low label roll, low ink) |
| First-out logic | Show the primary cause of a stop, and suppress consequential alarms |
| Specific messages | State the location and a suggested action ("Label gap not detected, check roll and sensor") |
| Time stamps and event log | Support root-cause analysis and micro-stop analysis |
| Counter-based maintenance | Print head distance, cylinder cycles, knife cuts, and lubrication intervals |
| Remote diagnostics | Secured remote access with approvals, logging, and multi-factor authentication |

Micro-stops (brief stoppages of a few seconds) are a major hidden loss in packaging. Record each stop with a reason code (automatically where possible), and review the most frequent stops, not only the longest.

### Cybersecurity and Data Integrity

- Segment machine and line networks from the enterprise network, with managed firewalls or industrial DMZs, in accordance with site policy and standards such as IEC 62443.
- Treat **printers, vision systems, and label management servers** as networked assets that require patching and access control.
- Use role-based access for recipe changes, label template changes, and serialization settings.
- Disable unused services, change default credentials (common on delivered machines and peripherals), and control USB and engineering-laptop use.
- For regulated products, maintain **audit trails**, **time synchronization**, controlled backups, and validated change control.
- Back up PLC programs, drive parameters, printer and vision configurations, and robot programs to a controlled repository.

### Commissioning, Testing, and Validation

| Phase | Activities |
| --- | --- |
| Design review | Functional specification, I/O list, state model, interfaces, safety concept, serialization data flow |
| Offline testing | Simulated logic tests and communication tests with printers and vision systems |
| FAT | Machine function, safety verification, speed performance, dry runs and trial runs with real product and labels |
| Installation | Wiring, pneumatic and network checks, line integration |
| SAT | Handshakes with adjacent machines, line performance, integration with MES and serialization |
| Qualification (regulated products) | Installation, operational, and performance qualification (IQ/OQ/PQ), with protocols and traceable test evidence |
| Ramp-up | Speed increases, process capability studies |
| Handover | Documentation, backups, training, spare parts |

**Typical tests**

| Test | Expected result |
| --- | --- |
| Missing label detection | Label-out alarm and the product rejected |
| Wrong label template selected | Start blocked or product rejected by the verification |
| Camera disconnect during production | Products are rejected or the line stops, not passed |
| Printer failure | Alarm, no unlabeled products pass |
| Power loss mid-production | Safe state, tracking recovered or line cleared by procedure |
| E-stop | Safe state within the measured time, restart requires reset |
| Challenge sample (known bad label) | Detected and rejected, and the event is logged |
| Format change | Parameters applied, read-back confirmed, first article held |
| Serial exhaustion or network loss | Defined behavior (stop, or continue with buffer) without duplicate or missing serials |
| Rejected unit with serial | The serial is reported as not-commissioned |

### Best Practices

- **Fail safe on missing data:** no result, timeout, or unreadable code leads to a reject.
- **Standardize** the state model, equipment modules, HMI faceplates, and alarm structure across machines.
- **Trigger by position, not by time,** for synchronization-critical operations, and latch positions in hardware at high speeds.
- **Close the loop on labels:** verify what was printed and applied, not only what was sent.
- **Control label and recipe data:** templates and product data in a single, approved, version-controlled source.
- **Reconcile consumables** (label rolls and pre-printed packaging) to prevent mix-ups.
- **Design for recovery:** define the procedure after jams, stops, and power loss, with tracking resynchronization.
- **Separate safety** from standard logic, and re-validate after changes.
- **Measure what matters:** state times, reject reasons, micro-stops, and changeover durations.
- **Plan integration:** agree the handshake, data formats, and timing with line, MES, and serialization partners early in the project.
- **Control change** with version control, approvals, and regression testing.

### Common Pitfalls

- Treating the absence of a verification result as a pass.
- Triggering labels or inkjet coders by fixed time delays, which drift with speed changes.
- Sending label data without confirming the printer received and rendered it.
- Tracking that falls out of sync after jams or manual removals, so the wrong product is rejected.
- Weak changeover control that allows the wrong label, format part, or recipe.
- Ignoring leftover labels and packaging from the previous batch during line clearance.
- Counting a code as acceptable because it "scans," without grading its quality.
- Insufficient buffering between machines, causing excessive stops and poor line efficiency.
- Overloading the PLC scan with printer and MES messaging in the main task.
- Poor handling of serial number blocks, duplicates, and reject reporting in serialized lines.
- Failing to validate or re-validate after software, firmware, or template changes in regulated environments.
- Leaving default passwords and open remote access on printers, cameras, and delivered machines.

**Conclusion**

Packaging and labeling combine high-speed motion, precise synchronization, many device interfaces, and strong quality and regulatory demands. Dependable solutions use standardized state models and reusable equipment modules, position-based synchronization with servo and registration control, closed-loop verification of every label and code with fail-safe reject handling, and careful control of recipes, templates, and consumables. In regulated sectors, serialization, aggregation, audit trails, and validation add further rigor. Combined with certified safety functions, robust recovery and tracking logic, secure data exchange, and measured performance (OEE, changeover time, micro-stops), these practices produce lines that are accurate, traceable, and efficient across the product lifecycle.

**Related Topics**

- PackML state model implementation and tag structures
- Motion control for packaging: electronic gearing, cams, and registration control
- Machine vision for label, code, and fill-level inspection
- Barcode and 2D code grading (ISO/IEC 15415, ISO/IEC 15416) and GS1 standards
- Serialization and track-and-trace systems, including aggregation
- Print-and-apply and inkjet/laser coding integration
- Filling and dosing control, including checkweigher feedback trim
- Robotic case packing and palletizing
- Format changeover and recipe management
- Line control, buffering, and line efficiency analysis
- OEE measurement and micro-stop analysis
- Machine safety for packaging machinery (ISO 12100, ISO 13849-1, IEC 62061)
- OPC UA for Machinery and packaging companion specifications
- Validation (IQ/OQ/PQ) and electronic records for regulated packaging lines
- Cybersecurity for packaging lines and peripheral devices