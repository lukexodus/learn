## Barcode, 2D Code, and OCR Integration


### Overview

**Automatic identification (auto-ID)** converts printed or marked information on a part, carton, pallet, or label into data a **PLC** (Programmable Logic Controller) can use. Three technology families dominate:

1. **1D barcodes (linear symbologies)**: information encoded in the widths of bars and spaces (for example Code 128, Code 39, EAN/UPC, Interleaved 2 of 5).
2. **2D codes (matrix and stacked symbologies)**: information encoded across an area (for example Data Matrix, QR Code, PDF417, Aztec).
3. **OCR and OCV**: **Optical Character Recognition** reads human-readable text; **Optical Character Verification** checks that expected text is present and legible.

In a PLC-centered cell, the reader is usually a smart sensor. It receives a trigger, acquires an image or laser scan, decodes the symbol, and returns a string and status. The PLC uses that string to select a recipe, route a carrier, verify the right product, record traceability, or reject a mismatch.

Integration involves these tasks:

1. **Technology selection**: choose symbology, marking method, and reader type for the part, surface, speed, and environment.
2. **Reader interface**: connect over discrete I/O, fieldbus, serial, or socket protocols.
3. **Data handling**: parse strings, validate content, check data structure (GS1, ISO/IEC 15434, custom).
4. **Timing and tracking**: associate each read with the correct physical item.
5. **Quality verification**: grade code print or mark quality.
6. **Diagnostics and lifecycle**: monitor read rates, detect drift, manage firmware and configuration.

**Key Points**

- Read-rate failures are most often caused by **marking quality, lighting, and presentation**, not by the decoder.
- A reader result must be unambiguous: the PLC must distinguish "good read", "no read", "read but invalid content", and "device error".
- Signal names, data layouts, string functions, and timing in this reference are illustrative. Confirm against the reader manufacturer's and PLC vendor's documentation, because behavior varies by device and firmware.

### Symbologies

#### 1D Barcodes

| Symbology | Character set | Typical use | Notes |
| --- | --- | --- | --- |
| Code 128 | Full ASCII (subsets A, B, C) | Logistics, internal labels, GS1-128 | High density; includes a check character |
| Code 39 | Uppercase letters, digits, a few symbols | Automotive, defense, legacy labels | Low density; self-checking; optional check digit |
| EAN-13 / UPC-A | Digits only (13 / 12) | Retail point of sale | Fixed length with check digit |
| Interleaved 2 of 5 (ITF) | Digits only, even count | Cartons, corrugated | Prone to partial (short) reads if length is not validated |
| Codabar | Digits and a few symbols | Libraries, blood banks, legacy | Legacy |
| GS1 DataBar | Digits (GS1 data) | Small items, fresh food | Compact variants |

#### 2D Codes

| Symbology | Capacity (order of magnitude, varies by version) | Typical use | Notes |
| --- | --- | --- | --- |
| Data Matrix (ECC 200) | Up to roughly 2300 alphanumeric characters (largest symbol) | Direct part marking (DPM), electronics, medical devices | Strong error correction (Reed-Solomon); compact; very common in industry |
| QR Code | Up to roughly 4300 alphanumeric characters (version 40, low error correction) | Consumer, logistics, tracking | Position detection patterns at three corners; four error-correction levels (L, M, Q, H) |
| PDF417 | Up to roughly 1800 text characters | IDs, shipping documents, boarding passes | Stacked linear; needs a wide area |
| Aztec Code | Up to roughly 3000 characters | Tickets, transportation | No quiet zone required; bullseye finder |
| MaxiCode | Fixed, about 93 characters | Parcel sorting | Fixed-size; high-speed sorting |

Exact capacities depend on character mode (numeric, alphanumeric, byte), version, and error-correction level. Treat the figures above as approximate [Inference: verify with the symbology specification for a specific design].

#### Choosing a Symbology

| Requirement | Typical choice |
| --- | --- |
| Small marking area on a component | Data Matrix |
| Permanent mark on metal (laser, dot peen, chemical etch) | Data Matrix (DPM) |
| Printed shipping or pallet label | Code 128 / GS1-128, or QR / Data Matrix per customer specification |
| Retail item | EAN-13 / UPC-A (per GS1 rules) |
| Large data payload on a label | PDF417, QR, or Data Matrix |
| High-speed parcel sorting | Code 128, MaxiCode, or Data Matrix per carrier specification |

**Key Points**

- Follow the customer or industry specification before choosing; many sectors mandate a symbology (for example GS1 standards in retail and healthcare, AIAG/ODETTE in automotive, UDI in medical devices).
- Prefer **2D codes** where space is limited or redundancy is needed, because error correction allows reading through damage.
- Add a **check digit** or use a symbology that includes one when integrity matters.

### Symbol Anatomy and Error Correction

A 1D barcode needs a **quiet zone** (blank margin) on both sides, start and stop patterns, data characters, and a check character. A 2D Data Matrix has a solid "L" finder pattern, an alternating clock pattern on the opposite two sides, and a data region inside.

The **module** (also called X-dimension) is the width of the narrowest bar (1D) or the side of one cell (2D). The number of pixels per module determines whether a reader can resolve the symbol:

$$P_{mod} = \frac{X}{R_{px}}$$

where $X$ is the module size and $R_{px}$ is the object-space size of one pixel (distance covered by one pixel). As a practical rule, readers need roughly **at least 3 to 5 pixels per module** for reliable decoding; difficult marks (DPM, low contrast) benefit from more [Inference: the exact minimum depends on the decoder, contrast, and print quality].

**Example**

A Data Matrix symbol is 12 x 12 modules on a part and measures 6.0 mm on a side. The module size is:

$$X = \frac{6.0}{12} = 0.5 \text{ mm}$$

The camera's field of view is 60 mm wide on a 1600-pixel-wide sensor:

$$R_{px} = \frac{60}{1600} = 0.0375 \text{ mm/pixel}$$



$$P_{mod} = \frac{0.5}{0.0375} \approx 13.3 \text{ pixels per module}$$

**Output**

About 13 pixels per module is well above the typical 3 to 5 pixel minimum, so resolution is adequate with margin for a larger field of view if the part position varies.

#### Reed-Solomon Error Correction (Concept)

2D symbologies add redundant codewords so damaged or unreadable modules can be reconstructed. With $n$ total codewords, $k$ data codewords, and $n-k$ error-correction codewords, a Reed-Solomon code can correct up to:

$$t = \left\lfloor \frac{n - k}{2} \right\rfloor$$

unknown-position codeword errors (or up to $n-k$ **erasures** when the positions are known). Error correction compensates for damage; it does not replace good marking quality, because it uses the same margin that quality grading measures.

**Example**

A symbol has $n = 22$ codewords with $k = 12$ data codewords.

$$t = \left\lfloor \frac{22 - 12}{2} \right\rfloor = 5$$

**Output**

Up to 5 damaged codewords can be corrected at unknown positions. Actual capacity depends on the symbol version and error-correction level defined in the symbology specification.

### Reader Technologies

| Reader type | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Laser scanner (single line or raster) | Moving laser spot and photodiode | Long range, fast scan rate for 1D codes | 1D only (raster can read stacked codes); moving parts in some models; sensitive to damaged bars |
| Linear imager | Line sensor and illumination | No moving parts, reads 1D | 1D only |
| Area-imaging reader (fixed-mount) | 2D image sensor and decoding firmware | Reads 1D and 2D, omnidirectional, multiple codes in the field of view | Limited processing power compared with a PC-based system |
| Smart camera or vision sensor | Camera plus general vision tools plus code reading | Reads codes plus other inspection tasks | More setup; usually higher cost |
| PC-based vision | Industrial PC with vision software | Very flexible: large images, many codes, deep-learning OCR | OS maintenance; less deterministic timing |
| Handheld reader | Operator-aimed imager | Flexible, low integration effort | Operator-dependent; weaker for automated tracking |
| Wearable or mobile reader | Handheld on glove or phone-class device | Mobility | Environment and ruggedness constraints |
| RFID reader | Radio frequency identification | No line of sight, bulk reads | Different technology; see related topics |

#### Reader Selection Factors

| Factor | Consideration |
| --- | --- |
| Symbology and size | Module size, number of modules, code size on the part |
| Surface | Paper label, plastic, reflective metal, curved surface, transparent film |
| Marking method | Printed, laser-etched, dot-peen, inkjet, chemical etch |
| Motion | Static, conveyor speed, tumbling parts |
| Working distance and field of view | Distance range, depth of field, area to cover |
| Code orientation | Fixed or arbitrary (omnidirectional readers handle rotation) |
| Environment | Dust, oil, washdown (IP rating), vibration, temperature, ambient light |
| Throughput | Reads per second, decode time, interface speed |
| Interface | Digital I/O, fieldbus, serial, Ethernet |
| Verification need | Whether the reader must also grade print quality |

### Direct Part Marking (DPM)

DPM puts the code **on the part itself** rather than on a label. Common methods:

| Method | Description | Notes |
| --- | --- | --- |
| Laser etch / engraving | Material removed or surface altered | Good durability; contrast depends on material and settings |
| Laser annealing / color change | Surface oxidation without material removal | Low profile; used on stainless and titanium (for example medical) |
| Dot peen | Mechanical indents | Rugged; reading needs angled or dark-field lighting |
| Inkjet | Ink dots on surface | Fast; surface and ink must be compatible; ink can degrade |
| Chemical or electrochemical etch | Surface modification | Controlled contrast; used on metal |
| Casting or molding | Code in the tool surface | Contrast depends on surface finish |

**Reading DPM codes** usually requires **specialized lighting** because the code and the background have the same color and differ only in surface texture or reflectance:

| Surface | Typical lighting approach |
| --- | --- |
| Flat, matte | Diffuse or on-axis lighting |
| Shiny, flat | Coaxial diffuse, or polarized light to suppress glare |
| Curved, shiny | Dome (cloudy day) diffuse lighting |
| Dot peen / rough | Low-angle dark-field, or multi-angle lighting with image fusion |
| Transparent or reflective film | Cross-polarized or angled lighting |

**Key Points**

- Prototype lighting with real parts before selecting the reader. Lighting often decides DPM read rates more than the decoder.
- Some readers offer **multiple lighting modes** or software-selectable illumination that cycle through settings automatically.
- Contrast on DPM varies with part wear, surface finish batches, and tool wear, so monitor read quality over time.

### Reader-to-PLC Interfaces

| Interface | Data | Timing | Notes (vary by device) |
| --- | --- | --- | --- |
| Digital I/O | Trigger in; Good Read, No Read, Ready out | Fast, low jitter | Simple; very limited data. Typically used with a separate data channel |
| PROFINET, EtherNet/IP, EtherCAT, CC-Link IE | Cyclic process data (status bits, counters, short strings) | Deterministic cycle, typically 1 to 20 ms | Needs a device description file (GSDML, EDS, ESI, or vendor profile); fixed data layout; strings are length-limited |
| Modbus TCP | Registers | Polled | Simple; no built-in handshake |
| TCP/IP socket (client or server) | Variable-length ASCII or binary messages | Event-driven | Flexible; PLC must frame, parse, and time out |
| UDP | Datagrams | Event-driven, no delivery guarantee | Suitable for non-critical logging; avoid for control data |
| Serial (RS-232 / RS-485) | ASCII | Slow | Legacy; common on older scanners |
| USB (keyboard wedge, serial emulation, HID) | Characters | Host-dependent | Typically used with PCs and HMI panels, not with PLC I/O |
| OPC UA (including the OPC UA Auto-ID companion specification, OPC 30144) | Information model access: reader state, scan results, configuration | Not hard real-time | Good for supervisory and MES integration; support varies by vendor |
| MQTT / REST / database | Result records, statistics | Asynchronous | Traceability and analytics; not machine control |

**Key Points**

- Use **cyclic fieldbus or digital I/O** for decisions that gate machine motion. Use sockets, OPC UA, MQTT, or REST for traceability.
- Fieldbus strings are usually **fixed-size buffers** with a length or terminator convention. Check what the device does with strings longer than the buffer (truncate, reject, or fragment) [Inference: behavior is device-specific].
- Auto-ID standards such as OPC UA Auto-ID define semantics for readers (for example scan results and device state), which reduces custom parsing.

### Process Data Design

A good interface is **small, explicit, and handshake-based**.

#### Command Data (PLC to Reader)

| Signal | Type | Purpose |
| --- | --- | --- |
| Trigger | BOOL | Request a read (or start a read window) |
| ResultAck | BOOL | Result latched by the PLC |
| ResetError | BOOL | Edge-triggered error reset |
| Online | BOOL | Request run mode |
| Heartbeat | BOOL | Toggled for communication watchdog |
| JobId | INT | Reader job or configuration selection |
| TriggerId | UDINT | Identifier of this read request |

#### Status and Result Data (Reader to PLC)

| Signal | Type | Purpose |
| --- | --- | --- |
| Ready | BOOL | Able to accept a trigger |
| Busy | BOOL | Acquiring or decoding |
| ResultValid | BOOL | Result data are stable and valid |
| GoodRead | BOOL | At least one code decoded |
| NoRead | BOOL | Read window ended with no decode |
| Error | BOOL | Device fault |
| HeartbeatEcho | BOOL | Mirrors the PLC heartbeat |
| ActiveJobId | INT | Job currently loaded |
| ResultId | UDINT | Echo of TriggerId or acquisition counter |
| ReadCount | INT | Number of codes decoded in this read |
| Symbology | INT | Type of the decoded symbol (device-specific code) |
| DataLength | INT | Number of valid characters in the data buffer |
| Data | ARRAY OF BYTE or STRING | Decoded content |
| Grade | INT | Optional quality grade (for example 0 to 4, scaled) |
| ErrorCode | INT | Device diagnostic |

**Key Points**

- Provide **GoodRead and NoRead** plus **ResultValid**. A single "good read" bit cannot distinguish "no read" from "no result yet".
- Use **DataLength** and read only that many bytes; fixed buffers can hold stale characters from a previous longer read. Clear or overwrite the destination before copying.
- Use **TriggerId and ResultId** to detect stale or duplicated results.
- Document the **character encoding**, **terminator**, and **byte order** (for strings stored in 16-bit words, character order within a word can differ between platforms).
- Write command data first and assert the trigger in a **later PLC scan**.
- Multi-word data may be updated between bus cycles. Use the platform's consistent-data feature or qualify reads with ResultValid and ResultId [Inference: consistency behavior depends on module and PLC configuration].

### Trigger Modes and Read Cycles

| Mode | Behavior | Use |
| --- | --- | --- |
| Hardware trigger | Photoelectric sensor wired to the reader trigger input | Conveyors, repeatable position, low jitter |
| PLC output trigger | Digital output wired to reader | Moderate speed |
| Fieldbus trigger | Process-image bit | Stationary or slow parts |
| Software or protocol trigger | Command message over socket or serial | Flexible integration |
| Continuous or free-run | Reader decodes whenever a symbol appears | Presence monitoring; needs duplicate suppression |
| Gated (read window) | Trigger starts reading, trigger release or timeout ends it | Long carriers, multiple codes, uncertain code position |
| Encoder or distance-based | Position triggers the read | Variable-speed conveyors, line-scan applications |

The **read window** length $T_{win}$ determines how long the code remains in the field of view. For a code of width $w$ moving at speed $v$ through a field of view of width $FOV$:

$$T_{win} = \frac{FOV - w}{v}$$

Decoding can occur during any frame in that window, so more frames improve the chance of a good read.

**Example**

$FOV = 120$ mm, code width $w = 20$ mm, $v = 1000$ mm/s, frame rate 60 frames per second.

$$T_{win} = \frac{120 - 20}{1000} = 0.10 \text{ s}$$



$$N_{frames} = 0.10 \cdot 60 = 6 \text{ frames}$$

**Output**

The code is fully visible for about 100 ms, which gives roughly 6 frames. Each additional frame gives another decode attempt, but motion blur must also be controlled (see below).

#### Motion Blur and Exposure

Blur in object space must stay below a fraction of a module:

$$B = v \cdot t_{exp} \le \frac{X}{k}$$

where $t_{exp}$ is the exposure or strobe time and $k$ is a safety factor, often 2 to 4 [Inference: choose $k$ from decode margin testing].

**Example**

$v = 1000$ mm/s, $X = 0.5$ mm, $k = 4$.

$$t_{exp} \le \frac{X}{k \cdot v} = \frac{0.5}{4 \cdot 1000} = 0.000125 \text{ s} = 125\ \mu\text{s}$$

**Output**

Exposure or strobe time should be no more than about 125 microseconds. Strobed LED illumination, a global shutter, and a short exposure achieve this.

**Trigger jitter and position** follow the same relationship as for general vision systems: a trigger timing variation $\Delta t$ moves the part by $\Delta x = v \cdot \Delta t$ between the intended and actual capture instant. A hardware trigger is preferred when the code must be inside a narrow field of view.

### Handshake and Result Sequence

The exchange is a four-phase handshake: request (trigger), acknowledge (busy), complete (result valid), acknowledge (PLC latched). Each signal is released only after the partner confirms it.

```mermaid
sequenceDiagram
    participant PLC
    participant RDR as Code Reader
    PLC->>PLC: Carrier detected, new TriggerId
    PLC->>RDR: Write JobId and TriggerId
    RDR->>PLC: Ready = 1 and ActiveJobId matches
    PLC->>RDR: Trigger = 1 in a later scan
    RDR->>PLC: Busy = 1, Ready = 0
    Note over RDR: Illuminate, acquire, decode
    RDR->>PLC: ResultValid = 1, ResultId = TriggerId, GoodRead or NoRead, Data
    PLC->>PLC: Verify ResultId, copy Data using DataLength
    PLC->>RDR: ResultAck = 1, Trigger = 0
    RDR->>PLC: ResultValid = 0, Busy = 0, Ready = 1
    PLC->>RDR: ResultAck = 0
```

#### Structured Text: Reader Request Function Block

**Example**

The following IEC 61131-3 Structured Text implements data types and a request function block with readiness check, job verification, ID matching, timeouts, and handshake release. The mapping of `stOut` and `stIn` to the reader's process image is vendor-specific.

```pascal
TYPE E_RdrErr :
(
    RE_NONE := 0,
    RE_NOT_READY := 1,
    RE_WRONG_JOB := 2,
    RE_TIMEOUT := 3,
    RE_DEVICE := 4,
    RE_ID_MISMATCH := 5,
    RE_COMM_LOST := 6,
    RE_RELEASE := 7
);
END_TYPE

TYPE ST_RdrOut :
STRUCT
    bTrigger     : BOOL;
    bResultAck   : BOOL;
    bResetError  : BOOL;
    bOnline      : BOOL;
    bHeartbeat   : BOOL;
    iJobId       : INT;
    udiTriggerId : UDINT;
END_STRUCT
END_TYPE

TYPE ST_RdrIn :
STRUCT
    bReady         : BOOL;
    bBusy          : BOOL;
    bResultValid   : BOOL;
    bGoodRead      : BOOL;
    bNoRead        : BOOL;
    bError         : BOOL;
    bHeartbeatEcho : BOOL;
    iActiveJobId   : INT;
    udiResultId    : UDINT;
    iReadCount     : INT;
    iSymbology     : INT;
    iDataLength    : INT;
    iGrade         : INT;
    iErrorCode     : INT;
    abyData        : ARRAY[0..63] OF BYTE;   // mapped from the reader data buffer
END_STRUCT
END_TYPE

TYPE ST_ScanResult :
STRUCT
    udiId      : UDINT;
    bGoodRead  : BOOL;
    iSymbology : INT;
    iLength    : INT;
    iGrade     : INT;
    sData      : STRING[63];
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_ReaderRequest
VAR_INPUT
    bExecute         : BOOL;
    iJobId           : INT;
    udiTriggerId     : UDINT;
    bCommOk          : BOOL;
    tReadyTimeout    : TIME := T#2S;
    tResultTimeout   : TIME := T#1S;
    tReleaseTimeout  : TIME := T#1S;
END_VAR
VAR_IN_OUT
    stOut : ST_RdrOut;
    stIn  : ST_RdrIn;
END_VAR
VAR_OUTPUT
    bBusy    : BOOL;
    bDone    : BOOL;
    bError   : BOOL;
    eError   : E_RdrErr;
    stResult : ST_ScanResult;
END_VAR
VAR
    iStep      : INT := 0;
    rtExec     : R_TRIG;
    tonReady   : TON;
    tonResult  : TON;
    tonRelease : TON;
    bStaleSeen : BOOL;
    i          : INT;
    iLen       : INT;
END_VAR

rtExec(CLK := bExecute);
tonReady(IN := (iStep = 10), PT := tReadyTimeout);
tonResult(IN := (iStep = 30), PT := tResultTimeout);
tonRelease(IN := (iStep = 50), PT := tReleaseTimeout);

// Release the block after Execute drops following completion or error
IF NOT bExecute AND (iStep = 90 OR iStep = 99) THEN
    bDone  := FALSE;
    bError := FALSE;
    eError := RE_NONE;
    iStep  := 0;
END_IF

// Supervision while a request is active
IF bBusy AND (stIn.bError OR NOT bCommOk) THEN
    stOut.bTrigger   := FALSE;
    stOut.bResultAck := FALSE;
    IF stIn.bError THEN
        eError := RE_DEVICE;
    ELSE
        eError := RE_COMM_LOST;
    END_IF
    bError := TRUE;
    bBusy  := FALSE;
    iStep  := 99;
END_IF

CASE iStep OF

    0:  // Idle
        IF rtExec.Q THEN
            bDone := FALSE;
            bError := FALSE;
            eError := RE_NONE;
            bStaleSeen := FALSE;
            // Data first; the trigger follows in a later scan
            stOut.iJobId       := iJobId;
            stOut.udiTriggerId := udiTriggerId;
            stOut.bOnline      := TRUE;
            bBusy := TRUE;
            iStep := 10;
        END_IF

    10: // Wait for readiness and the correct job
        IF stIn.bReady AND (stIn.iActiveJobId = iJobId) THEN
            iStep := 20;
        ELSIF tonReady.Q THEN
            IF stIn.iActiveJobId <> iJobId THEN
                eError := RE_WRONG_JOB;
            ELSE
                eError := RE_NOT_READY;
            END_IF
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    20: // Assert the trigger
        stOut.bTrigger := TRUE;
        iStep := 30;

    30: // Wait for a result belonging to this request
        IF stIn.bResultValid AND (stIn.udiResultId = udiTriggerId) THEN
            iStep := 40;
        ELSIF stIn.bResultValid THEN
            bStaleSeen := TRUE;
        END_IF
        IF iStep = 30 AND tonResult.Q THEN
            stOut.bTrigger := FALSE;
            IF bStaleSeen THEN
                eError := RE_ID_MISMATCH;
            ELSE
                eError := RE_TIMEOUT;
            END_IF
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    40: // Latch the result while valid, then acknowledge
        stResult.udiId      := stIn.udiResultId;
        stResult.bGoodRead  := stIn.bGoodRead AND NOT stIn.bNoRead
                               AND (stIn.iDataLength > 0);
        stResult.iSymbology := stIn.iSymbology;
        stResult.iGrade     := stIn.iGrade;

        // Clear the destination, then copy only DataLength bytes
        stResult.sData := '';
        iLen := stIn.iDataLength;
        IF iLen > 63 THEN
            iLen := 63;       // truncate to the destination size
        END_IF
        stResult.iLength := iLen;
        FOR i := 0 TO iLen - 1 DO
            // Platform-specific: append byte as a character
            // (for example a byte-to-string conversion or a memory copy)
            ;
        END_FOR

        stOut.bResultAck := TRUE;
        stOut.bTrigger   := FALSE;
        iStep := 50;

    50: // Wait for the device to release ResultValid
        IF NOT stIn.bResultValid THEN
            stOut.bResultAck := FALSE;
            bDone := TRUE;
            bBusy := FALSE;
            iStep := 90;
        ELSIF tonRelease.Q THEN
            stOut.bResultAck := FALSE;
            eError := RE_RELEASE;
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    90: ;  // Done: wait for Execute to drop
    99: ;  // Error: wait for Execute to drop; reset handled by the caller

END_CASE
```

The byte-to-string copy is left as a placeholder because the function (for example a memory-copy call such as `MEMCPY` or a library string-from-bytes conversion) and string encoding differ between PLC platforms. Use the platform's documented conversion and verify the string terminator behavior.

**Key Points**

- `bGoodRead` requires **GoodRead set, NoRead clear, and DataLength greater than zero**, so an empty or inconsistent result is never treated as valid.
- A result with a non-matching ResultId is ignored and reported as `RE_ID_MISMATCH` if no matching result arrives before the timeout.
- Strobes are released on timeouts and faults, so a stale trigger cannot fire after recovery.
- The block handles one request at a time. If the item period is shorter than the block's occupancy, use hardware triggering with buffered results and a tracking queue.

### Data Parsing and Validation

A decoded string is only useful if the PLC knows what it means. Validation turns raw text into trusted data.

#### Validation Layers

| Layer | Check | Example |
| --- | --- | --- |
| Transport | Length, terminator, timeouts, checksum | Reject strings longer than the buffer |
| Character set | Only allowed characters | Digits only for a numeric serial |
| Format | Fixed length, prefix, pattern | `PN-` prefix, 10 digits |
| Check digit | Mod-10, mod-43, or format-specific | GS1 mod-10 check digit |
| Semantic | Value in an allowed list or range | Part number exists in the recipe table |
| Context | Matches the expected product for this station | Scanned product equals scheduled product |
| Uniqueness | Serial not seen before | Duplicate-serial check against a database or recent history |

#### GS1 Data Structures

**GS1** defines **Application Identifiers (AIs)**: numeric prefixes that label each data field within a code. In GS1-128 and GS1 Data Matrix, fields are concatenated, and variable-length fields are terminated by a separator character (FNC1, which is often transmitted as ASCII 29, GS).

| AI | Meaning | Format (summary) |
| --- | --- | --- |
| 00 | Serial Shipping Container Code (SSCC) | 18 digits, fixed |
| 01 | Global Trade Item Number (GTIN) | 14 digits, fixed |
| 10 | Batch or lot number | Up to 20 alphanumeric, variable |
| 11 | Production date | 6 digits (YYMMDD), fixed |
| 15 | Best-before date | 6 digits (YYMMDD), fixed |
| 17 | Expiration date | 6 digits (YYMMDD), fixed |
| 21 | Serial number | Up to 20 alphanumeric, variable |
| 30 | Count of items | Up to 8 digits, variable |

Consult the current GS1 General Specifications for the authoritative list and rules, because AIs and formats are periodically extended.

**Example**

A GS1 string with the group separator shown as `<GS>`:

```plaintext
010501234567890517261231 10LOT42<GS>21SN0001234
```

Interpreting the data (the space is shown for readability only and is not part of real data):

| Segment | AI | Value | Meaning |
| --- | --- | --- | --- |
| `0105012345678905` | 01 | `05012345678905` | GTIN-14 |
| `17261231` | 17 | `261231` | Expiration 2026-12-31 |
| `10LOT42` | 10 | `LOT42` | Batch/lot (variable, ends at `<GS>`) |
| `21SN0001234` | 21 | `SN0001234` | Serial number (last field, ends at end of data) |

**Output**

The PLC (or a supervisory system) can split the string into fields by walking through it: read the AI, apply its fixed length, or read until the separator for variable-length fields.

#### GS1 Check Digit (Mod-10)

For GTIN and SSCC, the check digit is computed over the digits before it. Starting from the rightmost digit of the data (excluding the check digit), multiply alternating digits by 3 and 1, sum, and take the amount needed to reach the next multiple of 10:

$$C = \left(10 - \left(\sum_{i} w_i d_i \bmod 10\right)\right) \bmod 10, \qquad w_i \in \{3, 1\}$$

**Example**

GTIN-13 data digits before the check digit: `400638133393`. Weights from the right: 3, 1, 3, 1, and so on.

| Digit | 4 | 0 | 0 | 6 | 3 | 8 | 1 | 3 | 3 | 3 | 9 | 3 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 |
| Product | 4 | 0 | 0 | 18 | 3 | 24 | 1 | 9 | 3 | 9 | 9 | 9 |

$$\sum = 4 + 0 + 0 + 18 + 3 + 24 + 1 + 9 + 3 + 9 + 9 + 9 = 89$$



$$C = (10 - (89 \bmod 10)) \bmod 10 = (10 - 9) \bmod 10 = 1$$

**Output**

The check digit is 1, giving the GTIN-13 `4006381333931`.

#### Structured Text: Check Digit Validation

**Example**

The following function validates a numeric string with a GS1 mod-10 check digit. It uses byte-level access to the string; string-indexing syntax differs between platforms, so the character access is shown with a documented placeholder convention.

```pascal
FUNCTION F_Gs1CheckOk : BOOL
VAR_INPUT
    abyDigits : ARRAY[0..17] OF BYTE;   // ASCII digits, check digit last
    iLen      : INT;                    // total digits including check digit
END_VAR
VAR
    i      : INT;
    iSum   : INT;
    iW     : INT;
    iDigit : INT;
    iCalc  : INT;
    bValid : BOOL;
END_VAR

bValid := (iLen >= 2) AND (iLen <= 18);
iSum := 0;

IF bValid THEN
    iW := 3;                                    // weight for the digit left of the check digit
    FOR i := iLen - 2 TO 0 BY -1 DO
        IF abyDigits[i] < 48 OR abyDigits[i] > 57 THEN
            bValid := FALSE;                    // non-digit character
        ELSE
            iDigit := BYTE_TO_INT(abyDigits[i]) - 48;
            iSum := iSum + iDigit * iW;
            IF iW = 3 THEN iW := 1; ELSE iW := 3; END_IF
        END_IF
    END_FOR
END_IF

IF bValid THEN
    iCalc := (10 - (iSum MOD 10)) MOD 10;
    iDigit := BYTE_TO_INT(abyDigits[iLen - 1]) - 48;
    bValid := (iCalc = iDigit);
END_IF

F_Gs1CheckOk := bValid;
```

Note that ASCII digits `'0'` to `'9'` occupy codes 48 to 57. Type-conversion function names (`BYTE_TO_INT`) vary by PLC platform; verify against the target runtime.

#### Matching Against an Expected Product

A common station rule is "the code on the part must match the product scheduled for this station."

```mermaid
flowchart TD
    A[Result latched] --> B{Good read}
    B -- no --> C[Count no-read, apply no-read policy]
    B -- yes --> D{Length and character checks}
    D -- fail --> E[Reject: malformed data]
    D -- pass --> F{Check digit or format valid}
    F -- fail --> E
    F -- pass --> G{Matches scheduled product}
    G -- no --> H[Reject: wrong product]
    G -- yes --> I{Serial unique}
    I -- no --> J[Reject: duplicate serial]
    I -- yes --> K[Accept and record traceability data]
```

**Key Points**

- Validate in the order **cheapest first** (length, characters, check digit, then semantic and uniqueness checks).
- Treat any validation failure as **not accepted**; never pass an unvalidated string into recipe selection or traceability records.
- Keep a **no-read policy** for each station: reject, retry, divert to manual inspection, or stop the line. The choice is a process and quality decision.

### Handling ASCII and Socket Messages

Fixed-layout fieldbus data are straightforward. **Socket and serial** interfaces send variable-length messages the PLC must frame and parse.

**Example (illustrative ASCII result message)**

```plaintext
RD,000457,GOOD,DM,0105012345678905<GS>21SN0001234,A<CR><LF>
```

Meaning (device-specific): header, result ID, status, symbology (Data Matrix), data, ISO/IEC 15415-style overall grade letter.

**Parsing checklist**

- TCP is a **byte stream**. Accumulate bytes into a buffer and split on the terminator; one read may contain a partial or several messages.
- Validate header, field count, and length before converting values. Count and discard malformed messages.
- Use **timeouts** on every request-response pair; close and reopen sockets after repeated faults.
- Data that can itself contain delimiters (commas, control characters such as GS) need either **length-prefixed fields** or escape rules. Check the reader's documentation for how it encodes special characters.
- Do not rely on locale-dependent number formats; prefer integers.
- Avoid unbounded string operations in a fast control task. Limit the number of bytes processed per scan, or run parsing in a slower task.
- Confirm the available string, conversion, and socket function blocks for the PLC platform; their names and behavior differ.

**Reading modes on a socket**

| Mode | Behavior | Consideration |
| --- | --- | --- |
| Reader as TCP server, PLC as client | PLC connects and receives results | PLC must reconnect after link loss |
| Reader as TCP client, PLC as server | Reader connects and pushes results | Reader must be configured with PLC address and retry |
| Polled request-response | PLC sends trigger command, reader returns result | Simple association by request |
| Unsolicited push | Reader sends results when decoded | Needs duplicate and ID handling |

### Part Tracking and Association

A code read is only useful when its result is tied to the **correct physical item**. On a moving line, the result arrives after the item has moved on, and some items may fail to read.

#### Queue-Based Tracking

- Create **one tracking record per physical item** from a presence sensor, even when no read occurs, so the queue stays aligned with the conveyor.
- Store the encoder count at detection, the unique request ID, and the result when it arrives.
- Use the encoder to act at downstream positions (diverters, pick positions, reject gates).

The encoder count at which an item reaches a downstream station of distance $D$ from the read point is:

$$N_{target} = N_{read} + \frac{D}{R_{enc}} - N_{lead}, \qquad N_{lead} = \frac{v \cdot t_{act}}{R_{enc}}$$

where $R_{enc}$ is the distance per encoder count, $v$ is the conveyor speed, and $t_{act}$ is the actuator response time.

**Example**

$D = 900$ mm, $R_{enc} = 0.1$ mm/count, $v = 600$ mm/s, $t_{act} = 40$ ms, $N_{read} = 250000$.

$$\frac{D}{R_{enc}} = \frac{900}{0.1} = 9000$$



$$N_{lead} = \frac{600 \cdot 0.040}{0.1} = 240$$



$$N_{target} = 250000 + 9000 - 240 = 258760$$

**Output**

The diverter should fire when the encoder reaches 258760 counts. The decoded content only needs to arrive before this count, and the diverter position is determined by the encoder, not by the decode latency.

#### Structured Text: Routing Table Lookup and Sort Decision

**Example**

The following function block takes a validated product code, looks it up in a routing table, and returns a lane number. An unknown code returns lane 0, which the caller treats as the exception lane.

```pascal
TYPE ST_RouteEntry :
STRUCT
    sCode : STRING[20];
    iLane : INT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RouteLookup
VAR_INPUT
    bExecute  : BOOL;
    sCode     : STRING[20];
    iCount    : INT;    // number of valid entries in the table
END_VAR
VAR_IN_OUT
    aTable    : ARRAY[0..99] OF ST_RouteEntry;
END_VAR
VAR_OUTPUT
    bDone     : BOOL;
    bFound    : BOOL;
    iLane     : INT;
END_VAR
VAR
    i      : INT;
    rtExec : R_TRIG;
END_VAR

rtExec(CLK := bExecute);

IF rtExec.Q THEN
    bFound := FALSE;
    iLane  := 0;              // 0 = exception lane
    FOR i := 0 TO iCount - 1 DO
        IF aTable[i].sCode = sCode THEN
            bFound := TRUE;
            iLane  := aTable[i].iLane;
            EXIT;
        END_IF
    END_FOR
    bDone := TRUE;
END_IF

IF NOT bExecute THEN
    bDone := FALSE;
END_IF
```

For large tables or frequent lookups, a database or MES query (with a local fallback) is more suitable than a linear search in the PLC. Consider scan-time impact for tables of several hundred entries.

### Print and Mark Quality Verification

A reader decoding a symbol does not prove the symbol is good. **Verification** grades the code against a standard, so degradation is found before it causes failures downstream.

| Standard | Scope |
| --- | --- |
| ISO/IEC 15416 | Print quality test for 1D (linear) barcodes |
| ISO/IEC 15415 | Print quality test for 2D symbols |
| ISO/IEC TR 29158 (AIM DPM-1-2006) | Quality guideline for direct part marking (DPM) |
| ISO/IEC 15426-1 and -2 | Verifier conformance |
| GS1 General Specifications | Quality requirements for GS1 symbols |

#### Grading Parameters (ISO/IEC 15415 for 2D, summary)

| Parameter | What it describes |
| --- | --- |
| Symbol contrast | Difference between light and dark module reflectance |
| Modulation | Uniformity of module reflectance within a symbol |
| Fixed pattern damage | Condition of finder and clock patterns |
| Decode | Whether the reference decode algorithm succeeds |
| Axial nonuniformity | Aspect-ratio distortion |
| Grid nonuniformity | Deviation of module centers from an ideal grid |
| Unused error correction | Remaining error-correction capacity |
| Reflectance margin | Margin for lighting and sensor variations |

Each parameter receives a grade from 0 to 4 (or A to F), and the **overall symbol grade is the lowest** of the individual grades. The report also states the aperture, wavelength, and lighting angle used, which are part of the grade definition.

| Overall grade | Letter | General meaning |
| --- | --- | --- |
| 4 | A | Excellent |
| 3 | B | Good |
| 2 | C | Acceptable |
| 1 | D | Marginal |
| 0 | F | Fail |

Acceptance thresholds are set by the customer or industry specification (for example, a minimum grade of C or B at the point of marking).

**Key Points**

- **In-line reader grading** is not identical to a calibrated verifier's grade unless the reader is specifically a verifier. Use a calibrated verifier for acceptance audits, and the reader's quality metric for **trend monitoring**.
- Grade at the **point of marking** and again where reads are critical. Marks degrade through handling, wear, and cleaning.
- Record the grade with the part serial for traceability when required.

### OCR and OCV

#### OCR versus OCV

| Task | Question | Output |
| --- | --- | --- |
| OCR | What text is printed here? | Recognized string and per-character confidence |
| OCV | Is the expected text present and acceptably printed? | Pass or fail with quality score |

OCV is generally **more robust** when the expected string is known (for example the lot code and date), because the system compares against the expectation instead of searching the full character set.

#### OCR Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Template (font-trained) matching | Characters matched against trained templates of a fixed font | Fast, reliable on stable printing | Sensitive to font changes and character deformation |
| Feature-based classifiers | Features such as strokes and holes classified by a trained model | Tolerates some variation | Needs training data |
| Deep-learning OCR | Neural network trained on character or line images | Handles variable fonts, curved surfaces, low contrast, dot-matrix | Needs training data, validation, and compute; model change control |
| Cloud or generic OCR engines | General-purpose text recognition | Flexible for documents | Not tuned for industrial marks; latency and data-privacy concerns |

#### Typical Industrial OCR Tasks

| Task | Notes |
| --- | --- |
| Date and lot codes on packaging | Often inkjet or dot-matrix; variable contrast; use OCV where possible |
| Serial numbers on metal | Laser etch or dot peen; needs specialized lighting |
| Tire sidewall (DOT) codes | Low contrast, raised characters; typically 3D or structured lighting |
| Label text verification | Compare to the product database |
| License plates and container IDs | Variable conditions, outdoor lighting, motion |
| Seven-segment and display reading | Fixed fonts; check segment contrast |

#### Image Requirements for OCR

- Characters should be approximately **20 to 40 pixels tall** for reliable recognition, with stroke widths of at least 2 to 3 pixels [Inference: ranges depend on font and engine; verify with a pilot].
- **Uniform contrast** across the text; control reflections and shadows.
- **Consistent presentation**: orientation, distance, and angle within the engine's tolerance. Many engines can tolerate rotation up to some tens of degrees; strongly curved text needs unwarping or a curved-text model.
- **Fixed lighting**: strobes and shrouds to reduce ambient variation.

**Example**

Characters are 3.0 mm tall. The camera covers a 90 mm wide field with a 3000-pixel-wide sensor.

$$R_{px} = \frac{90}{3000} = 0.03 \text{ mm/pixel}$$



$$H_{px} = \frac{3.0}{0.03} = 100 \text{ pixels}$$

**Output**

Characters are about 100 pixels tall, much more than the 20 to 40 pixel guideline. The resolution can therefore be reduced (for example by using a lower-resolution sensor or a wider field of view), which also reduces processing time.

#### OCR Confidence and Acceptance

OCR engines return a **per-character score**. A common rule is to accept a string only when:

- The string length equals the expected length (or lies within the allowed range).
- Every character passes the **minimum confidence** threshold.
- The string passes **format and check rules** (for example date validity, month between 01 and 12).

$$S_{string} = \min_{j} s_j$$

where $s_j$ is the confidence of character $j$. Using the minimum rather than the average prevents one doubtful character from being masked by many good ones.

Characters that are frequently confused are worth special handling:

| Pair | Typical confusion |
| --- | --- |
| 0 and O | Zero versus letter O |
| 1, I, and l | One, capital I, lowercase L |
| 5 and S | Five versus S |
| 8 and B | Eight versus B |
| 2 and Z | Two versus Z |

Constrain character classes per position where the format is known (for example digits only in a numeric field), which removes many errors.

#### OCV Example Logic

```mermaid
flowchart TD
    A[Trigger and capture] --> B[Locate text region]
    B --> C[Segment characters]
    C --> D[Classify characters with confidence]
    D --> E{Length matches expected}
    E -- no --> F[Fail: length]
    E -- yes --> G{All characters at or above minimum confidence}
    G -- no --> H[Fail: low confidence]
    G -- yes --> I{Content equals expected string}
    I -- no --> J[Fail: wrong content]
    I -- yes --> K[Pass]
```

**Key Points**

- Prefer **OCV against a known expected string** to open-ended OCR whenever the process can supply the expectation (from an order, schedule, or recipe).
- Use **position-constrained character classes** and **date or checksum validation** to reduce misreads.
- For deep-learning OCR, apply documented **dataset collection, labeling, validation, and change-control** procedures, and revalidate after retraining or software updates [Inference: regulated industries typically require formal change control].

### Multi-Code and Multi-Read Handling

Some applications present several codes at once: a pallet with multiple labels, a tray with many Data Matrix marks, or a carrier with several parts.

| Challenge | Approach |
| --- | --- |
| Several codes in one image | Configure the reader for **multi-code** or **multi-symbol** mode; define the maximum number of codes |
| Matching each code to a position | Return the **position (x, y) and angle** of each code with its data |
| Ordering results | Sort by position (for example left to right) in the reader or in the PLC |
| Variable code count | Return the count and compare with the expected count |
| Duplicate codes in one tray | Check uniqueness within the tray |
| Limited fieldbus data size | Use a socket or OPC UA for long result lists, or return the list in several handshaked pages |

**Example**

A tray holds 12 parts, each marked with a Data Matrix code. The reader returns 12 results with positions. The PLC checks:

$$N_{read} = N_{expected} = 12$$

and compares each code's grid position to the tray map. If one code is missing, the PLC identifies the empty or unreadable cell from the position data and marks that part for manual handling.

### Duplicate and Stale Read Suppression

In free-run or gated modes, the reader may decode the same symbol several times.

| Technique | Description |
| --- | --- |
| Result ID or acquisition counter | Detect new versus repeated results |
| Debounce time | Ignore identical data within a time window |
| Read window with first-good-read | Stop reading after the first valid decode in a trigger window |
| Same-data-and-position check | Suppress identical data at an unchanged position |
| Presence-sensor gating | Accept reads only while the sensor reports an item |

Be careful with time-based debounce on lines where **two consecutive items legitimately carry the same code** (for example identical products with the same product code). For serials, uniqueness makes duplicates a fault; for product codes, duplicates are normal. Choose the rule per field type.

### Read Rate and Performance Metrics

$$\text{Read rate} = \frac{N_{good}}{N_{total}} \times 100\%$$



$$\text{No-read rate} = \frac{N_{no\text{-}read}}{N_{total}} \times 100\%$$



$$\text{Misread rate} = \frac{N_{wrong}}{N_{good}} \times 100\%$$

A **misread** is a decode that returns incorrect data without flagging an error. Misreads are more dangerous than no-reads because they pass unnoticed. Symbologies with check digits, strong error correction, and format validation reduce the misread rate.

**Example**

Over a shift, 20000 items are presented. The reader returns 19840 good reads and 160 no-reads. An audit of 2000 good reads found 1 wrong value.

$$\text{Read rate} = \frac{19840}{20000} \times 100\% = 99.2\%$$



$$\text{No-read rate} = \frac{160}{20000} \times 100\% = 0.8\%$$



$$\text{Misread rate (sample)} = \frac{1}{2000} \times 100\% = 0.05\%$$

**Output**

The read rate is 99.2% and the no-read rate is 0.8%. The sample misread rate of 0.05% corresponds to about 10 misreads in 19840 good reads if the sample is representative [Inference: one event in a sample of 2000 gives very wide statistical uncertainty; audit a larger sample before drawing conclusions].

Targets vary by application: traceability for safety-critical products typically demands very high read rates and near-zero tolerance for misreads, which drives the choice of symbology, error correction, verification, and cross-checks.

### Traceability and System Integration

| Layer | Role |
| --- | --- |
| Reader | Decodes and returns data and quality metrics |
| PLC | Controls sequence, validates data, tracks items, triggers actuation |
| Line controller / MES | Stores genealogy (serial, lot, process data, result), manages work orders |
| Database / historian | Long-term records, audit trail |
| ERP / WMS | Orders, inventory, logistics |

**Traceability record (typical fields)**

| Field | Example |
| --- | --- |
| Item identifier | Serial number from the code |
| Timestamp | Synchronized clock (NTP or PTP) |
| Station ID | Which reader and PLC |
| Read result and grade | Good read, grade B |
| Job or recipe | Reader job ID and product ID |
| Process data | Torque value, test result, machine parameters |
| Operator or shift | When relevant |
| Image reference | Stored image for failed reads |

**Key Points**

- Use **store-and-forward** buffering in the PLC or edge device so that records are not lost when the network or database is unavailable.
- Keep a **local ring buffer** of recent results for diagnosis.
- Include **time synchronization** so records from different stations can be correlated.
- Protect traceability data with access control; serials and lot data can have regulatory or commercial significance.

### Environment, Mounting, and Maintenance

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Ambient light | Contrast variation; false triggers | Shrouds, filters, strobed lighting, readers with their own illumination |
| Reflections and glare | Saturated or unreadable codes | Polarization, angled mounting (tilt the reader slightly off the perpendicular), diffuse light |
| Dust, oil, moisture | Lens and window contamination | IP-rated housings, air curtains, cleaning schedule |
| Vibration | Blur; shifting alignment | Rigid mounts, short exposure |
| Temperature | Drift of LED output and focus | Thermal management, recalibration |
| Label placement variation | Code leaves the field of view | Larger field of view, multi-reader setups, guiding fixtures |
| Wrap-around and curved surfaces | Distortion and partial visibility | Multiple readers, mirrors, or specialized lenses |
| Wear of marks | Falling contrast over time | Re-marking, verification, higher error correction |
| Electrical noise | Communication errors | Shielded cables, correct grounding |

**Maintenance practices**

- Clean the window and illumination on a schedule.
- Monitor **read rate**, **average grade**, and **decode time** trends.
- Back up reader configuration (jobs, trigger settings, output format) together with the PLC project.
- Record firmware versions and re-test after updates, because decoding and timing behavior can change.

### Commissioning Workflow

1. **Specify requirements.** Symbologies, content format, marking method, speed, positioning tolerance, throughput, quality grade, traceability needs, and interface.
2. **Collect sample parts.** Include worst-case marks (faded, scratched, curved, reflective) and different batches.
3. **Prototype imaging.** Determine lighting, distance, angle, and exposure; measure pixels per module or character height.
4. **Configure the reader.** Symbologies enabled (disable unused ones to reduce false decodes), field of view, trigger mode, output format, job configuration.
5. **Configure the network and process image.** Install description files, assign addresses, map signals, verify byte and character order with test strings.
6. **Verify the handshake.** Normal reads, no-reads, wrong job, stale result, device reboot, cable removal.
7. **Verify tracking.** Run a known sequence with unique codes and seeded no-reads; confirm each item is routed correctly.
8. **Validate performance.** Measure read rate, no-read rate, and misread rate on a statistically meaningful sample; verify timing at maximum line speed.
9. **Verify quality grading** (where required) with a calibrated verifier.
10. **Test restart and fault behavior.** PLC stop and start, reader power cycle, network interruption; confirm the line reaches a defined state.
11. **Document and back up.** Interface specification, reader configuration, PLC code, lighting and optics settings, test results.

### Validation Test Plan

| Test | Method | Acceptance (example, project specific) |
| --- | --- | --- |
| Read rate at line speed | Run representative items at maximum speed | At or above the required read rate |
| Worst-case marks | Use degraded samples | Reads meet requirement or are rejected safely |
| Misread audit | Compare decoded data against ground truth | Misread rate within customer limit |
| Association test | Run items with unique codes and compare routing | Zero misassignments over the defined sample |
| No-read policy | Remove or cover labels | Defined action taken; alarm raised |
| Format and check validation | Send malformed or incorrect strings | All rejected before use |
| Job-change integrity | Change reader jobs repeatedly | No read with the wrong job |
| Network fault | Remove cable, overload network | Safe state; automatic recovery |
| Throughput | Maximum rate at worst-case decode time | Timing budget met with margin |
| Grading (if required) | Calibrated verifier on a sample | Grades at or above the specified minimum |

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Frequent no-reads | Low contrast, poor lighting, code outside field of view, resolution too low | Review saved images; check pixels per module; adjust lighting and position |
| Reads work on paper labels but not on metal marks | DPM contrast and glare | Use DPM lighting (dome, dark-field, polarization); verify mark quality |
| Misreads or wrong data | Poor-quality print, disabled check digit, partial 1D reads | Enable check digits and length validation; fix the symbology settings; improve print |
| Short or truncated 1D reads | No fixed length validation (for example Interleaved 2 of 5) | Fix expected length in the reader and PLC |
| Intermittent reads at high speed | Motion blur, trigger jitter, window too short | Shorten exposure; use a hardware trigger; widen the read window |
| Result belongs to the previous item | No result ID, trigger during Busy, queue misalignment | Add ID matching; check Ready before trigger; verify the tracking queue |
| Wrong characters in the PLC string | Byte order, encoding, buffer length, stale characters | Use DataLength; clear the buffer; verify character order within words |
| Special characters missing (GS, CR, LF) | Reader output formatting, string function stops at control characters | Check reader prefix and suffix settings; handle control characters explicitly |
| Duplicate records | Free-run mode without suppression | Use read window, ID, or debounce logic |
| OCR errors on 0 and O or 1 and I | Unconstrained character set | Constrain per position; use a font-trained model |
| Reads fail after a reader replacement | Different default configuration or firmware | Restore the saved configuration; compare settings |
| Intermittent communication loss | Network faults, IP conflicts, cable issues | Check link statistics; verify addressing; add a heartbeat |
| Grades drift downward over weeks | Marking tool wear, lighting aging, lens contamination | Inspect and service marking equipment; clean and replace lighting |

### Safety, Security, and Regulatory Considerations

- Code readers are **process sensors**, not safety devices. Do not use them in a safety function path unless the product is certified for that purpose; hardwired safety devices stay separate.
- **Laser scanners** and bright illumination may need classification and labeling under laser safety (for example IEC 60825-1) and photobiological safety (for example IEC 62471) standards. Follow the manufacturer's classification.
- **Cybersecurity** (see IEC 62443): disable unused services, change default credentials, segment reader and control networks, restrict configuration access, and protect backups. Use authenticated, encrypted OPC UA connections for supervisory access.
- **Data integrity**: protect configuration from unauthorized changes, since modified decode or output settings can silently alter results.
- **Regulatory marking requirements** exist in several sectors (for example Unique Device Identification for medical devices, serialization and aggregation in pharmaceuticals, GS1 standards in retail and healthcare, AIAG and ODETTE labeling in automotive). Confirm the standards and jurisdiction applicable to the product.
- Apply **change control** to reader jobs, validation rules, and any learned OCR models where records support regulated quality systems.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Single "good read" bit only | "No result" confused with "no read" | Provide ResultValid, GoodRead, NoRead, and Error |
| Ignoring DataLength | Stale characters from a previous longer string | Copy only DataLength bytes; clear destination first |
| Leaving all symbologies enabled | False decodes from background patterns | Enable only the symbologies in use |
| No length or check-digit validation | Misreads and short reads pass unnoticed | Validate length, characters, and check digits |
| Triggering while the reader is busy | Lost reads | Check Ready; hold the trigger until acknowledged |
| No trigger or result IDs | Stale or duplicated results | Echo TriggerId; compare counters |
| Time-based association instead of encoder position | Misrouting when speed changes | Use encoder-based tracking |
| No no-read policy | Unchecked items continue downstream | Define and test the policy |
| Choosing the reader before testing lighting on DPM | Low read rates | Prototype lighting with real marked parts |
| Treating reader grade as a verifier grade | Disputes over code quality | Use a calibrated verifier for acceptance; use reader metrics for trends |
| Unconstrained OCR | Look-alike character errors | Constrain per position; prefer OCV with a known string |
| Parsing without framing on TCP | Partial or merged messages | Buffer and split on terminators |
| No configuration backup | Long recovery after device failure | Back up and version reader configuration |
| Uncontrolled firmware updates | Behavior changes | Retest after updates; keep a rollback copy |

### Conclusion

Barcode, 2D code, and OCR integration succeeds when marking quality, imaging, reader configuration, PLC interface, and data validation are designed as one chain. Reliable systems use symbologies suited to the part and specification, enough pixels per module or character, lighting matched to the surface, a handshake with result IDs, length-aware string handling, layered validation (format, check digit, context, uniqueness), and encoder-based tracking so each decoded value is tied to the right item. Quantitative checks (pixels per module, exposure time versus blur, read-window frames, reject or divert counts, and read and misread rates) make the design verifiable, and validation with degraded samples at line speed confirms it behaves as intended. Signal names, string handling, timing, and decoder behavior vary by manufacturer, firmware, and PLC platform, so confirm specifics against current documentation and validate on the actual line.

**Related Topics**

- Direct part marking methods and verification (laser, dot peen, inkjet)
- GS1 General Specifications and Application Identifiers
- ISO/IEC 15415, ISO/IEC 15416, and AIM DPM quality grading
- OPC UA Auto-ID companion specification (OPC 30144)
- RFID integration for identification without line of sight
- Machine vision lighting, optics, and calibration
- Deep-learning OCR deployment and model change control
- Conveyor tracking, sorting, and diverter design
- Serialization, aggregation, and track-and-trace systems
- MES integration and product genealogy
- PROFINET, EtherNet/IP, and EtherCAT device integration
- Industrial network segmentation and IEC 62443 security