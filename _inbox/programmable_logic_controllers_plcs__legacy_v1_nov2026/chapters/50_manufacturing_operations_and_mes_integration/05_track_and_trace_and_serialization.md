## Track and Trace and Serialization


### Introduction

**Serialization** assigns a unique identifier to an individual saleable unit (a pack, a part, a device), usually as a product code plus a serial number. **Aggregation** records the parent-child relationships between units and the containers that hold them (items in a case, cases on a pallet). **Track and trace** uses those identifiers and relationships to record where a unit has been (tracking) and to reconstruct its history, origin, and contents on demand (tracing). **Genealogy** is the related discrete-manufacturing practice of linking a finished unit to the component lots, process data, and stations that produced it.

Programmable Logic Controllers (PLCs) sit at the physical edge of this chain. They detect products, time the print and inspection triggers, track each unit's identity and inspection result along the conveyor, operate rejectors, count units, and report states and counts upward. They do not usually generate serial numbers, hold the master data, or talk to regulators. That work belongs to line controllers, site servers, and enterprise repositories.

**Key Points**

- Serialization gives each unit an identity, aggregation gives it a place in the packaging hierarchy, and track and trace gives it a history.
- The PLC's central job is deterministic product tracking: matching every physical unit to its inspection result at the rejector, and failing safe when the match is uncertain.
- Principle for reject logic: a unit is released only when it is positively proven good. "Pending", "no read", "duplicate", and "unknown" all mean reject.
- Serial numbers are consumable, single-use data. A serial that was sent to a printer but not committed as good is voided, never reused.
- Standards (GS1 identifiers, EPCIS events) make data exchangeable between manufacturers, distributors, dispensers, and authorities.
- Regulations and schedules change. Verify current requirements for each market before committing to a design.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| GTIN | Global Trade Item Number, identifies a product type (not an individual unit) |
| Serial number | Value that makes one unit unique within its GTIN |
| SGTIN | Serialized GTIN: GTIN plus serial number, identifying one trade item |
| SSCC | Serial Shipping Container Code, an 18-digit identifier for a logistic unit such as a pallet or shipping case |
| Lot / batch | Group of units made under the same conditions |
| Commissioning | Declaring a serial number as active and associated with a real, finished unit |
| Decommissioning | Declaring a serial number as no longer active (dispensed, destroyed, sampled, exported) |
| Aggregation | Recording which child identifiers are inside which parent identifier |
| Dis-aggregation | Removing child-parent links (for rework or repacking) |
| Verification | Checking that an identifier is valid and in the expected state |
| Reconciliation | Proving that issued serials equal used plus voided plus returned serials |
| EPCIS | Electronic Product Code Information Services, a GS1 standard for exchanging event data |
| Data carrier | The physical code (2D barcode, linear barcode, RFID tag, direct part mark) that holds the identifier |
| Genealogy | Forward and backward linkage between finished units and their components or process records |

---

### Drivers and Regulatory Landscape

| Sector | Typical driver | Granularity |
| --- | --- | --- |
| Pharmaceuticals | Anti-counterfeiting, recall precision, supply chain security laws | Unit-level serial plus aggregation |
| Medical devices | Unique Device Identification (UDI) rules | Device identifier plus production identifiers |
| Food and beverage | Lot traceability, recalls, food safety rules | Mostly lot-level, increasingly unit or case level |
| Automotive and aerospace | Safety-critical component history, warranty, recall scoping | Serial or lot genealogy per part |
| Electronics | Warranty, counterfeit prevention, repair tracking | Serial genealogy |
| Tobacco, spirits, batteries | Tax stamps, anti-diversion, product passport rules | Unit or pack level |

**Pharmaceutical examples**

- **United States (DSCSA):** The Drug Supply Chain Security Act enhanced drug distribution security requirements call for interoperable, electronic, package-level product tracing, including the supporting systems and processes. The staggered implementation was intended to culminate in a November 27, 2023 effective date for these requirements, and FDA has since issued exemptions for certain trading partners. On August 6, 2026, FDA extended the small-dispenser exemption from November 27, 2026 to November 27, 2027, mainly covering electronic exchange of transaction data at package level using interoperable systems (EPCIS). Some earlier articles still show the 2026 date, so confirm against FDA's current exemption notices. [Drug Supply Chain Security Act Exemptions +2](https://nabp.pharmacy/wp-content/uploads/2024/06/Drug-Supply-Chain-Security-Act-Exemptions.pdf)
- **European Union (Falsified Medicines Directive and Delegated Regulation 2016/161):** Prescription packs carry a unique identifier (product code, randomized serial number, batch, expiry) in a 2D Data Matrix, plus an anti-tampering device. Manufacturers upload serial data to a central repository system, and packs are verified (and decommissioned) at dispensing. The regulation requires the probability of guessing a serial number to be negligible and below one in ten thousand. Verify the current text before designing serial-number generation.
- **Other markets:** Several countries operate national central-repository or reporting models with their own code formats and reporting events. Requirements and statuses change, so treat each market as a separate requirements set.

[Inference: A single packaging line serving multiple markets typically needs per-market code content, per-market reporting, and per-market print templates, selected by batch or order data.]

---

### Identification Standards

#### GS1 Application Identifiers

A GS1 element string is a sequence of Application Identifiers (AIs), each followed by its data. Fixed-length AIs need no separator. Variable-length AIs are terminated by the FNC1 separator (ASCII group separator, `0x1D`) unless they are last in the string.

| AI | Content | Format |
| --- | --- | --- |
| 00 | SSCC | 18 digits, fixed |
| 01 | GTIN | 14 digits, fixed |
| 10 | Batch or lot | Up to 20 alphanumeric, variable |
| 11 | Production date | YYMMDD |
| 17 | Expiration date | YYMMDD (a day value of 00 denotes the month end by convention) |
| 21 | Serial number | Up to 20 alphanumeric, variable |

Human-readable form: `(01)10614141000415(17)271130(10)LOT123(21)SN000001`

#### GTIN Check Digit

The GS1 modulo-10 check digit is computed over the data digits, with weight 3 on the rightmost data digit and alternating weights 1 and 3 moving left:

$$CD = (10 - (S \bmod 10)) \bmod 10, \qquad S = \sum_{i} w_i d_i$$

**Example**

For the 13 data digits `1061414100041`, the weighted sum is $S = 55$, so $CD = (10 - 5) \bmod 10 = 5$.

**Output**

The complete GTIN-14 is `10614141000415`.

The same algorithm is used for the SSCC (17 data digits plus a check digit).

#### Parsing and Validating an Element String

**Example**

```python
GS = "\x1d"                      # FNC1 separator in decoded data
FIXED = {"00": 18, "01": 14, "11": 6, "17": 6}
VARIABLE = {"10": 20, "21": 20}  # maximum lengths

def check_digit(body: str) -> int:
    total = 0
    for i, ch in enumerate(reversed(body)):
        total += int(ch) * (3 if i % 2 == 0 else 1)
    return (10 - total % 10) % 10

def parse_gs1(data: str) -> dict:
    out, i = {}, 0
    while i < len(data):
        ai, i = data[i:i + 2], i + 2
        if ai in FIXED:
            n = FIXED[ai]
            out[ai] = data[i:i + n]
            i += n
        elif ai in VARIABLE:
            end = data.find(GS, i)
            if end == -1:
                end = len(data)
            value = data[i:end]
            if len(value) > VARIABLE[ai]:
                raise ValueError(f"AI {ai} too long")
            out[ai] = value
            i = end + 1              # skip the separator
        else:
            raise ValueError(f"Unsupported AI {ai}")
    gtin = out.get("01")
    if gtin and check_digit(gtin[:-1]) != int(gtin[-1]):
        raise ValueError("GTIN check digit mismatch")
    return out

raw = "01" + "10614141000415" + "17" + "271130" + "10" + "LOT123" + GS + "21" + "SN000001"
print(parse_gs1(raw))
```

**Output**

```plaintext
{'01': '10614141000415', '17': '271130', '10': 'LOT123', '21': 'SN000001'}
```

#### EPC Pure Identity URNs

EPCIS events usually express identifiers as URNs derived from the GS1 keys:

- SGTIN: `urn:epc:id:sgtin:0614141.100041.SN000001` (company prefix, then item reference with the indicator digit prepended, then serial)
- SSCC: `urn:epc:id:sscc:0614141.1234567890` (company prefix, then extension digit plus serial reference; the check digit is omitted)

GS1 Digital Link expresses the same identifiers as web URIs, for example `https://id.gs1.org/01/10614141000415/10/LOT123/21/SN000001`, which suits QR Codes that serve both machines and consumers.

#### Data Carriers

| Carrier | Standard reference | Typical use |
| --- | --- | --- |
| GS1 DataMatrix (ECC 200) | ISO/IEC 16022 | Item-level pharma and device packs |
| GS1-128 linear barcode | ISO/IEC 15417 | Logistic labels (cases, pallets, SSCC) |
| QR Code (GS1 mode / Digital Link) | ISO/IEC 18004 | Consumer-facing and web-linked codes |
| UHF RFID (EPC Gen2) | ISO/IEC 18000-63 | Cases, pallets, returnable assets |
| Direct part mark (laser etch, dot peen) | Quality grading per ISO/IEC 29158 | Metal and plastic components |

#### Marking Technologies

| Technology | Strengths | Limitations |
| --- | --- | --- |
| Thermal inkjet (TIJ) | High-resolution 2D codes, easy cartridges | Substrate-dependent adhesion and drying |
| Continuous inkjet (CIJ) | Fast, many substrates | Fluid maintenance, lower resolution |
| Laser coding | Permanent, no consumables | Substrate must react; fume extraction |
| Thermal transfer overprint (TTO) | Good on film and labels | Ribbon changes |
| Label print-and-apply | Case and pallet labels | Applicator reliability and label stock supply |
| Laser etch or dot peen | Permanent marks on parts | Surface and contrast challenges |

---

### Serial Number Management

#### Sources and Allocation

Serial numbers may be generated by the manufacturer, a contract partner, or a track-and-trace platform. They flow in blocks from the enterprise repository, to the site, to the line, so that a line can keep running if upstream connectivity is lost.

| Concern | Typical practice |
| --- | --- |
| Uniqueness | Unique per GTIN (and often globally unique per company) |
| Randomization | Non-sequential generation where guessing must be hard |
| Block sizing | Enough for the longest batch plus a margin, with a low-watermark alert |
| Line-side buffer | Serial block held on the line controller so printing survives network loss |
| Unused serials | Returned or retired according to written policy, never silently reissued |
| Failed prints | Marked void, never reused |
| Lifecycle record | Every state change logged with a UTC timestamp and a user or system identity |

#### Collision and Guessing Probability

If $n$ serials are drawn at random from a space of $N$ possible values, the probability of at least one collision is approximately:

$$p_{collision} \approx 1 - e^{-n^2/(2N)}$$

The probability that a randomly guessed serial matches one of the $n$ issued serials for a GTIN is:

$$p_{guess} = \frac{n}{N}$$

**Example**

Take $N = 10^{12}$ and $n = 10^6$.

- $p_{collision} \approx 1 - e^{-0.5} \approx 0.39$
- $p_{guess} = 10^6 / 10^{12} = 10^{-6}$

**Output**

The guess probability is very low, but naive random generation without a uniqueness check would collide about 39% of the time. Generators therefore draw from a managed pool, or check each candidate against the issued set.

---

### System Architecture

Serialization systems are commonly described with five levels. These differ from the ISA-95 (IEC 62264) functional hierarchy, which defines enterprise and control levels 0 to 4. Rough equivalence: serialization Levels 1 and 2 map to ISA-95 Levels 1 and 2, serialization Level 3 to ISA-95 Level 3 (manufacturing operations), and serialization Level 4 to ISA-95 Level 4 (business planning, ERP).

| Level | System | Main responsibilities |
| --- | --- | --- |
| 1 | Line equipment (PLC, printer, camera, rejector, sensors) | Detect, print, inspect, track, reject, count |
| 2 | Line controller or line server | Hold serial block, build print content, collect vision results, manage aggregation, generate line reports |
| 3 | Site server | Batch data, serial block distribution, site-wide reconciliation, event buffering, reporting to Level 4 |
| 4 | Enterprise repository / ERP integration | Serial generation, master data, trading-partner events, regulatory submissions |
| 5 | External parties | Trading partners, authorities, national repositories |

```mermaid
flowchart TD
    L5["Level 5 Trading Partners and Regulatory Hubs"]
    L4["Level 4 Enterprise Serialization Repository and ERP"]
    L3["Level 3 Site Server with serial blocks and event buffer"]
    L2["Level 2 Line Controller with print data and vision results"]
    L1["Level 1 PLC Printer Camera Rejector Sensors"]
    L5 <-->|EPCIS events and verification requests| L4
    L4 <-->|Serial requests master and batch data| L3
    L3 <-->|Serial blocks batch start and reports| L2
    L2 <-->|Print data vision results and states| L1
```

**Key Points**

- Keep serial lists and business rules out of the PLC. The PLC holds a short tracking buffer and the current machine state.
- Communication between Levels 1 and 2 typically uses industrial Ethernet I/O, OPC UA, or vendor-specific TCP sockets. Between Levels 2 and 3 and above, web services, message queues, and OPC UA are common. Exact choices vary by vendor.
- Every level should buffer events locally and forward them when connectivity returns.

---

### Packaging Line Layout

```mermaid
flowchart LR
    A[Infeed] --> B[Print Station]
    B --> C[Verification Camera]
    C --> D[Reject Gate]
    D --> E[Case Packer]
    E --> F[Aggregation Camera or Scanner]
    F --> G[Case Label Print and Apply]
    G --> H[Case Label Verify]
    H --> I[Palletizer]
    I --> J[Pallet Label and Verify]
    D -.->|Rejected packs| R[Reject Bin with Confirm Sensor]
    F -.->|Aggregation mismatch| R2[Case Reject or Rework]
```

Camera and rejector positions are separated by a physical distance. During the time a pack travels that distance, the PLC must remember what the camera decided for that specific pack.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 410" width="780" height="410" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Packaging Hierarchy and Aggregation (svg_diagram)</title>
<rect x="0" y="0" width="780" height="410" fill="#ffffff" stroke="#999999" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#111111">Packaging Hierarchy and Aggregation (svg_diagram)</text>
<rect x="282" y="50" width="200" height="54" rx="6" fill="#fde0d2" stroke="#444444" />
<text x="382" y="73" font-size="13" font-weight="bold" fill="#111111" text-anchor="middle">Pallet</text>
<text x="382" y="92" font-size="11" fill="#111111" text-anchor="middle">SSCC (AI 00)</text>
<rect x="95" y="160" width="200" height="54" rx="6" fill="#fff2cc" stroke="#444444" />
<text x="195" y="183" font-size="13" font-weight="bold" fill="#111111" text-anchor="middle">Case A</text>
<text x="195" y="202" font-size="11" fill="#111111" text-anchor="middle">SSCC or case SGTIN</text>
<rect x="470" y="160" width="200" height="54" rx="6" fill="#fff2cc" stroke="#444444" />
<text x="570" y="183" font-size="13" font-weight="bold" fill="#111111" text-anchor="middle">Case B</text>
<text x="570" y="202" font-size="11" fill="#111111" text-anchor="middle">SSCC or case SGTIN</text>
<line x1="382" y1="104" x2="195" y2="160" stroke="#333333" stroke-width="2" />
<line x1="382" y1="104" x2="570" y2="160" stroke="#333333" stroke-width="2" />
<line x1="195" y1="214" x2="80" y2="290" stroke="#333333" stroke-width="2" />
<line x1="195" y1="214" x2="195" y2="290" stroke="#333333" stroke-width="2" />
<line x1="195" y1="214" x2="310" y2="290" stroke="#333333" stroke-width="2" />
<line x1="570" y1="214" x2="455" y2="290" stroke="#333333" stroke-width="2" />
<line x1="570" y1="214" x2="570" y2="290" stroke="#333333" stroke-width="2" />
<line x1="570" y1="214" x2="685" y2="290" stroke="#333333" stroke-width="2" />
<rect x="30" y="290" width="100" height="50" rx="6" fill="#dbe9ff" stroke="#444444" />
<text x="80" y="311" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">Pack</text>
<text x="80" y="328" font-size="10" fill="#111111" text-anchor="middle">SGTIN</text>
<rect x="145" y="290" width="100" height="50" rx="6" fill="#dbe9ff" stroke="#444444" />
<text x="195" y="311" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">Pack</text>
<text x="195" y="328" font-size="10" fill="#111111" text-anchor="middle">SGTIN</text>
<rect x="260" y="290" width="100" height="50" rx="6" fill="#dbe9ff" stroke="#444444" />
<text x="310" y="311" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">Pack</text>
<text x="310" y="328" font-size="10" fill="#111111" text-anchor="middle">SGTIN</text>
<rect x="405" y="290" width="100" height="50" rx="6" fill="#dbe9ff" stroke="#444444" />
<text x="455" y="311" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">Pack</text>
<text x="455" y="328" font-size="10" fill="#111111" text-anchor="middle">SGTIN</text>
<rect x="520" y="290" width="100" height="50" rx="6" fill="#dbe9ff" stroke="#444444" />
<text x="570" y="311" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">Pack</text>
<text x="570" y="328" font-size="10" fill="#111111" text-anchor="middle">SGTIN</text>
<rect x="635" y="290" width="100" height="50" rx="6" fill="#dbe9ff" stroke="#444444" />
<text x="685" y="311" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">Pack</text>
<text x="685" y="328" font-size="10" fill="#111111" text-anchor="middle">SGTIN</text>

<text x="30" y="366" font-size="11" fill="`#333333`">Each line is a recorded parent-child link. Scanning every child as it enters a case builds the links.</text>

<text x="30" y="384" font-size="11" fill="`#333333`">A case or pallet moved, opened, or repacked requires dis-aggregation and new links.</text>

</svg>

---

### PLC Responsibilities

| Function | PLC role | Typically handled elsewhere |
| --- | --- | --- |
| Product detection and counting | Sensors, encoder, counters | Line controller totals |
| Print trigger timing | Trigger printer when a product is in position; check printer ready and fault | Print content, serial supply |
| Inspection trigger timing | Trigger camera with a sequence number | Decoding, grading, duplicate check |
| Product tracking | Hold per-product result in a shift register or ring buffer | N/A |
| Reject control | Fire rejector; confirm ejection; fail safe | Reject statistics and reasons |
| Aggregation counting | Count packs per case, enforce case-complete signal | Parent-child record creation |
| Machine state | Report state (for example PackML-style states) with timestamps | OEE, batch records |
| Safety and interlocks | Guards, e-stops, reject-bin-full interlock | N/A |
| Batch gating | Prevent run start unless batch data, recipe, and line-clearance status are valid | Master data and approvals |
| Free-running counters | Provide monotonic good and reject counts | Per-batch deltas |
| Diagnostics | Alarms with reason codes | Alarm history, reports |

The PLC should never be the only place a business-critical record exists. Anything the PLC reports must be reconstructable from counters, sequence numbers, and event logs held at Level 2 or above.

---

### Timing and Tracking Calculations

Let $v$ be conveyor speed, $d$ the distance from camera to rejector, $p$ the pack pitch (center to center), and $r$ the throughput in packs per second.

$$v = r \cdot p, \qquad t_{delay} = \frac{d}{v}, \qquad N_{inflight} = \frac{d}{p}$$



$$t_{budget} = t_{delay} - t_{actuator} - t_{scan} - t_{margin}$$

where $t_{budget}$ is the time available for image acquisition, decode, network transfer, and result delivery.

**Example**

A line runs at 300 packs/min ($r = 5$ packs/s) with 60 mm pitch. The camera is 450 mm upstream of the rejector. The rejector needs 30 ms to act, and the PLC scan time is 10 ms.

- $v = 5 \times 60 = 300$ mm/s
- $t_{delay} = 450 / 300 = 1.5$ s
- $N_{inflight} = 450 / 60 = 7.5$ packs, so up to 8 packs are between the two points
- $t_{budget} = 1.5 - 0.030 - 0.010 = 1.46$ s before any safety margin
- With an encoder at 10 counts/mm, the distance equals 4,500 counts
- Pitch time $= 1/5 = 200$ ms, so a rejector firing for consecutive packs must complete a cycle inside 200 ms

**Output**

The tracking buffer must hold at least 8 packs. A ring buffer of 16 or more slots gives margin for speed variation and gaps. The vision system has roughly 1.4 s to deliver its result, less any margin the validation plan requires.

Distance-based tracking (encoder counts) stays correct when the line speeds up, slows down, or stops. Time-based delays do not.

---

### Reject Tracking in the PLC

The following IEC 61131-3 Structured Text sketch implements a sequence-numbered ring buffer. Each product receives a sequence number at the camera trigger. The result arrives later, echoing that number. At the rejector, the product with the same ordinal is checked, and anything not positively good is ejected. Data types, edge-detection blocks, and conversion function names vary by platform, so verify against your controller's documentation.

**Example**

```iecst
TYPE ST_PackSlot :
STRUCT
    Seq    : UDINT;    // sequence number assigned at the camera trigger
    Result : USINT;    // 0=pending, 1=good, 2=print/verify fail, 3=no read, 4=duplicate
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_RejectTracker
VAR_INPUT
    CamTrigSensor  : BOOL;    // one pulse per product at the camera position
    CamResultValid : BOOL;    // result available (level signal held until acknowledged)
    CamResultSeq   : UDINT;   // sequence number echoed by the vision system
    CamResultCode  : USINT;   // 1=good, 2=fail, 3=no read, 4=duplicate
    RejSensor      : BOOL;    // one pulse per product arriving at the rejector
    RejectorReady  : BOOL;    // air OK, bin not full, guards closed
    RejectConfirm  : BOOL;    // detects a pack arriving in the reject chute
    ResetFault     : BOOL;    // operator action after line clearance
END_VAR
VAR_OUTPUT
    CamResultAck   : BOOL;
    RejectCmd      : BOOL;
    Fault          : BOOL;    // latched: stop the line
    CamSeq         : UDINT;   // products seen at camera (free-running)
    RejSeq         : UDINT;   // products seen at rejector (free-running)
    StaleResults   : UDINT;   // diagnostic counter
END_VAR
VAR
    Slots          : ARRAY[0..127] OF ST_PackSlot;
    trigCam, trigRej, trigConf : R_TRIG;
    rejectPulse    : TP;
    confirmTmr     : TON;
    idx            : INT;
    mustReject     : BOOL;
    Commanded      : UDINT;
    Confirmed      : UDINT;
END_VAR

// 1. Camera trigger: assign sequence number and mark pending
trigCam(CLK := CamTrigSensor);
IF trigCam.Q THEN
    CamSeq := CamSeq + 1;
    idx := UDINT_TO_INT(CamSeq MOD 128);
    Slots[idx].Seq    := CamSeq;
    Slots[idx].Result := 0;
END_IF;

// 2. Store vision result against the echoed sequence number
IF CamResultValid AND NOT CamResultAck THEN
    idx := UDINT_TO_INT(CamResultSeq MOD 128);
    IF Slots[idx].Seq = CamResultSeq THEN
        Slots[idx].Result := CamResultCode;
    ELSE
        StaleResults := StaleResults + 1;     // late or unknown result
    END_IF;
    CamResultAck := TRUE;
ELSIF NOT CamResultValid THEN
    CamResultAck := FALSE;
END_IF;

// 3. Rejector: eject unless positively good
trigRej(CLK := RejSensor);
IF trigRej.Q THEN
    RejSeq := RejSeq + 1;
    idx := UDINT_TO_INT(RejSeq MOD 128);
    IF RejSeq > CamSeq THEN
        Fault := TRUE;                         // tracking lost synchronization
        mustReject := TRUE;
    ELSIF Slots[idx].Seq <> RejSeq THEN
        Fault := TRUE;                         // slot overwritten or missing
        mustReject := TRUE;
    ELSE
        mustReject := (Slots[idx].Result <> 1);  // pending, fail, no read, duplicate
    END_IF;
    IF mustReject THEN
        IF RejectorReady THEN
            Commanded := Commanded + 1;
        ELSE
            Fault := TRUE;                     // cannot eject a bad pack
        END_IF;
    END_IF;
END_IF;

rejectPulse(IN := trigRej.Q AND mustReject AND RejectorReady, PT := T#40ms);
RejectCmd := rejectPulse.Q;

// 4. Confirm that every commanded reject reached the chute
trigConf(CLK := RejectConfirm);
IF trigConf.Q THEN
    Confirmed := Confirmed + 1;
END_IF;
confirmTmr(IN := (Commanded <> Confirmed), PT := T#500ms);
IF confirmTmr.Q THEN
    Fault := TRUE;                             // a bad pack may have passed
END_IF;

// 5. Reset only after the operator performs line clearance
IF ResetFault AND NOT RejectCmd THEN
    Fault := FALSE;
    Commanded := 0;
    Confirmed := 0;
END_IF;
```

**Key Points**

- Rejecting on "not proven good" covers pending results, camera timeouts, and lost packets in one rule.
- The sequence echo from the vision system prevents a late result from being applied to the wrong product.
- A rejector confirmation sensor closes the loop. Without it, a jammed or weak rejector silently lets bad packs through.
- Production use also needs speed-dependent timing, a defined behavior for products removed manually between camera and rejector, buffer sizing analysis, and handling of back-to-back rejects. [Inference: the 500 ms confirmation window and 40 ms pulse are placeholders that must be derived from the actual mechanics and validated.]
- Place the reject-sensor upstream of the rejector by the actuator lead distance, or use an encoder-based delayed output so the pusher acts when the pack is in front of it.

---

### Printer and Vision Integration

#### Print Station

| Step | Description |
| --- | --- |
| Template selection | Batch data (GTIN, lot, expiry, market) selects the print template |
| Serial delivery | Line controller supplies the next serial, or a list, to the printer |
| Trigger | PLC (or product sensor wired to the printer) triggers one print per pack |
| Ready/fault handshake | PLC prevents conveyor motion or flags a stop when the printer faults |
| Print verification | Downstream camera decodes and grades the printed code |
| Serial accounting | Each serial sent to the printer is tracked as printed, verified, or void |

#### Vision and Grading

The verification camera decodes the code and compares it to the expected content (GTIN, lot, expiry, serial) and checks print quality. For 2D symbols, ISO/IEC 15415 defines grading on a 4 (A) to 0 (F) scale. Acceptance thresholds are set per product, customer, and market specification.

| Rejection reason | Typical cause | Action |
| --- | --- | --- |
| No read | Smeared print, missing code, bad lighting | Reject; investigate printer and optics |
| Content mismatch | Wrong template, wrong lot or expiry | Stop line, investigate, quarantine suspect packs |
| Low grade | Ink density, substrate, focus | Reject; adjust the printer |
| Duplicate serial | Printer replay, double read, software fault | Reject; stop and investigate |
| Wrong GTIN | Product mix-up at infeed | Stop; line clearance |

#### Interface Handshake Points (PLC to Line Controller)

| Signal | Direction | Purpose |
| --- | --- | --- |
| Batch ready / approved | Line controller to PLC | Permit start only when batch data is loaded and approved |
| Printer ready, printer fault | Printer to PLC | Gate production and raise alarms |
| Camera trigger with sequence number | PLC to camera or line controller | Tie result to the physical pack |
| Result with sequence echo | Line controller to PLC | Release or reject decision |
| Reject confirmed counter | PLC to line controller | Reconciliation |
| Heartbeat | Both | Detect a stalled partner |
| Free-running good and reject counters | PLC to line controller | Per-batch deltas without reset races |

---

### Aggregation

#### Methods

| Method | Description | Notes |
| --- | --- | --- |
| Inline automatic | Camera or scanner reads each child as it enters the case; PLC reports the count | Highest throughput and reliability |
| Layer or tunnel scan | Scanner reads codes of a full layer or a whole pallet | Needs good code visibility |
| Handheld scan | Operator scans children and parent | Used for low volume and rework; higher error risk |
| RFID | Reader array reads tags on cases or pallets | Subject to metal, liquid, and multi-read interference |

#### Rules

- **Count check:** the number of children read must equal the expected case quantity. Partial cases are only allowed through a defined partial-case procedure.
- **Child validity:** every child must be a commissioned, unique, in-batch serial that has not been aggregated elsewhere.
- **Single parent:** a child may have only one active parent at a time.
- **Parent label:** the case or pallet label is printed and verified only after the aggregation record is complete, so the parent identifier is never applied to an incomplete case.
- **Mismatch handling:** a case that fails the count or validity check is diverted to a rework or reject station.
- **Rework:** opening a case requires dis-aggregation, recording of children, and a new aggregation record. Any child that cannot be read or is damaged is voided or decommissioned per procedure.

**Key Points**

- The PLC provides the physical evidence (counts, triggers, reject status). The line controller builds and stores the parent-child records.
- Aggregation errors are propagated errors: one wrong case record can mislead a recall scope. Case-level checks must be strict.

---

### Serial Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Available
    Available --> Allocated : Block assigned to line
    Allocated --> Returned : Unused serials returned
    Allocated --> Printed : Sent to printer and printed
    Printed --> Void : Print fault or verification failure
    Printed --> Verified : Read and graded OK
    Verified --> Commissioned : Reported as active
    Commissioned --> Aggregated : Packed into parent
    Aggregated --> Commissioned : Dis-aggregated for rework
    Aggregated --> Shipped : Shipping event
    Commissioned --> Sampled : Removed for QA sample
    Shipped --> Decommissioned : Dispensed or destroyed
    Void --> [*]
    Returned --> [*]
    Sampled --> [*]
    Decommissioned --> [*]
```

State names and exact transitions differ by system and regulation. The point is that every serial moves through recorded states, and no state change is silent.

---

### Batch Start, Changeover, and Reconciliation

#### Batch Start Gating

The PLC should permit production only when all of these are true:

- Recipe and batch data loaded and approved by an authorized role
- Line clearance confirmed (no packs, labels, or cartons from the previous batch)
- Printer template loaded and a test print verified against batch data (GTIN, lot, expiry)
- Camera program loaded and verified, with a known-bad test pack correctly rejected
- Serial block available above the required minimum
- Rejector ready and confirmation sensor healthy
- Communication to the line controller healthy (heartbeat)

#### Line Clearance

Mix-ups between batches are among the most serious errors in packaging. Line clearance is a documented physical inspection, and the PLC should enforce that no run starts until a clearance flag has been set by an authorized user. Changeover also resets or checks tracking buffers.

#### Reconciliation

For each batch, serials issued to the line must be fully accounted for:

$$S_{alloc} = S_{comm} + S_{void} + S_{ret}$$

and, on the product side:

$$N_{printed} = N_{good} + N_{rejected} + N_{sample} + N_{scrap}$$

**Example**

A line is allocated 100,000 serials. It prints 99,000 packs.

- Good packs sent to cases: 98,210
- Rejected packs (no read, duplicate, low grade): 640
- QA samples removed: 150
- Scrap: 0
- Check: $98{,}210 + 640 + 150 + 0 = 99{,}000$ ✓
- Commissioned serials: $98{,}210 + 150 = 98{,}360$ (samples were commissioned, then removed)
- Void: 640
- Returned unused: 1,000
- Check: $98{,}360 + 640 + 1{,}000 = 100{,}000$ ✓

**Output**

Both equations balance, so the batch is reconciled. Yield is $98{,}210 / 99{,}000 \approx 99.20\%$ and the reject rate is $640 / 99{,}000 \approx 0.65\%$. A nonzero variance blocks batch release until investigated.

---

### Event Data and EPCIS

EPCIS (a GS1 standard) defines how to record and exchange supply chain events. It answers *what* (identifiers), *when* (event time), *where* (read point and business location), and *why* (business step and disposition).

| Event type | Typical use |
| --- | --- |
| ObjectEvent | Commissioning, shipping, receiving, decommissioning of identified objects |
| AggregationEvent | Packing into or unpacking from a parent |
| TransactionEvent | Association of objects with a business transaction (order, delivery) |
| TransformationEvent | Inputs turned into outputs (manufacturing, relabeling) |
| AssociationEvent | Relationship between objects, such as asset to object (EPCIS 2.0) |

**Example**

Illustrative EPCIS 2.0 JSON-LD with a commissioning event and an aggregation event. Vocabulary forms, required fields, and namespaces vary by EPCIS and Core Business Vocabulary (CBV) version and by trading-partner profile, so validate against the schema and agreements in use.

```json
{
  "@context": [
    "https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"
  ],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-17T08:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "ObjectEvent",
        "eventID": "urn:uuid:5f1c8c0a-3f58-4c2a-9a7e-1b0f9f6a0001",
        "eventTime": "2026-11-17T07:58:12.250Z",
        "eventTimeZoneOffset": "+00:00",
        "epcList": [
          "urn:epc:id:sgtin:0614141.100041.SN000001",
          "urn:epc:id:sgtin:0614141.100041.SN000002"
        ],
        "action": "ADD",
        "bizStep": "urn:epcglobal:cbv:bizstep:commissioning",
        "disposition": "urn:epcglobal:cbv:disp:active",
        "readPoint": { "id": "urn:epc:id:sgln:0614141.07346.1234" },
        "bizLocation": { "id": "urn:epc:id:sgln:0614141.07346.0" },
        "ilmd": {
          "cbvmda:lotNumber": "LOT123",
          "cbvmda:itemExpirationDate": "2027-11-30"
        }
      },
      {
        "type": "AggregationEvent",
        "eventID": "urn:uuid:5f1c8c0a-3f58-4c2a-9a7e-1b0f9f6a0002",
        "eventTime": "2026-11-17T08:03:40.100Z",
        "eventTimeZoneOffset": "+00:00",
        "parentID": "urn:epc:id:sscc:0614141.1234567890",
        "childEPCs": [
          "urn:epc:id:sgtin:0614141.100041.SN000001",
          "urn:epc:id:sgtin:0614141.100041.SN000002"
        ],
        "action": "ADD",
        "bizStep": "urn:epcglobal:cbv:bizstep:packing",
        "readPoint": { "id": "urn:epc:id:sgln:0614141.07346.1240" },
        "bizLocation": { "id": "urn:epc:id:sgln:0614141.07346.0" }
      }
    ]
  }
}
```

**Key Points**

- Use a unique `eventID` so receivers can discard duplicates safely when a sender retries.
- Event times should be UTC (or carry an explicit offset), and controllers and servers should be clock-synchronized (for example via NTP).
- Events must be generated from committed records, not from transient PLC signals.
- Buffer events locally (store-and-forward) and send them in order of occurrence where the receiving system requires ordering.

---

### Data Model and Queries

An illustrative relational model for serial state and aggregation:

```sql
CREATE TABLE serial_item (
    gtin         CHAR(14)     NOT NULL,
    serial       VARCHAR(20)  NOT NULL,
    lot          VARCHAR(20)  NOT NULL,
    expiry_date  DATE         NOT NULL,
    state        VARCHAR(16)  NOT NULL,   -- ALLOCATED, PRINTED, VERIFIED, COMMISSIONED,
                                          -- AGGREGATED, SHIPPED, DECOMMISSIONED, VOID
    line_id      VARCHAR(16),
    state_utc    TIMESTAMP    NOT NULL,
    PRIMARY KEY (gtin, serial)
);

CREATE TABLE aggregation (
    parent_id    VARCHAR(60)  NOT NULL,   -- SSCC or SGTIN URN of the parent
    child_id     VARCHAR(60)  NOT NULL,
    packed_utc   TIMESTAMP    NOT NULL,
    active       BOOLEAN      NOT NULL DEFAULT TRUE,
    PRIMARY KEY (parent_id, child_id, packed_utc)
);

-- A child can have only one active parent (partial unique index, PostgreSQL syntax)
CREATE UNIQUE INDEX ux_one_active_parent ON aggregation (child_id) WHERE active;
```

**Example**

Expand a pallet into every case and pack it contains using a recursive query:

```sql
WITH RECURSIVE tree AS (
    SELECT parent_id, child_id, 1 AS depth
    FROM aggregation
    WHERE parent_id = 'urn:epc:id:sscc:0614141.1234567890' AND active
    UNION ALL
    SELECT a.parent_id, a.child_id, t.depth + 1
    FROM aggregation a
    JOIN tree t ON a.parent_id = t.child_id
    WHERE a.active
)
SELECT child_id, depth FROM tree ORDER BY depth, child_id;
```

**Output**

Rows at depth 1 are the cases on the pallet, and rows at depth 2 are the packs inside each case. This is how a recall scopes every unit on a pallet, or how a received pallet is verified against its expected contents. Recursive query syntax differs between database products.

---

### Track and Trace in Discrete Manufacturing

In discrete manufacturing, track and trace usually means station-by-station unit history and component genealogy rather than packaging hierarchy.

#### Typical Flow

```mermaid
sequenceDiagram
    participant UNIT as Unit at Station
    participant PLC
    participant MES
    UNIT->>PLC: Serial read by scanner or vision
    PLC->>MES: Request process permission for serial and station
    MES-->>PLC: Permitted or denied with reason
    PLC->>PLC: Run the process only if permitted
    PLC->>MES: Result data bound to serial such as torque or pressure
    MES-->>PLC: Acknowledge and next route step
```

#### Route Enforcement (Gating)

| Condition | PLC action |
| --- | --- |
| Unit did not pass the previous station | Do not process; divert to rework or hold |
| Unit already processed at this station | Block double processing (or require rework authorization) |
| Wrong product variant for the loaded recipe | Block and alarm |
| Serial unreadable | Divert to manual identification |
| MES unreachable | Follow the defined fallback: stop, or run in a controlled local mode with buffered records [Inference: allowed fallback depends on quality and regulatory requirements] |

The safe default when permission cannot be established is deny. A fallback mode that processes units without permission must be explicitly designed, authorized, and flagged in the records.

#### Component Genealogy

| Record | Content |
| --- | --- |
| Unit identity | Finished serial or lot |
| Component installation | Component lot or serial, station, time, operator |
| Process data | Measured values and pass/fail per operation |
| Equipment and tooling | Machine, program version, tool identifier |
| Nonconformance | Rejections, rework, dispositions |

```sql
CREATE TABLE component_install (
    unit_serial      VARCHAR(30) NOT NULL,
    station_id       VARCHAR(16) NOT NULL,
    component_lot    VARCHAR(30) NOT NULL,
    component_serial VARCHAR(30),
    installed_utc    TIMESTAMP   NOT NULL
);

-- Forward trace: which finished units contain a suspect component lot?
SELECT DISTINCT unit_serial FROM component_install WHERE component_lot = 'L-7731';

-- Backward trace: which component lots went into one unit?
SELECT station_id, component_lot, component_serial
FROM component_install WHERE unit_serial = 'ENG-000123' ORDER BY installed_utc;
```

#### Direct Part Marking

Parts that cannot carry labels use laser etching, dot peen, or similar marks. Mark quality is graded (for example per ISO/IEC 29158 for direct part marks), and a verifier or reader immediately after marking confirms that the code decodes and matches the expected serial before the part continues.

---

### Data Integrity and Validation

Regulated serialization systems are validated systems.

| Topic | Practice |
| --- | --- |
| Regulatory frameworks | US 21 CFR Part 11 (electronic records and signatures), EU GMP Annex 11 (computerized systems) |
| Validation approach | Risk-based computerized system validation following GAMP 5 concepts, with IQ/OQ/PQ or equivalent |
| Data integrity principles | ALCOA+ (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, available) |
| Audit trail | Who, what, when, and why for batch data changes, serial state changes, parameter changes, and overrides |
| Access control | Role-based permissions; separate duties for batch approval, line clearance, and override |
| Change control | Controlled changes to PLC code, recipes, camera programs, and interface definitions, with re-test |
| Time | Synchronized clocks; UTC storage |
| Electronic signatures | Typically implemented in Level 2/3 software, not in the PLC |

Verify applicable requirements with your quality organization and the current text of the regulations, since interpretation and enforcement differ by authority.

---

### Security and Resilience

- **Segmentation:** Follow IEC 62443 zones and conduits. Place the integration server and any external connectivity in a DMZ between plant and enterprise networks.
- **Least exposure:** External parties never connect to PLCs or printers. Outbound-initiated connections from the plant side reduce inbound firewall rules.
- **Authentication and encryption:** Use TLS and signed, encrypted OPC UA sessions. Remove default credentials from printers and cameras.
- **Serial protection:** Treat unissued serial blocks as sensitive. Limit who can export, view, or alter them.
- **Local serial buffer:** The line keeps a serial block long enough to ride through an outage, and the line controller queues events for later upload.
- **Idempotent retries:** Use unique event IDs and acknowledgment so that resends do not create duplicates.
- **Backup and recovery:** Serial state data and aggregation records must be backed up, with recovery procedures tested. Losing the aggregation database can make shipped products untraceable.
- **Failure behavior:** Define behavior for loss of the vision link, printer faults, serial pool exhaustion, and power loss. The default is to stop packaging or reject, not to continue unserialized.

---

### Testing and Commissioning

| Test | Method | Expected result |
| --- | --- | --- |
| Known-bad pack challenge | Feed a pack with a missing code, a wrong lot, a duplicate serial | Each is detected and ejected at the rejector |
| Reject confirmation | Disable the rejector air or block the chute | Fault raised within the configured time; line stops |
| Camera timeout | Delay or drop a vision result | Pack rejected as not proven good |
| Late result | Deliver a result after its pack has passed the rejector | Counted as stale; no wrong-pack release |
| Back-to-back rejects | Feed consecutive bad packs at full speed | Every bad pack ejected and confirmed |
| Speed range | Run at minimum, nominal, and maximum speed, with stops and restarts | Tracking remains synchronized |
| Manual removal | Remove a pack between camera and rejector | Synchronization fault or controlled recovery |
| Serial pool exhaustion | Reduce the pool below the minimum | Alarm, then controlled stop before unserialized packs are produced |
| Network loss | Disconnect Level 2 and Level 3 during a run | Line completes using local buffers; events upload later without loss or duplicates |
| Controller restart | Power-cycle the PLC | Tracking state is cleared safely; line clearance required before restart |
| Aggregation mismatch | Short-fill a case, duplicate a child, include an out-of-batch pack | Case diverted to rework |
| Batch changeover | Run two batches with different lot and expiry data | No cross-contamination of content; reconciliation per batch |
| Reconciliation | Compare PLC counters, line records, and enterprise records | Variance zero or explained |

Confirm timing-critical behavior on the real line, because simulators rarely reproduce mechanical delays, vibration, and lighting.

---

### Common Pitfalls

- Treating "no result yet" as acceptable and releasing the pack.
- Using time delays instead of encoder distance or product counting for reject tracking.
- No rejector confirmation sensor, so failed ejections go undetected.
- Resetting counters per batch, which loses counts when a reset coincides with a read.
- Reusing a serial after a failed print or a rework.
- Skipping line clearance or relying on operators to remember it.
- Sizing the serial block for the batch but not for the outage duration.
- Applying the parent label before aggregation is complete.
- Ignoring clock synchronization and daylight-saving effects in event times.
- Embedding market-specific code content in PLC logic rather than in master data and templates.
- Letting an integration retry create duplicate events or double aggregation.
- Testing only the nominal path and not the failure modes.

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Good packs rejected | Camera lighting, focus, or print density drift; threshold too tight | Review images, grade trends, and printer maintenance |
| Bad packs passing | Tracking desynchronized, buffer too small, rejector failure | Compare `CamSeq` and `RejSeq`, stale-result count, confirmation counters |
| Duplicate serial alarms | Printer replay, double trigger, software resend | Inspect printer logs and trigger wiring |
| Sequence mismatch faults | Product removed or added between camera and rejector, missed sensor pulse | Check sensors, guard doors, and manual interventions |
| Printing stops mid-batch | Serial block depleted, printer fault, communication loss | Check serial pool level and printer status |
| Reconciliation variance | Lost events, manual removal, unlogged samples, counter reset | Compare free-running counters and event sequence numbers |
| Case aggregation fails | Unreadable child, wrong case size, child already aggregated elsewhere | Review scan results and active-parent records |
| Events not accepted by partner | Schema or vocabulary mismatch, missing master data, bad GLN | Validate against the partner profile and master data |
| Wrong lot or expiry on pack | Wrong template, unapproved batch data | Review batch gating and template verification records |

---

### Best Practices Checklist

- Separate roles: PLC for physical tracking, line controller for serial and aggregation records, upper levels for generation and reporting.
- Reject unless positively proven good, and confirm every ejection.
- Track with sequence numbers and encoder distance, and size buffers from measured speed and geometry.
- Use free-running counters and compute per-batch deltas upstream.
- Never reuse a serial. Account for every serial as commissioned, void, or returned.
- Gate batch start on approved data, line clearance, verified templates, and a passed challenge test.
- Keep a local serial buffer and event queue, with idempotent retries and unique event IDs.
- Use GS1 identifiers and EPCIS for interoperable exchange, and validate against partner profiles.
- Synchronize clocks and store UTC.
- Maintain audit trails, role-based access, and change control under a validation framework.
- Run failure-mode tests (reject failure, network loss, serial exhaustion, restart) before production release.
- Re-verify regulatory requirements per market on a regular schedule.

---

**Conclusion**

Track and trace and serialization turn physical packs and parts into identified, accountable records. The PLC contributes what only the machine layer can provide: reliable detection, deterministic tracking of each unit from inspection to rejector, safe rejection, and trustworthy counts and events. Upper layers supply serial numbers, aggregation records, reconciliation, and external reporting. Success depends on fail-safe reject logic, single-use serial management, strict batch gating and line clearance, idempotent buffered data exchange using GS1 and EPCIS, and validated, auditable systems. Regulatory scope and deadlines change, so confirm current requirements for each market, and verify PLC, vision, and printer behavior against your specific products and versions.

**Related Topics**

- GS1 General Specifications, GTIN and SSCC allocation, and Digital Link
- EPCIS 2.0 and the Core Business Vocabulary (CBV)
- DSCSA, EU FMD, and other national serialization regimes
- Vision inspection and barcode quality grading (ISO/IEC 15415, ISO/IEC 29158)
- Inkjet, laser, and label print-and-apply integration
- RFID (UHF Gen2) tunnel and portal reading
- Aggregation workflows, rework, and partial-case handling
- Batch records, electronic batch release, and line clearance
- Genealogy, as-built records, and recall scoping
- Computerized system validation (GAMP 5, 21 CFR Part 11, EU Annex 11)
- OEE and downtime reporting on serialized lines
- Industrial cybersecurity (IEC 62443) for serialization networks
- ERP and MES integration for serial pools, shipping, and goods movements