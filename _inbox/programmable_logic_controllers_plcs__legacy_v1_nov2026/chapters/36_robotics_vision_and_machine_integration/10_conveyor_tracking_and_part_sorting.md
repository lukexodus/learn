## Conveyor Tracking and Part Sorting


### Overview

**Conveyor tracking** is the technique of knowing, at every instant, where each part on a moving conveyor is located. It lets a machine act on that part at the right place and time: a robot picks it from a moving belt, a diverter pushes it into a lane, a printer marks it, or a reject gate removes it. **Part sorting** uses the identity or quality of each part, such as a barcode, a vision classification, a weight, or a dimension, to route the part to one of several destinations.

A **PLC** (Programmable Logic Controller) normally owns this function. It reads a conveyor encoder, creates a tracking record for every detected part, attaches identification and inspection results to the record, and fires actuators when the part reaches the correct position. The key idea is that **actions are driven by position (encoder counts), not by time**. This keeps the system correct when the line speeds up, slows down, stops, or restarts.

Integration covers seven coordinated concerns:

1. **Position measurement**: encoder selection, scaling, and robust counter handling.
2. **Part detection and registration**: creating exactly one record per physical part.
3. **Tracking data structures**: queues or registers that shift with the conveyor.
4. **Result association**: attaching vision, barcode, weight, or other results to the right record.
5. **Actuation**: diverters, pushers, air jets, gates, and robot pick windows with lead compensation.
6. **Sorting logic**: deciding the destination, handling full lanes, unknown parts, and exceptions.
7. **Diagnostics and validation**: detecting lost parts, misalignment, and drift, and proving the system works.

**Key Points**

- Position-based tracking remains correct when conveyor speed varies; time-based tracking does not.
- One tracking record per physical part is the foundation. If the queue and the belt disagree by one part, every later decision is wrong.
- Every part needs a defined fate, including parts that could not be identified, so unknown parts never pass silently.
- Signal names, counter behavior, and function-block availability vary by PLC platform and vendor. Confirm against the manufacturer's documentation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Conveyor Tracking and Sorting Layout (svg_diagram)</title>
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Conveyor Tracking and Sorting Layout (svg_diagram)</text>
<rect x="40" y="130" width="780" height="36" fill="#e6e6e6" stroke="#555555" />
<text x="60" y="152" fill="#1a1a1a" font-size="11">Conveyor belt, direction of travel to the right</text>
<polygon points="790,140 810,148 790,156" fill="#1a1a1a" />
<rect x="70" y="136" width="28" height="24" fill="#fff4d6" stroke="#a07a00" />
<text x="84" y="152" text-anchor="middle" fill="#1a1a1a" font-size="10">P1</text>
<rect x="150" y="136" width="28" height="24" fill="#fff4d6" stroke="#a07a00" />
<text x="164" y="152" text-anchor="middle" fill="#1a1a1a" font-size="10">P2</text>
<rect x="440" y="136" width="28" height="24" fill="#fff4d6" stroke="#a07a00" />
<text x="454" y="152" text-anchor="middle" fill="#1a1a1a" font-size="10">P3</text>
<rect x="110" y="60" width="90" height="36" rx="6" fill="#dff5e1" stroke="#2f7d3a" />
<text x="155" y="76" text-anchor="middle" fill="#1a1a1a" font-size="11">Part sensor</text>
<text x="155" y="90" text-anchor="middle" fill="#1a1a1a" font-size="11">(registration)</text>
<line x1="155" y1="96" x2="155" y2="130" stroke="#2f7d3a" stroke-width="2" />
<rect x="250" y="60" width="110" height="36" rx="6" fill="#efe6fa" stroke="#6a45a0" />
<text x="305" y="76" text-anchor="middle" fill="#1a1a1a" font-size="11">Vision / reader</text>
<text x="305" y="90" text-anchor="middle" fill="#1a1a1a" font-size="11">(identify, grade)</text>
<line x1="305" y1="96" x2="305" y2="130" stroke="#6a45a0" stroke-width="2" />
<rect x="560" y="200" width="100" height="36" rx="6" fill="#fde2e2" stroke="#b02a2a" />
<text x="610" y="216" text-anchor="middle" fill="#1a1a1a" font-size="11">Diverter 1</text>
<text x="610" y="230" text-anchor="middle" fill="#1a1a1a" font-size="11">(lane A)</text>
<line x1="610" y1="200" x2="610" y2="166" stroke="#b02a2a" stroke-width="2" />
<rect x="690" y="200" width="100" height="36" rx="6" fill="#fde2e2" stroke="#b02a2a" />
<text x="740" y="216" text-anchor="middle" fill="#1a1a1a" font-size="11">Diverter 2</text>
<text x="740" y="230" text-anchor="middle" fill="#1a1a1a" font-size="11">(lane B)</text>
<line x1="740" y1="200" x2="740" y2="166" stroke="#b02a2a" stroke-width="2" />
<rect x="40" y="250" width="130" height="36" rx="6" fill="#e8f0fe" stroke="#3a5ba0" />
<text x="105" y="266" text-anchor="middle" fill="#1a1a1a" font-size="11">Encoder on</text>
<text x="105" y="280" text-anchor="middle" fill="#1a1a1a" font-size="11">conveyor drive</text>
<line x1="105" y1="250" x2="105" y2="166" stroke="#3a5ba0" stroke-width="2" stroke-dasharray="5,4" />
<rect x="330" y="230" width="150" height="56" rx="6" fill="#dff5e1" stroke="#2f7d3a" />
<text x="405" y="252" text-anchor="middle" fill="#1a1a1a" font-weight="bold">PLC</text>
<text x="405" y="270" text-anchor="middle" fill="#1a1a1a" font-size="11">tracking queue, sorting</text>
<line x1="170" y1="268" x2="330" y2="268" stroke="#3a5ba0" stroke-width="2" />
<line x1="480" y1="258" x2="560" y2="222" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<line x1="480" y1="266" x2="690" y2="226" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="540" y="300" fill="#1a1a1a" font-size="11">fire outputs at computed encoder counts</text>
<line x1="155" y1="60" x2="155" y2="44" stroke="#2f7d3a" stroke-width="1" />
<text x="430" y="320" text-anchor="middle" fill="#1a1a1a" font-size="11">N_target = N_registration + distance / resolution - lead</text>
</svg>

### Position Measurement

#### Encoders

| Encoder type | Output | Characteristics | Notes |
| --- | --- | --- | --- |
| Incremental (A/B quadrature) | Two pulse trains 90 degrees apart | Counts pulses; direction from phase; zero reference is lost at power-off | Most common for conveyor tracking |
| Incremental with index (Z) | Adds one pulse per revolution | Allows homing or drift checking | Useful for detecting lost counts |
| Absolute (single or multi-turn) | Position word via SSI, BiSS, or fieldbus | Retains position through power loss | Less common on belts because the position range is large |
| Servo drive feedback | Position from the drive | Shares the encoder with the drive | Available as a fieldbus tag; check update rate and latency |
| Friction wheel on belt | Wheel encoder riding on the belt | Measures actual belt motion | Wheel slip and wear introduce error |
| Motor-shaft encoder | Encoder on the motor | Simple | Belt slip and gear backlash are not measured |

An encoder on the **motor** measures motor motion, not belt motion. Slip between belt and drum makes the tracked position drift. A **measuring wheel** or a **drum-mounted** encoder measures belt travel more directly.

#### Resolution and Scaling

The distance of belt travel per encoder count is:

$$R_{enc} = \frac{\pi D}{4 \cdot PPR \cdot i}$$

where $D$ is the diameter of the roller or measuring wheel, $PPR$ is the encoder pulses per revolution per channel, and $i$ is the gear ratio between the encoder shaft and the roller (use $i = 1$ when the encoder is mounted directly on the roller shaft). The factor 4 applies when the counter evaluates all edges of both channels (**4x quadrature decoding**). Use 1 or 2 if the counter evaluates fewer edges.

**Example**

A measuring wheel has $D = 100$ mm, the encoder gives $PPR = 1000$, mounted directly ($i = 1$), with 4x decoding.

$$R_{enc} = \frac{\pi \cdot 100}{4 \cdot 1000 \cdot 1} = 0.0785 \text{ mm/count}$$

**Output**

Each count represents about 0.0785 mm of belt travel. Real wheels have manufacturing tolerance and wear, so verify the scale by **measuring a known belt travel** and calibrating the factor, rather than trusting nominal values.

#### Counter Frequency Limits

The count rate at belt speed $v$ is:

$$f_{count} = \frac{v}{R_{enc}}$$

**Example**

$v = 1500$ mm/s with $R_{enc} = 0.0785$ mm/count.

$$f_{count} = \frac{1500}{0.0785} \approx 19108 \text{ counts/s} \approx 19.1 \text{ kHz}$$

**Output**

About 19 kHz, which is well within typical high-speed counter inputs (often rated for hundreds of kHz or more, but verify the module's rated frequency and input filter settings). Standard digital inputs with a scan-time update cannot count reliably at this rate, so use a **high-speed counter (HSC)**, a technology module, or a drive or fieldbus encoder interface.

#### Counter Handling Rules

- Use a **hardware counter** that is independent of the PLC scan. Reading it once per scan is acceptable for position, but counting in program code is not.
- Use **unsigned 32-bit (UDINT)** counters and compute distances with **unsigned subtraction** of the current and the stored count, so rollover does not matter [Inference: confirm that the target runtime wraps UDINT subtraction modulo 2^32, which is typical but implementation-defined].
- Know the **scan-time position error**: a position read once per scan has an uncertainty of up to $v \cdot T_{scan}$.
- Use the **module's latch or capture function** (a hardware latch of the count on a sensor edge) when registration accuracy matters.
- Check the **input filter** and **signal quality**: shielded twisted-pair cable, differential (line-driver) encoders for long cables, and separation from power cables.
- Handle **direction**: if the conveyor can reverse, either track signed position or inhibit actions during reverse and re-qualify the queue.
- Monitor **encoder health**: if the drive reports motion but the counter does not change (or the reverse), raise a fault.

**Example: scan-time position error**

$v = 1500$ mm/s and $T_{scan} = 5$ ms.

$$\Delta x = v \cdot T_{scan} = 1500 \cdot 0.005 = 7.5 \text{ mm}$$

**Output**

Reading the count in the program adds up to 7.5 mm of uncertainty. A hardware latch on the sensor edge reduces this to the latch resolution (typically microseconds), which at the same speed is a few hundredths of a millimeter.

### Part Detection and Registration

A **tracking record** must be created exactly once for each physical part. The usual trigger is a **registration sensor** (photoelectric sensor, light curtain, or proximity sensor) placed upstream of every identification and actuation point.

| Sensor | Strength | Limitation |
| --- | --- | --- |
| Through-beam photoelectric | Long range, precise edge | Alignment; transparent parts |
| Retroreflective | Simple installation | Shiny parts cause false detections |
| Diffuse (background suppression) | One-sided mounting | Dark or shiny parts vary the sensing distance |
| Fork or slot sensor | Very repeatable edge | Part must pass through the gap |
| Light curtain / array | Measures length and height profile | Cost; setup |
| Inductive proximity | Metal parts, rugged | Short range |
| Laser line or distance sensor | Detects position and size | Cost; surface dependence |

#### Edge Selection and Debounce

- Use the **leading edge** to mark where the part begins, or the **trailing edge** to mark where it ends, and convert to a consistent reference point such as the **center** or a defined edge.
- The part's reference position is the encoder count at the chosen edge plus a **fixed offset** that accounts for part length and sensor-to-reference geometry.
- **Debounce** by encoder distance rather than time when speed varies: ignore edges that occur within a minimum **distance** of the previous one.

The center-of-part reference, when registered by leading and trailing edges with counts $N_{lead}$ and $N_{trail}$, is:

$$N_{center} = \frac{N_{lead} + N_{trail}}{2}$$

and the measured length is:

$$L = (N_{trail} - N_{lead}) \cdot R_{enc}$$

**Example**

A part is detected with $N_{lead} = 100000$ and $N_{trail} = 102000$, with $R_{enc} = 0.05$ mm/count.

$$N_{center} = \frac{100000 + 102000}{2} = 101000$$



$$L = (102000 - 100000) \cdot 0.05 = 100 \text{ mm}$$

**Output**

The part center is at count 101000 and the part is 100 mm long. Length can be used as a **size-based sorting criterion** or to detect two touching parts counted as one.

#### Registration Problems

| Problem | Effect | Mitigation |
| --- | --- | --- |
| Parts touching or overlapping | Two parts registered as one | Singulation upstream; length check; vision count |
| Gaps shorter than the sensor's resolution | Missed separation | Faster sensor; minimum gap specification |
| Tipping or rolling parts | Multiple edges for one part | Distance-based debounce; guides |
| Transparent or reflective parts | Missed or false edges | Suitable sensor type, filter, or laser |
| Sensor contamination | Intermittent detection | Cleaning schedule; sensor health monitoring |
| Conveyor stop with a part under the sensor | Edge pending at restart | Qualify the edge state when motion resumes |

**Key Points**

- Use a **minimum part pitch** as a design input. Every downstream element (vision cycle, diverter reset time, pick time) must handle parts at the minimum pitch at maximum speed.
- Register parts **before** any identification step, and create the record even if the identification later fails.

### Tracking Data Structures

#### Record Contents

| Field | Type | Purpose |
| --- | --- | --- |
| PartId | UDINT | Unique sequence number assigned at registration |
| EncReg | UDINT | Encoder count at registration |
| Length | INT | Measured length in scaled units, if available |
| IdState | INT | Not identified, identified, failed |
| Code | STRING or hash | Barcode or code content, if read |
| Class | INT | Category from vision, weight, or dimension |
| Destination | INT | Assigned lane or station |
| Flags | WORD | Reject, divert done, picked, and similar |
| Timestamp | LTIME or DT | For traceability |

#### Queue (FIFO) versus Position-Indexed Array

| Structure | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| FIFO queue (circular buffer) | Records are added at the tail and removed at the head in order | Simple; efficient; matches single-lane flow | Assumes parts keep their order and none are lost or added unseen |
| Per-station queues | One queue per actuator, filled when a part passes the previous point | Each station independent; supports resorting | More memory and logic |
| Position-indexed table | Each record carries its own absolute target counts; any record can be checked against the current count | Tolerant of order changes; supports multiple actuators | Requires scanning the table (limit scan time) |
| Shift register by distance bins | Belt divided into cells that shift with the encoder | Intuitive for dense, uniform pitch | Resolution limited by bin size |

For most sorting lines, a **per-actuator queue** or a **position-indexed table** is preferred because each actuator needs its own target count and parts may be diverted before reaching later stations.

#### Position of Each Part

For any record, the current distance traveled since registration is:

$$s = (N_{now} - N_{reg}) \cdot R_{enc}$$

and the part has reached an actuator located at a distance $D$ downstream of the registration sensor when:

$$s \ge D - s_{lead}, \qquad s_{lead} = v \cdot t_{act}$$

where $t_{act}$ is the actuator's total response time. Using counts, the trigger count is:

$$N_{target} = N_{reg} + \frac{D}{R_{enc}} - \frac{v \cdot t_{act}}{R_{enc}}$$

Note that the lead term depends on **speed**: a fixed count offset is correct only at one speed. For variable-speed conveyors either recompute the lead from the measured speed each scan, or use a **time-delay compensation** that is evaluated against the current speed.

**Example**

$D = 900$ mm, $R_{enc} = 0.1$ mm/count, $N_{reg} = 250000$, actuator response time $t_{act} = 40$ ms.

| Belt speed | $s_{lead}$ | $N_{lead}$ | $N_{target}$ |
| --- | --- | --- | --- |
| 300 mm/s | 12 mm | 120 | $250000 + 9000 - 120 = 258880$ |
| 600 mm/s | 24 mm | 240 | $250000 + 9000 - 240 = 258760$ |
| 1200 mm/s | 48 mm | 480 | $250000 + 9000 - 480 = 258520$ |

**Output**

At 1200 mm/s the trigger must occur 360 counts (36 mm) earlier than at 300 mm/s. A fixed target would miss at one of the speeds, which is why the lead should be calculated from the current speed.

#### Speed Estimation

Belt speed is estimated from encoder counts over a fixed sampling period $T_s$:

$$v = \frac{(N_k - N_{k-1}) \cdot R_{enc}}{T_s}$$

At low speed the count difference per sample is small and the estimate is noisy. Use a **longer window** or a **filter** (moving average), or a **period-measuring** method, at the cost of added delay.

### Fire Window and Actuator Timing

An actuator does not act instantly. Total response time is the sum:

$$t_{act} = t_{out} + t_{valve} + t_{mech}$$

where $t_{out}$ is the PLC output delay (scan time and output module delay), $t_{valve}$ is the valve or contactor switching time, and $t_{mech}$ is the mechanical travel until the part is affected.

The **acceptance window** is the range of belt positions over which the actuator still diverts the part correctly. For a diverter that acts on a part of length $L$ in a window of width $W_{win}$:

$$\Delta x_{allowed} = \pm \frac{W_{win} - L}{2}$$

and the total timing uncertainty must be smaller than this:

$$\Delta x_{total} = \sqrt{\Delta x_{enc}^2 + \Delta x_{reg}^2 + \Delta x_{scan}^2 + \Delta x_{act}^2}$$

(root-sum-square of independent error sources, a common engineering approximation).

**Example**

Window width $W_{win} = 140$ mm, part length $L = 100$ mm, so $\Delta x_{allowed} = \pm 20$ mm. Error contributions at 1000 mm/s: sensor registration with hardware latch 0.5 mm, encoder and slip 1.0 mm, scan-time quantization of the output 5.0 mm (5 ms scan), actuator repeatability $\pm 5$ ms which is 5.0 mm.

$$\Delta x_{total} = \sqrt{0.5^2 + 1.0^2 + 5.0^2 + 5.0^2} = \sqrt{0.25 + 1 + 25 + 25} \approx 7.2 \text{ mm}$$

**Output**

7.2 mm is within the $\pm 20$ mm allowance with a margin of about 2.8x. At 2000 mm/s the scan and actuator terms double, giving about 14.3 mm, which is still within the allowance but with much less margin. [Inference: the error terms shown are illustrative; measure each on the real line].

**Key Points**

- Use **motion-synchronized outputs** (position-compare or time-stamped outputs) where the PLC or module supports them, to remove scan-time uncertainty.
- Fire pulses should be **long enough** for the mechanism and **short enough** to be ready for the next part at minimum pitch.
- Add a **feedback sensor** (cylinder end position or a downstream presence sensor) to confirm that the diversion happened.

#### Minimum Pitch and Actuator Recovery

The time between consecutive parts at pitch $p$ and speed $v$ is $T_{pitch} = p/v$. The actuator must finish extending and retracting within this time:

$$t_{extend} + t_{hold} + t_{retract} \le \frac{p - L_{margin}}{v}$$

**Example**

$p = 200$ mm, $v = 1000$ mm/s, so $T_{pitch} = 0.200$ s. A pusher needs 60 ms to extend, 20 ms to hold, and 70 ms to retract: total 150 ms.

**Output**

150 ms is less than 200 ms, so consecutive parts can be diverted, though the 50 ms margin must also cover timing variation. If two consecutive parts go to the **same** lane, the actuator may stay extended through both parts, which can be more robust than retracting between them.

### Sorting Logic

#### Sorting Criteria

| Criterion | Source | Typical use |
| --- | --- | --- |
| Barcode, 2D code, RFID | Reader | Order routing, SKU sorting |
| Vision classification | Vision system | Defect class, type, color |
| Dimensions | Light curtain, laser, vision | Size grading |
| Weight | Checkweigher | Underweight and overweight sorting |
| Material | Inductive or optical sensors | Metal versus plastic |
| Order or batch | MES/WMS | Order consolidation |
| Round-robin or balancing | Internal logic | Spread parts evenly across lanes |

#### Destination Decision Flow

```mermaid
flowchart TD
    A[Part registered: record created] --> B{Identification result received}
    B -- no result in time --> C[Destination = exception lane]
    B -- result received --> D{Result valid and complete}
    D -- no --> C
    D -- yes --> E[Look up destination in sort table]
    E --> F{Destination found}
    F -- no --> C
    F -- yes --> G{Destination lane available}
    G -- full or blocked --> H{Alternate lane allowed}
    H -- yes --> I[Assign alternate lane]
    H -- no --> J[Recirculate or exception lane]
    G -- available --> K[Assign destination]
    I --> L[Arm actuator at target count]
    K --> L
    C --> L
    J --> L
```

**Sorting rules**

- Every part needs a destination: a lane, an **exception lane** for unknown or failed items, or **recirculation** for parts that can try again.
- The decision should be made **before** the part reaches the first actuator. Size the distance from the identification point to the first diverter so that the identification latency (worst case, not average) plus a margin fits.
- Lanes can be **full** or **blocked**. Use a lane-full sensor or lane-availability signal, and define the alternate behavior.
- Treat **multiple identifications for one part** (for example two labels) as a defined case: reject, or use a priority rule.
- Sorting tables are **recipes**: store them in a structure that can be updated by MES and validated, and version them.

#### Required Identification Distance

The distance between the identification trigger and the first actuator must satisfy:

$$D_{id} \ge v_{max} \cdot (T_{latency,max} + T_{margin}) + L_{part}$$

where $T_{latency,max}$ is the worst-case time from trigger to a usable result in the PLC (including reading or inspecting, communication, and the PLC scan that reads it).

**Example**

$v_{max} = 1200$ mm/s, worst-case latency 180 ms, margin 100 ms, part length 150 mm.

$$D_{id} \ge 1200 \cdot (0.180 + 0.100) + 150 = 336 + 150 = 486 \text{ mm}$$

**Output**

At least 486 mm must separate the identification point from the first diverter. If the layout allows less, slow the conveyor, speed up identification, or add an exception rule for late results.

### Structured Text Implementation

The following IEC 61131-3 Structured Text implements a **position-indexed tracker for a multi-lane sorter**. Hardware counter access, latch capture, and output timing are platform-specific, so those values arrive as inputs and the code computes decisions from them.

#### Data Types

**Example**

```pascal
TYPE E_PartState :
(
    PS_FREE := 0,         // record slot unused
    PS_REGISTERED := 1,   // part detected, waiting for identification
    PS_IDENTIFIED := 2,   // result attached, destination assigned
    PS_UNKNOWN := 3,      // identification failed or late, exception lane
    PS_DIVERTED := 4,     // diversion fired
    PS_PASSED := 5        // reached end of line
);
END_TYPE

TYPE ST_Part :
STRUCT
    eState    : E_PartState := PS_FREE;
    udiId     : UDINT;
    udiEncReg : UDINT;     // encoder count at registration
    uiLength  : UINT;      // 0.1 mm units
    iDest     : INT;       // 0 = exception lane, 1..N = sort lane
    bFired    : BOOL;      // diversion already fired for this part
END_STRUCT
END_TYPE

TYPE ST_Lane :
STRUCT
    udiDistCounts : UDINT; // registration-to-diverter distance in counts
    udiLeadMin    : UDINT; // minimum lead (counts) to cover fixed delays
    bLaneFull     : BOOL;  // lane-full sensor
    bEnabled      : BOOL;  // lane in service
    iAltLane      : INT;   // alternate lane if this one is full, 0 = none
END_STRUCT
END_TYPE
```

#### Speed Estimator

```pascal
FUNCTION_BLOCK FB_BeltSpeed
VAR_INPUT
    udiEnc      : UDINT;    // current encoder count
    rMmPerCount : REAL;     // calibrated belt travel per count
    tSample     : TIME := T#50MS;
END_VAR
VAR_OUTPUT
    rSpeedMmS : REAL;       // filtered belt speed in mm/s
    bMoving   : BOOL;
END_VAR
VAR
    tonSample : TON;
    udiPrev   : UDINT;
    udiDelta  : UDINT;
    rRaw      : REAL;
    bInit     : BOOL;
END_VAR

tonSample(IN := NOT tonSample.Q, PT := tSample);

IF NOT bInit THEN
    udiPrev := udiEnc;
    bInit   := TRUE;
END_IF

IF tonSample.Q THEN
    udiDelta := udiEnc - udiPrev;          // unsigned subtraction handles rollover
    udiPrev  := udiEnc;
    rRaw     := UDINT_TO_REAL(udiDelta) * rMmPerCount
                / (TIME_TO_REAL(tSample) / 1000.0);
    // First-order filter to smooth quantization noise
    rSpeedMmS := rSpeedMmS + 0.3 * (rRaw - rSpeedMmS);
END_IF

bMoving := rSpeedMmS > 5.0;
```

The conversion function `TIME_TO_REAL` is platform-specific; use the runtime's documented time-to-milliseconds conversion.

#### Sorting Tracker

```pascal
FUNCTION_BLOCK FB_SortTracker
VAR_INPUT
    udiEnc         : UDINT;    // current encoder count
    rMmPerCount    : REAL;
    rSpeedMmS      : REAL;     // from FB_BeltSpeed
    tActuator      : TIME := T#40MS;   // actuator response time
    bPartPulse     : BOOL;     // one-scan pulse: new part registered
    udiPartEnc     : UDINT;    // latched count at that edge
    uiPartLength   : UINT;     // 0.1 mm units
    bResultPulse   : BOOL;     // one-scan pulse: identification result
    udiResultId    : UDINT;
    iResultDest    : INT;      // destination from the sort table, 0 = unknown
    udiIdWindow    : UDINT;    // counts allowed for identification after registration
    bReset         : BOOL;
END_VAR
VAR_IN_OUT
    aLane : ARRAY[1..4] OF ST_Lane;
END_VAR
VAR_OUTPUT
    abFire        : ARRAY[1..4] OF BOOL;   // one-scan fire pulses per lane
    udiNextId     : UDINT;
    iActive       : INT;
    bOverflow     : BOOL;
    udiUnknown    : UDINT;
    udiLaneFullHits : UDINT;
END_VAR
VAR
    aPart       : ARRAY[0..63] OF ST_Part;
    i           : INT;
    iLane       : INT;
    iSlot       : INT;
    udiLead     : UDINT;
    udiTarget   : UDINT;
    udiTravel   : UDINT;
    rLeadCnt    : REAL;
END_VAR

// Clear one-scan pulses
FOR iLane := 1 TO 4 DO
    abFire[iLane] := FALSE;
END_FOR

IF bReset THEN
    FOR i := 0 TO 63 DO
        aPart[i].eState := PS_FREE;
    END_FOR
    iActive   := 0;
    bOverflow := FALSE;
END_IF

// Register a new part: always create a record
IF bPartPulse THEN
    iSlot := -1;
    FOR i := 0 TO 63 DO
        IF aPart[i].eState = PS_FREE THEN
            iSlot := i;
            EXIT;
        END_IF
    END_FOR
    IF iSlot >= 0 THEN
        udiNextId := udiNextId + 1;
        aPart[iSlot].eState    := PS_REGISTERED;
        aPart[iSlot].udiId     := udiNextId;
        aPart[iSlot].udiEncReg := udiPartEnc;
        aPart[iSlot].uiLength  := uiPartLength;
        aPart[iSlot].iDest     := 0;
        aPart[iSlot].bFired    := FALSE;
        iActive := iActive + 1;
    ELSE
        bOverflow := TRUE;     // table full: queue and belt may now disagree
    END_IF
END_IF

// Attach an identification result to the matching part
IF bResultPulse THEN
    FOR i := 0 TO 63 DO
        IF aPart[i].eState = PS_REGISTERED AND aPart[i].udiId = udiResultId THEN
            IF iResultDest >= 1 AND iResultDest <= 4 THEN
                aPart[i].iDest  := iResultDest;
                aPart[i].eState := PS_IDENTIFIED;
            ELSE
                aPart[i].iDest  := 0;
                aPart[i].eState := PS_UNKNOWN;
                udiUnknown := udiUnknown + 1;
            END_IF
        END_IF
    END_FOR
END_IF

// Evaluate every active part against its actuator target
FOR i := 0 TO 63 DO
    IF aPart[i].eState <> PS_FREE THEN
        udiTravel := udiEnc - aPart[i].udiEncReg;   // counts since registration

        // Identification deadline: parts without a result become unknown
        IF aPart[i].eState = PS_REGISTERED AND udiTravel > udiIdWindow THEN
            aPart[i].eState := PS_UNKNOWN;
            aPart[i].iDest  := 0;
            udiUnknown := udiUnknown + 1;
        END_IF

        // Lane selection (with alternate lane if the chosen lane is full)
        IF (aPart[i].eState = PS_IDENTIFIED OR aPart[i].eState = PS_UNKNOWN)
           AND NOT aPart[i].bFired THEN

            iLane := aPart[i].iDest;
            IF iLane >= 1 AND iLane <= 4 THEN
                IF aLane[iLane].bLaneFull OR NOT aLane[iLane].bEnabled THEN
                    udiLaneFullHits := udiLaneFullHits + 1;
                    iLane := aLane[iLane].iAltLane;   // 0 = no alternate
                END_IF
            END_IF

            // Speed-dependent lead in counts: v * t_act / R_enc
            rLeadCnt := rSpeedMmS * (TIME_TO_REAL(tActuator) / 1000.0) / rMmPerCount;
            udiLead  := REAL_TO_UDINT(rLeadCnt);

            IF iLane >= 1 AND iLane <= 4 THEN
                IF aLane[iLane].udiDistCounts > udiLead THEN
                    udiTarget := aLane[iLane].udiDistCounts - udiLead;
                    IF udiTravel >= udiTarget THEN
                        abFire[iLane]   := TRUE;
                        aPart[i].bFired := TRUE;
                        aPart[i].eState := PS_DIVERTED;
                    END_IF
                END_IF
            END_IF
        END_IF

        // Retire parts that passed the end of the line (exception path or pass-through)
        IF aPart[i].eState = PS_DIVERTED THEN
            aPart[i].eState := PS_FREE;
            iActive := iActive - 1;
        ELSIF udiTravel > 4000000 THEN      // safety net: stale record
            aPart[i].eState := PS_FREE;
            iActive := iActive - 1;
        END_IF
    END_IF
END_FOR
```

**Key Points**

- A **fire window** is evaluated with `udiTravel >= udiTarget`. If a part is evaluated late (for example after a stop or a scan overrun), the condition is still true, so the actuator fires **late** rather than never. Add a **maximum lateness check** so a part that has already passed the diverter is not diverted too late [Inference: the correct late-fire policy depends on the mechanism; some should abort and raise an alarm].
- Parts for **lane 0** (exception) are treated as pass-through in this example, which means the exception lane is the **end of the line**. Alternatively, assign a physical exception diverter as lane 4.
- The one-scan fire pulses `abFire` should drive a **pulse-extension** function (a timer pulse) in the calling program so the actuator output lasts for the required duration.
- When the **record table overflows**, set a fault. After an overflow the tracking can no longer be trusted, and the line should hold or divert all parts until the conveyor is cleared.
- The identification window `udiIdWindow` is measured in encoder counts, so it scales with belt speed: if the belt slows down, the allowed identification time stretches accordingly.

#### Fire Pulse Handling

```pascal
PROGRAM PRG_SortLine
VAR
    fbSpeed   : FB_BeltSpeed;
    fbTrack   : FB_SortTracker;
    aLane     : ARRAY[1..4] OF ST_Lane;
    tpFire    : ARRAY[1..4] OF TP;
    abDiverter: ARRAY[1..4] OF BOOL;      // mapped to physical outputs
    udiEnc    : UDINT;                    // from the high-speed counter
    udiLatch  : UDINT;                    // hardware latch at registration sensor edge
    rtPart    : R_TRIG;
    bPartSens : BOOL;
    rtRes     : R_TRIG;
    bResRdy   : BOOL;                     // result-ready flag from a handshake block
    udiResId  : UDINT;
    iResDest  : INT;
    bInit     : BOOL;
    i         : INT;
END_VAR

IF NOT bInit THEN
    // Distances converted to counts: counts = distance_mm / mm_per_count
    aLane[1].udiDistCounts := 6000;   aLane[1].udiLeadMin := 100;
    aLane[1].bEnabled := TRUE;        aLane[1].iAltLane := 0;
    aLane[2].udiDistCounts := 9000;   aLane[2].udiLeadMin := 100;
    aLane[2].bEnabled := TRUE;        aLane[2].iAltLane := 1;
    aLane[3].udiDistCounts := 12000;  aLane[3].udiLeadMin := 100;
    aLane[3].bEnabled := TRUE;        aLane[3].iAltLane := 0;
    aLane[4].udiDistCounts := 15000;  aLane[4].udiLeadMin := 100;
    aLane[4].bEnabled := TRUE;        aLane[4].iAltLane := 0;
    bInit := TRUE;
END_IF

fbSpeed(udiEnc := udiEnc, rMmPerCount := 0.1);
rtPart(CLK := bPartSens);
rtRes(CLK := bResRdy);

fbTrack(udiEnc := udiEnc, rMmPerCount := 0.1, rSpeedMmS := fbSpeed.rSpeedMmS,
        tActuator := T#40MS,
        bPartPulse := rtPart.Q, udiPartEnc := udiLatch, uiPartLength := 1000,
        bResultPulse := rtRes.Q, udiResultId := udiResId, iResultDest := iResDest,
        udiIdWindow := 5000,
        bReset := FALSE, aLane := aLane);

FOR i := 1 TO 4 DO
    tpFire[i](IN := fbTrack.abFire[i], PT := T#120MS);
    abDiverter[i] := tpFire[i].Q;
END_FOR
```

In this example the encoder, latch, and result-ready values are assumed to be supplied by the platform's counter, capture, and vision-integration layers. Replace the constants with calibrated values.

### Result Association and Identification Timing

Identification devices (barcode readers, vision systems, checkweighers) deliver their result after the part has moved. The result must be attached to the correct record.

| Method | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Request ID echo | The PLC sends a unique ID with the trigger and the device echoes it with the result | Detects stale and duplicated results | Requires device support |
| Encoder-stamped result | Device records the encoder count at exposure and returns it | Works with hardware-triggered devices | Requires encoder input on the device |
| Order matching (FIFO) | Results are applied to the oldest record awaiting a result | Simple | Fragile: one lost result shifts every later association |
| Counter cross-check | PLC counts registrations; the device counts acquisitions; compare | Detects loss | Does not locate which part was lost |
| Position matching | Result carries the part position; PLC matches to the nearest record | Tolerates lost results | Needs reliable position data |

**Key Points**

- Prefer **ID echo or encoder-stamped results** over pure order matching.
- **Detect misalignment**: if the number of registered parts and the number of results diverge beyond a tolerance, raise an alarm and divert uncertain parts.
- Apply a **timeout in encoder counts** (not time) for results, so slow conveyor speeds do not trigger false timeouts.

```mermaid
sequenceDiagram
    participant S as Registration sensor
    participant P as PLC tracker
    participant R as Reader / vision
    participant D as Diverter
    S->>P: Edge: capture encoder count N_reg
    P->>P: Create record PartId, N_reg
    P->>R: Trigger with PartId
    R->>P: Result with PartId echo
    P->>P: Attach result, look up destination
    Note over P: Parts move downstream
    P->>P: Count reaches N_target
    P->>D: Fire pulse
    D->>P: Feedback: lane sensor sees part
```

### Robot Conveyor Tracking (Pick and Place on a Moving Belt)

When a robot picks parts from a moving belt, the PLC (or the robot controller) provides the part position and the belt position so the robot's path **follows** the belt.

#### Architectures

| Architecture | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Robot controller tracks (encoder wired to the robot) | The robot reads the encoder and the vision or sensor trigger directly; the robot maintains its own queue | Tightest synchronization; vendor-supported | Tied to the robot vendor's tracking package |
| PLC tracks, robot receives targets | PLC maintains the queue and sends pick targets with belt position | Vendor-neutral; one tracking model for the whole line | Added latency; the robot must compensate for transfer delay |
| Shared encoder | Encoder signal split to the PLC and the robot controller | Both systems agree on position | Wiring, signal quality, and consistent scaling |
| Delta/SCARA with vision inside the cell | Camera, robot, and belt model in one integrated package | Simple for packaging lines | Platform lock-in |

#### Moving-Frame Compensation

If a part was observed at belt-frame position $x_{vis}$ when the encoder count was $N_{cap}$, the position of the part along the belt direction at count $N_{now}$ is:

$$x_{part}(N_{now}) = x_{vis} + (N_{now} - N_{cap}) \cdot R_{enc}$$

The robot picks at a **pick window** defined along the belt: the part enters the window at $x_{start}$ and leaves at $x_{end}$.

**Example**

A part is seen at $x_{vis} = 100$ mm when $N_{cap} = 500000$, with $R_{enc} = 0.05$ mm/count. The robot's pick window begins at $x_{start} = 400$ mm and ends at $x_{end} = 700$ mm (in the same belt frame). The belt speed is 400 mm/s.

Counts when the part enters the window:

$$N_{start} = N_{cap} + \frac{x_{start} - x_{vis}}{R_{enc}} = 500000 + \frac{300}{0.05} = 506000$$

Counts when the part leaves the window:

$$N_{end} = N_{cap} + \frac{x_{end} - x_{vis}}{R_{enc}} = 500000 + \frac{600}{0.05} = 512000$$

Time available in the window:

$$T_{window} = \frac{x_{end} - x_{start}}{v} = \frac{300}{400} = 0.75 \text{ s}$$

**Output**

The part is inside the pick window between counts 506000 and 512000, which at 400 mm/s lasts 0.75 s. The robot cycle (approach, grip, retract) must fit inside this window, with margin for vision latency and robot-to-belt synchronization.

#### Robot Throughput on a Moving Belt

If the robot's pick-and-place cycle time is $T_{cycle}$ and parts arrive at a rate $\lambda$ (parts per second), one robot can handle at most:

$$\lambda_{max} = \frac{1}{T_{cycle}}$$

If parts arrive faster, they pass out of the pick window unpicked. Options are adding robots in series (upstream robots take what they can, downstream robots take the rest), slowing the belt, or recirculating missed parts.

**Example**

Part pitch 150 mm at 400 mm/s gives $\lambda = 400/150 = 2.67$ parts/s. A robot with $T_{cycle} = 0.5$ s can handle 2.0 parts/s.

$$\text{Fraction handled} = \frac{2.0}{2.67} = 0.75$$

**Output**

One robot handles about 75% of parts. Two robots in series (the second picking what the first misses) can cover the full flow, subject to the load-balancing rule that decides which robot takes which part.

#### Load Balancing Between Robots

| Strategy | Behavior |
| --- | --- |
| Upstream first | The first robot takes every part it can; the next robot picks the remainder |
| Balanced | The system assigns parts alternately or by cycle availability |
| Priority by type | Different robots handle different part types |
| Reject remaining | Parts leaving the last window are collected or recirculated |

**Key Points**

- Use a **single tracking authority** for part positions. If both the PLC and the robot keep queues, define which one is authoritative and how they reconcile.
- Make the **pick-window entry and exit** explicit, and mark a part as **claimed** once a robot commits to it so another robot does not target it.
- Handle **conveyor stop** during a pick: the robot's tracking frame must stop, and the pick must either complete in the stationary frame or retract.
- Recalibrate the **robot-to-conveyor frame** after any mechanical change (belt, robot, or encoder).

### Special Sorting Mechanisms

| Mechanism | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Pusher / paddle diverter | A pusher moves across the belt | Simple, robust | Part damage at high speed; recovery time |
| Pop-up wheel or roller diverter | Angled wheels rise to steer parts | Gentle, high rate | Needs a flat-bottomed part and good friction |
| Air jet | Short air blast deflects light parts | Very fast, no moving parts | Light parts only; air consumption |
| Swing arm | Arm swings across the path | Moderate speed | Mechanical inertia |
| Tilt tray sorter | Trays tip at the destination | Individual part carrier, high rate | Cost, footprint |
| Cross-belt sorter | Carriers with small belts that move the part sideways | High rate and precision | Cost and complexity |
| Sliding shoe sorter | Shoes slide across the surface | Smooth handling at high speed | Complex tracking of shoes |
| Robot sorting | Robot picks and places to lanes | Flexible, mixed parts | Lower rate than dedicated sorters |
| Gate (flap) diverter | A gate redirects flow at a junction | Simple for two-way splits | Settling time; parts must be spaced |

For **carrier-based sorters** (tilt tray, cross-belt), the tracking unit is the **carrier** rather than the part. The PLC tracks which carrier holds which part and the carrier's position along the loop, using a carrier-ID sensor or index mark.

### Variable Speed, Stops, and Accumulation

| Condition | Effect on tracking | Practice |
| --- | --- | --- |
| Speed variation | Time-based delays become wrong | Use encoder-based positions and speed-dependent leads |
| Conveyor stop | Queue freezes; parts under sensors may re-trigger | Re-qualify sensor edge states at restart; do not create duplicate records |
| Reversal | Position counts decrease | Inhibit or track signed position; clear or re-verify the queue |
| Slippage or belt stretch | Position error grows with distance | Use a drum-mounted measuring wheel; use downstream re-registration sensors |
| Accumulation or buffering zones | Position ceases to be a function of encoder count | Re-register parts at the exit of the accumulation zone |
| Merging lines | Parts from different lines interleave | Create records at the merge using a merge sensor; keep source line in the record |
| Transfers between conveyors | Encoder reference changes | Hand over records with position offset; re-register at the next conveyor's sensor |

#### Re-Registration

Sensors placed **between** stations act as **checkpoints**: when a part reaches a checkpoint, the PLC compares the actual encoder count to the expected one for the head record. A large mismatch reveals a lost, extra, or slipped part, and a small mismatch can be used to correct slow drift:

$$\epsilon = (N_{checkpoint} - N_{reg}) - \frac{D_{cp}}{R_{enc}}$$

where $D_{cp}$ is the nominal distance from the registration sensor to the checkpoint. An error $\epsilon$ larger than a defined tolerance raises an alarm. A small consistent $\epsilon$ over many parts indicates a scaling error or slip.

**Example**

Nominal distance 1200 mm and $R_{enc} = 0.05$ mm/count, so the expected travel is 24000 counts. A part registered at 700000 reaches the checkpoint at 724150.

$$\epsilon = (724150 - 700000) - 24000 = 150 \text{ counts}$$

150 counts equals $150 \cdot 0.05 = 7.5$ mm.

**Output**

The part is 7.5 mm later than expected. If the tolerance is 10 mm, this is acceptable but worth trending: a persistent positive error across many parts suggests belt slip or wheel wear.

### Handling Faults: Lost, Extra, and Misaligned Parts

| Fault | Typical cause | Detection | Response |
| --- | --- | --- | --- |
| Lost part (record with no part) | Part fell off, was removed manually, or missed by the sensor at a gap | Checkpoint sensor sees no part when one is due | Remove the record; count and alarm; keep the queue aligned |
| Extra part (part with no record) | Manual placement, sensor missed the edge, two parts merged | Checkpoint sensor sees an unexpected part | Create an exception record; send to the exception lane |
| Merged parts (two registered as one) | Touching parts | Length check, vision count | Divert to exception; improve singulation |
| Split registration (one part as two) | Tumbling or gaps in the part | Minimum-length filter; distance debounce | Merge records; filter |
| Misassociated result | Order matching with a lost result | ID mismatch; counter difference | Divert uncertain parts; flush queue |
| Actuator failed | Valve or mechanical fault | Feedback sensor or downstream presence | Alarm; stop or re-divert as the process allows |
| Lane full or blocked | Downstream accumulation | Lane-full sensor | Alternate lane, hold, or stop upstream |
| Encoder fault | Cable, coupling, or counter failure | Drive speed versus encoder speed plausibility | Stop sorting; hold or divert all parts |
| Queue overflow | More parts in the system than records | Overflow flag | Stop feeding; clear the belt; restart |

**Restart and recovery policy.** On PLC restart, mode change, or a loss of the encoder reference, the record table is lost or unreliable. A defined recovery is required: for example, **run the belt until all unknown parts pass the last actuator into the exception lane**, or require an operator to clear the belt. The policy is a process and quality decision.

### Process Data and Interface Design

#### PLC to Identification Device

| Signal | Type | Purpose |
| --- | --- | --- |
| Trigger | BOOL | Request a read or inspection |
| TriggerId | UDINT | Unique part identifier echoed in the result |
| JobId | INT | Recipe or product selection |
| ResultAck | BOOL | Result latched |
| Heartbeat | BOOL | Communication watchdog |

#### Identification Device to PLC

| Signal | Type | Purpose |
| --- | --- | --- |
| Ready | BOOL | Able to accept a trigger |
| ResultValid | BOOL | Result data are stable |
| ResultId | UDINT | Echo of TriggerId |
| GoodResult | BOOL | Valid identification obtained |
| ResultCode | INT | Class, code index, or defect category |
| EncoderStamp (optional) | UDINT | Encoder count at the capture instant |
| ErrorCode | INT | Device diagnostic |

#### PLC to Sorting Equipment

| Signal | Type | Purpose |
| --- | --- | --- |
| FireLane[n] | BOOL | Diverter command, pulse extended in the output logic |
| LaneEnable[n] | BOOL | Lane in service |
| BeltRunning | BOOL | Conveyor state for dependent devices |

#### Sorting Equipment to PLC

| Signal | Type | Purpose |
| --- | --- | --- |
| LaneFull[n] | BOOL | Downstream lane cannot accept more parts |
| DiverterHome[n] / Extended[n] | BOOL | Mechanical position feedback |
| LanePartDetected[n] | BOOL | Confirms that a part arrived in the lane |
| ActuatorFault[n] | BOOL | Drive or valve fault |

**Key Points**

- Use **scaled integers** for lengths, positions, and distances, and document units and reference points.
- Pass the **encoder count** (or a position derived from it) with any result that originates from a device that may deliver late.
- Keep **safety-related signals** (guard interlocks, emergency stops) on safety-rated paths separate from these process signals.

### Throughput and Timing Calculations

#### Parts per Minute

$$\text{Rate} = \frac{60 \cdot v}{p} \quad \text{parts/min}$$

where $v$ is belt speed in mm/s and $p$ is part pitch (leading edge to leading edge) in mm.

**Example**

$v = 1200$ mm/s and $p = 240$ mm.

$$\text{Rate} = \frac{60 \cdot 1200}{240} = 300 \text{ parts/min}$$

**Output**

The line carries 300 parts per minute. Every stage, including identification (trigger to result), must complete within $p/v = 0.2$ s per part, or work in a pipelined or parallel manner.

#### Identification Capacity Check

$$\text{Utilization} = \frac{T_{occupancy}}{p / v}$$

where $T_{occupancy}$ is the time the identification device is busy for one part, including the handshake release phases.

**Example**

$T_{occupancy} = 120$ ms with $p/v = 0.2$ s.

$$\text{Utilization} = \frac{0.120}{0.200} = 0.60$$

**Output**

60% utilization is workable. Many designers keep identification utilization below about 70% to absorb processing-time variation [Inference: the appropriate margin depends on how variable the processing time is; use the measured worst case].

#### Conveyor Length Budget

The minimum distance from the registration sensor to the first actuator is the sum of the identification latency distance, the decision distance, and the actuator lead:

$$D_{min} = v_{max} \cdot \left(T_{id} + T_{dec} + t_{act}\right) + L_{part}$$

**Example**

$v_{max} = 1000$ mm/s, $T_{id} = 150$ ms, $T_{dec} = 20$ ms (PLC decision including scan), $t_{act} = 40$ ms, $L_{part} = 120$ mm.

$$D_{min} = 1000 \cdot (0.150 + 0.020 + 0.040) + 120 = 210 + 120 = 330 \text{ mm}$$

**Output**

The first diverter must be at least 330 mm downstream of the registration point. Adding a safety margin (for example 20 to 30%) is common practice.

### Part Handling and Mechanical Considerations

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Part orientation | Affects reading, sensing, and diversion | Guides, orientation conveyors, vision-based orientation |
| Part bounce or tumble | Position uncertainty after diversion or impact | Soft diverters, slower speeds, guides |
| Belt friction and part slip | Part moves relative to the belt | Surface selection; keep acceleration low |
| Acceleration and deceleration | Parts slide or tip | Ramp limits in the drive |
| Belt tracking and wander | Lateral position varies | Crowned pulleys, belt tracking adjustment, side guides |
| Gap between conveyors | Small parts catch or tip | Roller or knife-edge transfers |
| Static electricity | Light parts cling or scatter | Ionizers |
| Dust and contamination | Sensors fail | IP-rated sensors, cleaning schedule |
| Part weight variation | Actuator effect changes | Tune pulse length and speed per product |

### Commissioning Workflow

1. **Define requirements.** Maximum speed, minimum pitch, part dimensions and variation, lanes, identification method, throughput, and required accuracy.
2. **Select and mount the encoder.** Prefer drum-mounted or measuring-wheel encoders; fix couplings and verify wiring.
3. **Calibrate the encoder scale.** Run a measured length of belt, compare counted and actual travel, and enter the calibrated mm per count.
4. **Verify sensor placement.** Confirm registration sensor distances, sensor edge stability, and the minimum part gap detection.
5. **Verify the counter.** Check the count direction, rollover handling, latch function, and the response to belt stops and reversals.
6. **Configure the identification device.** Install description files, assign network parameters, and verify handshake and ID echo.
7. **Enter lane geometry.** Measure each registration-to-diverter distance and convert to counts; document each distance and its reference point.
8. **Measure actuator response.** Use an oscilloscope or sensor feedback to measure each actuator's total response time and repeatability.
9. **Static tests.** Place parts by hand at known positions and verify that the right actuator fires at the right moment.
10. **Dynamic tests.** Run parts at low speed, then increase to maximum speed, and compare diversions against the expected lane.
11. **Fault injection.** Remove parts from the belt, add parts manually, disconnect the identification device, block a lane, and stop and restart the conveyor.
12. **Throughput trial.** Run at minimum pitch and maximum speed with a mixed product set, measuring misrouted, lost, and unidentified parts.
13. **Restart and recovery test.** PLC stop and start, power loss, and encoder fault; confirm the defined recovery policy.
14. **Document and back up.** Calibration values, lane distances, actuator timings, sort tables, PLC code, and the interface specification.

### Validation Test Plan

| Test | Method | Acceptance (example, project specific) |
| --- | --- | --- |
| Encoder calibration | Compare counted and measured travel over a long distance | Error within the specified tolerance (for example under 0.1%) |
| Registration repeatability | Pass the same part repeatedly | Position scatter within a fraction of the fire window |
| Fire accuracy versus speed | Divert parts at several speeds | All parts land in the correct lane across the speed range |
| Minimum pitch | Run parts at the smallest specified gap | Zero misroutes over a defined sample |
| Identification association | Run uniquely coded parts and compare lane and code | Zero misassociations over a defined sample |
| Unknown-part handling | Feed unreadable parts | All reach the exception lane |
| Lost and extra part handling | Remove or add parts on the belt | Queue alignment restored; alarm raised |
| Lane-full behavior | Block a lane | Alternate path, hold, or stop as specified |
| Conveyor stop and restart | Stop the belt repeatedly with parts under sensors | No duplicate or missing records |
| Speed variation | Ramp speed up and down during operation | Correct diversion across the speed range |
| Network and device fault | Remove the identification device or cable | Defined safe behavior and recovery |
| Long-run drift | Run several hours and trend checkpoint error | No growing position error |

### Diagnostics and Monitoring

| Metric | Meaning | Action |
| --- | --- | --- |
| Registered versus identified count | Parts seen versus parts identified | A growing difference reveals reader or trigger problems |
| Unknown-part count and rate | Parts sent to the exception lane | Rising rate points to labeling, reader, or lighting issues |
| Checkpoint error $\epsilon$ trend | Position drift between sensors | Persistent offset indicates slip, scale error, or wear |
| Overflow count | Record table exhaustion | Indicates parts stacking or exits blocked |
| Lane-full events | Downstream capacity problems | Rebalance or review downstream equipment |
| Actuator cycle count | Wear indicator | Predictive maintenance for valves and cylinders |
| Actuator response time | Measured from feedback | Increase indicates wear or pressure loss |
| Encoder-to-drive speed mismatch | Plausibility check | Slip, coupling failure, or encoder fault |
| Diversion confirmation failures | Fired but no part detected in the lane | Mechanical problem or misdiversion |
| Belt speed variation | Stability of the drive | Drive tuning or mechanical wear |
| Throughput per hour per lane | Process statistics | Capacity planning |

**Key Points**

- Use **diversion confirmation** sensors at lane entries. They provide the only direct proof that the sorting worked.
- Keep a **ring buffer of recent part events** (ID, counts, destination, result) for troubleshooting.
- Trend **registration-to-checkpoint** errors so drift is corrected before it causes misroutes.

### Safety, Security, and Regulatory Considerations

- Conveyors, diverters, pushers, and robots are **hazardous machinery**. Guarding, emergency stops, pinch-point protection, and lockout for access follow the machine's risk assessment (for example ISO 12100, ISO 13849-1, ISO 13857, and IEC 60204-1). Conveyor-specific requirements exist in standards such as ISO 14120 for guards and, in some regions, specific conveyor machine standards; confirm the standards applicable to your jurisdiction.
- Sorting logic is **process control**, not a safety function. Do not use tracking or sorting logic to protect personnel. Safety-rated devices stay on a certified safety path.
- **Restart after a stop** must not cause unexpected motion of diverters or robots. Define restart behavior based on the risk assessment, and bring actuators to a defined state before the belt resumes.
- **Cybersecurity** (see IEC 62443): protect sort tables, calibration values, and lane distances with access control and change logging. A modified lane distance silently misroutes parts.
- **Traceability**: in regulated products, record the part ID, identification result, destination, timestamp, and the sort-table version used.
- **Change control**: apply versioning and approval to sort tables and calibration constants.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Time-based delays instead of encoder positions | Misrouted parts when speed varies | Track and fire by encoder count |
| Fixed lead in counts on a variable-speed line | Actuator fires early or late at other speeds | Compute lead from the current speed, or use motion-synchronized outputs |
| Encoder on the motor shaft with a slipping belt | Position drift | Measure at the belt (drum or wheel encoder); use checkpoints |
| Reading the counter once per scan for registration | Up to $v \cdot T_{scan}$ error | Use a hardware latch on the sensor edge |
| Counting pulses in program code | Missed counts at speed | Use a hardware high-speed counter |
| No record for parts that fail identification | Queue shifts relative to the belt | Always create a record at registration |
| FIFO matching without IDs | One lost result misaligns everything | Use ID echo or encoder stamps |
| No exception lane or policy | Unknown parts pass as good | Define a destination for every outcome |
| Identification point too close to the first actuator | Results arrive after the part has passed | Calculate the required distance from worst-case latency |
| Time-based timeouts for results | False timeouts at slow speed | Use encoder-count windows |
| Ignoring minimum pitch at the actuator | Actuator cannot reset between parts | Compute actuator cycle against pitch; use same-lane hold |
| No lane-full handling | Jams and spills | Lane sensors with alternate or hold behavior |
| No restart policy for the queue | Misrouted parts after a stop or power loss | Define and test recovery |
| Not calibrating the encoder scale | Cumulative position error | Measure known travel and calibrate |
| Two systems (PLC and robot) tracking independently without reconciliation | Conflicting positions | Define a single authority |
| No diversion confirmation | Failures unnoticed | Add lane-entry sensors and counters |

### Conclusion

Conveyor tracking and part sorting succeed when every decision is tied to **measured belt position** rather than elapsed time. A calibrated encoder with a hardware counter and latch provides the position reference, one tracking record per physical part preserves identity, ID-echoed or encoder-stamped results attach information to the right record, and speed-dependent lead compensation fires actuators at the correct instant. Every part needs a defined fate, including unknown and late-identified parts, and faults such as lost parts, full lanes, and queue overflow must have defined responses. Quantitative checks (encoder resolution and count frequency, scan-time position error, identification distance, actuator window and minimum pitch, throughput and utilization) make the design verifiable, and validation with seeded faults at maximum speed and minimum pitch confirms it behaves as intended. Behavior, counter features, and function-block availability vary by PLC platform and vendor, so confirm specifics against current documentation and validate on the actual line.

**Related Topics**

- High-speed counters, position capture, and motion-synchronized outputs
- Encoder interfacing: incremental, absolute, SSI, and BiSS
- Machine vision integration and result association
- Barcode, 2D code, and OCR integration for sorting
- Vision-guided robot pick and place with conveyor tracking
- Robot tracking packages and shared-encoder architectures
- Checkweighers and inline dimensioning for size and weight sorting
- Cross-belt, tilt-tray, and sliding-shoe sorter control
- Accumulation conveyors and zero-pressure control
- Warehouse sorting, order consolidation, and WMS/MES integration
- OEE tracking and predictive maintenance for conveyor systems
- Machine safety for conveyors and material handling (ISO 12100, ISO 13849-1)