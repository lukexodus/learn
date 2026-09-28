## Barcode, RFID, and Automatic Identification


Automatic identification and data capture (AIDC, often shortened to Auto-ID) is the family of technologies that let a system identify items, locations, containers, and people, and capture the associated data, without manual keying. Barcodes, RFID, and related methods (optical character recognition, voice, vision, and biometrics) replace typed entry with machine-read identifiers. In an MRP/ERP environment, AIDC is the primary mechanism for making inventory transactions accurate at the point of execution: it ties the physical object to the system record, validates the transaction as it happens, and removes the transcription errors that keyed entry produces.

Terminology, standards, and product capabilities evolve, and regional regulation differs. The concepts below reflect widely used conventions and long-standing standards; confirm current standard versions (for example, GS1 General Specifications and ISO/IEC symbology and RFID standards), local regulations, and vendor documentation before design or procurement.

### Why Auto-ID Matters for Record Accuracy

Manual data entry has a characteristic error rate. Published estimates for keyed entry are commonly cited on the order of one error per few hundred characters, while well-implemented barcode scanning is commonly cited at orders of magnitude better, though the figures depend heavily on print quality, scanner, environment, and process, so treat any specific number as indicative and measure locally. The effect on the record is direct. If each transaction has a probability $p$ of an identification or quantity error, the expected number of erroneous records over $N$ transactions is:

$$E[\text{errors}] = N \times p$$

Reducing $p$ by an order of magnitude reduces expected errors by the same factor, and because inventory errors accumulate (variance is the running sum of transaction errors), the benefit compounds over time.

**What Auto-ID Provides**

- **Correct identification:** The item, lot, serial number, location, and container are captured from the label, not typed.
- **Validation at point of transaction:** The system can reject a wrong item, wrong lot, wrong bin, or expired stock immediately.
- **Speed:** Faster capture than keying, enabling real-time posting and shorter exposure windows.
- **Traceability:** Time-stamped, user-stamped, device-stamped events form an audit trail.
- **Data richness:** A single scan can capture item, lot, expiry, quantity, and serial number when encoded together.

**Key Points**

- Auto-ID improves the *identification* step; it does not fix process or master data flaws. A perfectly scanned wrong item number in master data is still wrong.
- The identifier must be **unique, persistent, and correctly linked** to the master record; the label is only as good as the data behind it.
- Technology selection should follow the process need (what is identified, how many at once, read distance, environment), not the reverse.

### The Auto-ID Technology Landscape

| Technology | How it identifies | Typical strengths | Typical limits |
| --- | --- | --- | --- |
| 1D (linear) barcode | Optical scan of bars and spaces | Very low cost, universal support, fast | Line-of-sight, limited data, one at a time |
| 2D barcode (matrix/stacked) | Optical or camera imaging of a pattern | High data capacity, error correction, small size | Needs imager, print quality matters |
| RFID (passive) | Radio-frequency read of a tag chip | No line-of-sight, bulk reads, read/write options | Higher tag cost, metal/liquid interference, tuning needed |
| RFID (active/battery-assisted) | Tag transmits with own power | Long range, real-time location | Cost, battery life, size |
| NFC | Short-range RFID variant | Phone-readable, tap interaction | Very short range |
| OCR / vision recognition | Reads printed text or recognizes objects | Reads existing markings, no label change | Sensitive to lighting, print, angle |
| Voice recognition | Spoken confirmation | Hands-free, eyes-free | Noise, accents, training |
| Biometrics | Fingerprint, face, etc. | User identification | Privacy and regulatory concerns |
| Magnetic stripe / smart card | Contact or swipe read | User and asset identification | Contact wear, declining use |
| Real-time locating systems (RTLS) | Tag position by radio triangulation | Continuous location | Infrastructure cost, accuracy varies |

### Barcode Fundamentals

A barcode encodes data as a pattern that a scanner converts back into characters. Three components matter: the **symbology** (the encoding standard), the **data** (identifier and attributes), and the **print/read quality** (physical realization).

**1D (Linear) Symbologies**

| Symbology | Common use | Notes |
| --- | --- | --- |
| UPC-A / UPC-E, EAN-13 / EAN-8 | Retail point of sale, consumer product identification | Numeric, fixed length, GTIN-carrying |
| Code 39 | Industrial, automotive, defense | Alphanumeric, long, self-checking, low density |
| Code 128 | Logistics, shipping, warehouse labels | High density, full ASCII, widely used with GS1 conventions |
| GS1-128 | Supply chain labels using Application Identifiers | Code 128 subset carrying structured AI data |
| Interleaved 2 of 5 (ITF-14) | Outer cartons and cases | Numeric only, tolerant of rough printing |
| Codabar | Libraries, blood banks, older applications | Legacy use |
| GS1 DataBar | Small items, variable-weight and dated retail goods | Compact, can carry more data than UPC |

**2D Symbologies**

| Symbology | Common use | Notes |
| --- | --- | --- |
| Data Matrix (including GS1 DataMatrix) | Small parts marking, healthcare, electronics | Very compact, strong error correction, works well for direct part marking |
| QR Code | Consumer engagement, tickets, some industrial uses | High capacity, phone-friendly |
| PDF417 | ID documents, transport, shipping | Stacked linear, large data |
| Aztec Code | Ticketing, boarding passes | No quiet zone required |
| MaxiCode | Parcel sorting | Fixed structure, high-speed reading |

**Choosing 1D vs. 2D**

- Use **1D** where only a short identifier is needed and the label area is generous (rack labels, shipping labels, simple item IDs).
- Use **2D** where space is limited, more data must be carried (lot, expiry, serial), or damaged-label tolerance matters.
- The scanning device must match: laser scanners read 1D only; imagers read both 1D and 2D.

**Barcode Data Capacity and Error Correction**

Many 2D symbologies use Reed-Solomon error correction, which allows successful decoding even when part of the symbol is damaged. In general, adding error correction level increases redundancy at the cost of capacity; the tradeoff is set by the symbology and the chosen level. The recoverable damage fraction is bounded by the correction capacity: a code that can correct $t$ symbol errors can recover from up to $t$ corrupted symbols in a block (or $2t$ erasures at known positions).

**Check Digits**

Many barcode standards include a check digit to detect keying and scanning errors. The GS1 check digit for GTIN-13 is computed by weighting digits alternately by 3 and 1 from the right (excluding the check digit), summing, and choosing the digit that brings the total to a multiple of 10:

$$C = \left(10 - \left( \sum_{i} w_i d_i \bmod 10 \right)\right) \bmod 10, \qquad w_i \in \{1, 3\}$$

**Example (GTIN-13 check digit)**

For the first 12 digits `4 0 0 6 3 8 1 3 3 3 9 3` (weights alternating 1, 3 starting from the leftmost digit for a 13-digit GTIN):

$$4(1)+0(3)+0(1)+6(3)+3(1)+8(3)+1(1)+3(3)+3(1)+3(3)+9(1)+3(3)$$



$$= 4 + 0 + 0 + 18 + 3 + 24 + 1 + 9 + 3 + 9 + 9 + 9 = 89$$



$$C = (10 - (89 \bmod 10)) \bmod 10 = (10 - 9) \bmod 10 = 1$$

The full GTIN-13 is `4006381333931`. A scanner or system that recomputes the check digit and finds a mismatch rejects the read.

### GS1 Identification Standards

GS1 is the most widely used global framework for supply-chain identifiers. Its key identification keys (each with a defined structure and check digit where applicable):

| Key | Identifies | Typical use |
| --- | --- | --- |
| GTIN (Global Trade Item Number) | Trade item (product) | Product identification at item, case, pallet levels |
| SSCC (Serial Shipping Container Code) | A logistic unit (pallet, carton, tote) | Handling unit tracking, shipping and receiving |
| GLN (Global Location Number) | A legal entity, functional entity, or physical location | Warehouses, docks, bins, trading partners |
| GRAI (Global Returnable Asset Identifier) | Returnable assets (pallets, containers) | Pool and rental asset tracking |
| GIAI (Global Individual Asset Identifier) | Fixed or individual assets | Asset management |
| GSIN / GDTI / GCN, etc. | Shipments, documents, coupons | Specific business documents |

**Application Identifiers (AIs)**

AIs are numeric prefixes that tell the reader what the following data means, letting one symbol carry several data elements. Common AIs (verify against the current GS1 General Specifications):

| AI | Meaning |
| --- | --- |
| (00) | SSCC |
| (01) | GTIN |
| (10) | Batch or lot number |
| (11) | Production date |
| (15) | Best-before date |
| (17) | Expiration date |
| (21) | Serial number |
| (30) | Variable count |
| (37) | Count of items in a logistic unit |
| (310n)/(320n) | Net weight (kg/lb) |
| (400) | Customer purchase order number |
| (410) | Ship-to location (GLN) |
| (414) | Physical location (GLN) |
| (420)/(421) | Ship-to postal code |

**Example (GS1-128 / GS1 DataMatrix element string)**

```plaintext
(01)04006381333931(17)270930(10)L-5042(21)SN000123
```

Interpretation: GTIN 04006381333931, expiration 2027-09-30, lot `L-5042`, serial `SN000123`. Variable-length fields (such as lot and serial) are terminated with a separator character (FNC1) in the encoded symbol when followed by another element.

**Parsing a GS1 Element String (Python)**

```python
import re

# Fixed-length AIs (data length excluding AI); variable AIs handled separately
FIXED = {"00": 18, "01": 14, "11": 6, "15": 6, "17": 6}
VARIABLE = {"10": 20, "21": 20}  # max lengths

def parse_gs1(s: str) -> dict:
    """Parse a human-readable GS1 string like (01)...(17)...(10)..."""
    out = {}
    for ai, data in re.findall(r"\((\d{2,4})\)([^()]+)", s):
        if ai in FIXED and len(data) != FIXED[ai]:
            raise ValueError(f"AI {ai}: expected {FIXED[ai]} chars, got {len(data)}")
        if ai in VARIABLE and len(data) > VARIABLE[ai]:
            raise ValueError(f"AI {ai}: exceeds max length {VARIABLE[ai]}")
        out[ai] = data
    return out

def gtin_check_ok(gtin: str) -> bool:
    digits = [int(c) for c in gtin]
    body, check = digits[:-1], digits[-1]
    total = 0
    for i, d in enumerate(reversed(body)):
        total += d * (3 if i % 2 == 0 else 1)
    return (10 - total % 10) % 10 == check

element = "(01)04006381333931(17)270930(10)L-5042(21)SN000123"
parsed = parse_gs1(element)
print(parsed)
print("GTIN valid:", gtin_check_ok(parsed["01"]))
```

**Output**

```plaintext
{'01': '04006381333931', '17': '270930', '10': 'L-5042', '21': 'SN000123'}
GTIN valid: True
```

This is a simplified illustration. Production parsers must handle FNC1 separators, all defined AIs and lengths, date semantics (for example, a day of `00` meaning end of month in some AIs), and error handling per the GS1 specification.

**Key Points**

- Encoding the GTIN, lot, expiry, and serial in a single scan lets receiving, picking, and counting capture item, lot, and expiry together, which is the basis of lot-level record accuracy and shelf-life control.
- A **license plate** (SSCC) on each handling unit lets a single scan identify a whole pallet and, through the system, everything on it.
- Location labels (bin labels) should also be scannable, using a location identifier (often internal codes, or GLN-based where interoperability requires).

### Barcode Quality and Printing

A barcode that will not scan is worse than no barcode because it pushes operators toward manual keying. Quality depends on:

- **Symbol dimensions:** X-dimension (width of the narrowest element), height, and quiet zone (blank margin) must meet the symbology and application requirements.
- **Print contrast and edge definition:** Dark bars on a light background with sharp edges.
- **Print method:** Thermal transfer (durable, ribbon-based), direct thermal (no ribbon, fades with heat/light), laser, inkjet, or direct part marking (laser etch, dot peen, inkjet on the part).
- **Substrate and label material:** Adhesive and face stock suited to temperature, moisture, chemicals, and abrasion.
- **Verification (grading):** Barcode verifiers grade symbols against ISO/IEC standards (for example, ISO/IEC 15415 for 2D and ISO/IEC 15416 for 1D print quality) on a scale often expressed as letter grades or a numeric 4.0 to 0.0 range. Many trading partners specify a minimum grade.
- **Placement and orientation:** Consistent label position on cartons and pallets, at reachable and scannable heights, with protection from damage.

**Scan-Rate Metrics**

$$\text{First-read rate} = \frac{\text{successful reads on the first attempt}}{\text{total read attempts}} \times 100\%$$

A falling first-read rate is an early warning of degraded labels, dirty scanners, or poor print settings.

**Scanner Types**

| Type | Reads | Notes |
| --- | --- | --- |
| Laser (linear) scanner | 1D | Fast, long range, cannot read 2D |
| Linear imager | 1D | No moving parts, durable |
| 2D area imager | 1D and 2D | Most versatile, omnidirectional, reads from screens |
| Camera on mobile device | 1D and 2D | Convenient, slower and less rugged |
| Fixed-mount scanner | 1D/2D | Conveyor and automated lines |
| Wearable / ring scanner | 1D/2D | Hands-free for pick and pack |
| Mobile computer (handheld terminal) | 1D/2D plus RFID options | Integrated compute, wireless, and workflow apps |

### RFID Fundamentals

RFID (radio-frequency identification) uses radio waves to read a tag attached to an item, carton, pallet, or asset. A system consists of **tags**, **readers** with **antennas**, and **software/middleware** that filters, aggregates, and passes events to the ERP or WMS.

**Frequency Bands and Characteristics**

| Band | Typical range | Typical use | Notes |
| --- | --- | --- | --- |
| Low frequency (LF, about 125 to 134 kHz) | Centimeters | Animal ID, access control | Works near metal and liquids; low data rate |
| High frequency (HF, 13.56 MHz) | Up to about 1 m | Libraries, ticketing, NFC, item-level in some sectors | Good for short-range, controlled reads |
| Ultra-high frequency (UHF, about 860 to 960 MHz, region-dependent) | Several meters | Supply chain, retail, warehouse, pallets and cartons | Best for bulk reading; sensitive to metal and liquids; regional frequency rules differ |
| Microwave (2.45 / 5.8 GHz) and active tags | Tens of meters or more | Vehicle tolling, yard management, RTLS | Higher cost, may need power |

**Tag Types**

- **Passive:** No battery; powered by the reader's signal. Lowest cost, most common in inventory.
- **Battery-assisted passive (BAP):** Battery boosts sensitivity or powers sensors, but backscatter communication.
- **Active:** Battery-powered transmitter with long range; used for assets, vehicles, and real-time location.
- **Form factors:** Paper/plastic labels, hard tags for harsh environments, on-metal tags, embedded tags, and tamper-evident tags.

**Memory and Standards**

UHF tags commonly follow EPCglobal Gen2 (ISO/IEC 18000-63) air-interface standards. Tag memory typically includes an EPC (Electronic Product Code) bank, a TID (tag identifier, factory-programmed and generally unique), an optional user memory bank, and a reserved bank for passwords and kill/lock functions. The **SGTIN** (serialized GTIN) is a common EPC encoding that identifies each individual item uniquely, unlike a barcode GTIN, which identifies only the product type.

**RFID Read Physics (Conceptual)**

For a passive UHF tag, the achievable read range is governed by the link budget. A simplified form of the forward-link (reader-to-tag) range limit is:

$$R \approx \frac{\lambda}{4\pi} \sqrt{\frac{P_t G_t G_r \tau}{P_{th}}}$$

where $\lambda$ is wavelength, $P_t$ is transmitted power, $G_t$ and $G_r$ are the reader and tag antenna gains, $\tau$ is the power-transmission coefficient (impedance match), and $P_{th}$ is the tag's minimum activation power. This illustrates why read range depends on transmit power (which is regulated), antenna design, tag sensitivity, and the tag's mounting surface: metal detunes the antenna and water absorbs energy, both increasing $P_{th}$ and reducing range. Regulatory limits on transmit power and frequency plan vary by region, so system design must follow local rules.

**Practical Read Performance**

RFID read reliability is not binary. It depends on tag placement, orientation, item contents, stacking density, reader power, antenna placement, and the radio environment. A pilot measurement is essential. A common evaluation metric:

$$\text{Read rate} = \frac{\text{tags read}}{\text{tags present}} \times 100\%$$

and, for portals or tunnels, the **false read rate** (tags read that were not intended to be in the field, such as adjacent-lane tags):

$$\text{False read rate} = \frac{\text{unintended tags read}}{\text{total tags read}} \times 100\%$$

Claims of near-100% reads should be verified in the actual environment with the actual products and packaging before relying on RFID for record-of-truth counting.

### Barcode vs. RFID

| Attribute | Barcode | RFID (passive UHF) |
| --- | --- | --- |
| Line of sight | Required | Not required |
| Read one vs. many | Typically one at a time | Many simultaneously |
| Unit cost of identifier | Very low (printed label) | Higher (tag chip), falling over time |
| Infrastructure | Scanners only | Readers, antennas, tuning, middleware |
| Data capacity | Small to moderate | Memory on tag, updatable in some cases |
| Item-level serialization | Possible (2D with serial) | Native (SGTIN, unique TID) |
| Performance near metal/liquid | Unaffected | Can be significantly degraded; needs special tags |
| Robustness | Damaged or dirty labels fail | Reads through packaging; tags can be embedded |
| Human verification | Human-readable text alongside | Not human-readable without a reader |
| Maturity and universality | Universal | Widely deployed in retail, logistics, healthcare; still requires site engineering |
| Best fit | Transaction-level scanning, low-cost identification | Bulk counting, tunnel/portal reads, asset tracking, high-value or serialized items |

**Selection Logic**

```mermaid
flowchart TD
    A[What must be identified?] --> B{Need to read many items at once without line of sight?}
    B -- Yes --> C{Item value or process benefit justifies tag and infrastructure cost?}
    C -- Yes --> R[RFID: pilot in real environment]
    C -- No --> BC[Barcode: 1D or 2D]
    B -- No --> D{Small item or lots of data needed?}
    D -- Yes --> E[2D barcode e.g. GS1 DataMatrix]
    D -- No --> F[1D barcode e.g. Code 128 / GS1-128]
    R --> G{Metal or liquid present?}
    G -- Yes --> H[Use on-metal or specialized tags, validate reads]
    G -- No --> I[Standard UHF tags, validate reads]
    BC --> J[Also consider RFID later for bulk audit]
```

Many operations use **both**: barcodes for transactional scanning and label redundancy, RFID for bulk counting, portal verification, and asset tracking. The barcode also serves as a fallback if a tag fails.

### Applications Across the Inventory Lifecycle

| Process | Barcode application | RFID application |
| --- | --- | --- |
| Receiving | Scan ASN/PO, item, lot, SSCC; validate against order | Dock-door portal reads whole pallets against ASN |
| Putaway | Scan pallet label and bin label | Verify pallet in bin by reader; automatic location update in some systems |
| Picking | Scan bin, item, lot, quantity; pick-to-light with scan confirm | Reader-equipped forklifts or handhelds confirm items; cart or tote verification |
| Packing and shipping | Scan items into cartons; print SSCC labels | Tunnel or portal reads verify carton contents before dispatch |
| Cycle counting | Scan bin, then item and count | Handheld or fixed RFID reads counts many items rapidly |
| Physical inventory | Scan-based count with mobile terminals | Rapid wall-to-wall RFID sweeps |
| Kitting and staging | Scan components into kit container | Verify kit completeness by reading kit tote |
| Returns | Scan returned item and lot | Read returned unit's serial |
| Asset and returnable tracking | Asset tag barcodes | RFID for pallets, totes, tools; portal-based movement logging |
| Serialization and authentication | 2D serialized codes for pharmaceuticals and medical devices | Serialized tags on high-value goods |
| Work-in-process tracking | Scan traveler or container at operations | Tag-based operation events on the line |

### Data Capture Workflow and Validation

The value of AIDC lies in the **validation logic** wrapped around the scan.

**Scan-Validate-Confirm Pattern**

```mermaid
flowchart TD
    A[Operator scans location] --> B{Location valid, active, correct type?}
    B -- No --> X1[Reject and prompt]
    B -- Yes --> C[Operator scans item / lot / serial]
    C --> D{Item and lot valid, expected, status OK, not expired?}
    D -- No --> X2[Reject with reason or request override]
    D -- Yes --> E[Operator enters or confirms quantity]
    E --> F{Quantity within expected and available range?}
    F -- No --> X3[Exception or recount]
    F -- Yes --> G[Post transaction in real time]
    G --> H[Log user, device, time, document]
```

**Validation Rules Enabled by Scanning**

- Scanned item matches the expected item on the task or document.
- Scanned lot is the allocated lot (FEFO/FIFO), is unexpired, and has an acceptable status.
- Scanned bin is the directed bin and is active, unblocked, and has capacity.
- Quantity does not exceed the bin balance, document balance, or delivery tolerance.
- Serial number is unique, in the expected status, and not already shipped.
- Duplicate scans (double-scanning the same label) are detected and rejected or flagged.
- Check digits and format rules pass.

**Sample Validation Logic (Python)**

```python
from dataclasses import dataclass
from datetime import date

@dataclass
class PickTask:
    bin_id: str
    item_id: str
    lot_no: str
    qty: int

@dataclass
class Scan:
    bin_id: str
    item_id: str
    lot_no: str
    qty: int

def validate_pick(task: PickTask, scan: Scan, lot_expiry: date, lot_status: str,
                  bin_balance: int, today: date) -> list[str]:
    errors = []
    if scan.bin_id != task.bin_id:
        errors.append("Wrong bin scanned")
    if scan.item_id != task.item_id:
        errors.append("Wrong item scanned")
    if scan.lot_no != task.lot_no:
        errors.append("Lot differs from allocated lot")
    if lot_expiry <= today:
        errors.append("Lot is expired")
    if lot_status != "UNRESTRICTED":
        errors.append(f"Lot status {lot_status} not pickable")
    if scan.qty <= 0 or scan.qty > task.qty:
        errors.append("Quantity outside task quantity")
    if scan.qty > bin_balance:
        errors.append("Quantity exceeds bin balance (possible short pick)")
    return errors

task = PickTask("B-05-1-A", "PN-100", "L-102", 24)
good = Scan("B-05-1-A", "PN-100", "L-102", 24)
bad  = Scan("B-05-1-A", "PN-100", "L-103", 24)

today = date(2026, 9, 21)
print("Good:", validate_pick(task, good, date(2026, 12, 20), "UNRESTRICTED", 60, today))
print("Bad :", validate_pick(task, bad,  date(2026, 12, 20), "UNRESTRICTED", 60, today))
```

**Output**

```plaintext
Good: []
Bad : ['Lot differs from allocated lot']
```

### RFID Middleware and Event Processing

Raw RFID reads are noisy: the same tag can be read hundreds of times, tags can be read by neighboring readers, and reads can be missed. Middleware converts raw reads into meaningful business events.

**Typical Processing Stages**

1. **Filtering and de-duplication:** Collapse repeated reads of the same tag within a time window.
2. **Smoothing and cross-read suppression:** Ignore tags that are out of the intended read zone (for example, using signal strength or antenna sequence).
3. **Aggregation:** Group tag reads into a logical event (for example, "pallet LP-0481 passed dock door 3 inbound").
4. **Enrichment:** Look up tag identity in master data (item, lot, expiry, handling unit).
5. **Rule evaluation:** Compare the event to expected documents (for example, ASN contents) and raise exceptions.
6. **Publishing:** Send the event to WMS/ERP through APIs, message queues, or standards-based interfaces (for example, EPCIS event data).

**Sample De-duplication Logic (Python)**

```python
from collections import defaultdict

def dedupe_reads(reads, window_seconds=5):
    """reads: list of (epc, antenna, timestamp_seconds). Returns one event per EPC per window."""
    reads = sorted(reads, key=lambda r: r[2])
    last_seen = {}
    events = []
    for epc, antenna, ts in reads:
        if epc not in last_seen or ts - last_seen[epc] > window_seconds:
            events.append((epc, antenna, ts))
        last_seen[epc] = ts
    return events

raw = [
    ("EPC-A", 1, 100.0), ("EPC-A", 1, 100.2), ("EPC-A", 2, 101.0),
    ("EPC-B", 1, 100.5), ("EPC-A", 1, 110.0),
]
print(dedupe_reads(raw))
```

**Output**

```plaintext
[('EPC-A', 1, 100.0), ('EPC-B', 1, 100.5), ('EPC-A', 1, 110.0)]
```

**EPCIS**

EPCIS (Electronic Product Code Information Services, a GS1 standard) defines a common way to record and share visibility events with four dimensions: *what* (the identifier), *when* (time), *where* (location), and *why* (business step and disposition). Using a standard event model helps exchange traceability data between trading partners. Verify the current EPCIS and Core Business Vocabulary versions before implementation.

### Data Model (Conceptual)

```plaintext
IDENTIFIER_MASTER(id_value, id_type, entity_type, entity_ref, active_flag, created_at)
  -- id_type IN ('GTIN','SSCC','GLN','SERIAL','EPC','TID','INTERNAL')
  -- entity_type IN ('ITEM','LOT','HANDLING_UNIT','LOCATION','ASSET','USER')

LABEL_PRINT_LOG(print_id, id_value, template, printer_id, user_id, print_time, copies)

SCAN_EVENT(event_id, device_id, user_id, raw_data, parsed_ai_json, symbology,
           read_time, result, error_code, transaction_id)

RFID_READ(read_id, reader_id, antenna_id, epc, tid, rssi, read_time, zone)

RFID_EVENT(event_id, epc, business_step, location, event_time, doc_ref, disposition)

DEVICE_REGISTRY(device_id, device_type, model, firmware, assigned_to, last_seen)
```

Design notes:

- Keep **raw scan data** as well as parsed values, so mis-parses and label issues can be investigated after the fact.
- Maintain a **cross-reference** between EPC/serial identifiers and item/lot/handling-unit records, with an active/retired flag so reused or destroyed identifiers are handled explicitly.
- Log **failed scans** and error codes; they are a source of process improvement data.
- Treat the label print log as an audit trail: which label was printed, by whom, when, and how many copies.

### Label Design and Management

- **Label content:** Human-readable text (item, description, lot, expiry, quantity, location) alongside the machine-readable code, so the process can continue if a scan fails.
- **Label templates under change control:** Approved templates per label type (item, location, handling unit, shipping), with governance for changes.
- **Unique identifier issuance:** SSCC and serial numbers generated by a controlled, non-repeating sequence with reserved ranges, never manually chosen.
- **Location labels:** Barcode labels on rack faces and floor positions, positioned to be scannable without reaching, and durable in the environment. Coordinate the printed location code with bin master data.
- **Reprint control:** Track reprints so duplicate labels do not lead to duplicate physical units carrying the same identifier.
- **Label lifecycle:** Retire labels for destroyed or consumed units; do not reuse identifiers unless the standard explicitly allows it and the process supports it.
- **Environmental durability:** Match label material and adhesive to temperature (freezers, ovens), moisture, chemicals, and abrasion.
- **Customer and regulatory labeling:** Retailers, carriers, and regulators often mandate label formats, content, and placement, so confirm requirements before design.

### Impact on Inventory Record Accuracy

- **Fewer keying errors:** Item, lot, and quantity captured by scan reduce transposed digits and wrong-item errors.
- **Real-time posting:** Scanning at the point of action shrinks the exposure window between physical event and record update:

$$\text{Exposure window} = t_{post} - t_{physical} \to \text{near zero}$$

- **Enforced correctness:** Validation rules reject wrong-bin, wrong-lot, expired, and wrong-status transactions before they post.
- **Better counting:** Scan-based counts capture item, bin, lot, and quantity together; RFID can accelerate bulk counts (subject to validated read rates).
- **Improved traceability:** Every transaction carries device, user, and time, supporting root-cause investigation.
- **Limits:** Scanning does not prevent a physical action that is never scanned (for example, taking stock without scanning). It also does not detect a mislabelled unit (correct scan of a wrong label). Process discipline, physical security, cycle counting, and label integrity remain necessary.

**Residual Error Sources**

| Source | Effect |
| --- | --- |
| Wrong label applied to product | System sees the wrong item as correct |
| Unscanned movement | Record diverges from physical |
| Scanner workaround (keyed override) | Reintroduces manual error |
| Duplicate identifiers | Two physical units share one record |
| Master data errors | Correct scan of an incorrect item definition |
| Damaged or missing labels | Manual fallback, delays, wrong entries |
| RFID stray or missed reads | False presence or absence |
| Quantity entry after a correct item scan | Item is right, quantity keyed wrongly |

**Quantity Capture**

Item identification is only half the transaction; quantity must also be accurate. Options include scanning each unit (item-level), scanning a pre-counted container label with quantity encoded, weight-based counting, and count verification by RFID. Where quantity is keyed, add validation limits and tolerance checks.

### Controls and Governance

- **Scan-only policy for critical fields:** Disable manual keying of item, lot, and location where a scan is possible; if override is necessary, require a reason code and log it.
- **Override monitoring:** Review the rate of manual overrides by user, device, and process; high rates signal label, scanner, or workflow problems.
- **Master data readiness:** Ensure every item, location, and handling unit has a valid, unique, correctly linked identifier before go-live.
- **Label quality audits:** Periodic verification of printed labels against standards, plus scanner maintenance and cleaning schedules.
- **Device management:** Inventory, firmware updates, battery management, and replacement cycles for scanners and mobile computers.
- **Access control:** User login on devices and role-based permissions; avoid shared logins.
- **Data privacy and security:** RFID tags on items carried by consumers, and biometric data, raise privacy and regulatory issues; follow applicable law. Secure wireless communication, and protect against cloning or spoofing where authenticity matters.
- **Redundancy and fallback:** Documented downtime procedures (for example, batch capture then controlled reconciliation) for network or device failure.
- **Standards compliance:** Align labels and data formats with customer, industry, and regulatory requirements (for example, serialization mandates in pharmaceuticals, UDI in medical devices). Requirements differ by region and are subject to change.
- **Change management and training:** Operators need to understand *why* scanning is mandatory and how to handle exceptions, not only how to press the trigger.

### Implementation Approach

1. **Define objectives and scope:** Which processes and error types are targeted, and what accuracy improvement or cycle-time reduction is expected.
2. **Assess current state:** Baseline accuracy, transaction volumes, environment (temperature, metal, dust), existing labels and master data quality.
3. **Select technology by process:** Choose barcode, RFID, or a combination per use case (see selection logic).
4. **Standardize identifiers and label formats:** Adopt GS1 or internal schemes with unique, persistent keys.
5. **Clean master data:** Item, unit-of-measure, location, and handling-unit records must be complete and correct before labels are issued.
6. **Design integration:** Mobile applications, middleware, and APIs into ERP/WMS; define event and error handling.
7. **Pilot:** Test in the real environment, measure first-read rate, read rate (RFID), false reads, throughput, and user acceptance.
8. **Roll out in phases:** Start with high-value or high-error processes; extend after stabilization.
9. **Train and support:** Include exception handling and fallback procedures.
10. **Monitor and improve:** Track metrics, investigate overrides and failed scans, and refine labels, placements, and rules.

### Cost and Benefit Considerations

A simple payback view compares annual benefits to total cost:

$$\text{Payback (years)} = \frac{C_{capex} + C_{implementation}}{B_{annual} - C_{opex,\,annual}}$$

where benefits $B_{annual}$ may include reduced error cost, reduced labor for counting and receiving, lower shrinkage, fewer stockouts or expedites, reduced write-offs from expiry, and avoided compliance penalties. Costs include hardware (scanners, printers, readers, antennas), software and integration, labels/tags (recurring), training, and maintenance.

**Example**

Capital and implementation cost of $180,000, annual benefit of $120,000, and annual operating cost of $30,000:

$$\text{Payback} = \frac{180{,}000}{120{,}000 - 30{,}000} = 2.0 \text{ years}$$

Benefit estimates should be validated by a pilot rather than taken from vendor claims, since results depend heavily on the baseline process, product mix, and environment. RFID tag cost per unit matters greatly for low-value items; for those, barcode with selective RFID (cartons, pallets, high-value goods) is often more economical.

### Emerging Trends

- **2D barcode migration in retail and healthcare:** Industry initiatives (such as GS1's "Sunrise 2027" program for 2D barcodes at point of sale) aim to carry richer data on consumer products, including lot, expiry, and serial. Timelines and scope vary by region and sector, so verify current GS1 guidance.
- **Digital product identity:** Linking a scannable identifier to a web resource (GS1 Digital Link) so a single code can serve logistics, consumer information, and authentication.
- **Camera and vision-based capture:** Smartphone and fixed-camera reading of codes, and image recognition for counting or verification, improving in accuracy but requiring validation.
- **Lower-cost, more capable RFID:** Falling tag costs, improved on-metal and on-liquid tag designs, and better readers expand feasible use cases.
- **Sensor-enabled and battery-free tags:** Temperature, humidity, and shock sensing integrated with identification for cold-chain and condition monitoring.
- **Drones and robots reading inventory:** Autonomous scanning of racks with barcode or RFID readers for continuous cycle counting; accuracy and safety need site-specific validation.
- **Edge processing and real-time analytics:** Filtering and event detection at the reader or gateway to reduce latency and network load.

*[Unverified]* Adoption timelines, cost curves, and performance for the newest technologies vary by vendor and sector and should be confirmed against current sources and pilot results.

### Metrics and Monitoring

| Metric | Purpose |
| --- | --- |
| First-read rate (barcode) | Label and scanner health |
| RFID read rate and false read rate | Reliability of tag/reader configuration |
| Scan compliance rate | Share of transactions captured by scan vs. manual entry |
| Manual override rate (by reason, user, device) | Process and label problems, discipline |
| Failed-scan and rejection rate (by error type) | Data, label, and workflow issues |
| Label quality grade (verification audits) | Print quality compliance |
| Transaction latency (physical to posted) | Timeliness of records |
| Inventory record accuracy before/after deployment | Business effect |
| Receiving and picking accuracy | Outcome measures |
| Count time and labor per count | Efficiency of scan or RFID counting |
| Device availability and downtime | Operational reliability |
| Duplicate identifier incidents | Identifier governance |
| Exception aging (unresolved mismatches) | Follow-through discipline |

### Best Practices

- Start from the process and the error it must prevent, then choose the technology; do not deploy hardware in search of a use.
- Adopt a standard identification framework (such as GS1) with unique, persistent identifiers, and make sure every scannable object (item, lot, serial, handling unit, location) has a valid master record.
- Use 2D symbols where space is tight or richer data (lot, expiry, serial) is needed, and 1D where a simple identifier suffices; match scanners to symbologies.
- Print labels that meet quality standards, verify them, and put human-readable text on every label as a fallback.
- Enforce scan-to-confirm with real-time validation of item, lot, location, status, expiry, and quantity; restrict and log manual overrides.
- Pilot RFID in the real environment before committing, measuring read rate and false reads with actual products, packaging, and racking; use tags designed for the material they are attached to.
- Combine technologies where it helps: barcode for transactions and fallback, RFID for bulk counting, portal verification, and asset tracking.
- Keep raw scan and read data, failed-scan logs, and the label print history as an audit trail.
- Control identifier issuance and reprinting to prevent duplicates and stale labels.
- Maintain devices, printers, and labels as operational assets with schedules for cleaning, calibration, firmware updates, and replacement.
- Train operators on exception handling and the reasons behind scanning discipline, and monitor compliance metrics.
- Remember what Auto-ID cannot fix: unscanned movements, mislabelled goods, and master data errors, so keep cycle counting, physical security, and master data governance in place.
- Validate integration behavior (validation rules, offline handling, event mapping) in a test environment, since capabilities differ across ERP, WMS, and device platforms and versions.

### Conclusion

Barcode, RFID, and related automatic identification technologies bind physical objects to their records at the moment of each transaction. Barcodes, particularly 2D symbols carrying GS1 Application Identifiers for item, lot, expiry, and serial, provide low-cost, universal, transaction-level capture; RFID adds bulk, non-line-of-sight reading and native item-level serialization at higher cost and with greater environmental sensitivity. Their value for inventory record accuracy comes less from the reading itself than from the validation, real-time posting, and audit trail built around it: rejecting wrong bins, lots, and quantities before they post, and shrinking the gap between physical event and system record. Sound practice pairs the technology with standardized identifiers, clean master data, quality-controlled labels, governed overrides, piloted RFID deployments, and metrics such as first-read rate, scan compliance, and override rate. It also recognizes the limits of automation, keeping counting, physical controls, and data governance in place for the errors that scanning cannot see.

### Related Topics

- GS1 Standards: GTIN, SSCC, GLN, Application Identifiers, and GS1 Digital Link
- EPCIS and Supply Chain Visibility Events
- Mobile Warehouse Computing and Scan-Based Workflows
- RFID Site Surveys, Tag Selection, and Portal Design
- Barcode Print Quality Verification (ISO/IEC 15415, 15416)
- Serialization and Track-and-Trace Regulations (Pharmaceutical, Medical Device)
- Direct Part Marking and Traceability in Manufacturing
- Real-Time Locating Systems (RTLS) and Asset Tracking
- Automated Cycle Counting with Drones and Robots
- Master Data Governance for Items, Locations, and Identifiers