## Quality Data Collection


Quality data collection captures measurements, inspection results, process parameters, and defect information at the machine, links them to the specific part, lot, order, and process context that produced them, and delivers them to the Manufacturing Execution System (MES) for traceability, statistical process control (SPC), disposition, and continuous improvement. In a PLC-centric architecture, the PLC is the point of first capture: it acquires gauge, vision, and sensor data, evaluates limits, makes real-time accept/reject decisions, and sequences handshakes with the MES. The MES owns specifications, sampling plans, genealogy storage, nonconformance workflow, and long-term statistical analysis.

**Key Points**

- Quality data has three inseparable parts: the **measured value**, its **context** (part ID, lot, order, recipe, station, tool, operator, timestamp), and its **validity** (gauge status, calibration state, data quality flag). A value without context cannot be traced, and a value without validity cannot be trusted.
- Distinguish **variable data** (continuous measurements such as diameter or torque) from **attribute data** (pass/fail, defect counts, categorical codes). Variable data carries far more information and supports capability analysis.
- Make the **real-time disposition decision** in the PLC (accept, reject, rework, hold) against limits that the MES supplies as versioned recipe or specification data. Do not hard-code limits in logic.
- Use **tracking identifiers** (serial number, data matrix, RFID, lot ID) and bind each result to the identifier at the point of measurement, so genealogy remains correct even when parts are buffered or re-sequenced.
- Process data (what the machine did) and product data (what the part measured) are both needed. Correlating them is what turns quality data into root-cause information.
- Use **store-and-forward** delivery with idempotent keys so no result is lost or duplicated during network outages or restarts.
- Measurement system quality (gauge repeatability and reproducibility, calibration status) limits everything downstream. Control charts and capability indices computed from a poor measurement system are misleading.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **Characteristic** | A measurable or inspectable property of a part or process (bore diameter, weld current, label present). |
| **Specification limits (LSL, USL)** | Lower and upper limits defined by design or customer requirements. |
| **Control limits (LCL, UCL)** | Limits calculated from process data that describe natural process variation. They are not specification limits. |
| **Nominal / target** | The intended value of a characteristic. |
| **Variable data** | Continuous numeric measurement. |
| **Attribute data** | Pass/fail, conforming/nonconforming, or defect counts. |
| **Subgroup (sample)** | A small set of measurements taken close together in time under the same conditions, used for control charts. |
| **Genealogy (traceability)** | The recorded linkage between a finished item and the materials, processes, equipment, and results that produced it. |
| **Disposition** | The decision on what to do with a part or lot: accept, reject (scrap), rework, hold, or deviate. |
| **Nonconformance (NC)** | A recorded failure to meet a requirement. |
| **Gauge R&R** | Measurement system analysis quantifying repeatability and reproducibility. |
| **First-pass yield (FPY)** | Fraction of units that pass all steps without rework or repair. |

#### Types of Quality Data at the Machine Level

| Data Type | Example Source | Typical Form |
| --- | --- | --- |
| **Dimensional measurement** | Gauges, LVDT, laser sensors, CMM interface | Variable |
| **Process parameter** | Torque, press force and displacement, weld current, temperature, fill weight, pressure | Variable (often a curve or a summary of one) |
| **Vision inspection result** | Camera system | Attribute plus optional measurements and image reference |
| **Presence/orientation check** | Photoelectric or proximity sensors | Attribute |
| **Leak and functional test** | Test stand | Variable plus pass/fail |
| **Weight and check-weigher** | Load cell | Variable |
| **Code verification** | Barcode or data matrix reader grade | Attribute plus grade |
| **Operator-entered defect** | HMI selection | Attribute (coded) |
| **Reject/scrap count** | Diverter counters | Attribute (count) |

#### Quality Data Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" font-family="sans-serif">

<title>Quality Data Collection Flow (svg_diagram)</title>

<rect width="900" height="380" fill="`#ffffff`" />

<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111827`">Quality Data Collection Flow (svg_diagram)</text>

<rect x="20" y="60" width="150" height="80" rx="6" fill="`#fef9c3`" stroke="`#a16207`" />

<text x="95" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="`#713f12`">Sensors / Gauges</text>

<text x="95" y="108" text-anchor="middle" font-size="11" fill="`#854d0e`">Vision, torque, force,</text>

<text x="95" y="124" text-anchor="middle" font-size="11" fill="`#854d0e`">weight, leak test</text>

<rect x="215" y="60" width="150" height="80" rx="6" fill="`#dcfce7`" stroke="`#166534`" />

<text x="290" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="`#14532d`">PLC</text>

<text x="290" y="108" text-anchor="middle" font-size="11" fill="`#166534`">Acquire, bind to ID,</text>

<text x="290" y="124" text-anchor="middle" font-size="11" fill="`#166534`">evaluate, disposition</text>

<rect x="410" y="60" width="150" height="80" rx="6" fill="`#cffafe`" stroke="`#0e7490`" />

<text x="485" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="`#164e63`">Edge / Buffer</text>

<text x="485" y="108" text-anchor="middle" font-size="11" fill="`#155e75`">Store-and-forward,</text>

<text x="485" y="124" text-anchor="middle" font-size="11" fill="`#155e75`">protocol translation</text>

<rect x="605" y="60" width="150" height="80" rx="6" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="680" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1e3a8a`">MES</text>

<text x="680" y="108" text-anchor="middle" font-size="11" fill="`#1e40af`">Genealogy, SPC,</text>

<text x="680" y="124" text-anchor="middle" font-size="11" fill="`#1e40af`">NC workflow</text>

<rect x="790" y="60" width="95" height="80" rx="6" fill="`#ede9fe`" stroke="`#5b21b6`" />

<text x="837" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="`#3b0764`">QMS / ERP</text>

<text x="837" y="108" text-anchor="middle" font-size="11" fill="`#4c1d95`">CAPA, audit,</text>

<text x="837" y="124" text-anchor="middle" font-size="11" fill="`#4c1d95`">reports</text>

<line x1="170" y1="100" x2="213" y2="100" stroke="`#374151`" stroke-width="2" marker-end="url(#qarr)" />

<line x1="365" y1="100" x2="408" y2="100" stroke="`#374151`" stroke-width="2" marker-end="url(#qarr)" />

<line x1="560" y1="100" x2="603" y2="100" stroke="`#374151`" stroke-width="2" marker-end="url(#qarr)" />

<line x1="755" y1="100" x2="788" y2="100" stroke="`#374151`" stroke-width="2" marker-end="url(#qarr)" />

<rect x="215" y="200" width="150" height="70" rx="6" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="290" y="228" text-anchor="middle" font-size="13" font-weight="bold" fill="`#7f1d1d`">Reject / Divert</text>

<text x="290" y="248" text-anchor="middle" font-size="11" fill="`#991b1b`">Real-time actuator</text>

<line x1="290" y1="140" x2="290" y2="198" stroke="`#374151`" stroke-width="2" marker-end="url(#qarr)" />

<rect x="605" y="200" width="280" height="70" rx="6" fill="`#f3f4f6`" stroke="`#4b5563`" />

<text x="745" y="226" text-anchor="middle" font-size="13" font-weight="bold" fill="`#111827`">Reference data to PLC</text>

<text x="745" y="246" text-anchor="middle" font-size="11" fill="`#374151`">Limits, recipe, sampling plan,</text>

<text x="745" y="260" text-anchor="middle" font-size="11" fill="`#374151`">order and lot context</text>

<line x1="680" y1="200" x2="680" y2="142" stroke="`#374151`" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#qarr)" />

<line x1="605" y1="235" x2="367" y2="140" stroke="`#374151`" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#qarr)" />

<text x="450" y="330" text-anchor="middle" font-size="12" fill="`#374151`">Solid arrows: results and events upward. Dashed arrows: specifications and context downward.</text>

</svg>

---

### Acquisition Architecture

#### Sources and Interfaces

| Source | Typical Interface | Notes |
| --- | --- | --- |
| **Analog sensors (LVDT, load cell, pressure)** | Analog input module, IO-Link, or fieldbus | Resolution, filtering, and sampling rate drive achievable measurement quality. |
| **Smart gauges and measurement devices** | RS-232/485 serial, Modbus, EtherNet/IP, PROFINET | Often send a value plus a status or "valid" flag. Honor the flag. |
| **Vision systems** | Ethernet (vendor protocol, TCP socket, EtherNet/IP, PROFINET, OPC UA) | Trigger/result handshake. Images are usually stored by the vision system or an edge server, with the PLC passing a file or record reference. |
| **Code readers** | Ethernet or fieldbus | Read result and optionally print-quality grade. |
| **Torque and tightening controllers, weld controllers, test stands** | Fieldbus, OPC UA, or a vendor protocol | Provide summary results and sometimes full curves. |
| **Operator HMI** | PLC tags | Coded defect entry and manual inspection results. |
| **Fast measurement** | Hardware-triggered capture, high-speed counter, or time-stamped input | Needed when scan-based sampling cannot resolve the event. |

#### Scan-Based vs. Hardware-Based Capture

A PLC sampling analog values in its scan cycle samples at a rate bounded by the cycle time and task jitter, so fast signals (press force curves, vibration) are usually captured by a dedicated device (a measurement module, test controller, or edge DAQ) that returns the curve or its features. The PLC then receives summary values such as peak, final value, slope, or an integral. [Inference: a general rule of thumb is that scan-based sampling suits phenomena changing over tens of milliseconds or slower, but the right choice depends on the signal bandwidth and the decision required.]

#### Triggering and Handshake Patterns

Reliable result capture uses an explicit handshake rather than reading a value "when it looks ready." A typical pattern with a vision system or smart gauge:

```mermaid
sequenceDiagram
    participant P as PLC
    participant G as Gauge / Vision
    participant M as MES
    P->>P: Part arrives, ID read
    P->>G: Trigger measurement (with part ID)
    G-->>P: Busy
    G-->>P: Result + Valid flag + Echoed part ID
    P->>P: Check echoed ID matches, evaluate limits
    P->>P: Apply disposition (accept or reject)
    P->>M: Publish result record (event ID, part ID, values)
    M-->>P: Acknowledge event ID
    P->>G: Clear trigger / Ready for next
```

Key rules:

- Echo or confirm the **part identifier** from the device, and reject a result whose ID does not match the part in the station. This catches stale data and ordering errors.
- Use a **timeout** on the measurement. A missing result is its own outcome (`NO_RESULT`), never an implicit pass.
- Use **one-scan edge-triggered** handshakes with explicit acknowledgment bits so results are neither missed nor processed twice.
- Treat the device's **valid or ready** flag as part of the data. An out-of-range value with the valid flag low is a gauge fault, not a nonconforming part.

---

### PLC-Side Implementation

The following Structured Text (IEC 61131-3) examples are vendor-neutral. Enumeration syntax, array handling, system-time functions, and retentive-memory declarations differ between platforms (CODESYS, TwinCAT, Siemens, Rockwell), so adapt and verify them for the target runtime.

#### Result Types and Record Structure

```iecst
TYPE E_Disposition :
(
    Pending   := 0,
    Accept    := 1,
    RejectOOS := 2,   // out of specification
    Rework    := 3,
    Hold      := 4,
    NoResult  := 5,   // measurement timeout or device not valid
    GaugeFault := 6,  // device fault, calibration expired
    Bypassed  := 7    // station bypassed by authorized user
) UINT;
END_TYPE

TYPE ST_Characteristic :
STRUCT
    uiCharId     : UINT;     // characteristic identifier from the specification
    rValue       : REAL;
    rLSL         : REAL;
    rUSL         : REAL;
    bValid       : BOOL;     // device-reported validity
    bInSpec      : BOOL;
END_STRUCT
END_TYPE

TYPE ST_QualityRecord :
STRUCT
    ulRecordId    : ULINT;   // monotonic, persisted across restarts
    sPartId       : STRING(40);
    sLotId        : STRING(24);
    udiOrderId    : UDINT;
    uiStationId   : UINT;
    uiSpecVersion : UINT;    // version of limits used for this decision
    ulTimestampMs : ULINT;   // UTC epoch milliseconds
    eDisposition  : E_Disposition;
    uiFailedChar  : UINT;    // first failing characteristic ID, 0 if none
    uiCharCount   : UINT;
    aChars        : ARRAY[0..7] OF ST_Characteristic;
END_STRUCT
END_TYPE
```

Recording `uiSpecVersion` with each decision is essential. If the MES changes a limit mid-shift, the record shows which limit set produced the disposition.

#### Limit Evaluation

```iecst
FUNCTION_BLOCK FB_LimitCheck
VAR_INPUT
    rValue    : REAL;
    rLSL      : REAL;
    rUSL      : REAL;
    bValid    : BOOL;
    bHasLSL   : BOOL := TRUE;   // one-sided specs are common (for example, max torque only)
    bHasUSL   : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    bInSpec   : BOOL;
    bEvaluated : BOOL;          // FALSE if input not valid
END_VAR

bEvaluated := bValid;
bInSpec    := FALSE;

IF bValid THEN
    bInSpec := TRUE;
    IF bHasLSL AND (rValue < rLSL) THEN bInSpec := FALSE; END_IF
    IF bHasUSL AND (rValue > rUSL) THEN bInSpec := FALSE; END_IF
END_IF
```

Handle **one-sided specifications** explicitly. A torque limit with only a minimum should not be tested against a default upper limit of zero.

Do not compare `REAL` values for equality. Boundary behavior (a value exactly at the limit counts as in-spec) should be a documented rule, and the measurement resolution should be finer than the tolerance. Float representation and gauge resolution both affect boundary cases.

#### Station Disposition Logic

```iecst
FUNCTION_BLOCK FB_StationDisposition
VAR_INPUT
    bResultReady   : BOOL;     // one-scan pulse: all characteristics captured
    bTimeout       : BOOL;     // measurement did not complete in time
    bGaugeOk       : BOOL;     // device healthy and calibration valid
    bBypass        : BOOL;     // authorized bypass active
    uiCharCount    : UINT;
    abInSpec       : ARRAY[0..7] OF BOOL;
    abEvaluated    : ARRAY[0..7] OF BOOL;
END_VAR
VAR_OUTPUT
    eDisposition   : E_Disposition;
    uiFirstFail    : UINT;      // index of first failing characteristic, 0 = none
    bDone          : BOOL;
END_VAR
VAR
    i : UINT;
    bAllPass : BOOL;
    bAllEval : BOOL;
END_VAR

bDone := FALSE;

IF bResultReady OR bTimeout THEN
    uiFirstFail := 0;
    bAllPass := TRUE;
    bAllEval := TRUE;

    IF bBypass THEN
        eDisposition := E_Disposition.Bypassed;
    ELSIF NOT bGaugeOk THEN
        eDisposition := E_Disposition.GaugeFault;
    ELSIF bTimeout THEN
        eDisposition := E_Disposition.NoResult;
    ELSE
        FOR i := 0 TO uiCharCount - 1 DO
            IF NOT abEvaluated[i] THEN
                bAllEval := FALSE;
            ELSIF NOT abInSpec[i] THEN
                bAllPass := FALSE;
                IF uiFirstFail = 0 THEN uiFirstFail := i + 1; END_IF
            END_IF
        END_FOR

        IF NOT bAllEval THEN
            eDisposition := E_Disposition.NoResult;
        ELSIF bAllPass THEN
            eDisposition := E_Disposition.Accept;
        ELSE
            eDisposition := E_Disposition.RejectOOS;
        END_IF
    END_IF
    bDone := TRUE;
END_IF
```

Design principles shown here:

- The default outcome for any problem is **not accept**. Missing results, invalid gauges, and timeouts each produce a distinct non-accept disposition so they remain visible in the data.
- `Bypassed` is recorded as its own value, and entering a bypass should require authorization and generate an audit event.
- Out-of-specification and gauge-fault outcomes lead to different actions (scrap vs. maintenance), so they must not be merged.

#### Part-Tracking Queue (Shift Register)

When the measurement station is not at the point where the identifier is read, the PLC tracks which part is where. A common method is a FIFO or shift register indexed by position, advanced by a conveyor encoder or index signal. Each slot holds the part ID and its accumulated results, and the reject actuator fires when the slot that failed arrives at the diverter.

```iecst
TYPE ST_TrackSlot :
STRUCT
    sPartId      : STRING(40);
    eDisposition : E_Disposition;
    bOccupied    : BOOL;
END_STRUCT
END_TYPE

// Called once per index pulse (rising edge of the tracking signal)
// aTrack : ARRAY[0..N] OF ST_TrackSlot  (declared retentive where parts must survive restart)
FOR i := UDINT_TO_UINT(N) TO 1 BY -1 DO
    aTrack[i] := aTrack[i - 1];
END_FOR
aTrack[0].bOccupied    := bPartAtEntry;
aTrack[0].sPartId      := sEntryPartId;
aTrack[0].eDisposition := E_Disposition.Pending;
```

Common failure modes include a missed index pulse (the register slips by one and every subsequent reject hits the wrong part), a jam that moves parts without pulses, and a restart with parts of unknown position. Mitigations include a verification sensor or re-read of the identifier downstream of the tracking region, a defined recovery routine that quarantines parts in uncertain positions, and retentive storage of the register.

#### Reject Confirmation

A reject command is not proof that the part was rejected. Use a confirmation sensor at the reject bin or a downstream sensor that verifies absence, and raise an alarm if a rejected part reaches the next station. For safety-critical or regulated products, a failed reject confirmation should stop the line.

---

### Statistical Process Control

SPC tracks process behavior over time to separate **common-cause** variation from **special-cause** variation. The PLC usually provides data and simple limit checks, and the MES or an edge analytics layer computes charts. Putting heavy statistics in the PLC scan is generally avoided.

#### Variable Control Charts

For subgroups of size $n$, with subgroup means $\bar{x}_j$ and ranges $R_j$, the center lines are the grand mean $\bar{\bar{x}}$ and mean range $\bar{R}$. The $\bar{X}$ chart limits are:

$$UCL_{\bar{x}} = \bar{\bar{x}} + A_2 \bar{R}, \qquad LCL_{\bar{x}} = \bar{\bar{x}} - A_2 \bar{R}$$

and the R chart limits are:

$$UCL_R = D_4 \bar{R}, \qquad LCL_R = D_3 \bar{R}$$

The constants $A_2$, $D_3$, and $D_4$ depend on subgroup size $n$ and come from standard SPC tables.

For individual measurements (subgroup size 1), the Individuals and Moving Range (I-MR) chart uses the average moving range $\overline{MR}$:

$$UCL_X = \bar{x} + 2.66\,\overline{MR}, \qquad LCL_X = \bar{x} - 2.66\,\overline{MR}$$

The factor 2.66 is $3/d_2$ with $d_2 = 1.128$ for moving ranges of two consecutive values. For subgroup-based charts, the process standard deviation can be estimated as $\hat{\sigma} = \bar{R}/d_2$.

#### Attribute Control Charts

| Chart | Data | Typical Use |
| --- | --- | --- |
| **p chart** | Proportion nonconforming, variable subgroup size | Reject rate per lot or hour |
| **np chart** | Number nonconforming, constant subgroup size | Reject count per fixed sample |
| **c chart** | Defects per constant-size unit | Defect count per inspection unit |
| **u chart** | Defects per unit, variable size | Defect rate with varying inspection area |

For a p chart with average proportion $\bar{p}$ and subgroup size $n_j$:

$$UCL = \bar{p} + 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n_j}}, \qquad LCL = \bar{p} - 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n_j}}$$

with the lower limit floored at zero.

#### Process Capability

Capability compares process spread with the specification, and it is meaningful only when the process is in statistical control and the measurement system is adequate.

$$C_p = \frac{USL - LSL}{6\sigma}, \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\; \frac{\mu - LSL}{3\sigma}\right)$$

Here $\sigma$ is the within-subgroup (short-term) standard deviation estimate. The performance indices $P_p$ and $P_{pk}$ use the overall (long-term) standard deviation of all data instead. Acceptance thresholds for $C_{pk}$ (commonly values such as 1.33 or 1.67) are set by customer or company policy, not by a universal standard. [Inference: capability values calculated from small samples carry wide uncertainty, so sample size should be reported alongside the index.]

#### Run Rules (Detection Rules)

Typical rule sets flag special causes beyond a single point outside the control limits. Commonly cited examples include:

| Rule | Pattern |
| --- | --- |
| Rule 1 | One point beyond 3σ from the center line |
| Rule 2 | Several consecutive points on the same side of the center line (commonly 8 or 9, depending on the rule set) |
| Rule 3 | A run of consecutive points steadily increasing or decreasing (commonly 6 to 7) |
| Rule 4 | Two of three consecutive points beyond 2σ on the same side |
| Rule 5 | Four of five consecutive points beyond 1σ on the same side |

Different rule sets (Western Electric, Nelson, AIAG) use slightly different run lengths, so the active rule set should be a documented policy. Using many rules at once increases false alarms.

#### Where Each Calculation Lives

| Calculation | Recommended Location |
| --- | --- |
| Single-part limit check, accept/reject | PLC (real time, deterministic) |
| Rolling subgroup mean and range for simple local trend alarms | PLC, if lightweight, or edge |
| Control limit calculation, run rules, capability indices | MES / SPC engine / edge analytics |
| Long-term trend, Pareto, FPY across lines | MES / data platform |

#### Statistical Example in Code

A lightweight PLC-side rolling mean and a "drift toward limit" warning can give operators early notice even when each part is still in specification:

```iecst
FUNCTION_BLOCK FB_RollingMean
VAR_INPUT
    bNewValue : BOOL;       // one-scan pulse per accepted measurement
    rValue    : REAL;
    bReset    : BOOL;
END_VAR
VAR_OUTPUT
    rMean     : REAL;
    uiCount   : UINT;
    bFull     : BOOL;
END_VAR
VAR
    aBuf      : ARRAY[0..9] OF REAL;   // window of 10
    uiIdx     : UINT;
    lrSum     : LREAL;
    i         : UINT;
END_VAR

IF bReset THEN
    FOR i := 0 TO 9 DO aBuf[i] := 0.0; END_FOR
    uiIdx := 0; uiCount := 0; lrSum := 0.0; bFull := FALSE;
END_IF

IF bNewValue THEN
    IF uiCount = 10 THEN
        lrSum := lrSum - REAL_TO_LREAL(aBuf[uiIdx]);  // remove oldest
    ELSE
        uiCount := uiCount + 1;
    END_IF
    aBuf[uiIdx] := rValue;
    lrSum := lrSum + REAL_TO_LREAL(rValue);
    uiIdx := (uiIdx + 1) MOD 10;
    bFull := (uiCount = 10);
    rMean := LREAL_TO_REAL(lrSum / UINT_TO_LREAL(uiCount));
END_IF
```

Maintaining a running sum can accumulate floating-point rounding error over very long runs. Recompute the sum from the buffer periodically, or use `LREAL` as shown.

---

### Sampling and Inspection Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| **100% inspection** | Every part measured | Safety-critical characteristics, automated in-line checks |
| **Fixed-interval sampling** | One part every N parts or every T minutes | SPC with low-cost manual or offline measurement |
| **Acceptance sampling** | Lot accepted or rejected from a sample according to a plan (for example, ANSI/ASQ Z1.4 for attributes, Z1.9 for variables, and the ISO 2859 and ISO 3951 series) | Incoming and final inspection |
| **First-piece / last-piece** | Inspection at start and end of a run or after changeover | Setup verification |
| **Event-triggered** | Extra sampling after a tool change, restart, or alarm | Process change detection |
| **Skip-lot / reduced** | Lower frequency after demonstrated stability | Mature, stable processes |

The MES normally holds the **sampling plan** (frequency, sample size, characteristics, escalation rules) and communicates the current requirement to the PLC, for example "measure the next part and enter the result." The PLC enforces the requirement by blocking or flagging production until the sample is entered, if the plan demands it.

#### Sample-Required Logic

```iecst
// Count-based sampling trigger
IF bPartCompleted THEN
    udiSinceSample := udiSinceSample + 1;
END_IF

IF (udiSinceSample >= udiSampleInterval) OR bForceSample THEN
    bSampleRequired := TRUE;     // HMI prompts operator; MES notified
END_IF

IF bSampleResultAccepted THEN
    bSampleRequired := FALSE;
    udiSinceSample  := 0;
    bForceSample    := FALSE;
END_IF
```

---

### Genealogy and Traceability

Traceability connects results to the part and to everything that went into it.

| Level | Identifier | Content |
| --- | --- | --- |
| **Item (serialized)** | Serial number or 2D code | Individual measurements and dispositions |
| **Lot / batch** | Lot ID | Aggregate results, material lots consumed |
| **Material** | Supplier lot, component serial | Components linked to the parent assembly |
| **Process** | Equipment ID, tool ID, program/recipe version | Which machine, tool, and settings were used |
| **People and time** | Operator or login, shift, timestamps | Accountability and correlation |

Practical design guidance:

- **Bind results at measurement time.** The PLC writes the part ID with each result, not later in the MES by guessing from timestamps.
- **Record the context versions.** Specification version, recipe version, and software version are part of the record, so historical analysis is reproducible.
- **Capture the consumed components** (for example, scanned component codes at assembly stations) so a defect found later can be traced to material lots, or a bad material lot to all affected products.
- **Use a consistent identification standard.** Item identifiers commonly follow a company or industry scheme (for example, GS1 identifiers, or industry-specific marking standards), and 2D codes are typically verified for readability. Requirements depend on the industry and customer.
- **Plan for rework and re-entry.** Reworked parts re-enter the flow with their history preserved. A new record is appended rather than overwriting the original failure.
- **Support recall queries.** The data model should answer "which finished items contain material lot X?" and "which parts were processed on tool T between two timestamps?" efficiently.

Regulated industries (medical devices, pharmaceuticals, automotive, aerospace, food) impose specific record-keeping, audit-trail, and retention requirements. Examples include FDA 21 CFR Part 11 for electronic records and signatures, ISO 13485 for medical devices, IATF 16949 for automotive, and AS9100 for aerospace. Applicability and detail depend on the product and market, so consult the relevant regulation and quality management system.

---

### Process Data and Curve Capture

Many processes (press fit, crimp, tightening, welding, leak decay) are judged by the shape of a curve rather than a single value.

| Approach | PLC Role | Notes |
| --- | --- | --- |
| **Summary features** | Receive peak, final value, slope, area, timing from the measurement device | Light on bandwidth. Most common to the PLC. |
| **Window/envelope evaluation** | Device or PLC checks that the curve stays within a band | Evaluation usually done in the dedicated controller. |
| **Full curve storage** | PLC forwards a file or reference to the stored curve | Large data. Typically stored by an edge server or the test device. |

A common pattern is to keep the **pass/fail and feature values** in the MES record and store the **raw curve** in a file store or time-series database, referenced by the part ID and timestamp. This keeps the genealogy record compact while still allowing later investigation.

---

### Defect Classification and Operator Entry

#### Defect Code Structure

A controlled defect list gives analyzable data. A hierarchical structure mirrors reason-code design in other manufacturing records:

| Level | Example |
| --- | --- |
| Category | Dimensional / Cosmetic / Functional / Assembly / Material |
| Defect type | Out of tolerance / Scratch / Missing component / Wrong part |
| Location or feature | Bore A / Surface B / Connector 3 |
| Severity | Critical / Major / Minor |

Severity classification (critical, major, minor) is defined by the company or customer quality plan. It determines the disposition path and escalation.

#### Operator Entry Guidelines

- Present only valid defect codes for the current station and product, and keep lists short.
- Capture the **quantity** and the **disposition** (scrap, rework, hold) together with the code.
- Prevent free-text-only entry for data that will be analyzed, but allow an optional comment.
- Record who entered it and when. Allow authorized corrections with an audit trail (who, when, old value, new value, reason).

#### Automatic Counters vs. Part-Level Records

| Method | Strength | Weakness |
| --- | --- | --- |
| **Aggregate counters** (rejects per shift) | Simple, low data volume | No part-level traceability, limited root-cause linkage |
| **Part-level records** | Full genealogy, correlation with process data | More data, requires reliable identification |
| **Hybrid** | Counters for high-volume low-risk checks, part-level for critical characteristics | Requires a clear policy on which is which |

---

### Quality Metrics

Common quality indicators derived from collected data:

$$FPY = \frac{N_{pass\ first\ time}}{N_{started}}, \qquad Rolled\ Throughput\ Yield:\; RTY = \prod_{i=1}^{k} FPY_i$$



$$DPMO = \frac{D}{N_{units} \cdot O} \times 10^{6}$$

with $D$ the number of defects, $N_{units}$ the number of units inspected, and $O$ the number of defect opportunities per unit. The quality factor in Overall Equipment Effectiveness is:

$$Q = \frac{N_{good}}{N_{total}}$$

| Metric | Use |
| --- | --- |
| **FPY / RTY** | Process-chain quality and hidden rework |
| **Scrap rate, rework rate** | Cost and capacity impact |
| **Pareto of defects** | Prioritizing improvement effort |
| **Cp / Cpk / Pp / Ppk** | Process capability |
| **Gauge R&R percentage** | Measurement system adequacy |
| **Cost of poor quality** | Business impact |

---

### MES Integration

#### Transport Options

| Transport | Notes |
| --- | --- |
| **OPC UA** | Structured results and methods, subscription, security. Suits request/response handshakes (for example, "check this serial") as well as publishing. |
| **MQTT (including Sparkplug B)** | Lightweight publish/subscribe for results and events, with birth/death awareness. |
| **Edge gateway / REST** | Gateway buffers and calls MES APIs, convenient for store-and-forward. |
| **Direct database** | Possible, but couples the PLC to a schema. Generally less preferred. |

#### Delivery Semantics

- **At-least-once delivery** from the PLC or edge, with the sender retaining records until the MES acknowledges the record ID.
- **Idempotent receiving**: key records on `(station_id, record_id)` or `(part_id, station_id, operation_seq)` so a replay does not create duplicates.
- **Heartbeat** so the MES can distinguish "no results" from "disconnected."
- **Ordering and timestamps**: use UTC timestamps, and keep the original capture time even when the record is delivered late.

#### Process-Gate (Interlock) Queries

Some stations query the MES before processing, to confirm that the part is allowed to enter (previous operations passed, correct routing, not on hold). The PLC should define fallback behavior if the MES is unreachable: block, allow with local rules, or allow with a flag for later reconciliation. This is a policy and risk decision per product, and for safety-critical or regulated products the default is usually to block.

#### Example Payload

```json
{
  "schemaVersion": "1.1",
  "recordId": 502117,
  "stationId": "SITE1/ASSY/LINE02/ST030",
  "partId": "SN2026111700482",
  "lotId": "L-20261117-04",
  "orderId": "WO-100245",
  "specVersion": 7,
  "timestampUtc": "2026-11-17T05:41:12.384Z",
  "disposition": "ACCEPT",
  "characteristics": [
    {"id": 101, "name": "BoreDiameter", "value": 12.013, "unit": "mm", "lsl": 12.000, "usl": 12.025, "valid": true, "inSpec": true},
    {"id": 102, "name": "TighteningTorque", "value": 8.42, "unit": "Nm", "lsl": 8.00, "usl": 9.00, "valid": true, "inSpec": true}
  ],
  "toolId": "TQ-0457",
  "gaugeCalibrationDue": "2027-02-01",
  "curveRef": "curves/ST030/2026/11/17/SN2026111700482.bin"
}
```

#### Example Schema

```sql
CREATE TABLE quality_record (
    station_id     VARCHAR(64)  NOT NULL,
    record_id      BIGINT       NOT NULL,
    part_id        VARCHAR(40)  NOT NULL,
    lot_id         VARCHAR(24),
    order_id       VARCHAR(40),
    spec_version   INTEGER      NOT NULL,
    captured_utc   TIMESTAMP    NOT NULL,
    disposition    VARCHAR(16)  NOT NULL,
    first_fail_char INTEGER,
    tool_id        VARCHAR(32),
    PRIMARY KEY (station_id, record_id)
);

CREATE TABLE quality_measurement (
    station_id     VARCHAR(64)  NOT NULL,
    record_id      BIGINT       NOT NULL,
    char_id        INTEGER      NOT NULL,
    value_num      NUMERIC(18,6),
    lsl            NUMERIC(18,6),
    usl            NUMERIC(18,6),
    is_valid       BOOLEAN      NOT NULL,
    in_spec        BOOLEAN,
    PRIMARY KEY (station_id, record_id, char_id),
    FOREIGN KEY (station_id, record_id) REFERENCES quality_record (station_id, record_id)
);

CREATE TABLE genealogy_link (
    parent_part_id VARCHAR(40) NOT NULL,
    child_part_id  VARCHAR(40) NOT NULL,   -- component serial or material lot ID
    station_id     VARCHAR(64) NOT NULL,
    linked_utc     TIMESTAMP   NOT NULL,
    PRIMARY KEY (parent_part_id, child_part_id)
);
```

#### Example Queries

First-pass yield by station for the last seven days:

```sql
SELECT station_id,
       COUNT(*) FILTER (WHERE disposition = 'ACCEPT')::NUMERIC / COUNT(*) AS fpy,
       COUNT(*)                                                        AS parts
FROM   quality_record
WHERE  captured_utc >= CURRENT_TIMESTAMP - INTERVAL '7 days'
GROUP  BY station_id
ORDER  BY fpy;
```

Recall-style trace: all finished parts containing a given component lot:

```sql
SELECT parent_part_id
FROM   genealogy_link
WHERE  child_part_id = 'MATLOT-88213';
```

---

### Worked Example

**Scenario:** A bore diameter has specification limits $LSL = 12.000$ mm and $USL = 12.025$ mm. Five subgroups of $n = 5$ parts were measured, giving the following subgroup means and ranges (mm).

| Subgroup | $\bar{x}_j$ | $R_j$ |
| --- | --- | --- |
| 1 | 12.012 | 0.008 |
| 2 | 12.014 | 0.006 |
| 3 | 12.011 | 0.009 |
| 4 | 12.013 | 0.007 |
| 5 | 12.015 | 0.010 |

For $n = 5$, the SPC table constants are $A_2 = 0.577$, $D_3 = 0$, $D_4 = 2.114$, and $d_2 = 2.326$.

1. Grand mean: $\bar{\bar{x}} = (12.012 + 12.014 + 12.011 + 12.013 + 12.015)/5 = 12.013$ mm
2. Mean range: $\bar{R} = (0.008 + 0.006 + 0.009 + 0.007 + 0.010)/5 = 0.008$ mm
3. $\bar{X}$ chart limits: $UCL = 12.013 + 0.577 \times 0.008 = 12.013 + 0.004616 \approx 12.0176$ mm, and $LCL = 12.013 - 0.004616 \approx 12.0084$ mm
4. R chart limits: $UCL_R = 2.114 \times 0.008 = 0.0169$ mm, and $LCL_R = 0$
5. Within-subgroup sigma estimate: $\hat{\sigma} = \bar{R}/d_2 = 0.008/2.326 \approx 0.00344$ mm
6. Capability:
   - $C_p = (12.025 - 12.000)/(6 \times 0.00344) = 0.025/0.02064 \approx 1.21$
   - $C_{pu} = (12.025 - 12.013)/(3 \times 0.00344) = 0.012/0.01032 \approx 1.16$
   - $C_{pl} = (12.013 - 12.000)/(3 \times 0.00344) = 0.013/0.01032 \approx 1.26$
   - $C_{pk} = \min(1.16, 1.26) \approx 1.16$

Five subgroups are far too few to set reliable limits, and the example is illustrative. In practice, limits are calculated from a longer stable period (commonly 20 to 25 or more subgroups) and then used to monitor future data.

The process is centered slightly above the middle of the tolerance (nominal midpoint is 12.0125 mm), which is why $C_{pk} < C_p$. A $C_{pk}$ of about 1.16 would fall below a 1.33 target if the plant policy used that value, so the process would need centering or variation reduction.

**Output** (summary)

| Quantity | Value |
| --- | --- |
| Grand mean | 12.013 mm |
| $\bar{X}$ chart UCL / LCL | 12.0176 / 12.0084 mm |
| R chart UCL / LCL | 0.0169 / 0 mm |
| Estimated $\sigma$ | 0.00344 mm |
| $C_p$ / $C_{pk}$ | 1.21 / 1.16 |

---

### Measurement System Quality

Measurements are only as good as the measurement system.

- **Resolution:** the smallest increment the gauge reports should be a small fraction of the tolerance (a common rule of thumb is about one tenth of the tolerance or finer).
- **Calibration:** track calibration due dates in the MES or a calibration system. The PLC can refuse to evaluate or can flag results from a gauge whose calibration has expired (`GaugeFault`).
- **Gauge R&R:** quantifies repeatability and reproducibility as a share of tolerance or total variation. Acceptance bands (for example, commonly cited ranges such as under 10% acceptable and over 30% unacceptable) come from guidance such as the AIAG MSA manual, and they are guidelines to apply with judgment.
- **Stability and bias:** check the gauge against a master or reference part periodically. A **master part check** can be built into the PLC sequence: measure the master at start of shift and block production if the result drifts beyond tolerance.
- **Environmental effects:** temperature, vibration, and cleanliness affect dimensional and weight measurements. Where relevant, record ambient temperature with the measurement and compensate or restrict measurement conditions.
- **Filtering:** analog filtering and averaging reduce noise but add delay and can hide short events. Document the filter, and use the same filter for calibration and production.

---

### Data Integrity and Security

- **Time synchronization:** synchronize PLCs, gauges, and edge devices (NTP or PTP) so process and quality data can be correlated across devices.
- **Audit trails:** record limit changes, bypasses, manual entries, and disposition overrides with user, time, old and new values, and reason. In regulated environments, electronic record and signature rules apply.
- **Access control:** restrict who can change specification limits, bypass stations, or override rejects, and enforce it at the HMI and MES levels.
- **Limit and recipe integrity:** verify downloaded limits (for example, with a checksum or version echo) before use, and alarm if the PLC's active spec version differs from the MES's expected version.
- **Network security:** segment the control network, use authenticated and encrypted protocols where supported (OPC UA security, MQTT over TLS), and follow IEC 62443 practices.
- **Retention:** keep records for the period set by regulation, customer, or company policy. Product liability or regulated products may require retention for many years.

---

### Design Best Practices

- **Bind at the source:** attach part ID, spec version, and timestamp to each result in the PLC.
- **Fail safe on uncertainty:** missing, invalid, or mismatched data produces a non-accept outcome that is visible in reports.
- **Separate decision from analysis:** deterministic accept/reject in the PLC, statistics and workflow in the MES or edge.
- **Keep specifications out of the logic:** receive limits as versioned data, and record the version used.
- **Capture both product and process data:** correlate the part's measured result with the machine conditions that produced it.
- **Use controlled vocabularies:** coded defects, characteristic IDs, and disposition values, with a documented list and versioning.
- **Design for outages:** retentive record counters, store-and-forward queues, and a defined behavior for MES unavailability.
- **Verify the measurement system first:** a capable process cannot be demonstrated with an incapable gauge.
- **Match sampling to risk:** 100% inspection for critical characteristics, sampling where statistically justified.
- **Plan the data volume:** estimate records per hour, bytes per record, and curve storage up front, and decide retention and aggregation.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating a missing result as a pass | Unverified parts shipped | Explicit `NoResult` disposition, default non-accept |
| No part-ID confirmation from the gauge | Results attached to the wrong part | Echo and compare identifiers |
| Tracking register slips after a missed pulse | Wrong part rejected, defective part passed | Verification read downstream, recovery routine |
| Reject commanded but not confirmed | Rejected part continues down the line | Reject confirmation sensor and alarm |
| Hard-coded limits in logic | Specification changes need a PLC download, no version trail | Versioned limits from the MES |
| Control limits confused with specification limits | Misinterpreted charts and capability | Label and compute them separately |
| Capability computed on an unstable process or from few samples | Misleading indices | Verify control first, report sample size |
| Ignoring gauge validity flags | Gauge faults reported as bad parts | Honor and store the valid flag |
| Comparing `REAL` values at the boundary without a rule | Inconsistent decisions at the limit | Documented boundary rule, adequate resolution |
| Free-text defects only | Un-analyzable data | Controlled code list with optional comment |
| Bypass without audit | Unrecorded uninspected product | Authorized bypass with logged events |
| Local-time storage | Daylight-saving errors and bad correlation | Store UTC |
| Overwriting original failure on rework | Lost history and understated defect rates | Append new records |
| Mixing 100% in-line results with sampled results in one chart | Misleading SPC | Tag data source and sampling basis |

### Testing and Validation

1. **Limit boundary test:** apply values just inside, exactly at, and just outside each limit, including one-sided specifications, and verify dispositions.
2. **Gauge fault test:** drop the valid flag, expire the calibration date, and disconnect the device, and confirm `GaugeFault` or `NoResult` (never accept).
3. **Timeout test:** suppress the device response and confirm the timeout outcome and recovery.
4. **ID mismatch test:** return a result with the wrong echoed ID and confirm rejection of the data.
5. **Tracking test:** inject missed and extra index pulses, jams, and restarts, and confirm the recovery routine and quarantine behavior.
6. **Reject confirmation test:** disable the actuator and confirm the alarm or stop.
7. **Network outage test:** disconnect the MES, generate more results than a few buffer slots, restore, and confirm no loss and no duplicates.
8. **Specification version test:** change the limits mid-run and confirm the version recorded with each part.
9. **Power-cycle test:** confirm retentive record IDs and tracking state, and no duplicate or missing records after restart.
10. **Master part test:** run a known-good and a known-bad master through the station and confirm the expected dispositions.
11. **Challenge with a reference:** compare the PLC-evaluated values with an independent reference measurement during commissioning.
12. **Reconciliation:** compare the sum of accepted and rejected records with the production counter. A mismatch indicates lost records, double counting, or tracking errors.

A useful invariant:

$$N_{accept} + N_{reject} + N_{rework} + N_{hold} + N_{noresult} + N_{bypassed} = N_{processed}$$

### Behavior Variability

Behavior varies by platform and vendor, including scan-cycle jitter and task priorities, floating-point handling, string and array capacity, retentive-memory size and write endurance, vision and gauge protocol details, and OPC UA or MQTT stack features. Regulatory and customer quality requirements also differ by industry and market. Validate each pattern on the target hardware, firmware, and quality system before production use.

**Conclusion**

Reliable quality data collection depends on four things working together: trustworthy **measurement** (adequate gauges, validity flags, calibration), a deterministic **PLC decision layer** (part-ID binding, versioned limits, fail-safe dispositions, confirmed rejects), robust **delivery** (UTC timestamps, persistent record IDs, store-and-forward, idempotent acknowledgment), and **analysis** in the MES (SPC, capability, genealogy, nonconformance workflow). Keep fast decisions at the machine and statistics and policy in the MES. Make missing or doubtful data visible, never silently passing, and record the context versions needed to reproduce any historical decision.

**Related Topics**

- Statistical process control charts and capability analysis in depth
- Measurement system analysis (Gauge R&R, bias, linearity, stability)
- ISO 9001, IATF 16949, ISO 13485, and AS9100 quality management requirements
- FDA 21 CFR Part 11 and electronic records and signatures
- Serialization, 2D code marking and verification, and GS1 identification
- Vision system integration and image storage architecture
- Tightening, press-fit, and weld process monitoring with curve evaluation
- Genealogy and traceability data models, and recall management
- Nonconformance, corrective and preventive action (CAPA) workflows
- Downtime and event classification, and correlating stops with quality loss
- Overall Equipment Effectiveness and the quality factor
- OPC UA companion specifications for machine vision and quality data
- Time-series databases and historian design for process and curve data
- Acceptance sampling plans (ANSI/ASQ Z1.4, Z1.9, ISO 2859, ISO 3951)
- Cybersecurity for manufacturing networks (IEC 62443)