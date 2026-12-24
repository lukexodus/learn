## Machine Vision System Integration


### Overview

**Machine vision system integration** is the engineering of a camera-based inspection, measurement, identification, or guidance system so that it works reliably with a PLC, robot controllers, and the rest of a production cell. A vision system converts images into decisions or data (pass/fail, part position and orientation, measured dimensions, decoded codes, defect classifications). The PLC typically owns cell sequencing, triggering, timing, part tracking, and actuation, while the vision system owns image acquisition, processing, and result generation.

**Key Points**

- Integration spans five layers: **optics and lighting**, **image acquisition and triggering**, **processing and decision logic**, **communication with the PLC/robot**, and **lifecycle management** (calibration, validation, drift monitoring).
- The most common integration failures are not algorithmic. They come from **poor lighting, inconsistent triggering, coordinate-frame mismatches, unsynchronized data, and undefined behavior for bad reads**.
- The PLC should treat vision output as **validated, time-stamped, sequence-numbered data** tied to a specific part, not as a stream of anonymous values.
- Deterministic actions (reject gating, stopping a conveyor, robot motion) remain under PLC or robot control with defined fallbacks when vision results are late, missing, or low-confidence.
- Safety functions (emergency stop, safeguarding, presence sensing for personnel protection) are implemented in certified safety systems and are not delegated to a standard vision system unless it is specifically certified for that purpose.
- Product capabilities, protocols, and default behaviors vary by vendor and firmware. Verify against current documentation.

---

### Application Categories

| Category | Purpose | Typical Output to PLC/Robot |
| --- | --- | --- |
| Inspection | Detect defects, verify assembly, check presence/absence | Pass/fail, defect class, score |
| Measurement (gauging) | Dimensional verification | Numeric values, tolerance status |
| Identification | Read barcodes, 2D codes, OCR text, verify labels | Decoded string, grade, validity flag |
| Guidance | Locate parts for robot pick/place or alignment | Position (X, Y, Z), orientation, part type |
| Sorting/classification | Route parts by type or quality | Class ID, confidence |
| Process monitoring | Weld seam tracking, dispense verification, fill level | Continuous or event data |
| 3D vision | Bin picking, volume, profile, flatness | Point clouds, poses, heights |

---

### System Architecture

```mermaid
flowchart TB
    subgraph Scene["Scene and Optics"]
        PART[Part / Product]
        LIGHT[Illumination<br/>Ring, Backlight, Dome, Structured]
        LENS[Lens and Filters]
        CAM[Camera Sensor<br/>Area or Line Scan, 2D or 3D]
        LIGHT --> PART
        PART --> LENS --> CAM
    end
    subgraph Vis["Vision Processing"]
        ACQ[Frame Grabber / Interface<br/>GigE Vision, USB3, CoaXPress, Camera Link]
        PROC[Processor<br/>Smart Camera, Embedded PC, GPU]
        ALGO[Algorithms<br/>Rules-Based and or Deep Learning]
        RES[Result Packaging<br/>Validity, Confidence, Sequence, Timestamp]
        ACQ --> PROC --> ALGO --> RES
    end
    subgraph Ctl["Cell Control"]
        PLC[PLC<br/>Trigger, Tracking, Decisions]
        ROB[Robot Controller]
        HMI[HMI]
        ENC[Encoder / Position Source]
    end
    subgraph IT["Supervisory and Data"]
        MES[MES / SCADA / Edge]
        STORE[Image and Result Storage]
    end
    PLC -->|Hardware trigger + strobe| CAM
    ENC --> PLC
    CAM --> ACQ
    RES -->|Fieldbus / socket / OPC UA| PLC
    RES -.->|Direct offsets, if used| ROB
    PLC <--> ROB
    PLC <--> HMI
    PLC <--> MES
    RES --> STORE
```

#### Layered Responsibilities

1. **Optical layer:** Illumination, lens, filters, and mounting create consistent, high-contrast images.
2. **Acquisition layer:** Camera sensor, interface, and trigger define when and how each image is captured.
3. **Processing layer:** Algorithms extract the required information and evaluate it against criteria.
4. **Integration layer:** Communication, data mapping, timing, and handshakes deliver results to the PLC or robot.
5. **Control layer:** The PLC validates results, links them to tracked parts, and drives actuators.
6. **Lifecycle layer:** Calibration, image archiving, model management, and performance monitoring.

---

### Optics and Lighting Fundamentals

Image quality determines what is achievable downstream. Most vision problems are solved more cheaply with better lighting than with more complex software.

#### Lighting Techniques

| Technique | Description | Typical Use |
| --- | --- | --- |
| Front (bright field) | Light reflects toward camera from a flat surface | General inspection of matte surfaces |
| Dark field | Low-angle light; only scattered light reaches camera | Surface scratches, embossed features |
| Backlight | Light behind the part, silhouette imaging | Dimensional gauging, hole detection |
| Diffuse dome | Uniform, shadow-free illumination | Curved or shiny parts |
| Coaxial | Light along camera axis via beam splitter | Flat reflective surfaces, print inspection |
| Structured light / laser line | Projected pattern for height information | 3D measurement, profile |
| Polarized | Cross-polarized filters reduce glare | Shiny or wet surfaces |
| Infrared / UV | Wavelength selection | Hidden markings, fluorescent contrast |

#### Key Optical Relationships

The field of view (FOV), sensor size, and working distance relate through the lens magnification. For a lens of focal length $f$ and working distance $WD$:

$$m = \frac{h_{\text{sensor}}}{h_{\text{FOV}}} \approx \frac{f}{WD - f}$$

where $m$ is the magnification, $h_{\text{sensor}}$ is the sensor dimension, and $h_{\text{FOV}}$ is the field-of-view dimension along the same axis.

**Resolution requirement.** To reliably detect a feature of size $s_{\min}$, a common rule of thumb is to place at least 2 to 3 pixels across the smallest feature (more for measurement accuracy). The required number of pixels across the FOV is:

$$N_{\text{px}} \ge \frac{h_{\text{FOV}}}{s_{\min}} \cdot n_{\text{px/feature}}$$

The spatial resolution (size of one pixel on the object) is:

$$R_{\text{px}} = \frac{h_{\text{FOV}}}{N_{\text{px}}}$$

For measurement, a frequently cited guideline is that the achievable accuracy is a fraction of a pixel with subpixel algorithms, but the practical value depends on edge quality, calibration, lens distortion, and lighting stability. [Inference] Design margins should assume conservative accuracy, then verify by gauge repeatability and reproducibility (Gauge R&R) studies.

#### Motion Blur and Exposure

A moving part blurs by:

$$\Delta x_{\text{blur}} = v \cdot t_{\text{exp}}$$

where $v$ is the part speed and $t_{\text{exp}}$ is the exposure time. Blur in pixels is $\Delta x_{\text{blur}} / R_{\text{px}}$. Keep it well below one pixel for measurement tasks, which typically demands **short exposures with strobed lighting** rather than long exposures.

**Depth of field** must cover the part height variation; smaller apertures increase depth of field but reduce light and can introduce diffraction effects.

---

### Camera and Interface Selection

#### Camera Types

| Type | Description | Typical Application |
| --- | --- | --- |
| Area scan (2D) | Captures a full frame | Most inspection, guidance, OCR |
| Line scan | Builds an image line by line as the part moves | Continuous webs, high-resolution wide parts |
| Smart camera | Camera with embedded processor and I/O | Self-contained, simple integration |
| Vision sensor | Purpose-built, configured rather than programmed | Presence, simple pass/fail |
| 3D camera | Stereo, structured light, time-of-flight, laser triangulation | Bin picking, volume, profile |
| Thermal camera | Infrared imaging | Temperature-based inspection |
| Embedded/PC-based | Cameras feeding an industrial PC or GPU | Complex or deep-learning applications |

#### Interface Standards

| Interface | Notes |
| --- | --- |
| GigE Vision | Ethernet-based, long cable runs, widely used; standardized control via GenICam |
| USB3 Vision | High bandwidth over short cables; simple |
| CoaXPress | Very high bandwidth, long cables, requires frame grabber |
| Camera Link / Camera Link HS | High-speed, requires frame grabber |
| Vendor/proprietary | Smart cameras and sensors |

GenICam provides a standardized way to configure camera features across vendors.

Approximate raw data rate for an area-scan stream:

$$B = W \cdot H \cdot b \cdot f_{\text{fps}}$$

where $W$ and $H$ are the image width and height in pixels, $b$ is the bytes per pixel, and $f_{\text{fps}}$ is the frame rate. Compare $B$ (plus protocol overhead) against interface bandwidth, and avoid sharing an imaging network with heavy IT traffic.

---

### Triggering and Timing

Consistent image timing is the foundation of reliable integration.

#### Trigger Methods

| Method | Description | Comments |
| --- | --- | --- |
| Hardware trigger (discrete I/O) | PLC output or sensor signal wired to the camera trigger input | Lowest and most predictable latency; preferred for moving parts |
| Encoder-based trigger | Trigger at fixed distance intervals | Essential for line scan and variable-speed conveyors |
| Fieldbus/software trigger | Command via network protocol | Simpler wiring, but latency and jitter are larger and variable |
| Free-run with continuous processing | Camera streams and software selects frames | Adds ambiguity in matching frames to parts |
| Sensor-triggered (photoeye) | Part-detect sensor initiates capture | Common for discrete parts on conveyors |

#### Trigger-to-Result Timing

```mermaid
sequenceDiagram
    participant S as Part Sensor / Encoder
    participant P as PLC
    participant L as Strobe / Light
    participant C as Camera
    participant V as Vision Processor
    S->>P: Part detected (position captured)
    P->>C: Hardware trigger
    P->>L: Strobe pulse
    C->>V: Image transferred
    V->>V: Process and evaluate
    V-->>P: Result (part ID, status, data, seq)
    P->>P: Match result to tracked part
    P->>P: Actuate at tracked position (reject, divert, robot pick)
```

The end-to-end latency budget:

$$L_{\text{total}} = L_{\text{trig}} + L_{\text{exp}} + L_{\text{xfer}} + L_{\text{proc}} + L_{\text{comm}} + L_{\text{plc}}$$

For a conveyor running at speed $v$, the part travels a distance during processing:

$$d = v \cdot L_{\text{total}}$$

The downstream actuator (reject gate, robot pick window) must be positioned at least this distance beyond the camera position, plus margin. Each latency term should be **measured**, not assumed.

#### Position Latching

When a trigger occurs, the PLC (or a fast-input module) should **latch the encoder or axis position** at that instant. The vision result is later matched to that latched position, so the part can be tracked precisely even when processing time varies:

$$x_{\text{part}}(t) = x_{\text{latched}} + \frac{n_{\text{enc}}(t) - n_{\text{enc,latched}}}{k_{\text{enc}}}$$

where $n_{\text{enc}}$ is the encoder count and $k_{\text{enc}}$ is counts per unit distance.

---

### Communication Interfaces

| Interface | Typical Use | Notes |
| --- | --- | --- |
| Discrete I/O | Trigger, ready, busy, pass/fail, simple job select | Deterministic and simple; limited data |
| PROFINET | Cyclic exchange with Siemens and other PLCs | Device description via GSDML; smart cameras often provide a profile |
| EtherNet/IP (CIP) | Cyclic implicit I/O and explicit messaging | Device description via EDS; some vendors provide add-on profiles |
| EtherCAT | Real-time, typically for tightly integrated systems | Available on selected products |
| Modbus TCP | Simple register exchange | Limited diagnostics and determinism |
| TCP/UDP sockets | Structured strings, coordinates, custom messages | Flexible; requires framing, parsing, and timeout handling |
| OPC UA | Structured data exchange with information models | Machine Vision companion specification (OPC UA for Machine Vision, VDMA) defines a standardized model [Unverified: support varies by vendor and product] |
| Serial (RS-232/485) | Legacy devices, some readers | Simple; low bandwidth |
| MQTT / REST | Result publishing to edge and cloud | Not for hard real-time control |
| File/FTP/SMB | Image archiving, configuration backup | Keep off the real-time control network |

**Key Points**

- Use **hardware triggering** for timing-critical capture even if results travel over a network.
- Use **cyclic fieldbus data** for compact control-critical results (status bits, IDs, offsets) and **acyclic or socket messages** for larger payloads (strings, images, detailed measurement sets).
- Keep the **imaging network** (large image traffic) separate from the **control network** using dedicated NICs, VLANs, or physical separation.

---

### Result Data Design

A robust result packet includes context, not just the answer.

| Field | Purpose |
| --- | --- |
| Sequence number | Detect missed, duplicated, or out-of-order results |
| Trigger ID / part ID | Match result to the exact part |
| Timestamp | Correlate with PLC and MES data |
| Status / validity | Distinguish valid result, no part found, read error, or camera fault |
| Pass/fail and score | Decision and confidence |
| Values | Position, orientation, dimensions, decoded text |
| Coordinate frame ID | Identify the reference frame for positions |
| Job/recipe ID | Confirm the correct inspection program was used |
| Processing time | Diagnose latency issues |

#### Example Data Layout (PLC Structure)

```iecst
TYPE ST_VisionResult :
STRUCT
    udiSeq        : UDINT;   // Result sequence number
    udiTriggerId  : UDINT;   // Echo of trigger/part ID sent by PLC
    iStatus       : INT;     // 0=none, 1=valid, 2=no part, 3=read fail, 4=camera fault
    bPass         : BOOL;
    rScore        : REAL;    // Match score or confidence 0..1
    rX            : REAL;    // mm, in agreed frame
    rY            : REAL;    // mm
    rRz           : REAL;    // deg
    iPartType     : INT;     // Classification result
    iJobId        : INT;     // Active vision job
    tProcessMs    : UINT;    // Processing time
    bHeartbeat    : BOOL;    // Vision system liveness
END_STRUCT
END_TYPE

TYPE ST_VisionCmd :
STRUCT
    bTrigger      : BOOL;    // Software trigger (if used)
    udiTriggerId  : UDINT;   // Part ID to be echoed back
    iJobSelect    : INT;     // Requested inspection job/recipe
    bJobStrobe    : BOOL;    // Latch job selection
    bResetErr     : BOOL;
    bHeartbeat    : BOOL;    // PLC liveness
END_STRUCT
END_TYPE
```

---

### Calibration and Coordinate Frames

Vision measurements are in **pixels** until calibrated to physical units and to a reference frame usable by the robot or PLC.

#### Calibration Levels

1. **Intrinsic calibration:** Corrects lens distortion and determines focal length and principal point.
2. **Pixel-to-world (metric) calibration:** Converts pixel measurements to millimeters using a known target (dot grid, checkerboard) at the working plane.
3. **Hand-eye calibration (robot guidance):** Determines the transform between the camera frame and the robot base or tool frame.

For a planar (2D) application, the pixel-to-world relationship is often modeled as a homogeneous transform (affine or projective):

$$\begin{bmatrix} X \\ Y \\ 1 \end{bmatrix} = \mathbf{T} \begin{bmatrix} u \\ v \\ 1 \end{bmatrix}$$

where $(u, v)$ are image coordinates and $(X, Y)$ are world coordinates in the calibrated frame.

For a robot-camera pair, the vision pose is transformed into the robot base frame:

$$\mathbf{T}_{\text{base}}^{\text{part}} = \mathbf{T}_{\text{base}}^{\text{cam}} \cdot \mathbf{T}_{\text{cam}}^{\text{part}}$$

For an **eye-in-hand** (camera on the robot arm) configuration, the camera pose depends on the robot pose at exposure:

$$\mathbf{T}_{\text{base}}^{\text{part}} = \mathbf{T}_{\text{base}}^{\text{tool}}(t_{\text{exp}}) \cdot \mathbf{T}_{\text{tool}}^{\text{cam}} \cdot \mathbf{T}_{\text{cam}}^{\text{part}}$$

The robot pose must correspond to the **instant of exposure**, so capture the pose at trigger time. [Inference] Latency between exposure and pose logging is a common source of position error at higher speeds.

**Key Points**

- Agree on **units, axis directions, rotation convention, and origin** for every transferred value, and document them in the interface specification.
- Calibration is only valid for the **working plane and setup** used. Changes in camera position, lens focus, part height, or fixture location require recalibration or verification.
- Store calibration data with version and date, and include a **periodic verification routine** using a reference target.
- For 3D applications, calibration must also address depth and the correspondence between sensor pose and robot frame.

---

### Vision-Guided Robot (VGR) Integration

#### Typical Pick Cycle

```mermaid
flowchart TD
    A[Part arrives in view / bin ready] --> B[PLC triggers camera]
    B --> C[Vision locates part(s)]
    C --> D{Valid result?}
    D -->|No| E[Retry, re-present, or alarm]
    D -->|Yes| F[PLC validates: range, sequence, confidence]
    F --> G{Within reach and limits?}
    G -->|No| H[Skip or reject part]
    G -->|Yes| I[Send pick job and offsets or pose to robot]
    I --> J[Robot picks and applies frame transform]
    J --> K{Grip confirmed?}
    K -->|Yes| L[Place / continue]
    K -->|No| M[Retry or fault]
    E --> B
```

#### Strategies for Passing Guidance Data

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| Offsets relative to taught pose | Vision returns deviation (dX, dY, dRz) from a reference; robot adds to a taught position | Simple; needs consistent reference part and frame |
| Absolute pose in robot frame | Vision returns X, Y, Z, rotation in robot base coordinates | Requires accurate hand-eye calibration |
| Via PLC (relay) | Vision sends to PLC; PLC validates and forwards to robot | Central validation and logging; adds a hop |
| Direct to robot | Vision talks to robot controller (socket/vendor interface) | Lower latency; less central visibility |
| Multi-part list | Vision returns several candidate poses; PLC or robot chooses | Enables bin picking and sorting strategies |

**Key Points**

- Validate offsets in **both** the PLC and the robot program (range and plausibility checks) to protect against corrupt or spurious results.
- Include a **sequence ID** so the robot uses the result for the intended part.
- Define how **rejected or unreachable** parts are handled (skip, recirculate, alarm).
- For **conveyor tracking**, combine the latched position at trigger with the current conveyor position so the robot picks the moving part at the right location.

---

### Practical Examples

#### Example 1: Vision Trigger and Result Handshake (Structured Text)

The PLC triggers the camera, waits for a valid result matching the trigger ID, and applies timeouts.

```iecst
FUNCTION_BLOCK FB_VisionInspect
VAR_INPUT
    bExecute     : BOOL;            // Rising edge starts an inspection
    udiPartId    : UDINT;           // Part identifier for this inspection
    iJob         : INT;             // Vision job/recipe
    stRes        : ST_VisionResult; // Result image from vision system
    tResultTO    : TIME := T#2S;
END_VAR
VAR_IN_OUT
    stCmd        : ST_VisionCmd;
END_VAR
VAR_OUTPUT
    bBusy        : BOOL;
    bDone        : BOOL;
    bValid       : BOOL;
    bPass        : BOOL;
    rX, rY, rRz  : REAL;
    iErrorId     : INT;             // 1=timeout, 2=camera fault, 3=no part, 4=mismatch
END_VAR
VAR
    fbExec       : R_TRIG;
    iState       : INT := 0;
    tonRes       : TON;
    udiSeqLast   : UDINT;
END_VAR

fbExec(CLK := bExecute);

CASE iState OF
    0: // Idle
        IF fbExec.Q THEN
            bDone := FALSE; bValid := FALSE; bPass := FALSE; iErrorId := 0;
            udiSeqLast := stRes.udiSeq;
            stCmd.udiTriggerId := udiPartId;
            stCmd.iJobSelect   := iJob;
            stCmd.bTrigger     := TRUE;
            bBusy := TRUE;
            iState := 10;
        END_IF

    10: // Wait for a new result with matching trigger ID
        tonRes(IN := TRUE, PT := tResultTO);
        IF stRes.udiSeq <> udiSeqLast THEN
            stCmd.bTrigger := FALSE;
            tonRes(IN := FALSE);
            IF stRes.iStatus = 4 THEN
                iErrorId := 2; iState := 90;
            ELSIF stRes.udiTriggerId <> udiPartId THEN
                iErrorId := 4; iState := 90;
            ELSIF stRes.iStatus = 2 THEN
                iErrorId := 3; iState := 90;
            ELSIF stRes.iStatus = 1 THEN
                bValid := TRUE;
                bPass  := stRes.bPass;
                rX := stRes.rX; rY := stRes.rY; rRz := stRes.rRz;
                iState := 80;
            ELSE
                iErrorId := 2; iState := 90;
            END_IF
        ELSIF tonRes.Q THEN
            stCmd.bTrigger := FALSE;
            tonRes(IN := FALSE);
            iErrorId := 1; iState := 90;
        END_IF

    80: // Complete
        bDone := TRUE; bBusy := FALSE; iState := 0;

    90: // Error: caller decides fallback (reject, divert, retry, alarm)
        bDone := TRUE; bValid := FALSE; bBusy := FALSE; iState := 0;
END_CASE
```

**Output**

`bDone` pulses when a result (or an error) is available. `bValid` indicates a trustworthy result tied to the requested part ID; `iErrorId` describes the failure reason. On any error the block does not act on the process. The cell logic must apply a defined fallback such as diverting the part for manual review. Timer semantics, trigger handling, and result-update detection differ by device and platform, so verify against the target system.

#### Example 2: Part Tracking with a Result Queue for Reject Gating (Structured Text)

Parts move on a conveyor; the result arrives after a delay. The PLC stores the latched position of each part and fires the reject actuator when the part reaches the reject station.

```iecst
TYPE ST_TrackedPart :
STRUCT
    bActive     : BOOL;
    udiPartId   : UDINT;
    rPosLatched : REAL;     // mm, at camera trigger
    bResultIn   : BOOL;
    bPass       : BOOL;
    bRejected   : BOOL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RejectGate
VAR_INPUT
    rConvPos     : REAL;    // Current conveyor position (mm), from encoder
    rRejectPos   : REAL;    // Distance from camera to reject point (mm)
    rWindow      : REAL := 10.0;   // Actuation window (mm)
END_VAR
VAR_IN_OUT
    aQueue       : ARRAY[1..32] OF ST_TrackedPart;
END_VAR
VAR_OUTPUT
    bRejectCmd   : BOOL;
    bMissedResult: BOOL;    // Part reached reject point without a result
END_VAR
VAR
    i            : INT;
    rTravel      : REAL;
END_VAR

bRejectCmd := FALSE;
bMissedResult := FALSE;

FOR i := 1 TO 32 DO
    IF aQueue[i].bActive THEN
        rTravel := rConvPos - aQueue[i].rPosLatched;
        IF rTravel >= rRejectPos AND rTravel < (rRejectPos + rWindow) THEN
            IF NOT aQueue[i].bResultIn THEN
                // Fail-safe default: treat missing result as reject
                bRejectCmd := TRUE;
                bMissedResult := TRUE;
                aQueue[i].bRejected := TRUE;
            ELSIF NOT aQueue[i].bPass THEN
                bRejectCmd := TRUE;
                aQueue[i].bRejected := TRUE;
            END_IF
        ELSIF rTravel >= (rRejectPos + rWindow) THEN
            aQueue[i].bActive := FALSE;   // Part has passed the station
        END_IF
    END_IF
END_FOR
```

**Output**

`bRejectCmd` fires while a failed part (or a part with no result) is inside the actuation window. The fail-safe default treats missing results as rejects, and `bMissedResult` supports diagnostics. In production, a reject pulse should be timed to the actuator's response, the queue should be handled as a proper FIFO with insertion on trigger, and the window logic should ensure the command is issued once per part.

#### Example 3: Vision-to-PLC Message over TCP (Python Illustration)

A PC-based vision application sends a framed JSON result with a sequence number and validity, then the PLC-side gateway maps it to tags. Endpoints and message formats must be adapted to the actual system.

```python
import json
import socket
import time

PLC_GATEWAY = ("192.168.30.10", 5020)   # example address and port

def send_result(seq: int, trigger_id: int, status: int, passed: bool,
                x_mm: float, y_mm: float, rz_deg: float, score: float,
                job_id: int, proc_ms: int) -> str:
    msg = {
        "seq": seq,
        "trigId": trigger_id,
        "status": status,          # 1 valid, 2 no part, 3 read fail, 4 camera fault
        "pass": passed,
        "x": round(x_mm, 2),
        "y": round(y_mm, 2),
        "rz": round(rz_deg, 2),
        "score": round(score, 3),
        "job": job_id,
        "procMs": proc_ms,
        "ts": time.time(),
    }
    payload = (json.dumps(msg) + "\n").encode("utf-8")   # newline framing
    with socket.create_connection(PLC_GATEWAY, timeout=1.0) as s:
        s.sendall(payload)
        s.settimeout(1.0)
        return s.recv(128).decode("utf-8").strip()       # expect an acknowledgment

print(send_result(seq=101, trigger_id=5567, status=1, passed=True,
                  x_mm=12.34, y_mm=-5.67, rz_deg=3.2, score=0.94,
                  job_id=3, proc_ms=48))
```

**Output**

The receiving gateway returns an acknowledgment carrying the same sequence number. Custom protocols require explicit handling of message framing, partial reads, timeouts, retries, duplicate detection, and versioned message formats.

#### Example 4: Plausibility Validation of Vision Guidance Data (Structured Text)

```iecst
FUNCTION_BLOCK FB_VisionGuardCheck
VAR_INPUT
    bValid      : BOOL;
    rX, rY      : REAL;         // mm
    rRz         : REAL;         // deg
    rScore      : REAL;
    rMaxXY      : REAL := 60.0;
    rMaxRz      : REAL := 20.0;
    rMinScore   : REAL := 0.80;
    rMaxJump    : REAL := 15.0; // Max change vs previous accepted result (mm)
END_VAR
VAR_OUTPUT
    bAccept     : BOOL;
    iReason     : INT;          // 0=OK, 1=invalid, 2=range, 3=score, 4=jump
END_VAR
VAR
    rLastX, rLastY : REAL;
    bHaveLast   : BOOL;
END_VAR

bAccept := FALSE; iReason := 0;

IF NOT bValid THEN
    iReason := 1;
ELSIF (ABS(rX) > rMaxXY) OR (ABS(rY) > rMaxXY) OR (ABS(rRz) > rMaxRz) THEN
    iReason := 2;
ELSIF rScore < rMinScore THEN
    iReason := 3;
ELSIF bHaveLast AND (SQRT(EXPT(rX - rLastX, 2) + EXPT(rY - rLastY, 2)) > rMaxJump) THEN
    iReason := 4;
ELSE
    bAccept := TRUE;
    rLastX := rX; rLastY := rY; bHaveLast := TRUE;
END_IF
```

**Output**

`bAccept` is TRUE only for results that are valid, within limits, above the confidence threshold, and plausible relative to the last accepted result. `iReason` supports diagnostics and HMI messages. The "jump" check should be applied only where consecutive results are expected to be similar (for example, a repeating fixture position), and not for random bin picking.

#### Example 5: Vision Job/Recipe Selection Handshake

Changing product type requires the vision system to load the corresponding inspection program before triggering.

```iecst
FUNCTION_BLOCK FB_VisionJobSelect
VAR_INPUT
    bRequest    : BOOL;          // Rising edge starts selection
    iJob        : INT;
    iActiveJob  : INT;           // Echo from vision system
    bJobReady   : BOOL;          // Vision reports job loaded and ready
    tTimeout    : TIME := T#5S;
END_VAR
VAR_IN_OUT
    stCmd       : ST_VisionCmd;
END_VAR
VAR_OUTPUT
    bBusy       : BOOL;
    bDone       : BOOL;
    bError      : BOOL;
END_VAR
VAR
    fbReq       : R_TRIG;
    iState      : INT := 0;
    tonJob      : TON;
END_VAR

fbReq(CLK := bRequest);

CASE iState OF
    0:
        IF fbReq.Q THEN
            bDone := FALSE; bError := FALSE; bBusy := TRUE;
            stCmd.iJobSelect := iJob;
            stCmd.bJobStrobe := TRUE;
            iState := 10;
        END_IF
    10:
        tonJob(IN := TRUE, PT := tTimeout);
        IF (iActiveJob = iJob) AND bJobReady THEN
            stCmd.bJobStrobe := FALSE;
            tonJob(IN := FALSE);
            bDone := TRUE; bBusy := FALSE; iState := 0;
        ELSIF tonJob.Q THEN
            stCmd.bJobStrobe := FALSE;
            tonJob(IN := FALSE);
            bError := TRUE; bBusy := FALSE; iState := 0;
        END_IF
END_CASE
```

**Output**

The PLC confirms both that the vision system reports the requested job as active and that it is ready, preventing inspection with the wrong program after a changeover.

---

### Deep Learning in Vision Integration

Deep learning complements rule-based vision for variable, low-contrast, or complex defects and for classification tasks.

| Aspect | Rule-Based Vision | Deep-Learning Vision |
| --- | --- | --- |
| Strength | Precise measurement, deterministic behavior | Handles natural variation, complex defects |
| Data needs | Few or no training images | Labeled training sets, often many images |
| Explainability | High (thresholds, geometry) | Lower; use heatmaps, confidence, and examples |
| Timing | Predictable | Depends on model size and hardware; measure tail latency |
| Maintenance | Tune parameters | Retrain, validate, and version models |
| Typical use | Gauging, code reading, alignment | Surface defects, classification, anomaly detection |

**Key Points**

- Treat model output as a **result with confidence**, and define a policy for low-confidence cases (for example, divert to manual inspection).
- **Version and sign** models, and tie each result to a model version for traceability.
- Monitor **drift** (new materials, lighting aging, camera changes) and capture uncertain images for retraining.
- Compute resources (GPU or accelerator) and inference latency must be verified on the target hardware under production load. [Inference] Timing observed in development often differs from production.
- Model quality metrics on imbalanced defect data should use precision, recall, and cost-weighted evaluation rather than accuracy alone.

---

### Performance and Validation Metrics

For classification into pass/fail, using true positives $TP$ (defect correctly detected), false positives $FP$ (good part rejected), false negatives $FN$ (defect missed), and true negatives $TN$:

$$\text{Recall} = \frac{TP}{TP + FN}, \qquad \text{Precision} = \frac{TP}{TP + FP}, \qquad \text{False reject rate} = \frac{FP}{FP + TN}$$

**Escape rate** (defects missed) is usually the most critical figure; **false reject rate** drives scrap and rework cost. Thresholds should reflect the relative cost of each error type.

For measurement systems, evaluate **accuracy** (bias versus a reference), **repeatability**, and **reproducibility**, commonly using Gauge R&R. A commonly used capability guideline is that measurement variation should consume a small fraction of the tolerance band:

$$\frac{6\sigma_{\text{meas}}}{USL - LSL} \ll 1$$

where $USL$ and $LSL$ are the upper and lower specification limits. The acceptable ratio depends on the application and quality standards.

**Key Points**

- Validate with **representative production samples**, including borderline and known-defective parts, across shifts, lot variations, and lighting conditions.
- Keep a **golden sample set** and re-run it periodically to detect drift.
- In regulated industries, formal validation and change control of vision inspection may be required.

---

### Environmental and Mechanical Considerations

- **Ambient light:** Use enclosures, shrouds, or filters (for example, band-pass filters matched to LED wavelength) to reject sunlight and factory lighting.
- **Vibration:** Rigid, damped mounting; consider strobed light and short exposure.
- **Contamination:** Protective windows, air purge, and cleaning schedules for dust, oil, and coolant.
- **Temperature:** Camera and lens thermal drift can shift focus and calibration; consider thermal management.
- **Cabling:** Use industrial-rated, shielded, flex-rated cables for moving cameras, and manage EMI from drives and welders.
- **Ingress protection:** Select enclosure ratings appropriate for washdown or dust.
- **Lighting aging:** LED output declines over time; use controller feedback or scheduled recalibration.
- **Fixturing:** Repeatable part presentation reduces algorithm burden and improves accuracy.

---

### Network and Infrastructure Design

- **Dedicated imaging network** for GigE Vision or high-bandwidth streams, separate from the PLC control network.
- **Jumbo frames and adequate NIC settings** for GigE cameras (where supported), and avoid oversubscribed switch uplinks.
- **Time synchronization** (NTP or PTP) across cameras, vision PCs, PLC, and robot so timestamps align.
- **Power over Ethernet (PoE)** simplifies cabling for some cameras; verify power budget and switch capability.
- **Bandwidth budgeting** for the sum of all cameras, image archiving, and remote access.
- **Segmentation and security:** Follow IEC 62443 zone-and-conduit principles, disable unused services, use strong credentials, and restrict engineering access.
- **Data storage:** Plan capacity and retention for image archives (often tied to traceability or quality requirements), with policies for storing failed images and periodic samples.

---

### Safety and Regulatory Considerations

- A standard vision system **must not be used as a personnel safety device**. Safeguarding (light curtains, safety scanners, safety-rated vision systems) requires certified safety devices connected to a safety controller, selected under a documented risk assessment.
- [Unverified] Some vendors offer safety-rated vision or 3D safety sensors. Certification scope, performance level (PL) or SIL, and application limits are product specific and must be verified in the vendor's safety documentation.
- **Laser and LED light safety:** Follow applicable standards (for example, laser classification per IEC 60825-1 and photobiological safety per IEC 62471) and provide required labeling and guarding, especially for high-intensity strobes and structured-light projectors.
- **Robot cells:** Vision-guided motion follows the cell's safety design (ISO 10218 and related standards). Vision-derived targets do not bypass speed and position limits enforced by the robot's safety controller.
- **Traceability and data protection:** Images and codes may contain regulated or sensitive information (for example, serial numbers, personal data). Apply retention, access control, and privacy rules as required.

---

### Cybersecurity Considerations

- **Camera and vision PC hardening:** Change default credentials, disable unused ports and services, apply patches through a controlled process.
- **Network isolation:** Keep cameras off the office network; use firewalls and VLANs, and restrict remote access via jump hosts with multifactor authentication and logging.
- **Integrity of models and configurations:** Sign and version inspection programs and deep-learning models; log changes.
- **Secure protocols:** Use OPC UA security policies and TLS where supported; recognize that many industrial and camera protocols lack native authentication or encryption, so compensate with segmentation.
- **Backups:** Maintain versioned backups of vision jobs, calibration data, and models, matched to PLC and robot program versions.

---

### Diagnostics and Troubleshooting

| Symptom | Common Causes | Checks |
| --- | --- | --- |
| Inconsistent results on the same part type | Lighting variation, ambient light, part presentation variation, exposure drift | Review stored images, add shielding, strobe, and fixturing; check exposure and gain |
| Result arrives too late for actuation | High processing time, network latency, undersized distance to actuator | Measure each latency term; simplify processing; move actuator downstream; use hardware trigger |
| Results matched to the wrong part | No trigger ID or sequence check, missed triggers, queue misalignment | Echo part ID; verify counts of triggers versus results; add sequence supervision |
| Robot picks offset from actual position | Calibration error, frame mismatch, wrong units, latency between exposure and pose logging | Re-run calibration; verify frame definitions; test with a known reference; latch pose at exposure |
| Intermittent missed triggers | Trigger signal too short, noise, camera not ready, trigger during readout | Check pulse width, shielding, and "camera ready" signal before triggering |
| Dropped frames or timeouts | Network congestion, insufficient bandwidth, NIC or switch settings | Isolate imaging network; check packet loss; adjust packet size and inter-packet delay |
| Performance degrades over weeks | Lens contamination, LED aging, focus shift, process drift | Clean optics, verify with golden samples, recalibrate, consider lighting feedback |
| Good parts rejected after product change | Wrong job loaded, thresholds not updated, lot variation | Verify job echo; review thresholds and training data |
| Code reads fail intermittently | Poor print quality, reflections, insufficient contrast, motion blur | Grade code quality, change lighting angle, reduce exposure, tune decoder settings |

**Useful practices:** Save images (at least failures and a periodic sample) with timestamps and result data; provide an HMI screen showing the latest image and result; log trigger counts, result counts, and latency statistics.

---

### Design Guidelines and Best Practices

1. **Start with the requirements:** defect types or measurements, tolerances, throughput, part variation, environment, and the cost of false accepts and false rejects.
2. **Solve it optically first.** Choose lighting, lens, and fixturing to create stable, high-contrast images before adding algorithm complexity.
3. **Use hardware triggering and strobed lighting** for moving parts, and latch positions at trigger time.
4. **Match every result to a specific part** using trigger IDs, sequence numbers, and tracked positions.
5. **Package results with validity, confidence, timestamps, and job IDs,** not just pass/fail.
6. **Define fail-safe behavior** for missing, late, invalid, or low-confidence results (reject, divert, hold, alarm).
7. **Validate data in the PLC and the robot** with range, plausibility, and sequence checks.
8. **Specify coordinate frames and units** explicitly, and document calibration procedures and verification routines.
9. **Separate networks** for imaging and control, and budget bandwidth and latency with measurements.
10. **Supervise liveness** with heartbeats and watchdogs on both sides.
11. **Manage recipes and versions together:** vision jobs, models, calibration files, PLC and robot programs, and firmware.
12. **Instrument the system:** archive images, log statistics, and provide diagnostics on the HMI.
13. **Plan for drift and maintenance:** cleaning, lighting replacement, periodic golden-sample checks, and recalibration.
14. **Validate thoroughly** on representative production data, and re-validate after any change.
15. **Keep safety independent** and never use a standard vision system as a personnel protection device.
16. **Secure the system** with segmentation, hardening, and controlled access.

---

### Common Challenges

- **Lighting instability** from ambient light, LED aging, or reflective parts.
- **Part presentation variation** (position, orientation, height) exceeding the assumptions of the algorithm.
- **Latency and jitter** from software triggers, processing, or network congestion causing missed actuation windows.
- **Coordinate-frame and unit mismatches** producing plausible but wrong positions.
- **Calibration drift** after collisions, maintenance, temperature change, or remounting.
- **Trigger and result mismatches** in fast lines with variable processing time.
- **Rare-defect data scarcity** for training and validation of deep-learning models.
- **Model and parameter drift** after material, supplier, or process changes.
- **Integration with legacy PLCs** lacking modern protocols, requiring gateways.
- **Overreliance on vendor defaults** for thresholds, exposure, and communication settings.
- **Poor change management** where a vision job update breaks the interface with the PLC or robot.
- **Data volume and retention** for image archiving and traceability.

---

### Implementation Roadmap

1. **Define the application and acceptance criteria:** inspected features, tolerances, cycle time, target detection rates, and false reject limits.
2. **Collect sample parts and images,** including good, marginal, and defective examples across expected variation.
3. **Design optics and lighting,** run feasibility tests, and select camera, lens, and interface.
4. **Design the mechanical setup:** mounting, fixturing, enclosures, and cabling.
5. **Define the interface specification:** trigger method, signals, data structures, units, frames, handshakes, heartbeats, and fail-safe behavior.
6. **Develop the vision application** (rule-based and or deep-learning) with results packaged for the PLC.
7. **Develop PLC and robot logic:** trigger control, part tracking, result validation, fallback handling, recipe selection, and HMI.
8. **Calibrate** (intrinsic, metric, and hand-eye where applicable) and verify with reference targets.
9. **Commission in stages:** static tests, dynamic tests at reduced speed, full-speed tests, and fault injection (network loss, camera fault, late result).
10. **Validate performance** (detection rates, Gauge R&R, latency statistics) on representative production data and document the results.
11. **Train operators and maintenance staff** on cleaning, recalibration, image review, and recovery.
12. **Operate and improve:** monitor statistics, review failure images, maintain golden samples, manage changes under version control, and schedule periodic revalidation.

---

### Illustration: Vision Integration Data and Timing Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 340" width="840" height="340" font-family="Arial, sans-serif" font-size="13">
<title>Vision Integration Data and Timing Path (svg_diagram)</title>
<text x="420" y="22" text-anchor="middle" font-weight="bold">Vision Integration Data and Timing Path (svg_diagram)</text>
<rect x="15" y="60" width="120" height="70" rx="8" fill="#fff4e5" stroke="#ef6c00" />
<text x="75" y="88" text-anchor="middle">Part Sensor /</text>
<text x="75" y="106" text-anchor="middle">Encoder</text>
<rect x="165" y="60" width="120" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="225" y="88" text-anchor="middle">PLC</text>
<text x="225" y="106" text-anchor="middle" font-size="12">trigger + latch</text>
<rect x="315" y="60" width="120" height="70" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="375" y="88" text-anchor="middle">Light + Camera</text>
<text x="375" y="106" text-anchor="middle" font-size="12">strobed exposure</text>
<rect x="465" y="60" width="130" height="70" rx="8" fill="#e8f0fe" stroke="#3b5998" />
<text x="530" y="88" text-anchor="middle">Vision Processing</text>
<text x="530" y="106" text-anchor="middle" font-size="12">rules / deep learning</text>
<rect x="625" y="60" width="200" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="725" y="88" text-anchor="middle">PLC: Validate + Match</text>
<text x="725" y="106" text-anchor="middle" font-size="12">ID, seq, range, confidence</text>
<line x1="135" y1="95" x2="165" y2="95" stroke="#333" stroke-width="2" marker-end="url(#mvArrow)" />
<line x1="285" y1="95" x2="315" y2="95" stroke="#333" stroke-width="2" marker-end="url(#mvArrow)" />
<line x1="435" y1="95" x2="465" y2="95" stroke="#333" stroke-width="2" marker-end="url(#mvArrow)" />
<line x1="595" y1="95" x2="625" y2="95" stroke="#333" stroke-width="2" marker-end="url(#mvArrow)" />
<rect x="565" y="190" width="120" height="55" rx="8" fill="#fde7e9" stroke="#c62828" />
<text x="625" y="213" text-anchor="middle">Reject / Divert</text>
<text x="625" y="231" text-anchor="middle" font-size="12">at tracked position</text>
<rect x="705" y="190" width="120" height="55" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="765" y="213" text-anchor="middle">Robot Pick</text>
<text x="765" y="231" text-anchor="middle" font-size="12">offsets in frame</text>
<line x1="700" y1="130" x2="625" y2="190" stroke="#c62828" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#mvArrow)" />
<line x1="750" y1="130" x2="765" y2="190" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#mvArrow)" />
<line x1="75" y1="290" x2="765" y2="290" stroke="#333" stroke-width="2" marker-end="url(#mvArrow)" />
<text x="420" y="282" text-anchor="middle" font-size="12">Latency budget: trigger + exposure + transfer + processing + communication + PLC scan</text>
<text x="420" y="315" text-anchor="middle" font-size="12">Actuator must sit downstream by at least v x L_total, plus margin</text>
</svg>

---

### Summary

**Conclusion**

Machine vision system integration turns images into reliable, timed, traceable data for PLCs and robots. Success depends first on stable optics and lighting, then on deterministic triggering with position latching, result packets that carry part IDs, sequence numbers, validity, confidence, and job identifiers, and a PLC layer that validates every result and applies explicit fail-safe behavior for missing, late, or low-confidence data. For robot guidance, correct calibration and agreed coordinate frames, units, and pose-at-exposure handling are decisive. Network separation, latency budgeting, image archiving, recipe and model version management, drift monitoring, and periodic verification with golden samples sustain performance over time. Safety functions remain in certified safety systems, and the vision network and devices are hardened and segmented under IEC 62443 principles. Products, protocols, and default behaviors vary by vendor and firmware, so verify details against current documentation and validate the complete system, including failure modes and timing, on the target equipment with representative production data.

**Related Topics**

- Industrial lighting design and optics selection
- GigE Vision, GenICam, and camera interface standards
- Camera calibration, hand-eye calibration, and coordinate frame management
- Vision-guided robotics and conveyor tracking
- 3D vision, point clouds, and bin picking
- Deep-learning inspection, anomaly detection, and edge AI deployment
- OPC UA for Machine Vision and vision data models
- PLC-to-robot controller communication
- Coordinating robots and PLCs in a work cell
- Part tracking, encoder handling, and reject gating in PLCs
- Gauge R&R, measurement system analysis, and vision validation
- Barcode, 2D code, and OCR verification (ISO/IEC print quality grading)
- Functional safety and safety-rated vision sensors
- Industrial network design, TSN, and time synchronization
- Cybersecurity for vision systems under IEC 62443