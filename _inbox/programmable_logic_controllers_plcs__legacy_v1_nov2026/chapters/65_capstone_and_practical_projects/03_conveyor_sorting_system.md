## Conveyor Sorting System

### Overview

A conveyor sorting system is a standard PLC capstone project. It combines belt drive control, sensor-based classification, **item tracking**, pneumatic diverter actuation, bin-level supervision, alarm handling, and production counting. This reference builds a **single belt conveyor that sorts unit loads into three lanes**:

- **Lane A:** metallic items, pushed off by Diverter 1.
- **Lane B:** tall non-metallic items, pushed off by Diverter 2.
- **Lane C:** everything else, which rides to the end of the belt.

The design uses an **incremental encoder** for position-based tracking. Tracking by distance instead of time keeps item positions correct when the belt stops, starts, or changes speed.

**Learning objectives**

- Convert a sorting specification into requirements, a state model, and an I/O list.
- Calculate encoder scaling, diverter trigger positions, actuator lead compensation, minimum item spacing, and throughput.
- Implement encoder-based item tracking with first-in-first-out (FIFO) queues and wrap-safe unsigned arithmetic.
- Implement the controller in IEC 61131-3 Structured Text (ST) using reusable function blocks, and outline the ladder logic equivalent.
- Add defensive features: jam detection, encoder-stall detection, diverter feedback supervision, bin-full pause, and fail-safe sensor wiring.
- Calibrate and verify the system with a structured test plan.

> **Safety disclaimer:** This project is educational. Conveyors present pinch, entanglement, and pneumatic-energy hazards. Emergency stop and guarding must be implemented with hardwired or certified safety devices (for example, E-stop pull cords and a safety relay) independent of the standard PLC program. The pneumatic supply should be dumped by a hardwired safety valve. Applicable standards (for example IEC 60204-1, ISO 13849-1, ISO 13850, and conveyor-specific standards such as ASME B20.1 or EN 619) vary by jurisdiction and application. Have a qualified person verify the design, guarding, and lockout/tagout procedures before energizing real equipment. Behavior may vary by PLC vendor, runtime, and scan configuration.

---

### Requirements Specification

| ID | Requirement |
| --- | --- |
| R1 | A belt conveyor transports unit loads from an infeed end to an outfeed end at a nominal 250 mm/s. |
| R2 | An entry photoelectric sensor `S1` detects each item. Item length is measured from the encoder. |
| R3 | An inductive sensor `S2` detects metallic items. A second photoelectric sensor `S3`, mounted at a height threshold, detects tall items. |
| R4 | Classification priority is: metal first, then tall, then pass-through. |
| R5 | Metal items are diverted to Lane A by Diverter 1. Tall non-metal items are diverted to Lane B by Diverter 2. All other items continue to Lane C at the end of the belt. |
| R6 | Each item's position is tracked by encoder counts. Tracking must remain valid when the belt is stopped and restarted. |
| R7 | A momentary Start pushbutton starts the belt. A normally closed Stop pushbutton stops it with tracking retained. |
| R8 | The emergency-stop circuit is wired normally closed and acts through hardwired contacts. The PLC reads a status contact. |
| R9 | Each diverter has extended and retracted limit feedback. A diverter that does not extend or retract within 1 s raises a latched fault. |
| R10 | If either lane bin is full (or its sensor wiring fails), the belt pauses until the bin is emptied and Start is pressed. |
| R11 | If `S1` is blocked for more than 5 s while running, a jam alarm is raised and the belt stops. |
| R12 | If the belt is commanded to run and the encoder produces no pulses for 1 s, an encoder/belt-stall alarm is raised. |
| R13 | Items shorter than 10 mm are ignored as noise. Items longer than 250 mm raise an oversize warning and are routed to Lane C. |
| R14 | Items arriving closer than the minimum spacing raise a spacing warning. |
| R15 | The system counts total, metal, tall, pass-through, noise, and missed items. |
| R16 | After a fault reset, queues are flushed. The operator must clear the belt first. After power loss, the controller starts in the idle state with empty queues. |
| R17 | Indicators: green (running), amber (warning or bin full, flashing), red (fault). |

---

### System Architecture

**Mechanical layout (nominal values used throughout this reference)**

| Item | Value |
| --- | --- |
| Belt speed $v$ | 250 mm/s |
| Drive roller diameter $D$ | 80 mm |
| Encoder | 1000 pulses per revolution (PPR), mounted on the drive roller shaft |
| Sensor station (S1, S2, S3) | Position 0 mm (reference plane) |
| Diverter 1 centre-line | 600 mm downstream |
| Diverter 2 centre-line | 1200 mm downstream |
| End-of-belt sensor S4 | 1500 mm downstream |
| Item length range | 10 mm to 250 mm (design maximum for planning: 200 mm) |
| Item mass | Up to 3 kg |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif">
<title>Conveyor Sorting System Layout, top view, not to scale (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Conveyor Sorting System Layout, top view, not to scale (svg_diagram)</text>
<rect x="40" y="140" width="620" height="44" fill="#c9c9c9" stroke="currentColor" stroke-width="1.5" />
<circle cx="40" cy="162" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="40" y="205" text-anchor="middle" font-size="10" fill="currentColor">Encoder</text>
<polygon points="300,162 280,154 280,170" fill="currentColor" />
<text x="330" y="166" font-size="10" fill="currentColor">belt direction</text>
<rect x="60" y="150" width="34" height="24" fill="#555" stroke="currentColor" />
<rect x="150" y="150" width="46" height="24" fill="#e8c26a" stroke="currentColor" />
<rect x="230" y="150" width="30" height="24" fill="#9fb9d8" stroke="currentColor" />
<rect x="110" y="108" width="22" height="22" fill="#2e7dd3" stroke="currentColor" />
<text x="121" y="100" text-anchor="middle" font-size="10" fill="currentColor">S1 entry</text>
<rect x="138" y="108" width="22" height="22" fill="#d3822e" stroke="currentColor" />
<text x="152" y="88" text-anchor="middle" font-size="10" fill="currentColor">S3 tall</text>
<rect x="110" y="194" width="22" height="22" fill="#2e9e4f" stroke="currentColor" />
<text x="121" y="232" text-anchor="middle" font-size="10" fill="currentColor">S2 metal</text>
<line x1="121" y1="130" x2="121" y2="194" stroke="currentColor" stroke-dasharray="3 3" />
<rect x="305" y="96" width="32" height="40" fill="#d33a3a" stroke="currentColor" />
<polygon points="321,138 313,128 329,128" fill="currentColor" />
<text x="321" y="88" text-anchor="middle" font-size="10" fill="currentColor">Diverter 1</text>
<rect x="290" y="196" width="62" height="44" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="321" y="223" text-anchor="middle" font-size="11" fill="currentColor">Lane A</text>
<text x="321" y="254" text-anchor="middle" font-size="10" fill="currentColor">metal</text>
<rect x="505" y="188" width="32" height="40" fill="#d33a3a" stroke="currentColor" />
<polygon points="521,186 513,196 529,196" fill="currentColor" />
<text x="521" y="244" text-anchor="middle" font-size="10" fill="currentColor">Diverter 2</text>
<rect x="490" y="84" width="62" height="44" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="521" y="111" text-anchor="middle" font-size="11" fill="currentColor">Lane B</text>
<text x="521" y="76" text-anchor="middle" font-size="10" fill="currentColor">tall</text>
<rect x="632" y="108" width="18" height="22" fill="#2e7dd3" stroke="currentColor" />
<text x="641" y="100" text-anchor="middle" font-size="10" fill="currentColor">S4 end</text>
<rect x="664" y="136" width="80" height="52" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="704" y="166" text-anchor="middle" font-size="11" fill="currentColor">Lane C</text>
<text x="704" y="204" text-anchor="middle" font-size="10" fill="currentColor">pass-through</text>
<line x1="121" y1="285" x2="321" y2="285" stroke="currentColor" />
<line x1="121" y1="280" x2="121" y2="290" stroke="currentColor" />
<line x1="321" y1="280" x2="321" y2="290" stroke="currentColor" />
<text x="221" y="300" text-anchor="middle" font-size="10" fill="currentColor">D1 = 600 mm</text>
<line x1="121" y1="312" x2="521" y2="312" stroke="currentColor" />
<line x1="121" y1="307" x2="121" y2="317" stroke="currentColor" />
<line x1="521" y1="307" x2="521" y2="317" stroke="currentColor" />
<text x="321" y="326" text-anchor="middle" font-size="10" fill="currentColor">D2 = 1200 mm</text>
</svg>

The classification station (S1, S2, S3) sits at the reference plane. Items are classified there, then travel a known distance to the diverters. The controller must remember which items need diverting and when each will arrive, which is the tracking problem.

#### Item tracking strategies

| Strategy | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Sensor at each diverter** | Classify directly at the diverter, then fire immediately | No tracking needed; simplest | Needs a classifier per diverter; sensor-to-actuator lead is short, so response must be fast |
| **Time-based delay** | On classification, start a timer of $D/v$ | Simple, no encoder | Valid only at constant speed; one timer handles one item in transit; belt stops invalidate timing |
| **Bit-shift register** | A bit array shifts one position per fixed belt distance; a flag reaches the diverter position | Common in ladder logic; distance-based | Resolution limited by bit size; array length scales with belt length |
| **Encoder position queue (used here)** | Store each item's position stamp in a FIFO; compare against the live count | Exact, speed-independent, survives stops, handles many items in transit | Needs a high-speed counter and slightly more code |

**Key Points**

- Distance-based tracking is independent of belt speed and remains correct when the belt stops, because the count does not advance while stopped.
- A time-based delay fails whenever the belt stops with items in transit, because the timer keeps running while the items do not move.
- The queue approach naturally supports multiple items in transit simultaneously.

---

### Design Calculations

#### Belt speed and drive roller speed

$$v = \frac{\pi D n}{60} \quad\Rightarrow\quad n = \frac{60\,v}{\pi D}$$

With $v = 0.25$ m/s and $D = 0.08$ m:

$$n = \frac{60 \times 0.25}{\pi \times 0.08} = 59.7 \text{ rpm}$$

A gear-motor or drive output of about 60 rpm at the roller delivers the nominal speed. A variable frequency drive (VFD) with a fixed speed reference is typical.

#### Encoder scaling

$$k = \frac{\text{PPR}}{\pi D} = \frac{1000}{\pi \times 80} = 3.979 \text{ counts/mm}$$

This reference counts one edge per pulse on a single channel. If the high-speed counter (HSC) is configured for $\times 4$ quadrature, multiply all count constants by 4 [Inference: available counting modes differ by PLC].

#### Pulse rate

$$f = k\,v = 3.979 \times 250 \approx 995 \text{ Hz}$$

The pulse period is about 1 ms. A standard digital input filter (typically several milliseconds) would lose pulses, so the encoder must be wired to an **HSC input** or fast-counter module.

#### Diverter trigger positions

$$N_{D} = k \times D_{mm}$$

| Quantity | Calculation | Counts |
| --- | --- | --- |
| Diverter 1 distance $N_{D1}$ | $3.979 \times 600$ | 2387 |
| Diverter 2 distance $N_{D2}$ | $3.979 \times 1200$ | 4775 |
| End sensor distance | $3.979 \times 1500$ | 5969 |

#### Actuator lead compensation

A push-off diverter needs time between valve energization and paddle contact. If it is energized exactly when the item centre is at the diverter centre-line, the item has already moved on. Compensate by firing early:

$$N_{lead} = k\,v\,t_{lead}$$

With $t_{lead} = 0.15$ s (valve response plus paddle travel to contact, an assumed value to be measured on the real machine):

$$N_{lead} = 3.979 \times 250 \times 0.15 = 149 \text{ counts} \;(\approx 37.5 \text{ mm})$$

#### Trigger condition

For an item whose centre crossed the sensor plane at count $C_c$, with live count $N$, diverter $i$ fires when:

$$N - C_c \ge N_{Di} - N_{lead}$$

The subtraction uses unsigned 32-bit arithmetic, so it remains correct when the counter wraps around, provided the true difference is much less than $2^{31}$.

#### Item centre from measured length

The leading-edge count is $C_1$ and the trailing-edge count is $C_2$. The length and centre are:

$$L_{counts} = C_2 - C_1 \qquad C_c = C_1 + \frac{L_{counts}}{2}$$

Trigger distances are measured from the sensor plane to the diverter centre-line. Therefore the diverter distance must exceed half the longest item, $D > L_{max}/2$, so the item centre is always known before it reaches the diverter. Here $600 > 100$ mm.

#### Count limits

| Limit | Value | Counts |
| --- | --- | --- |
| Minimum item length (noise rejection) | 10 mm | 40 |
| Maximum item length | 250 mm | 995 |
| Minimum item spacing (planning rule) | 125 mm | 497 |
| Stale window (late-fire tolerance) | 50 mm | 199 |

#### Minimum spacing and throughput

A conservative planning rule for a push-off diverter is to require a gap so that one diverter cycle completes within the time the belt moves one gap:

$$d_{min} \approx v\,t_{cycle}$$

With $t_{cycle} = 0.30\text{ s (valve on)} + 0.20\text{ s (retract)} = 0.50$ s:

$$d_{min} = 250 \times 0.5 = 125 \text{ mm}$$

[Inference: this is a conservative planning rule. The actual requirement depends on paddle geometry and the item's length relative to the lead time.]

Maximum throughput with $L_{max} = 200$ mm:

$$Q = \frac{v}{L_{max} + d_{min}} = \frac{250}{200 + 125} = 0.77 \text{ items/s} \approx 46 \text{ items/min}$$

#### Cylinder force check

Required push force for a 3 kg item with friction coefficient $\mu = 0.4$, plus an allowance for acceleration at $a = 10$ m/s²:

$$F_{req} = \mu m g + m a = 0.4 \times 3 \times 9.81 + 3 \times 10 \approx 41.8 \text{ N}$$

A 20 mm bore cylinder at 6 bar gives a theoretical force of:

$$F = P A = 6\times10^{5} \times \frac{\pi (0.02)^2}{4} = 188 \text{ N}$$

This leaves a comfortable margin. Real force is lower due to seal friction and supply pressure drop. A 250 mm stroke in 0.25 s gives an average paddle speed of 1 m/s, which should be set with flow-control valves on the cylinder exhaust.

#### Position error from scan time

$$\Delta x = v\,t_{scan} = 250 \times 0.005 = 1.25 \text{ mm} \;(\approx 5 \text{ counts at a 5 ms scan})$$

This is acceptable for a push-off diverter. If tighter accuracy is needed, use the PLC's hardware capture or interrupt-latched HSC feature to timestamp the sensor edge precisely [Inference: availability depends on the PLC model].

---

### Input and Output Assignment

#### Digital and counter inputs

| Address | Symbol | Description | Contact / logic | Healthy or active state |
| --- | --- | --- | --- | --- |
| %IX0.0 | `ixStop` | Stop pushbutton | NC | TRUE = not pressed |
| %IX0.1 | `ixStart` | Start pushbutton | NO | TRUE = pressed |
| %IX0.2 | `ixEStop_OK` | Emergency-stop circuit status | NC | TRUE = healthy |
| %IX0.3 | `ixReset` | Fault/warning reset | NO | TRUE = pressed |
| %IX0.4 | `ixPE_Entry_Clr` | S1 entry photoeye (light-operate) | PNP | TRUE = beam clear; FALSE = item blocking or sensor/cable failure |
| %IX0.5 | `ixInd_Metal` | S2 inductive metal sensor | PNP, NO | TRUE = metal present |
| %IX0.6 | `ixPE_Tall_Clr` | S3 height photoeye (light-operate) | PNP | TRUE = beam clear; FALSE = tall item or failure |
| %IX0.7 | `ixPE_End` | S4 end-of-belt photoeye | PNP | TRUE = item at end |
| %IX1.0 | `ixBinA_OK` | Lane A bin level sensor | NC | TRUE = not full |
| %IX1.1 | `ixBinB_OK` | Lane B bin level sensor | NC | TRUE = not full |
| %IX1.2 | `ixDiv1_Ext` | Diverter 1 extended (reed switch) | NO | TRUE = extended |
| %IX1.3 | `ixDiv1_Ret` | Diverter 1 retracted (reed switch) | NO | TRUE = retracted |
| %IX1.4 | `ixDiv2_Ext` | Diverter 2 extended | NO | TRUE = extended |
| %IX1.5 | `ixDiv2_Ret` | Diverter 2 retracted | NO | TRUE = retracted |
| %ID1 | `udiEnc` | Encoder HSC current value (UDINT) | HSC | Vendor-specific mapping |

#### Digital outputs

| Address | Symbol | Description |
| --- | --- | --- |
| %QX0.0 | `qConvRun` | Conveyor run command (to VFD run input or motor contactor) |
| %QX0.1 | `qDiv1` | Diverter 1 solenoid valve |
| %QX0.2 | `qDiv2` | Diverter 2 solenoid valve |
| %QX0.3 | `qLampRun` | Green: running |
| %QX0.4 | `qLampWarn` | Amber: warning or bin full |
| %QX0.5 | `qLampFault` | Red: fault |

**Key Points**

- **Fail-safe sensor wiring:** `S1` and `S3` are wired light-operate, so the input is TRUE when the beam is clear. A cable break, lost supply, or dead sensor reads FALSE ("blocked"), which becomes a visible jam alarm instead of silently missing every item.
- **Bin-level sensors are NC-style** ("bin OK"). A broken wire reads as "full" and pauses the line.
- The metal sensor `S2` cannot be wired to be fail-safe in this way. A dead sensor silently classifies everything as non-metal. Check it periodically with a known metal test piece.
- Diverter valves should be **single-solenoid, spring-return** so the paddle retracts on loss of power or signal.
- The belt run command should pass through the hardwired E-stop and safety circuit. The PLC only requests motion.
- Check the output module's rating against valve coil current and add suppression for inductive loads [Inference: required rating depends on the specific valve and module].

---

### Classification Logic

Sensors `S2` and `S3` are latched while `S1` is blocked, because an item may only be partly within a sensor's field at any given moment. The classification is evaluated when the item's trailing edge clears `S1`.

| Metal seen (S2) | Tall seen (S3) | Length valid | Class | Destination |
| --- | --- | --- | --- | --- |
| Yes | Any | Yes | `CLS_METAL` | Lane A (Diverter 1) |
| No | Yes | Yes | `CLS_TALL` | Lane B (Diverter 2) |
| No | No | Yes | `CLS_PASS` | Lane C (end of belt) |
| Any | Any | Too long (over 250 mm) | `CLS_PASS` + oversize warning | Lane C |
| Any | Any | Too short (under 10 mm) | Ignored as noise | Not tracked |

Metal has priority over tall, so an item that is both goes to Lane A.

---

### State Machine Design

A **finite state machine (FSM)** is a model in which the controller occupies exactly one state at a time and defined events (button presses, alarms, bin sensors) trigger transitions. Item tracking runs continuously inside the states, and the state machine only governs whether the belt runs.

```mermaid
stateDiagram-v2
    [*] --> ST_IDLE
    ST_IDLE --> ST_RUNNING: Start and permissives OK
    ST_RUNNING --> ST_IDLE: Stop pressed
    ST_RUNNING --> ST_PAUSED: Bin full
    ST_PAUSED --> ST_RUNNING: Bins OK and Start pressed
    ST_PAUSED --> ST_IDLE: Stop pressed
    ST_IDLE --> ST_FAULT: Alarm latched
    ST_RUNNING --> ST_FAULT: Alarm latched
    ST_PAUSED --> ST_FAULT: Alarm latched
    ST_FAULT --> ST_IDLE: Cause cleared and Reset pressed
```

#### State output table

| State | Belt (`qConvRun`) | New diverter firing | Green | Amber | Red | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `ST_IDLE` | OFF | Disabled | OFF | Warning only | OFF | Queues retained; belt assumed unchanged |
| `ST_RUNNING` | ON | Enabled | ON | Warning only | OFF | Normal operation |
| `ST_PAUSED` | OFF | Disabled | OFF | Flashing | OFF | A bin is full; queues retained |
| `ST_FAULT` | OFF | Disabled | OFF | Warning only | ON | Queues flushed on reset |

---

### Item Tracking Algorithm

```mermaid
flowchart TD
    A["Item blocks S1"] --> B["Capture leading edge count C1"]
    B --> C["Latch metal flag and tall flag while S1 blocked"]
    C --> D["S1 clears: capture trailing edge count C2"]
    D --> E{"Length valid?"}
    E -- "too short" --> F["Ignore as noise and count it"]
    E -- "too long" --> G["Oversize warning and route to Lane C"]
    E -- "valid" --> H["Compute centre Cc = C1 + length / 2"]
    H --> I{"Class?"}
    I -- "metal" --> J["Push Cc into Diverter 1 queue"]
    I -- "tall" --> K["Push Cc into Diverter 2 queue"]
    I -- "pass" --> L["No queue entry: item rides to Lane C"]
    J --> M["Fire valve when count minus Cc reaches D1 minus lead"]
    K --> N["Fire valve when count minus Cc reaches D2 minus lead"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" width="700" height="270" font-family="sans-serif">
<title>Edge Capture and Diverter Trigger Timing (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Edge Capture and Diverter Trigger Timing (svg_diagram)</text>
<text x="120" y="82" text-anchor="end" font-size="11" fill="currentColor">S1 blocked</text>
<polyline points="130,90 190,90 190,60 330,60 330,90 640,90" fill="none" stroke="#2e7dd3" stroke-width="2" />
<text x="120" y="212" text-anchor="end" font-size="11" fill="currentColor">Diverter valve</text>
<polyline points="130,220 560,220 560,190 620,190 620,220 650,220" fill="none" stroke="#d33a3a" stroke-width="2" />
<line x1="130" y1="150" x2="650" y2="150" stroke="currentColor" stroke-width="1" />
<line x1="190" y1="144" x2="190" y2="156" stroke="currentColor" />
<line x1="260" y1="144" x2="260" y2="156" stroke="currentColor" />
<line x1="330" y1="144" x2="330" y2="156" stroke="currentColor" />
<line x1="560" y1="144" x2="560" y2="156" stroke="currentColor" />
<text x="190" y="170" text-anchor="middle" font-size="10" fill="currentColor">C1</text>
<text x="260" y="170" text-anchor="middle" font-size="10" fill="currentColor">Cc</text>
<text x="330" y="170" text-anchor="middle" font-size="10" fill="currentColor">C2</text>
<text x="560" y="170" text-anchor="middle" font-size="10" fill="currentColor">Fire count</text>
<text x="225" y="125" text-anchor="middle" font-size="10" fill="currentColor">L/2</text>
<text x="295" y="125" text-anchor="middle" font-size="10" fill="currentColor">L/2</text>
<line x1="260" y1="135" x2="560" y2="135" stroke="currentColor" stroke-dasharray="4 3" />
<text x="410" y="130" text-anchor="middle" font-size="10" fill="currentColor">trigger distance = D minus lead</text>
<text x="590" y="182" text-anchor="middle" font-size="10" fill="currentColor">valve on 300 ms</text>
<text x="400" y="255" text-anchor="middle" font-size="10" fill="currentColor">Encoder count (increases with belt travel)</text>
</svg>

**Key Points**

- **Two-stage capture:** the leading-edge count is stored when `S1` blocks. Classification and queue entry happen at the trailing edge, once the length and sensor flags are known.
- **Centre-based triggering:** using the item centre means the diverter acts on the middle of the item regardless of its length.
- **Wrap-safe unsigned subtraction:** all distances are computed as `udiEnc - stamp` in `UDINT`. This is correct across counter overflow, but it also means the counter must **count up** in the forward direction. A reversed encoder makes every difference huge, so every item looks stale.
- **Per-diverter queues:** each diverter only watches the head of its own FIFO. Because all items travel at the same belt speed, the order of entry equals the order of arrival at every diverter.
- **Stale items:** if an item's centre has passed the diverter centre-line by more than the stale window (50 mm here) without being served, it is declared missed and counted, instead of firing late and misdirecting it.

---

### Structured Text Implementation

The code uses IEC 61131-3 ST. Syntax details (enumeration scoping, inline enumerated types, timer instances, `AT` addressing, HSC mapping) differ between CODESYS, TIA Portal, Studio 5000, and OpenPLC [Inference: adjust per target runtime].

#### Type definitions

```pascal
TYPE E_Sort_State :
(
    ST_IDLE := 0,
    ST_RUNNING,
    ST_PAUSED,
    ST_FAULT
);
END_TYPE

TYPE E_Item_Class :
(
    CLS_PASS := 0,
    CLS_METAL,
    CLS_TALL
);
END_TYPE
```

#### Function block: position FIFO

A ring buffer holds the centre-position stamps of items waiting to reach one diverter. Inputs are **level-sensitive**: the caller must assert `xPush` and `xPop` for exactly one scan per operation.

```pascal
FUNCTION_BLOCK FB_PosFifo
VAR_INPUT
    xFlush    : BOOL;     (* clear the queue *)
    xPush     : BOOL;     (* store udiPos; assert for one scan only *)
    xPop      : BOOL;     (* discard the head; assert for one scan only *)
    udiPos    : UDINT;    (* position stamp to store *)
END_VAR
VAR_OUTPUT
    udiHead   : UDINT;    (* oldest stamp; valid only when xNotEmpty *)
    xNotEmpty : BOOL;
    xOverflow : BOOL;     (* latched until flush *)
    iCount    : INT;
END_VAR
VAR
    aBuf      : ARRAY[0..15] OF UDINT;
    iWr       : INT := 0;
    iRd       : INT := 0;
END_VAR

IF xFlush THEN
    iWr := 0;
    iRd := 0;
    iCount := 0;
    xOverflow := FALSE;
ELSE
    IF xPop AND (iCount > 0) THEN
        iRd := (iRd + 1) MOD 16;
        iCount := iCount - 1;
    END_IF

    IF xPush THEN
        IF iCount < 16 THEN
            aBuf[iWr] := udiPos;
            iWr := (iWr + 1) MOD 16;
            iCount := iCount + 1;
        ELSE
            xOverflow := TRUE;
        END_IF
    END_IF
END_IF

xNotEmpty := (iCount > 0);
udiHead   := aBuf[iRd];
END_FUNCTION_BLOCK
```

#### Function block: tracked diverter

This block owns a queue, decides when to fire, performs the extend/hold/retract sequence, and supervises the limit feedback.

```pascal
FUNCTION_BLOCK FB_Diverter
VAR_INPUT
    xEnable      : BOOL;           (* TRUE while the belt is running *)
    xFlush       : BOOL;           (* clear queue and fault *)
    xPush        : BOOL;           (* one-scan pulse: register a new item *)
    udiCenterPos : UDINT;          (* count at which the item centre crossed the sensor plane *)
    udiEnc       : UDINT;          (* live encoder count *)
    xExtFb       : BOOL;           (* extended limit *)
    xRetFb       : BOOL;           (* retracted limit *)
    udiTarget    : UDINT := 2387;  (* counts: sensor plane to diverter centre-line *)
    udiLead      : UDINT := 149;   (* counts: actuator lead compensation *)
    udiStaleWin  : UDINT := 199;   (* counts beyond target after which an item is "missed" *)
    tHold        : TIME  := T#300ms;
    tFbTimeout   : TIME  := T#1s;
END_VAR
VAR_OUTPUT
    xValve       : BOOL;
    xFault       : BOOL;
    xOverflow    : BOOL;
    iQueued      : INT;
    udiDone      : UDINT;
    udiMissed    : UDINT;
END_VAR
VAR
    fbQ        : FB_PosFifo;
    eSeq       : (SEQ_READY, SEQ_EXTEND, SEQ_RETRACT, SEQ_FAULT) := SEQ_READY;
    xPop       : BOOL;
    udiTravel  : UDINT;
    tHoldTmr   : TON;
    tExtTmo    : TON;
    tRetTmo    : TON;
END_VAR

xPop := FALSE;

(* Wrap-safe distance travelled since the head item's centre passed the sensor plane.
   Meaningful only when the queue is not empty. *)
udiTravel := udiEnc - fbQ.udiHead;

(* Timers are evaluated every scan *)
tHoldTmr(IN := (eSeq = SEQ_EXTEND),                  PT := tHold);
tExtTmo (IN := (eSeq = SEQ_EXTEND)  AND (NOT xExtFb), PT := tFbTimeout);
tRetTmo (IN := (eSeq = SEQ_RETRACT) AND (NOT xRetFb), PT := tFbTimeout);

IF xFlush THEN
    eSeq   := SEQ_READY;
    xFault := FALSE;
ELSE
    (* Stale head item: its centre has already passed the diverter *)
    IF fbQ.xNotEmpty AND (udiTravel > (udiTarget + udiStaleWin)) THEN
        xPop := TRUE;
        udiMissed := udiMissed + 1;
    END_IF

    CASE eSeq OF
        SEQ_READY:
            IF xEnable AND fbQ.xNotEmpty AND (NOT xPop)
               AND (udiTravel >= (udiTarget - udiLead)) THEN
                xPop := TRUE;
                IF xRetFb THEN
                    eSeq := SEQ_EXTEND;           (* valve ON *)
                ELSE
                    udiMissed := udiMissed + 1;   (* paddle not at home: cannot fire *)
                END_IF
            END_IF

        SEQ_EXTEND:
            IF tExtTmo.Q THEN
                xFault := TRUE;
                eSeq := SEQ_FAULT;
            ELSIF xExtFb AND tHoldTmr.Q THEN
                eSeq := SEQ_RETRACT;              (* valve OFF, spring return *)
            END_IF

        SEQ_RETRACT:
            IF tRetTmo.Q THEN
                xFault := TRUE;
                eSeq := SEQ_FAULT;
            ELSIF xRetFb THEN
                udiDone := udiDone + 1;
                eSeq := SEQ_READY;
            END_IF

        SEQ_FAULT:
            ;                                      (* valve stays OFF until flush *)
    END_CASE
END_IF

fbQ(xFlush := xFlush, xPush := xPush, xPop := xPop, udiPos := udiCenterPos);
xOverflow := fbQ.xOverflow;
iQueued   := fbQ.iCount;
xValve    := (eSeq = SEQ_EXTEND);
END_FUNCTION_BLOCK
```

#### Main program

The scan order is deliberate: condition signals, evaluate diagnostics, handle reset, capture and classify items, run the tracked diverters, run the state machine, then assign outputs in one place.

```pascal
PROGRAM PRG_ConveyorSort
VAR CONSTANT
    (* Geometry in encoder counts: 1000 PPR, 80 mm roller => 3.979 counts/mm *)
    CNT_DIV1    : UDINT := 2387;   (* 600 mm *)
    CNT_DIV2    : UDINT := 4775;   (* 1200 mm *)
    CNT_LEAD    : UDINT := 149;    (* 37.5 mm actuator lead *)
    CNT_STALE   : UDINT := 199;    (* 50 mm late-fire tolerance *)
    CNT_LEN_MIN : UDINT := 40;     (* 10 mm *)
    CNT_LEN_MAX : UDINT := 995;    (* 250 mm *)
    CNT_GAP_MIN : UDINT := 497;    (* 125 mm *)
    T_JAM       : TIME  := T#5s;
    T_STALL     : TIME  := T#1s;
END_VAR

VAR
    (* Physical inputs *)
    ixStop         AT %IX0.0 : BOOL;   (* NC: TRUE = healthy *)
    ixStart        AT %IX0.1 : BOOL;
    ixEStop_OK     AT %IX0.2 : BOOL;   (* NC: TRUE = healthy *)
    ixReset        AT %IX0.3 : BOOL;
    ixPE_Entry_Clr AT %IX0.4 : BOOL;   (* S1: TRUE = beam clear *)
    ixInd_Metal    AT %IX0.5 : BOOL;   (* S2: TRUE = metal present *)
    ixPE_Tall_Clr  AT %IX0.6 : BOOL;   (* S3: TRUE = beam clear *)
    ixPE_End       AT %IX0.7 : BOOL;   (* S4: TRUE = item at end *)
    ixBinA_OK      AT %IX1.0 : BOOL;   (* NC: TRUE = not full *)
    ixBinB_OK      AT %IX1.1 : BOOL;
    ixDiv1_Ext     AT %IX1.2 : BOOL;
    ixDiv1_Ret     AT %IX1.3 : BOOL;
    ixDiv2_Ext     AT %IX1.4 : BOOL;
    ixDiv2_Ret     AT %IX1.5 : BOOL;
    udiEnc         AT %ID1   : UDINT;  (* HSC current value; vendor-specific mapping *)

    (* Physical outputs *)
    qConvRun       AT %QX0.0 : BOOL;
    qDiv1          AT %QX0.1 : BOOL;
    qDiv2          AT %QX0.2 : BOOL;
    qLampRun       AT %QX0.3 : BOOL;
    qLampWarn      AT %QX0.4 : BOOL;
    qLampFault     AT %QX0.5 : BOOL;

    (* State machine *)
    eState         : E_Sort_State := ST_IDLE;

    (* Conditioned signals and edges *)
    xS1Blk         : BOOL;
    xTall          : BOOL;
    xBinFull       : BOOL;
    xPermissive    : BOOL;
    rtStart, rtReset, rtS1, rtEnd : R_TRIG;
    ftS1           : F_TRIG;

    (* Flash clock and speed estimate *)
    tFlashA, tFlashB : TON;
    xBlink         : BOOL;
    tSpeed         : TON;
    udiEncSnap     : UDINT;
    rBeltSpeed_mmps: REAL;

    (* Item capture *)
    xInItem        : BOOL;
    xMetalSeen     : BOOL;
    xTallSeen      : BOOL;
    udiLeadPos     : UDINT;
    udiTrailPos    : UDINT;
    udiLenCnt      : UDINT;
    udiCenter      : UDINT;
    udiLastTrail   : UDINT;
    xHaveLast      : BOOL;
    eClass         : E_Item_Class;
    xPush1, xPush2 : BOOL;

    (* Tracked diverters *)
    fbDiv1, fbDiv2 : FB_Diverter;

    (* Diagnostics *)
    udiEncPrev     : UDINT;
    xEncMoved      : BOOL;
    tJam, tStall   : TON;
    xAlmEStop, xAlmJam, xAlmStall : BOOL;
    xAlmDiv1, xAlmDiv2, xAlmQueue : BOOL;
    xFault         : BOOL;
    xWarnSpacing, xWarnOversize   : BOOL;
    xClear, xFlush : BOOL;

    (* Production counters (declare RETAIN if they must survive power loss) *)
    diTotal, diMetal, diTall, diPass, diNoise, diEndCount : DINT;
END_VAR

(* ---------- 1. Flash clock and belt-speed estimate ---------- *)
tFlashA(IN := NOT tFlashB.Q, PT := T#500ms);
tFlashB(IN := tFlashA.Q,     PT := T#500ms);
xBlink := tFlashA.Q;

(* Approximate average belt speed over each timer period, for HMI display only *)
tSpeed(IN := NOT tSpeed.Q, PT := T#100ms);
IF tSpeed.Q THEN
    rBeltSpeed_mmps := UDINT_TO_REAL(udiEnc - udiEncSnap) * 10.0 / 3.979;
    udiEncSnap := udiEnc;
END_IF

(* ---------- 2. Signal conditioning and edge detection ---------- *)
xS1Blk   := NOT ixPE_Entry_Clr;               (* light-operate wiring: FALSE input = blocked *)
xTall    := NOT ixPE_Tall_Clr;
xBinFull := (NOT ixBinA_OK) OR (NOT ixBinB_OK);

rtS1(CLK := xS1Blk);
ftS1(CLK := xS1Blk);
rtStart(CLK := ixStart);
rtReset(CLK := ixReset);
rtEnd(CLK := ixPE_End);

(* ---------- 3. Diagnostics and alarm latching ---------- *)
xEncMoved  := (udiEnc <> udiEncPrev);
udiEncPrev := udiEnc;

tJam  (IN := xS1Blk AND (eState = ST_RUNNING),   PT := T_JAM);
tStall(IN := qConvRun AND (NOT xEncMoved),       PT := T_STALL);

IF NOT ixEStop_OK    THEN xAlmEStop := TRUE; END_IF
IF tJam.Q            THEN xAlmJam   := TRUE; END_IF
IF tStall.Q          THEN xAlmStall := TRUE; END_IF
IF fbDiv1.xFault     THEN xAlmDiv1  := TRUE; END_IF
IF fbDiv2.xFault     THEN xAlmDiv2  := TRUE; END_IF
IF fbDiv1.xOverflow OR fbDiv2.xOverflow THEN xAlmQueue := TRUE; END_IF

xFault := xAlmEStop OR xAlmJam OR xAlmStall OR xAlmDiv1 OR xAlmDiv2 OR xAlmQueue;

(* ---------- 4. Reset handling ---------- *)
(* Reset is accepted only when the physical causes are gone and the belt is clear *)
xClear := ixEStop_OK AND (NOT xS1Blk) AND ixDiv1_Ret AND ixDiv2_Ret;
xFlush := rtReset.Q AND xClear AND xFault;

IF xFlush THEN
    xAlmEStop := FALSE;  xAlmJam   := FALSE;  xAlmStall := FALSE;
    xAlmDiv1  := FALSE;  xAlmDiv2  := FALSE;  xAlmQueue := FALSE;
    xInItem   := FALSE;  xHaveLast := FALSE;
END_IF

IF rtReset.Q THEN
    xWarnSpacing  := FALSE;
    xWarnOversize := FALSE;
END_IF

(* ---------- 5. Item capture and classification ---------- *)
xPush1 := FALSE;
xPush2 := FALSE;

IF NOT xFault THEN
    IF rtS1.Q THEN
        udiLeadPos := udiEnc;
        xInItem    := TRUE;
        xMetalSeen := FALSE;
        xTallSeen  := FALSE;
        IF xHaveLast AND ((udiEnc - udiLastTrail) < CNT_GAP_MIN) THEN
            xWarnSpacing := TRUE;
        END_IF
    END_IF

    IF xInItem THEN
        IF ixInd_Metal THEN xMetalSeen := TRUE; END_IF
        IF xTall       THEN xTallSeen  := TRUE; END_IF
    END_IF

    IF ftS1.Q AND xInItem THEN
        xInItem      := FALSE;
        udiTrailPos  := udiEnc;
        udiLenCnt    := udiTrailPos - udiLeadPos;
        udiLastTrail := udiTrailPos;
        xHaveLast    := TRUE;

        IF udiLenCnt < CNT_LEN_MIN THEN
            diNoise := diNoise + 1;                 (* ignore glitch *)
        ELSE
            udiCenter := udiLeadPos + (udiLenCnt / 2);

            IF udiLenCnt > CNT_LEN_MAX THEN
                xWarnOversize := TRUE;
                eClass := CLS_PASS;
            ELSIF xMetalSeen THEN
                eClass := CLS_METAL;
            ELSIF xTallSeen THEN
                eClass := CLS_TALL;
            ELSE
                eClass := CLS_PASS;
            END_IF

            diTotal := diTotal + 1;
            CASE eClass OF
                CLS_METAL: xPush1 := TRUE;  diMetal := diMetal + 1;
                CLS_TALL:  xPush2 := TRUE;  diTall  := diTall  + 1;
                CLS_PASS:  diPass := diPass + 1;
            END_CASE
        END_IF
    END_IF
END_IF

IF rtEnd.Q THEN diEndCount := diEndCount + 1; END_IF   (* pass + missed items arrive here *)

(* ---------- 6. Tracked diverters ---------- *)
fbDiv1(xEnable := (eState = ST_RUNNING), xFlush := xFlush,
       xPush := xPush1, udiCenterPos := udiCenter, udiEnc := udiEnc,
       xExtFb := ixDiv1_Ext, xRetFb := ixDiv1_Ret,
       udiTarget := CNT_DIV1, udiLead := CNT_LEAD, udiStaleWin := CNT_STALE);

fbDiv2(xEnable := (eState = ST_RUNNING), xFlush := xFlush,
       xPush := xPush2, udiCenterPos := udiCenter, udiEnc := udiEnc,
       xExtFb := ixDiv2_Ext, xRetFb := ixDiv2_Ret,
       udiTarget := CNT_DIV2, udiLead := CNT_LEAD, udiStaleWin := CNT_STALE);

(* ---------- 7. Main state machine ---------- *)
xPermissive := ixStop AND ixEStop_OK AND (NOT xFault) AND (NOT xBinFull);

CASE eState OF
    ST_IDLE:
        IF xFault THEN
            eState := ST_FAULT;
        ELSIF rtStart.Q AND xPermissive THEN
            eState := ST_RUNNING;
        END_IF

    ST_RUNNING:
        IF xFault THEN
            eState := ST_FAULT;
        ELSIF NOT ixStop THEN
            eState := ST_IDLE;                (* controlled stop, tracking retained *)
        ELSIF xBinFull THEN
            eState := ST_PAUSED;
        END_IF

    ST_PAUSED:
        IF xFault THEN
            eState := ST_FAULT;
        ELSIF NOT ixStop THEN
            eState := ST_IDLE;
        ELSIF (NOT xBinFull) AND rtStart.Q AND xPermissive THEN
            eState := ST_RUNNING;             (* a fresh Start is required *)
        END_IF

    ST_FAULT:
        IF NOT xFault THEN
            eState := ST_IDLE;                (* never jumps straight to running *)
        END_IF
END_CASE

(* ---------- 8. Outputs: each assigned exactly once ---------- *)
qConvRun   := (eState = ST_RUNNING) AND ixStop AND ixEStop_OK;
qDiv1      := fbDiv1.xValve AND ixEStop_OK;
qDiv2      := fbDiv2.xValve AND ixEStop_OK;
qLampRun   := (eState = ST_RUNNING);
qLampWarn  := xWarnSpacing OR xWarnOversize OR (xBinFull AND xBlink);
qLampFault := xFault;
END_PROGRAM
```

#### Design notes on the code

- **Single assignment of outputs:** every physical output is written in exactly one place, and the belt and valve outputs are additionally gated by the E-stop status in the same scan.
- **Wrap-safe arithmetic:** `udiEnc - udiLeadPos`, `udiEnc - fbQ.udiHead`, and `udiEnc - udiLastTrail` are all unsigned subtractions. They remain correct across counter overflow, provided the encoder counts up in the forward direction.
- **FIFO latency:** the queue is updated at the end of each diverter scan, so a new item is visible to the trigger comparison one scan later. This is negligible against a 500 mm-scale trigger distance.
- **Retained tracking across stops:** `ST_IDLE` and `ST_PAUSED` do not flush the queues. Because the encoder count does not advance while the belt is stopped, items remain correctly positioned when running resumes.
- **Flush on fault reset:** after a fault the true position of items is unknown (items may have been moved by hand), so reset empties the queues. The operator is expected to clear the belt first, and `S1` must be clear for the reset to be accepted.
- **Missed-item accounting:** items that cannot be served (diverter not at home, or item already past the diverter) are counted in `udiMissed` and continue to Lane C instead of being fired late. Items reaching the end sensor should equal `diPass` plus missed items, which gives a reconciliation check.
- **Retentive memory:** `eState`, the alarms, and the queues are deliberately non-retentive so the system starts idle with empty queues after power loss. Production counters are good candidates for retention.
- **Timer pattern for speed estimate:** the self-resetting `TON` produces a period of slightly more than 100 ms (a couple of extra scans), so the displayed speed is an approximation for monitoring only.

---

### Ladder Logic Implementation

Structured Text suits queue-based tracking best. The ladder version below shows the main building blocks. Instruction names vary by platform (for example OTL/OTU in Allen-Bradley, S/R coils in Siemens).

#### Rung 1: Conveyor run seal-in

```text
|--+--[ ixStart ]--+--[ ixStop ]--[ ixEStop_OK ]--[/ xFault ]--[/ xBinFull ]--( xRun )--|
|                |
   +--[ xRun ]------+

|--[ xRun ]--[ ixStop ]--[ ixEStop_OK ]-------------------------------------( qConvRun )--|
```

Stop, E-stop status, and the alarm and bin-full permissives are in series with the whole seal-in expression, so Stop is dominant.

#### Rung 2: Latch classification flags while S1 is blocked

```text
|--[ xS1Blk ]--[ ixInd_Metal ]---------------------------------------( S xMetalSeen )--|
|--[ xS1Blk ]--[ xTall ]----------------------------------------------( S xTallSeen )--|
|--[ xClassDone ]------------------------------------------------------( R xMetalSeen )--|
|--[ xClassDone ]------------------------------------------------------( R xTallSeen )--|
```

`xClassDone` is a one-shot generated at the falling edge of `xS1Blk`, after the class has been consumed by the rungs below.

#### Rung 3: Tracking by distance with a high-speed counter compare

Many PLCs provide an HSC with compare or window values. If the platform supports only a small number of compare values, a **bit-shift register** is the traditional alternative:

```text
Belt-distance accumulator (each rung scan):
    delta   := udiEnc - udiEncPrev
    accum   := accum + delta
    WHILE accum >= 40:      (* 40 counts is about 10 mm per register bit *)
        SHIFT register one bit toward the diverters
        accum := accum - 40

Insert flag:
    at the trailing edge, set the bit at index (L_counts / 2) / 40
    so the flag represents the item centre

Fire conditions (with 40 counts per bit):
    Diverter 1: bit (2387 - 149) / 40  ~ bit 56
    Diverter 2: bit (4775 - 149) / 40  ~ bit 116
```

[Inference: the 40-counts-per-bit resolution corresponds to about 10 mm, so positioning error is on the order of the bit size. Use a finer bit size if the diverter needs tighter accuracy.]

#### Rung 4: Diverter pulse with feedback supervision

```text
|--[ xFireDiv1 ]--[ ixDiv1_Ret ]--[ ixEStop_OK ]----------------( S xDiv1Cmd )--|
|--[ xDiv1Cmd ]----------------------------[ TON tDiv1Hold PT=300ms ]-----------|
|--[ tDiv1Hold.DN ]-----------------------------------------------( R xDiv1Cmd )--|
|--[ xDiv1Cmd ]--[ ixEStop_OK ]-----------------------------------( qDiv1 )------|

|--[ xDiv1Cmd ]--[/ ixDiv1_Ext ]-------------[ TON tDiv1Ext PT=1s ]-------------|
|--[ tDiv1Ext.DN ]---------------------------------------------( S xAlmDiv1 )----|
```

#### Rung 5: Alarm and lamp outputs

```text
|--[ xAlmEStop ]--+--( xFault )--|
|--[ xAlmJam ]----+
|--[ xAlmStall ]--+
|--[ xAlmDiv1 ]---+
|--[ xAlmDiv2 ]---+

|--[ xFault ]-----------------------------------------------( qLampFault )--|
|--[ xRun ]--------------------------------------------------( qLampRun )---|
|--[ xBinFull ]--[ xBlink ]--+--------------------------------( qLampWarn )--|
|--[ xWarn ]-----------------+
```

**Key Points**

- A ladder queue for several items in transit requires either an array with indexed instructions or a shift register. A single timer or a single stored position handles one item at a time only.
- Rung order matters for set and reset pairs. Place resets before sets so a persistent condition wins within the same scan.
- Verify the exact HSC, compare, and shift instructions for your platform.

---

### Simplified Time-Based Variant (Single Item in Transit)

For a fixed-speed belt where only one item is ever between the sensor and the diverter, a timer can replace the queue:

$$t_{delay} = \frac{D}{v} - t_{lead} = \frac{600}{250} - 0.15 = 2.25 \text{ s}$$

```pascal
(* Classified metal item: start a delay, then pulse the diverter *)
tDelay1(IN := xMetalClassified, PT := T#2250ms);
IF tDelay1.Q THEN
    xFireDiv1 := TRUE;
END_IF
```

**Key Points**

- This variant breaks if a second item arrives before the delay expires, because a single timer can only track one event. It also breaks if the belt stops while the timer runs.
- The delay is calculated from the nominal belt speed. Any speed variation (VFD slip, load changes) turns directly into a positioning error, which is why the encoder-based design is preferred.

---

### Alarm and Warning Philosophy

| Event | Detection | Type | Effect | Cleared by |
| --- | --- | --- | --- | --- |
| Emergency stop | `ixEStop_OK` FALSE | Fault, latched | Belt and valves off, queues flushed on reset | E-stop released, Reset |
| Jam or blocked sensor | `S1` blocked more than 5 s while running | Fault, latched | Belt stops | `S1` clear, Reset |
| Encoder or belt stall | Belt commanded on, no pulses for 1 s | Fault, latched | Belt stops | Cause cleared, Reset |
| Diverter fails to extend | No extended feedback within 1 s | Fault, latched | Valve off | Diverter retracted, Reset |
| Diverter fails to retract | No retracted feedback within 1 s | Fault, latched | Valve off | Diverter retracted, Reset |
| Queue overflow | More than 16 items queued for one diverter | Fault, latched | Belt stops | Reset |
| Bin full | NC bin sensor opens | Condition, not latched | Belt pauses | Bin emptied, Start |
| Item spacing violation | Gap below 125 mm | Warning, latched | Amber lamp | Reset |
| Oversize item | Length over 250 mm | Warning, latched | Item routed to Lane C, amber lamp | Reset |
| Missed item | Diverter busy or item stale | Counter | `udiMissed` increments | Counter reset (HMI) |

**Key Points**

- Faults stop the belt. Warnings let production continue but alert the operator.
- A persistent condition cannot be reset away. Reset is accepted only when the physical causes are gone.
- Repeated spacing warnings or missed items indicate an infeed (metering) problem, not a controller problem.

---

### Example

**Scenario:** The belt is running with empty queues and the encoder reads 10000. Three items arrive: a 100 mm metal item, a 150 mm tall plastic item, and a 120 mm plain item.

**Walk-through (counts, 3.979 counts per mm)**

| Step | Event | Computation | Result |
| --- | --- | --- | --- |
| 1 | Item 1 blocks `S1`; `S2` detects metal | $C_1 = 10000$ | Metal flag latched |
| 2 | Item 1 clears `S1` | $C_2 = 10398$, $L = 398$ counts (100 mm), $C_c = 10000 + 199 = 10199$ | Class `CLS_METAL`; centre pushed to Diverter 1 queue |
| 3 | Item 1 fire count | $10199 + 2387 - 149 = 12437$ | Diverter 1 will fire at count 12437 |
| 4 | Item 2 blocks `S1`; `S3` sees a tall item, `S2` sees no metal | $C_1 = 10900$; gap $= 10900 - 10398 = 502 \ge 497$ | Tall flag latched; no spacing warning |
| 5 | Item 2 clears `S1` | $C_2 = 11497$, $L = 597$ counts (150 mm), $C_c = 10900 + 298 = 11198$ | Class `CLS_TALL`; centre pushed to Diverter 2 queue |
| 6 | Item 2 fire count | $11198 + 4775 - 149 = 15824$ | Diverter 2 will fire at count 15824 |
| 7 | Item 3 passes `S1` | $C_1 = 12100$, $C_2 = 12577$, $L = 477$ counts (120 mm); gap $= 603$ | No flags; class `CLS_PASS`; nothing queued |
| 8 | Count reaches 12437 | Travel $= 12437 - 10199 = 2238 = 2387 - 149$ | Diverter 1 valve ON (item 1 centre is 149 counts, about 37.5 mm, short of the centre-line) |
| 9 | About 0.3 s later | Valve OFF after hold; retract feedback arrives about 0.5 s after firing | Diverter 1 ready again (`udiDone` = 1) |
| 10 | Count reaches 15824 | Travel $= 15824 - 11198 = 4626 = 4775 - 149$ | Diverter 2 valve ON for item 2 |
| 11 | Item 3 reaches `S4` | Leading edge at $12100 + 5969 = 18069$ | `diEndCount` = 1 |

**Output (expected end state)**

| Counter | Value |
| --- | --- |
| `diTotal` | 3 |
| `diMetal` | 1 |
| `diTall` | 1 |
| `diPass` | 1 |
| `udiMissed` (both diverters) | 0 |
| `diEndCount` | 1 |

At 250 mm/s the belt moves roughly 995 counts per second, so item 1's diverter fires about $\frac{12437 - 10398}{995} \approx 2.05$ s after its trailing edge clears `S1`.

---

### HMI and SCADA Tags

| Tag | Type | Purpose |
| --- | --- | --- |
| `eState` | Enum | Current operating state |
| `rBeltSpeed_mmps` | REAL | Measured belt speed |
| `udiEnc` | UDINT | Raw encoder count (diagnostics) |
| `diTotal`, `diMetal`, `diTall`, `diPass` | DINT | Production counts per class |
| `diEndCount` | DINT | Items detected at the end sensor |
| `fbDiv1.udiDone`, `fbDiv2.udiDone` | UDINT | Successful diverter cycles |
| `fbDiv1.udiMissed`, `fbDiv2.udiMissed` | UDINT | Missed items |
| `fbDiv1.iQueued`, `fbDiv2.iQueued` | INT | Items waiting for each diverter |
| `diNoise` | DINT | Rejected short pulses |
| Alarm bits (`xAlm...`, `xWarn...`) | BOOL | Alarm summary |
| Command bits (remote Start, Stop, Reset) | BOOL | Remote control with the same permissives as local buttons |

---

### Calibration and Commissioning

#### Recommended workflow

1. Write the requirements, I/O list, and calculations before programming.
2. Simulate the logic in a software PLC. Drive `S1`, `S2`, `S3`, and a synthetic encoder count from a test script or HMI panel.
3. Bench-test with the PLC, input switches, and indicator lamps, without the belt, air, or diverters connected.
4. Test the mechanical system without air. Verify encoder direction, sensor alignment, and bin-sensor operation.
5. Test the diverters with air at reduced pressure, guards in place, and paddles clear of the belt. Adjust flow controls for the desired extension time.
6. Run test items, calibrate, then run the full test plan.

#### Calibration procedure

1. **Encoder scaling:** mark the belt and move it a known distance (for example 1000 mm). Read the count change and compute counts per mm. Update all count constants.
2. **Encoder direction:** confirm the count increases when the belt moves forward. If it decreases, swap the encoder channels or invert the counting direction in the HSC configuration.
3. **Lead compensation:** measure the time from valve energization to paddle contact (for example with a high-speed trace of the valve output and the extended feedback). Set $N_{lead} = k\,v\,t_{lead}$.
4. **Diverter position offsets:** run a test item and observe where the paddle strikes it. Shift `CNT_DIV1` or `CNT_DIV2` by the observed error in counts until the push is centred.
5. **Sensor sensitivity:** set the inductive sensor and the height photoeye using the smallest metal item and the shortest tall item, then verify with the largest non-tall item.

#### Test plan

| Test | Procedure | Expected result |
| --- | --- | --- |
| T1 Normal start | Press Start with all permissives healthy | Belt runs, green lamp on |
| T2 Normal stop | Press Stop while running | Belt stops; green off; queues retained |
| T3 Stop wire break | Disconnect the Stop NC wire | Treated as Stop; belt cannot start |
| T4 Restart after stop | Stop with an item in transit, then Start | Item is still diverted correctly |
| T5 Metal item | Send a metal item | Lane A via Diverter 1 |
| T6 Tall plastic item | Send a tall non-metal item | Lane B via Diverter 2 |
| T7 Plain item | Send a short non-metal item | Lane C, no diverter operation |
| T8 Metal and tall item | Send an item that is both | Lane A (metal priority) |
| T9 Mixed sequence | Send a repeating metal, tall, plain sequence at spacing above 125 mm | Every item reaches the correct lane; missed count stays 0 |
| T10 Spacing violation | Send two items closer than 125 mm | Spacing warning; check for misdirection |
| T11 Oversize item | Send an item over 250 mm | Oversize warning; routed to Lane C |
| T12 Noise pulse | Briefly block `S1` with a small object | Counted as noise; not tracked |
| T13 Jam | Block `S1` for more than 5 s | Jam alarm; belt stops |
| T14 S1 cable break | Disconnect `S1` while running | Jam alarm after 5 s (fail-safe behavior) |
| T15 Encoder stall | Disconnect encoder or lock the belt | Stall alarm after 1 s |
| T16 Diverter blocked | Block paddle extension (simulated or with a safe obstruction) | Extension fault after 1 s; valve off |
| T17 Bin full | Open a bin-level contact while running | Belt pauses; amber flashes; Start resumes only after the bin is clear |
| T18 E-stop | Open the E-stop circuit while running | Belt and valves off; red lamp; reset only after release and belt cleared |
| T19 Reset blocked | Press Reset with `S1` blocked | Fault remains |
| T20 Power cycle | Cycle PLC power with items on the belt | Idle state, empty queues, no automatic start |
| T21 Counter wrap | Preload the HSC near its maximum and run items across the wrap | Items are still diverted correctly (wrap-safe arithmetic) |

**Key Points**

- Use the PLC trace or data-logging function to record encoder counts at both `S1` edges and the valve output. This gives exact trigger positions without a stopwatch.
- Forcing inputs is acceptable in simulation. On live equipment, force only under a controlled procedure with the belt and air supply isolated.
- Scan time is typically small compared with the actuator timing, but behavior varies by CPU and task configuration [Inference].

---

### Extensions

#### Additional lanes and diverters

Add a diverter instance per lane. Each new diverter needs its own `FB_Diverter` instance, queue, and distance constant. Classes can be extended in `E_Item_Class`, for example by colour or barcode.

#### Barcode or vision classification

Replace or supplement `S2` and `S3` with a barcode reader or camera on an Ethernet or serial interface. The result arrives some time after the trigger. Store the result into the same queue entry, using the centre-position stamp as the key, and make sure the decision completes before the item reaches the first diverter.

#### Speed control with a VFD

Command speed from an analog output or fieldbus. Because tracking is distance-based, speed changes do not affect accuracy. Adding a speed-dependent lead (for example $N_{lead} = k\,v_{actual}\,t_{lead}$ using the measured belt speed) improves diverter timing at different speeds.

#### Infeed metering

Add a metering belt or gate to enforce a minimum gap, which prevents spacing warnings and raises effective throughput.

#### Reject and re-circulation

Add a reject lane for oversize, unreadable, or double-fed items, and a re-circulation conveyor.

#### Predictive maintenance

Use diverter cycle counts, extension and retraction times (measured from valve on to feedback), and motor current to detect wear, air leaks, or belt slip [Inference: thresholds depend on the equipment].

#### Remote monitoring

Publish state, counters, and alarms through Modbus TCP or OPC UA to a SCADA or MES system for production reporting.

---

### Common Pitfalls

- **Time-based tracking on a stop-start belt:** timers keep running while the belt is stopped, so items are misdirected after a restart. Use encoder-based tracking.
- **Encoder on a standard input:** at about 1 kHz, pulses are lost by a standard input filter. Use an HSC input.
- **Encoder direction reversed:** the unsigned difference wraps to a huge number, and every item appears stale. Confirm the count increases in the forward direction.
- **Signed arithmetic on position counts:** comparisons break at counter wrap. Use unsigned subtraction.
- **Ignoring actuator lead time:** firing when the item centre reaches the diverter centre-line misses the item. Fire early by the calculated lead.
- **Firing late items:** a stale-item check prevents a late push from misdirecting an item.
- **Classification before the item has fully passed:** latch the sensor flags while `S1` is blocked and decide at the trailing edge.
- **Spacing too small:** if the diverter cannot recover between items, items are missed. Meter the infeed and keep the minimum gap.
- **Sensors wired so that failure is invisible:** use light-operate wiring and NC-style bin sensors so failures become alarms.
- **Retaining the queues across power loss:** after a power cycle the item positions are unknown. Keep queues non-retentive and start idle.
- **Allowing reset to flush the queues while the belt still holds items:** require `S1` clear and make the operator clear the belt.
- **Treating the PLC as the E-stop:** emergency stop and guarding act through hardwired or certified safety circuits.
- **Writing outputs in multiple places:** the last write wins and creates hidden behavior. Assign each output once.

---

### Capstone Deliverables Checklist

- Requirements document with traceable requirement IDs
- Mechanical layout drawing with sensor and diverter positions
- Calculation sheet: speed, encoder scaling, trigger positions, lead compensation, spacing, throughput, cylinder force, with stated assumptions
- I/O list with addresses, contact types, wiring notes, and fail-safe rationale
- State diagram and state/output table
- Pneumatic and electrical schematics, including the hardwired E-stop and air-dump circuit
- Commented source code (Structured Text and/or ladder)
- Alarm philosophy table (trigger, latch, effect, reset)
- Calibration records (encoder scaling, lead time, diverter offsets)
- Test plan with recorded results, including mixed-item runs
- HMI screenshots showing normal, paused, warning, and fault conditions
- Short risk assessment describing what the design does and does not protect against

---

**Conclusion**

A conveyor sorting system turns sensor events into physical actions at a later position on the belt. The core idea is to track each item by encoder distance, store its centre position in a queue per diverter, and fire each diverter when the live count reaches the calculated trigger point minus the actuator lead. Surrounding that core are the practical elements that make a sorter dependable: fail-safe sensor wiring, diverter feedback supervision, jam and stall detection, bin-full pausing, clear alarm handling, and a defined restart path. The same pattern scales to more lanes, faster belts, barcode or vision classification, and VFD speed control, which makes it a strong capstone for demonstrating sequencing, high-speed counting, state-machine design, and verification skills.

**Related Topics**

- High-speed counter configuration and encoder interfacing (quadrature, index, hardware capture)
- Bit-shift register tracking in ladder logic
- FIFO and ring-buffer design patterns in PLC programming
- Pneumatic actuator selection, flow control, and valve sizing
- Variable frequency drive control through analog I/O and fieldbus
- Vision and barcode integration with PLCs over Ethernet
- Infeed metering and gap control
- Functional safety for conveyors (ISO 13849-1, IEC 62061, pull-cord E-stops)
- OPC UA and Modbus TCP production data reporting
- Predictive maintenance using cycle counts and actuator timing
- Retentive memory and power-up behavior in PLC programs
- Sequential Function Chart (SFC) implementation of belt control