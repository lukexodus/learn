## Vision System Integration


### Overview

**Vision system integration** is the engineering of the link between a machine vision system (camera, lighting, processing unit, vision software) and a **PLC** (Programmable Logic Controller) so that images become reliable, traceable, timely process decisions. The vision system is usually a smart sensor: it receives a trigger, captures and analyzes an image, and returns a result (pass/fail, measurement, decoded string, or part pose). The PLC owns the machine sequence, part tracking, rejection, and operator interface.

Integration involves six coordinated tasks:

1. **Architecture and network design**: where processing runs and how camera, vision, and control networks are separated.
2. **Trigger design**: how and when an image is captured, and how precisely.
3. **Interface and data design**: signals, data types, scaling, consistency, and handshakes.
4. **Part tracking and result association**: ensuring each result is applied to the correct physical part.
5. **Recipe (job) management**: changing products without ambiguity about which inspection program is running.
6. **Diagnostics, validation, and lifecycle**: detecting drift and failures, proving the system works, and keeping it maintainable.

**Key Points**

- The most common integration failures are timing and association errors (a result applied to the wrong part), not image-processing errors.
- Every result should be unambiguous: the PLC must be able to distinguish "pass", "fail", "no result yet", and "device error".
- Cameras, lighting, and vision processing behave differently per vendor and firmware. Signal names, data formats, and timing in this reference are illustrative; confirm against the manufacturer's documentation.

### Integration Architectures

| Architecture | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Smart camera | Camera, processor, and I/O in one housing; connects to the PLC by I/O or fieldbus | Compact, simple wiring, self-contained | Limited processing power; fewer cameras per unit |
| Vision controller with separate cameras | Dedicated controller processes one or more cameras | Multi-camera, higher processing power, centralized job storage | More hardware and a second network |
| PC-based vision | Industrial PC runs vision software and talks to the PLC | Most flexible; supports large images, 3D, deep learning, archiving | OS patching, higher maintenance, less deterministic timing |
| Embedded vision in the PLC runtime | Vision library or functions run on the PLC or a companion IPC | Tight coupling and a single engineering environment | Competes for CPU with control tasks; platform specific |
| Edge AI inference device | Dedicated accelerator runs a learned model, results returned by network | Handles variable or cosmetic defects | Needs model lifecycle management and validation |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Vision Cell Network Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="420" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Vision Cell Network Architecture (svg_diagram)</text>
<line x1="40" y1="110" x2="780" y2="110" stroke="#3a5ba0" stroke-width="4" />
<text x="410" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">Control network (PROFINET / EtherNet/IP / EtherCAT, OPC UA)</text>
<rect x="40" y="40" width="150" height="44" rx="6" fill="#e8f0fe" stroke="#3a5ba0" />
<text x="115" y="67" text-anchor="middle" fill="#1a1a1a">HMI / MES</text>
<line x1="115" y1="84" x2="115" y2="110" stroke="#3a5ba0" stroke-width="2" />
<rect x="630" y="40" width="150" height="44" rx="6" fill="#e8f0fe" stroke="#3a5ba0" />
<text x="705" y="67" text-anchor="middle" fill="#1a1a1a">Image archive server</text>
<line x1="705" y1="84" x2="705" y2="110" stroke="#3a5ba0" stroke-width="2" />
<rect x="250" y="140" width="160" height="56" rx="6" fill="#dff5e1" stroke="#2f7d3a" />
<text x="330" y="164" text-anchor="middle" fill="#1a1a1a" font-weight="bold">PLC</text>
<text x="330" y="182" text-anchor="middle" fill="#1a1a1a">sequence, tracking</text>
<line x1="330" y1="110" x2="330" y2="140" stroke="#3a5ba0" stroke-width="2" />
<rect x="500" y="140" width="170" height="56" rx="6" fill="#efe6fa" stroke="#6a45a0" />
<text x="585" y="164" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Vision controller</text>
<text x="585" y="182" text-anchor="middle" fill="#1a1a1a">jobs, processing</text>
<line x1="585" y1="110" x2="585" y2="140" stroke="#3a5ba0" stroke-width="2" />
<rect x="40" y="150" width="150" height="56" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="115" y="174" text-anchor="middle" fill="#1a1a1a">Part sensor</text>
<text x="115" y="192" text-anchor="middle" fill="#1a1a1a">+ encoder</text>
<line x1="190" y1="178" x2="250" y2="178" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<line x1="360" y1="290" x2="780" y2="290" stroke="#6a45a0" stroke-width="4" />
<text x="600" y="282" font-size="11" fill="#1a1a1a">Camera network (GigE Vision)</text>
<line x1="585" y1="196" x2="585" y2="290" stroke="#6a45a0" stroke-width="2" />
<text x="595" y="240" font-size="11" fill="#1a1a1a">2nd network port</text>
<rect x="330" y="330" width="130" height="44" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="395" y="357" text-anchor="middle" fill="#1a1a1a">Camera 1</text>
<line x1="395" y1="290" x2="395" y2="330" stroke="#6a45a0" stroke-width="2" />
<rect x="500" y="330" width="130" height="44" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="565" y="357" text-anchor="middle" fill="#1a1a1a">Camera 2</text>
<line x1="565" y1="290" x2="565" y2="330" stroke="#6a45a0" stroke-width="2" />
<rect x="660" y="330" width="120" height="44" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="720" y="357" text-anchor="middle" fill="#1a1a1a">Light + strobe</text>
<path d="M 290 196 L 290 352 L 330 352" fill="none" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="40" y="320" font-size="11" fill="#1a1a1a">hardware trigger</text>
<text x="40" y="334" font-size="11" fill="#1a1a1a">(digital I/O)</text>
<line x1="40" y1="398" x2="80" y2="398" stroke="#3a5ba0" stroke-width="3" />
<text x="90" y="402" font-size="11" fill="#1a1a1a">network</text>
<line x1="180" y1="398" x2="220" y2="398" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="230" y="402" font-size="11" fill="#1a1a1a">hardwired I/O</text>
</svg>

**Design rules for the network layout**

- Give image traffic its **own network segment** (separate port, VLAN, or physical switch). Image streams are large and bursty and can disturb real-time fieldbus traffic.
- Connect the vision controller to the PLC over the control network (fieldbus or Ethernet) with only result and command traffic.
- Send archived images to a server over a **third path or a rate-limited path**, so that archiving never competes with process data.
- Keep trigger and encoder signals **hardwired** when sub-millisecond timing matters.

### Interface Options

| Interface | Typical data | Timing character | Notes (vary by device) |
| --- | --- | --- | --- |
| Discrete I/O | Trigger, Ready, Busy, Pass, Fail | Hardware-fast, very low jitter | Simple and robust; few signals; each bit needs wiring |
| PROFINET, EtherNet/IP, EtherCAT, CC-Link IE | Cyclic process data (structured bits and numbers) | Deterministic cycle, typically 1 to 20 ms | Needs a device description file (GSDML, EDS, ESI, or vendor profile); fixed data layout |
| Modbus TCP | Register read and write | Polled, non-deterministic | Easy to implement; no built-in handshake semantics |
| TCP or UDP sockets with ASCII or binary messages | Free-form results, strings, many values | Event-driven | Flexible; the programmer handles framing, parsing, and timeouts |
| Serial (RS-232 or RS-485) | ASCII strings | Slow | Common on code readers; legacy |
| OPC UA (including the OPC UA Machine Vision companion specification, OPC 40100) | Information-model access: control, recipe, configuration, and result management | Not hard real-time | Good for MES and supervisory integration; profile and part support vary by vendor |
| MQTT, REST, or database writes | Statistics, results, images metadata | Asynchronous | Suited to analytics and traceability, not machine control |

**Key Points**

- Use **cyclic fieldbus or discrete I/O** for anything that gates machine motion. Use OPC UA, MQTT, or REST for supervisory and traceability data.
- Camera-side standards (GigE Vision, USB3 Vision, GenICam) describe how images move from camera to vision processor. A PLC normally does not speak them unless the vision library runs inside the PLC runtime or on a companion IPC.
- Data-exchange standards such as OPC UA define semantics (what a "result" or "job" means) in addition to transport, which reduces custom parsing code.

### Trigger Strategies

The trigger defines the **instant** the image is taken, and therefore which part (and which position) the result describes.

| Trigger type | Source | Jitter (typical order of magnitude, [Inference] varies by hardware) | Use |
| --- | --- | --- | --- |
| Hardware trigger from a sensor straight to the camera | Photoelectric sensor wired to camera trigger input | Tens of microseconds to under 1 ms | Moving parts, tight position tolerance |
| Encoder-based trigger | Encoder-driven trigger or position compare output | Microseconds, position-locked | Line-scan, conveyors with variable speed |
| PLC output trigger | Digital output wired to the camera | Scan time plus output delay, often several ms | Moderate speed or stationary parts |
| Fieldbus trigger bit | Process-image bit sent to the vision device | Network cycle plus device polling plus scan time, often 5 to 30 ms | Stationary parts; recipe-driven inspection |
| Free-run or continuous | Camera runs continuously | Not applicable | Presence monitoring and alignment, not for part-synchronized results |

**Position uncertainty from trigger jitter** on a moving part is:

$$\Delta x = v \cdot \Delta t_{jitter}$$

where $v$ is the conveyor speed and $\Delta t_{jitter}$ is the trigger timing variation.

**Example**

A conveyor moves at $v = 500$ mm/s.

| Trigger method | $\Delta t_{jitter}$ | $\Delta x$ |
| --- | --- | --- |
| Fieldbus bit via PLC scan | 10 ms | $500 \cdot 0.010 = 5$ mm |
| Hardware trigger | 0.1 ms | $500 \cdot 0.0001 = 0.05$ mm |

**Output**

A software trigger is acceptable when the field of view is generous and the part is held still or when guidance tolerance is several millimeters. A hardware or encoder trigger is needed when the part must appear at a repeatable position within the image or when measurement accuracy depends on it.

**Trigger design rules**

- Do not trigger while the device reports Busy or not Ready. Triggers sent too early are commonly ignored without notice.
- Hold a software trigger until the device acknowledges (Busy or acknowledge asserted), not for a fixed time.
- Use a **trigger delay** (time or encoder distance) when the sensor is placed upstream of the camera field of view.
- When the sensor-to-camera path is hardwired, the PLC no longer controls the trigger instant. Then match results to parts using counters (see Result Association).

### Timing Budget and Throughput

The latency from part detection to a usable result in the PLC is the sum of several stages:

$$T_{latency} = T_{in} + T_{plc} + T_{trig} + T_{exp} + T_{xfer} + T_{proc} + T_{res}$$

where:

- $T_{in}$ is sensor and input filter time
- $T_{plc}$ is PLC scan time to produce the trigger output
- $T_{trig}$ is trigger-to-exposure delay in the camera
- $T_{exp}$ is exposure or strobe time
- $T_{xfer}$ is sensor readout plus image transfer
- $T_{proc}$ is image processing time
- $T_{res}$ is result transmission plus the PLC scan that reads it

The maximum part rate is set by conveyor speed and part pitch $p$:

$$f_{parts} = \frac{v}{p}, \qquad T_{period} = \frac{p}{v}$$

The vision system's **occupancy** (time busy per part, including handshake release phases) must fit inside $T_{period}$ with margin.

**Example**

Conveyor speed $v = 500$ mm/s and part pitch $p = 150$ mm.

$$T_{period} = \frac{150}{500} = 0.30 \text{ s} = 300 \text{ ms}$$

| Stage | Time (ms, illustrative) |
| --- | --- |
| $T_{in}$ sensor and input filter | 5 |
| $T_{plc}$ PLC scan to trigger | 10 |
| $T_{trig}$ trigger to exposure | 1 |
| $T_{exp}$ exposure | 0.2 |
| $T_{xfer}$ readout and transfer | 25 |
| $T_{proc}$ processing | 80 |
| $T_{res}$ result to PLC | 20 |
| **$T_{latency}$ total** | **141.2** |
| Handshake release phases (acknowledge cycles, about 2 to 3 scans plus network cycles) | about 30 |
| **Occupancy** | **about 171** |

$$\text{Utilization} = \frac{171}{300} \approx 57\%$$

**Output**

The system fits within the 300 ms part period at about 57% utilization. A common engineering practice is to keep utilization below roughly 70% to absorb processing-time variation [Inference: the exact margin depends on how variable the processing time is; measure worst-case, not average, processing time]. If occupancy exceeds the period, use pipelined acquisition (the camera captures the next image while the previous one is processed), hardware triggering with buffering, or a faster processor.

### Process Data Design

A good interface is **small, explicit, and handshake-based**. Avoid level-triggered commands whose meaning depends on timing.

#### Command Data (PLC to Vision)

| Signal | Type | Purpose |
| --- | --- | --- |
| Trigger | BOOL | Request one acquisition |
| ResultAck | BOOL | Result received and latched |
| ResetError | BOOL | Edge-triggered error reset |
| Online | BOOL | Request run mode (versus setup mode) |
| Heartbeat | BOOL | Toggled by PLC for watchdog |
| JobId | INT | Recipe or inspection program number |
| TriggerId | UDINT | Unique identifier of this inspection request |

#### Status and Result Data (Vision to PLC)

| Signal | Type | Purpose |
| --- | --- | --- |
| Ready | BOOL | Able to accept a trigger |
| Busy | BOOL | Acquiring or processing |
| ResultValid | BOOL | Result data are stable and valid |
| Pass | BOOL | Inspection passed |
| Fail | BOOL | Inspection failed |
| Error | BOOL | Device error |
| HeartbeatEcho | BOOL | Mirrors the PLC heartbeat |
| ActiveJobId | INT | Recipe currently loaded |
| ResultId | UDINT | Echo of TriggerId (or acquisition counter) |
| ResultCode | INT | Defect class or status code |
| ErrorCode | INT | Device diagnostic |
| PosX, PosY | DINT | Position in scaled integers (for example 0.01 mm) |
| Angle | DINT | Angle in scaled integers (for example 0.001 degree) |
| Score | INT | Match score, percent |

**Key Points**

- Provide **both Pass and Fail**, plus ResultValid. A single Pass bit cannot distinguish "failed" from "no result yet".
- Use **TriggerId and ResultId** so the PLC can verify that a result belongs to the request it sent. This detects stale and duplicated results.
- Use **scaled integers** instead of REAL when byte-order or float-format conventions are uncertain. Many platforms handle REAL natively; confirm per device.
- Document the **unit, frame, and rotation convention** of every pose signal.
- Write command data first and assert the trigger in a **later PLC scan**, so the vision device never samples the strobe before the data.
- **Data consistency**: values spanning multiple words or modules may be read from different bus cycles. Use the platform's consistent-data feature where available, or qualify data with ResultValid and the ResultId so the PLC reads only when everything is stable [Inference: consistency behavior depends on the PLC platform and module configuration].

### Trigger and Result Handshake

The exchange uses a **four-phase handshake**: request (trigger), acknowledge (the device is busy or has accepted), complete (result valid), acknowledge (PLC confirms receipt). Each signal is released only after the partner confirms it, which tolerates scan-time differences and brief network glitches.

```mermaid
sequenceDiagram
    participant PLC
    participant VIS as Vision System
    PLC->>PLC: Part detected, new TriggerId
    PLC->>VIS: Write JobId and TriggerId
    VIS->>PLC: Ready = 1 and ActiveJobId matches
    PLC->>VIS: Trigger = 1 in a later scan
    VIS->>PLC: Busy = 1, Ready = 0
    Note over VIS: Strobe, expose, process
    VIS->>PLC: ResultValid = 1, ResultId = TriggerId, Pass or Fail
    PLC->>PLC: Verify ResultId, latch data
    PLC->>VIS: ResultAck = 1, Trigger = 0
    VIS->>PLC: ResultValid = 0, Busy = 0, Ready = 1
    PLC->>VIS: ResultAck = 0
```

#### Structured Text Implementation

**Example**

The following IEC 61131-3 Structured Text implements the data types and a request function block with readiness check, job verification, ID matching, timeouts, and handshake release. Mapping `stOut` and `stIn` to the vision device's process image is vendor-specific.

```pascal
TYPE E_VisErr :
(
    VE_NONE := 0,
    VE_NOT_READY := 1,
    VE_WRONG_JOB := 2,
    VE_TIMEOUT := 3,
    VE_DEVICE := 4,
    VE_ID_MISMATCH := 5,
    VE_COMM_LOST := 6
);
END_TYPE

TYPE ST_VisOut :
STRUCT
    bTrigger      : BOOL;
    bResultAck    : BOOL;
    bResetError   : BOOL;
    bOnline       : BOOL;
    bHeartbeat    : BOOL;
    iJobId        : INT;
    udiTriggerId  : UDINT;
END_STRUCT
END_TYPE

TYPE ST_VisIn :
STRUCT
    bReady          : BOOL;
    bBusy           : BOOL;
    bResultValid    : BOOL;
    bPass           : BOOL;
    bFail           : BOOL;
    bError          : BOOL;
    bHeartbeatEcho  : BOOL;
    iActiveJobId    : INT;
    udiResultId     : UDINT;
    iResultCode     : INT;
    iErrorCode      : INT;
    diPosX          : DINT;   // 0.01 mm
    diPosY          : DINT;   // 0.01 mm
    diAngle         : DINT;   // 0.001 deg
    iScore          : INT;    // percent
END_STRUCT
END_TYPE

TYPE ST_VisResult :
STRUCT
    udiId    : UDINT;
    bPass    : BOOL;
    iCode    : INT;
    diPosX   : DINT;
    diPosY   : DINT;
    diAngle  : DINT;
    iScore   : INT;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_VisionRequest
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
    stOut : ST_VisOut;
    stIn  : ST_VisIn;
END_VAR
VAR_OUTPUT
    bBusy    : BOOL;
    bDone    : BOOL;
    bError   : BOOL;
    eError   : E_VisErr;
    stResult : ST_VisResult;
END_VAR
VAR
    iStep      : INT := 0;
    rtExec     : R_TRIG;
    tonReady   : TON;
    tonResult  : TON;
    tonRelease : TON;
    bStaleSeen : BOOL;
END_VAR

rtExec(CLK := bExecute);
tonReady(IN := (iStep = 10), PT := tReadyTimeout);
tonResult(IN := (iStep = 30), PT := tResultTimeout);
tonRelease(IN := (iStep = 50), PT := tReleaseTimeout);

// Release the block after Execute drops following completion or error
IF NOT bExecute AND (iStep = 90 OR iStep = 99) THEN
    bDone  := FALSE;
    bError := FALSE;
    eError := VE_NONE;
    iStep  := 0;
END_IF

// Supervision while a request is active
IF bBusy AND (stIn.bError OR NOT bCommOk) THEN
    stOut.bTrigger   := FALSE;
    stOut.bResultAck := FALSE;
    IF stIn.bError THEN
        eError := VE_DEVICE;
    ELSE
        eError := VE_COMM_LOST;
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
            eError := VE_NONE;
            bStaleSeen := FALSE;
            // Write data first; the trigger follows in a later scan
            stOut.iJobId       := iJobId;
            stOut.udiTriggerId := udiTriggerId;
            stOut.bOnline      := TRUE;
            bBusy := TRUE;
            iStep := 10;
        END_IF

    10: // Wait until the device is ready and the correct job is active
        IF stIn.bReady AND (stIn.iActiveJobId = iJobId) THEN
            iStep := 20;
        ELSIF tonReady.Q THEN
            IF stIn.iActiveJobId <> iJobId THEN
                eError := VE_WRONG_JOB;
            ELSE
                eError := VE_NOT_READY;
            END_IF
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    20: // Assert the trigger
        stOut.bTrigger := TRUE;
        iStep := 30;

    30: // Wait for a result that matches this request
        IF stIn.bResultValid AND (stIn.udiResultId = udiTriggerId) THEN
            iStep := 40;
        ELSIF stIn.bResultValid THEN
            bStaleSeen := TRUE;   // result for a different request
        END_IF
        IF iStep = 30 AND tonResult.Q THEN
            stOut.bTrigger := FALSE;
            IF bStaleSeen THEN
                eError := VE_ID_MISMATCH;
            ELSE
                eError := VE_TIMEOUT;
            END_IF
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    40: // Latch the result while it is valid, then acknowledge
        stResult.udiId   := stIn.udiResultId;
        stResult.bPass   := stIn.bPass AND NOT stIn.bFail;
        stResult.iCode   := stIn.iResultCode;
        stResult.diPosX  := stIn.diPosX;
        stResult.diPosY  := stIn.diPosY;
        stResult.diAngle := stIn.diAngle;
        stResult.iScore  := stIn.iScore;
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
            eError := VE_DEVICE;
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    90: ;  // Done: wait for Execute to drop
    99: ;  // Error: wait for Execute to drop; reset handled by the caller

END_CASE
```

**Key Points**

- `stResult.bPass` is TRUE only when Pass is set and Fail is not. Anything else counts as not passed, which is the safe default for quality [Inference: some applications prefer to flag an inconsistent Pass and Fail pair as a device error].
- A result whose ResultId does not match the active TriggerId is ignored and reported as `VE_ID_MISMATCH` if no matching result arrives before the timeout.
- Strobes are released on timeouts and faults so a stale trigger cannot fire after recovery.
- This block handles one request at a time. If the part period is shorter than the block's occupancy, use hardware triggering with buffered results (see Result Association).

### Result Association and Reject Synchronization

On a moving line, the result arrives after the part has moved on. The PLC must tie each result to the correct physical part and act at the correct downstream position.

#### Position-Based Tracking

At the instant a part is detected, the PLC records the **encoder count** $N_{trigger}$. A reject gate located a distance $D_{gate}$ downstream should fire when the conveyor has advanced $D_{gate}$ minus an actuator lead distance:

$$N_{reject} = N_{trigger} + \frac{D_{gate}}{R_{enc}} - N_{lead}, \qquad N_{lead} = \frac{v \cdot t_{act}}{R_{enc}}$$

where $R_{enc}$ is the encoder resolution (distance per count), $v$ is the conveyor speed, and $t_{act}$ is the total actuator response time (valve plus mechanical motion).

**Example**

$D_{gate} = 600$ mm, $R_{enc} = 0.05$ mm/count, $v = 500$ mm/s, $t_{act} = 30$ ms, $N_{trigger} = 120000$.

$$\frac{D_{gate}}{R_{enc}} = \frac{600}{0.05} = 12000 \text{ counts}$$



$$N_{lead} = \frac{500 \cdot 0.030}{0.05} = 300 \text{ counts}$$



$$N_{reject} = 120000 + 12000 - 300 = 131700$$

**Output**

The reject output fires at encoder count 131700. Because the vision result only needs to arrive before this count, the vision latency does not shift the reject position, which depends only on the encoder.

#### Tracking Rules

- Use a **FIFO queue** of part records (ID, trigger encoder count, result known, pass or fail).
- Create **one record per physical part** from a presence sensor, even when the vision device could not be triggered, so the queue stays aligned with the conveyor.
- Compare **relative counts** (current minus trigger count) in unsigned arithmetic so counter rollover does not matter [Inference: confirm that the PLC runtime wraps UDINT subtraction as expected].
- If a result is not known when a part reaches the gate, apply a **missing-result policy**; rejecting by default is the quality-safe choice.
- Handle conveyor reversal and stop: relative-count logic assumes forward motion only.
- On PLC restart or mode change, the queue is lost. Define a procedure (conveyor clear, or divert all parts on the belt) for parts whose state is unknown.

```mermaid
flowchart TD
    A[Part sensor edge] --> B[Create record: ID and encoder count]
    B --> C{Vision available}
    C -- yes --> D[Send trigger with ID]
    C -- no --> E[Count skipped inspection]
    D --> F[Result arrives with ResultId]
    F --> G[Attach pass or fail to matching record]
    E --> H[Record stays unknown]
    G --> I[Head of queue reaches reject position]
    H --> I
    I --> J{Result known}
    J -- no --> K[Reject and count missing result]
    J -- yes --> L{Pass}
    L -- yes --> M[Let part continue]
    L -- no --> N[Fire reject output]
```

**Example**

The following function block implements the FIFO tracker. All pulse inputs are one-scan pulses, and the encoder is a UDINT counter. Convert distances to counts before use, for example `udiGateCounts := REAL_TO_UDINT(rGateMm / rEncMmPerCount)`.

```pascal
TYPE ST_PartRecord :
STRUCT
    udiId       : UDINT;
    udiEncTrig  : UDINT;
    bKnown      : BOOL;
    bPass       : BOOL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RejectTracker
VAR_INPUT
    udiEnc         : UDINT;   // current encoder count
    bPartPulse     : BOOL;    // one-scan pulse: new physical part
    udiPartId      : UDINT;
    bResultPulse   : BOOL;    // one-scan pulse: result latched
    udiResultId    : UDINT;
    bResultPass    : BOOL;
    udiGateCounts  : UDINT;   // camera-to-gate distance in counts
    udiLeadCounts  : UDINT;   // actuator lead in counts
    tRejectPulse   : TIME := T#100MS;
    bReset         : BOOL;
END_VAR
VAR_OUTPUT
    bReject         : BOOL;
    bQueueOverflow  : BOOL;
    udiRejected     : UDINT;
    udiMissing      : UDINT;
    iQueued         : INT;
END_VAR
VAR
    aRec      : ARRAY[0..31] OF ST_PartRecord;
    iHead     : INT;
    iTail     : INT;
    i         : INT;
    iIdx      : INT;
    udiTarget : UDINT;
    bFire     : BOOL;
    tpReject  : TP;
END_VAR

IF bReset THEN
    iHead := 0;
    iTail := 0;
    iQueued := 0;
    bQueueOverflow := FALSE;
END_IF

// Enqueue a record for each physical part
IF bPartPulse THEN
    IF iQueued < 32 THEN
        aRec[iTail].udiId      := udiPartId;
        aRec[iTail].udiEncTrig := udiEnc;
        aRec[iTail].bKnown     := FALSE;
        aRec[iTail].bPass      := FALSE;
        iTail := (iTail + 1) MOD 32;
        iQueued := iQueued + 1;
    ELSE
        bQueueOverflow := TRUE;
    END_IF
END_IF

// Attach a result to the record with the matching ID
IF bResultPulse THEN
    FOR i := 0 TO iQueued - 1 DO
        iIdx := (iHead + i) MOD 32;
        IF aRec[iIdx].udiId = udiResultId THEN
            aRec[iIdx].bKnown := TRUE;
            aRec[iIdx].bPass  := bResultPass;
        END_IF
    END_FOR
END_IF

// Evaluate the oldest record
bFire := FALSE;
IF iQueued > 0 AND udiGateCounts > udiLeadCounts THEN
    udiTarget := udiGateCounts - udiLeadCounts;
    IF (udiEnc - aRec[iHead].udiEncTrig) >= udiTarget THEN
        IF NOT aRec[iHead].bKnown THEN
            udiMissing := udiMissing + 1;   // fail-safe: reject
            bFire := TRUE;
        ELSIF NOT aRec[iHead].bPass THEN
            bFire := TRUE;
        END_IF
        iHead := (iHead + 1) MOD 32;
        iQueued := iQueued - 1;
    END_IF
END_IF

IF bFire THEN
    udiRejected := udiRejected + 1;
END_IF
tpReject(IN := bFire, PT := tRejectPulse);
bReject := tpReject.Q;
```

**Example**

The following program ties the request block and the tracker together. The part sensor edge always creates a record; the vision request is started only when the block is free.

```pascal
PROGRAM PRG_Inspection
VAR
    stOut        : ST_VisOut;      // mapped to vision output image
    stIn         : ST_VisIn;       // mapped from vision input image
    fbReq        : FB_VisionRequest;
    fbTrk        : FB_RejectTracker;
    rtPart       : R_TRIG;
    rtDone       : R_TRIG;
    bPartAtCam   : BOOL;           // fast part sensor
    udiEnc       : UDINT;          // encoder count
    udiTrigId    : UDINT;
    udiActiveId  : UDINT;
    bExec        : BOOL;
    bNewPart     : BOOL;
    iRecipe      : INT := 1;
    bCommOk      : BOOL := TRUE;   // from a heartbeat watchdog
    udiSkipped   : UDINT;
END_VAR

rtPart(CLK := bPartAtCam);
bNewPart := FALSE;

IF rtPart.Q THEN
    udiTrigId := udiTrigId + 1;
    bNewPart := TRUE;
    IF NOT fbReq.bBusy AND NOT bExec THEN
        udiActiveId := udiTrigId;
        bExec := TRUE;
    ELSE
        udiSkipped := udiSkipped + 1;   // no inspection: record stays unknown
    END_IF
END_IF

fbReq(bExecute := bExec, iJobId := iRecipe, udiTriggerId := udiActiveId,
      bCommOk := bCommOk, stOut := stOut, stIn := stIn);

rtDone(CLK := fbReq.bDone);
IF fbReq.bDone OR fbReq.bError THEN
    bExec := FALSE;     // release the request block
END_IF

fbTrk(udiEnc := udiEnc,
      bPartPulse := bNewPart, udiPartId := udiTrigId,
      bResultPulse := rtDone.Q, udiResultId := fbReq.stResult.udiId,
      bResultPass := fbReq.stResult.bPass,
      udiGateCounts := 12000, udiLeadCounts := 300);
// fbTrk.bReject drives the reject actuator output
```

**Key Points**

- Capturing the encoder count in the PLC scan adds up to one scan of position error. Use a high-speed input latch or a position-capture feature when this error is significant.
- When two rejects are due closer together than `tRejectPulse`, the second pulse is absorbed. Size the pulse and the actuator for the minimum part pitch.
- The tracker's missing-result counter is a health indicator. A rising count means the vision system is not keeping up or the trigger path is unreliable.

#### Hardware-Triggered Systems

When the sensor wires directly to the camera, the PLC cannot attach a TriggerId. Use these alternatives:

- Have the vision device **increment an acquisition counter** returned with each result. The PLC counts part-sensor pulses independently. A difference between the two counters signals a missed or extra image.
- Use **encoder-stamped results**: the vision device records the encoder count at exposure and returns it with the result.
- Keep the PLC part queue in the order of arrival and attach results in order, with a periodic counter-based consistency check.

### Recipe and Job Management

A **recipe (job)** defines which inspection program, exposure settings, tolerances, and calibration the vision device uses for a given product. Job changes are a frequent source of silent errors: the PLC believes product B is running while the vision device still inspects product A.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> RequestJob: Product change
    RequestJob --> WaitLoaded: JobId written, strobe set
    WaitLoaded --> Verify: Device reports loaded
    WaitLoaded --> JobError: Timeout
    Verify --> Ready: ActiveJobId equals requested JobId
    Verify --> JobError: Mismatch
    Ready --> Idle: Inspection enabled
    JobError --> Idle: Operator reset
```

**Rules**

- Always **verify ActiveJobId** against the requested JobId before enabling triggers.
- Block production starts and triggers during a job change.
- Keep **tolerances and pass/fail limits** in one place. Either the vision job holds them (and the PLC reads back the values it needs) or the PLC holds them and passes them as parameters. Avoid duplicating limits in both places.
- If the PLC writes parameters (exposure, thresholds), enforce **range limits** in the PLC and log changes with user and timestamp.
- Include the **job checksum or version** in traceability records when the vision software provides it.
- Version-control job files with calibration data and PLC code in the same backup set.

### Result Data Handling and ASCII Protocols

Fieldbus data are fixed-layout. Socket and serial interfaces send **messages** that the PLC must frame and parse.

**Example (illustrative ASCII result message)**

```plaintext
RES,000123,OK,0,1234,5678,15300,96<CR><LF>
```

Meaning (device-specific): header, result ID, status, result code, X (0.01 mm), Y (0.01 mm), angle (0.001 degree), score.

**Parsing checklist**

- TCP is a **byte stream**, not a message stream. Buffer incoming bytes and split on the terminator; one read may contain a partial or multiple messages.
- Validate header, field count, and length before converting numbers. Reject malformed messages and count them.
- Use **timeouts** for every request-response pair, and close and reopen sockets after repeated faults.
- Include a **message ID** and a checksum where the device supports them.
- Avoid locale-dependent decimal separators; prefer scaled integers.
- Keep parsing outside the fast control task when the platform allows, and limit string operations to a bounded number per scan.
- Confirm available string and conversion functions: names and behavior differ between PLC platforms.

### Network Design and Bandwidth

#### Bandwidth Planning

The aggregate camera stream is:

$$BW_{total} = \sum_{i} W_i \cdot H_i \cdot b_i \cdot f_i$$

where $W_i$ and $H_i$ are image width and height in pixels, $b_i$ is bits per pixel, and $f_i$ is the frame rate of camera $i$.

**Example**

Four 1920 x 1200 monochrome cameras (8 bits per pixel) at 10 frames per second on one 1 Gbit/s link.

$$BW_{one} = 1920 \cdot 1200 \cdot 8 \cdot 10 \approx 184.3 \text{ Mbit/s}$$



$$BW_{total} = 4 \cdot 184.3 \approx 737.3 \text{ Mbit/s}$$

**Output**

Roughly 737 Mbit/s is more than the commonly recommended utilization of about 70% of a 1 Gbit/s link [Inference: the practical limit depends on the network interface, drivers, and protocol overhead]. Use a dedicated port per camera, a faster uplink, lower frame rates, or regions of interest.

#### Network Practices

| Topic | Practice |
| --- | --- |
| Segmentation | Separate camera network from the control network; use a dual-port vision controller or separate VLANs |
| Addressing | Fixed IP addresses or reserved leases; document the address plan with subnets for each network |
| Packet size | Use jumbo frames on the dedicated camera network where cameras, NICs, and switches support them [Inference: gains depend on the hardware] |
| Switches | Managed industrial switches with sufficient buffer memory; disable unneeded features on the camera VLAN |
| Multicast | Control or limit multicast; configure IGMP where multicast streams are used |
| Time synchronization | Use IEEE 1588 PTP or the fieldbus time base when images need synchronized timestamps across devices |
| Cabling | Shielded industrial cable, strain relief for moving cameras, locking connectors, observe length limits per standard |
| Power | Power over Ethernet only with compatible switches and verified power budgets |
| Redundancy | Where required, ring protocols for the control network; cameras rarely need redundancy but may need a spare |

#### Device Configuration Checklist

- Device description file (GSDML, EDS, ESI, or a vendor add-on profile) installed in the PLC project at the correct firmware version.
- Device name or IP address unique and persistent.
- Cyclic update interval set to match the timing budget.
- Consistent-data and byte-order settings verified with test values.
- Process-image offsets documented and mirrored in a tag list.
- Failure behavior of outputs defined (hold last value or reset to zero) for the vision inputs.

### Vision-Guided Motion and Pose Handoff

Guidance applications return a **pose** (position and orientation) to a robot or motion axis.

**Coordinate mapping.** For a planar work surface, a calibrated 2D rigid transform maps image coordinates $(u, v)$ to machine coordinates $(X, Y)$:

$$\begin{bmatrix} X \\ Y \end{bmatrix} = s \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix} \begin{bmatrix} u \\ v \end{bmatrix} + \begin{bmatrix} t_x \\ t_y \end{bmatrix}$$

where $s$ is scale (distance per pixel), $\theta$ is the rotation between frames, and $(t_x, t_y)$ is the translation. This assumes an undistorted image of a flat surface and no mirrored axes. Mirrored axes (negative determinant) must be modeled explicitly.

**Latency compensation on a moving conveyor.** The part moves between image capture and pick. Using encoder counts at capture ($N_{cap}$) and at the time of pick ($N_{now}$), the pick position along the conveyor direction is:

$$x_{pick} = x_{vis} + (N_{now} - N_{cap}) \cdot R_{enc}$$

**Example**

$N_{cap} = 500000$, $N_{now} = 503600$, $R_{enc} = 0.05$ mm/count, and the vision result reports $x_{vis} = 120.0$ mm.

$$x_{pick} = 120.0 + (503600 - 500000) \cdot 0.05 = 120.0 + 180 = 300.0 \text{ mm}$$

**Output**

The part has moved 180 mm since the image was taken, so the pick target is shifted by that distance along the conveyor axis.

**Pose handoff rules**

- Define one owner for the pose transformation: either the PLC converts to the robot frame, or the robot applies a vision-frame offset. Avoid doing it twice.
- Send **offsets relative to a taught reference** when possible; they are easier to maintain than absolute coordinates.
- Validate every pose: reject results outside the reachable or expected area, or with a low match score, before handing them to the robot.
- Queue poses with their capture encoder counts so multiple parts in transit are handled in order.
- Recalibrate (hand-eye or plane calibration) after any mechanical change to the camera, fixture, or robot mounting.

### Diagnostics and Health Monitoring

| Mechanism | Purpose |
| --- | --- |
| Bidirectional heartbeat | Detects loss of either device; PLC toggles a bit, the device echoes it, and a watchdog timer flags a stale echo |
| Trigger and result counters | Triggers sent versus results received; mismatches reveal skipped or lost inspections |
| Missing-result and skipped-inspection counts | Early warning of vision overload or trigger problems |
| Error code mapping | Translate device error codes to operator-readable alarms |
| Processing-time statistics | Track min, mean, and max processing time; drift indicates image or load changes |
| Image-quality metrics | Mean gray level, contrast, sharpness; show lighting degradation, lens contamination, or focus drift |
| Reject-rate trend | Sudden changes point to process or vision drift; compare with process data before adjusting thresholds |
| Device temperature and link status | Early warning of thermal or cabling issues |
| Configuration checksum | Detects unauthorized or accidental job and calibration changes |

**Image-quality contrast metric**

$$C = \frac{I_{max} - I_{min}}{I_{max} + I_{min}}$$

where $I_{max}$ and $I_{min}$ are representative intensities of a reference feature and background. A falling $C$ over weeks commonly indicates LED aging or lens fouling [Inference: other causes include ambient light and mechanical shift].

**Image archiving practices**

- Archive **failed and borderline images** (and a small random sample of passes) rather than every image, to limit network and disk load.
- Name or tag each image with the part serial number or ID, timestamp, job ID, and result.
- Define a retention period and a disk-full policy so archiving can never stop the inspection.
- Keep the archive path off the fieldbus and camera networks.

### Commissioning Workflow

1. **Specify the interface.** Define signals, units, frames, timing requirements, and failure behavior in a written interface specification.
2. **Configure the network.** Assign addresses, install description files, and verify link and cyclic exchange.
3. **Verify the process image.** Force each bit and value from both sides; confirm byte order, scaling, and offsets.
4. **Test triggers.** Measure trigger-to-exposure jitter with an oscilloscope or logic analyzer for hardware triggers; log the software trigger latency distribution.
5. **Test the handshake.** Normal operation, then fault injection: unplugged cable, vision device reboot, stale result, wrong job, late result.
6. **Verify tracking.** Run a known sequence of good and bad parts (including seeded defects), and confirm each is rejected at the right position.
7. **Calibrate.** Pixel scale, distortion, and any robot or axis calibration; record residual error.
8. **Validate performance.** Run a statistically meaningful sample, measure escape and false-reject rates, and verify the timing budget at worst-case speed and processing time.
9. **Test restart behavior.** PLC stop and start, vision power cycle, power loss, and network interruption, with each leaving the line in a defined state.
10. **Document and back up.** Archive PLC code, vision job, calibration, lens and lighting settings, network configuration, and the interface specification.

### Validation Test Plan

| Test | Method | Acceptance (example, project specific) |
| --- | --- | --- |
| Trigger repeatability | Capture a stationary mark with repeated triggers | Position variation within a defined fraction of the tolerance |
| Result association | Run parts with unique marks and compare IDs and results | 0 misassociations over a defined sample |
| Reject accuracy | Run seeded defective parts at line speed | All rejects land in the reject bin; margin to gate window documented |
| Missing-result policy | Disable vision during a run | Affected parts are rejected and the alarm is raised |
| Job-change integrity | Change jobs repeatedly during production stops | No inspection with the wrong job |
| Network fault | Remove cable, overload network | Defined safe state; recovery without manual file edits |
| Throughput | Run at maximum line speed | Utilization within the timing budget with margin |
| Detection performance | Known good and defective sets | Escape and false-reject rates within customer requirements |

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Result applied to the wrong part | Skipped trigger, queue misalignment, no ID matching | Compare trigger and result counters; verify ResultId logic; inspect part sensor behavior |
| Missing results at high speed | Trigger sent while Busy, processing time too long, network delay | Measure worst-case processing time; check Ready before trigger; use buffering |
| Intermittent timeouts | Network congestion, switch settings, cable faults | Check link statistics and error counters; separate camera traffic |
| Wrong recipe inspected | Job change not verified | Verify ActiveJobId before triggering; add job interlock |
| Position error grows with speed | Trigger jitter, uncompensated latency | Use hardware trigger; add encoder-based compensation |
| Reject at wrong position | Wrong counts per distance, lead time not tuned, encoder slip | Verify encoder resolution and gate distance; measure actuator response |
| Unstable pass/fail around a threshold | No margin in tolerances, lighting drift | Review image-quality metrics; widen margin; recalibrate |
| Garbled or partial ASCII messages | Stream framing not handled | Buffer until terminator; validate message length and checksum |
| Heartbeat alarms | Device overloaded, network issue, PLC task delays | Check device CPU load, task cycle times, and link quality |
| Poses jump after maintenance | Calibration shifted or frame definitions changed | Re-run calibration and verify units and axes |

### Safety, Security, and Regulatory Considerations

- A general-purpose vision system is a **process sensor**, not a safety device. Do not use it for personnel protection unless it is a certified safety product validated for that function. Hardwired, safety-rated devices stay separate from vision signals.
- Do not put vision outputs in a safety function path. If a vision result gates a hazardous motion, a safety-rated layer must remain the authority [Inference: the applicable requirement depends on the machine's risk assessment].
- Bright LED, infrared, and laser illumination may require photobiological or laser safety assessment under the relevant standards; follow the lighting manufacturer's classification.
- **Cybersecurity** (see IEC 62443): disable unused services and ports, change default credentials, segment the camera and control networks, restrict access to jobs and images, and protect backups. Use authenticated, encrypted OPC UA connections for supervisory access.
- For regulated production, apply **change control** to vision jobs, calibration, and learned models; keep audit trails of parameter changes and results.
- Traceability records should include the part ID, result, job ID, device identity, timestamp, and image reference.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Single Pass bit as the only result | "No result" confused with "fail" or "pass" | Provide ResultValid, Pass, Fail, and Error |
| No trigger or result IDs | Stale or duplicated results go unnoticed | Echo TriggerId; compare counters |
| Trigger asserted in the same scan as the data | Device reads old job or ID | Delay the trigger by at least one scan |
| Trigger sent while the device is busy | Lost inspections | Check Ready; hold the trigger until acknowledged |
| Image traffic on the control network | Fieldbus jitter or dropped frames | Dedicated camera network |
| Tracking by time instead of encoder position | Reject errors when line speed varies | Use encoder-based tracking |
| No missing-result policy | Unchecked parts pass downstream | Reject by default and alarm |
| Unverified job after changeover | Wrong inspection program | Verify ActiveJobId; interlock production |
| Tolerances held in two places | Inconsistent decisions | Single source of truth |
| Archiving all images over the control network | Network and disk overload | Archive selectively on a separate path |
| Vision and PLC time bases unrelated | Hard-to-analyze traceability | Synchronize clocks (PTP or common time source) |
| Ignoring restart behavior | Misrouted parts after power loss or mode change | Define recovery and test it |

### Conclusion

Vision system integration succeeds when the PLC and the vision device are treated as one timing-coupled, handshake-driven system. A clear interface specification, a trigger method matched to the position accuracy needed, ID-based result association, encoder-based tracking, verified recipe management, and a separate, well-sized camera network address the majority of field failures. Quantitative checks (position error from jitter, timing budget and utilization, network bandwidth, and reject-position arithmetic) turn the design into something verifiable, and validation with seeded defects at line speed confirms that it behaves as intended. Signal names, timing, and features vary by manufacturer, firmware, and PLC platform, so confirm specifics against current documentation and validate on the actual line.

**Related Topics**

- Machine vision lighting, optics, and calibration
- Hand-eye calibration and vision-guided robot integration
- GigE Vision, USB3 Vision, and GenICam standards
- OPC UA Machine Vision companion specification (OPC 40100)
- PROFINET, EtherNet/IP, and EtherCAT device integration
- Encoder interfacing, position capture, and high-speed counters
- Conveyor tracking and reject station design
- Deep learning inspection deployment and model change control
- Time synchronization with IEEE 1588 PTP
- Traceability, serialization, and MES integration
- Industrial network segmentation and IEC 62443 security
- Gauge R&R and measurement system analysis for vision gauging