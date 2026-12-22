## Traffic Light Controller

### Overview

A traffic light controller is a classic PLC capstone project. It combines sequential control, timer handling, state machines, operator inputs, fault handling, and safety interlocks in one small system. This reference builds a **fixed-time, two-phase intersection controller with pedestrian crossings** and shows how to extend it to vehicle-actuated operation.

**Learning objectives**

- Translate a written operating specification into a state model.
- Calculate yellow-change, all-red clearance, and pedestrian clearance intervals from first principles.
- Implement the controller in IEC 61131-3 Structured Text (ST) and equivalent ladder logic.
- Add defensive features: conflict detection, lamp feedback monitoring, a flash fallback mode, and a safe start-up sequence.
- Verify the design with a structured test plan.

> **Safety disclaimer:** This project is educational. A general-purpose PLC is not a certified traffic signal controller. Production intersections use controllers and an independent hardware conflict monitor built to the standards of the local authority (for example NEMA TS 2 or ATC-class controllers, together with national signal-timing manuals). Timing constants, pedestrian rules, and flash behavior vary by jurisdiction. Behavior may vary by PLC vendor, runtime, and scan configuration.

---

### Requirements Specification

| ID | Requirement |
| --- | --- |
| R1 | The intersection has two approaches: North-South (NS) and East-West (EW). |
| R2 | Each approach has a red, yellow, and green lamp. |
| R3 | Only one approach may show green or yellow at a time. |
| R4 | Fixed-time cycle: green 20 s, yellow 4 s, all-red clearance 2 s, for each phase. |
| R5 | Each phase has a pedestrian signal head (WALK / DON'T WALK) and a pushbutton. |
| R6 | A pedestrian request is latched and served with a WALK interval at the start of the next green of the matching phase. |
| R7 | Pedestrian clearance is shown as a flashing DON'T WALK, followed by solid DON'T WALK before the phase ends. |
| R8 | On power-up or after recovery from flash, the controller shows all-red for 6 s before starting the cycle. |
| R9 | A selector switch chooses AUTO or FLASH. A broken wire on the selector must also result in flash. |
| R10 | Flash mode: NS flashing yellow, EW flashing red, at 1 Hz. |
| R11 | Conflicting-signal or lamp-feedback faults force flash mode and latch until reset by a pushbutton. |
| R12 | Timing parameters must be clamped to safe minimums before use. |

---

### System Architecture

The intersection is modeled as two conflicting **phases** that never overlap. Each phase passes through green, yellow, and an all-red clearance interval before the other phase starts.

**Phase definitions**

- **Phase A:** NS vehicle green, with the pedestrian crossing that is walked parallel to NS traffic (called `PedNS` in this document).
- **Phase B:** EW vehicle green, with the pedestrian crossing that is walked parallel to EW traffic (called `PedEW`).

---

### Input and Output Assignment

#### Digital inputs

| Address | Symbol | Description | Notes |
| --- | --- | --- | --- |
| %IX0.0 | `ixAuto` | AUTO/FLASH selector (TRUE = AUTO) | Wired so a wire break reads FALSE, which causes flash |
| %IX0.1 | `ixReset` | Fault reset pushbutton | Normally open |
| %IX0.2 | `ixPedNS` | Pedestrian pushbutton, NS crossing | Normally open |
| %IX0.3 | `ixPedEW` | Pedestrian pushbutton, EW crossing | Normally open |
| %IX1.0 | `ixFbNS_G` | NS green lamp feedback | Voltage or current sense on the lamp circuit |
| %IX1.1 | `ixFbEW_G` | EW green lamp feedback | Voltage or current sense on the lamp circuit |

#### Digital outputs

| Address | Symbol | Description |
| --- | --- | --- |
| %QX0.0 | `qNS_R` | NS red |
| %QX0.1 | `qNS_Y` | NS yellow |
| %QX0.2 | `qNS_G` | NS green |
| %QX0.3 | `qEW_R` | EW red |
| %QX0.4 | `qEW_Y` | EW yellow |
| %QX0.5 | `qEW_G` | EW green |
| %QX0.6 | `qPedNS_Walk` | NS pedestrian WALK |
| %QX0.7 | `qPedNS_DW` | NS pedestrian DON'T WALK |
| %QX1.0 | `qPedEW_Walk` | EW pedestrian WALK |
| %QX1.1 | `qPedEW_DW` | EW pedestrian DON'T WALK |

**Key Points**

- Use fail-safe wiring for control inputs. A de-energized or broken-wire selector should drive the system toward the flash state, not toward a normal cycle.
- Lamp loads (especially LEDs) can be too small for some relay or triac output modules to switch reliably. Check the module's minimum load rating [Inference: behavior depends on the specific output module and lamp].
- Keep the pedestrian head in a defined state (solid DON'T WALK) whenever no WALK is being served.

---

### Timing Design

#### Yellow change interval

The yellow interval warns drivers that the right-of-way is ending. A widely used kinematic formula is:

$$Y = t + \frac{v}{2a + 2Gg}$$

where:

- $t$ is the driver perception-reaction time (commonly about 1.0 s)
- $v$ is the approach speed in m/s
- $a$ is the comfortable deceleration rate (commonly about 3.05 m/s²)
- $G$ is the grade as a decimal (0 for a flat approach)
- $g$ is gravitational acceleration, 9.81 m/s²

**Example (50 km/h approach, flat grade):**

$v = 50 / 3.6 = 13.89$ m/s

$$Y = 1.0 + \frac{13.89}{2(3.05) + 0} = 1.0 + 2.28 = 3.28 \text{ s}$$

Round up to **4 s** for the project.

#### All-red clearance interval

The all-red interval lets vehicles that entered on yellow clear the intersection:

$$R = \frac{w + L}{v}$$

where $w$ is the stop-line-to-far-side-conflict distance, $L$ is the design vehicle length, and $v$ is the approach speed.

**Example:** $w = 15$ m, $L = 6$ m, $v = 13.89$ m/s:

$$R = \frac{15 + 6}{13.89} = 1.51 \text{ s}$$

Round up to **2 s**.

#### Pedestrian clearance interval

The flashing DON'T WALK time must allow a pedestrian who left the curb at the end of WALK to reach the far side:

$$T_{PC} = \frac{W_{cross}}{v_p}$$

**Example:** $W_{cross} = 10$ m, $v_p = 1.2$ m/s:

$$T_{PC} = \frac{10}{1.2} = 8.33 \text{ s}$$

Round up to **10 s**. With a 6 s WALK interval, the pedestrian phase needs 16 s, which fits inside the 20 s green.

#### Cycle length

$$C = \sum_{i=1}^{2}\left(G_i + Y_i + R_i\right) = 2(20 + 4 + 2) = 52 \text{ s}$$

For vehicle-actuated or optimized timing, Webster's approximation for the optimum cycle is often used as a starting point:

$$C_o = \frac{1.5L + 5}{1 - Y_{flow}}$$

where $L$ is total lost time per cycle and $Y_{flow}$ is the sum of critical flow ratios. For example, $L = 10$ s and $Y_{flow} = 0.6$ give $C_o = 20 / 0.4 = 50$ s.

#### Timing summary

| Parameter | Constant | Value |
| --- | --- | --- |
| Green | `T_GREEN` | 20 s |
| Yellow | `T_YELLOW` | 4 s |
| All-red clearance | `T_ALLRED` | 2 s |
| Start-up all-red | `T_STARTUP` | 6 s |
| Pedestrian WALK | `T_WALK` | 6 s |
| Pedestrian clearance (flashing DON'T WALK) | `T_PEDCLR` | 10 s |
| Flash half-period | n/a | 500 ms |
| Lamp feedback filter | n/a | 1 s |

---

### State Machine Design

A **finite state machine (FSM)** is a model in which the controller occupies exactly one state at a time, and defined events (here, timer expiry or fault conditions) cause transitions between states. Each state has a fixed output pattern, which makes behavior predictable and easy to verify.

```mermaid
stateDiagram-v2
    [*] --> ST_INIT
    ST_INIT --> Normal: Power-up complete and AUTO and no fault

    state Normal {
        [*] --> ST_ALL_RED_START
        ST_ALL_RED_START --> ST_NS_GREEN: T_STARTUP elapsed
        ST_NS_GREEN --> ST_NS_YELLOW: T_GREEN elapsed
        ST_NS_YELLOW --> ST_ALL_RED_1: T_YELLOW elapsed
        ST_ALL_RED_1 --> ST_EW_GREEN: T_ALLRED elapsed
        ST_EW_GREEN --> ST_EW_YELLOW: T_GREEN elapsed
        ST_EW_YELLOW --> ST_ALL_RED_2: T_YELLOW elapsed
        ST_ALL_RED_2 --> ST_NS_GREEN: T_ALLRED elapsed
    }

    Normal --> ST_FLASH: Fault or selector not AUTO
    ST_FLASH --> Normal: Fault cleared and AUTO
```

#### State output table

| State | NS lamps | EW lamps | Pedestrian heads | Duration |
| --- | --- | --- | --- | --- |
| `ST_INIT` | Red | Red | DON'T WALK | 1 scan |
| `ST_ALL_RED_START` | Red | Red | DON'T WALK | 6 s |
| `ST_NS_GREEN` | Green | Red | NS: WALK, then flashing DON'T WALK if requested | 20 s |
| `ST_NS_YELLOW` | Yellow | Red | DON'T WALK | 4 s |
| `ST_ALL_RED_1` | Red | Red | DON'T WALK | 2 s |
| `ST_EW_GREEN` | Red | Green | EW: WALK, then flashing DON'T WALK if requested | 20 s |
| `ST_EW_YELLOW` | Red | Yellow | DON'T WALK | 4 s |
| `ST_ALL_RED_2` | Red | Red | DON'T WALK | 2 s |
| `ST_FLASH` | Flashing yellow | Flashing red | DON'T WALK (jurisdiction-dependent) | Until recovery |

---

### Timing Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 280" width="660" height="280" font-family="sans-serif">
<title>Fixed-Time Signal Cycle Timing (svg_diagram)</title>
<text x="330" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Fixed-Time Signal Cycle Timing (svg_diagram)</text>

<text x="100" y="63" text-anchor="end" font-size="11" fill="currentColor">NS Green</text>

<text x="100" y="93" text-anchor="end" font-size="11" fill="currentColor">NS Yellow</text>

<text x="100" y="123" text-anchor="end" font-size="11" fill="currentColor">NS Red</text>

<text x="100" y="163" text-anchor="end" font-size="11" fill="currentColor">EW Green</text>

<text x="100" y="193" text-anchor="end" font-size="11" fill="currentColor">EW Yellow</text>

<text x="100" y="223" text-anchor="end" font-size="11" fill="currentColor">EW Red</text>

<rect x="110" y="50" width="200" height="18" fill="#2e9e4f" />
<rect x="310" y="80" width="40" height="18" fill="#e6b800" />
<rect x="350" y="110" width="280" height="18" fill="#d33a3a" />
<rect x="370" y="150" width="200" height="18" fill="#2e9e4f" />
<rect x="570" y="180" width="40" height="18" fill="#e6b800" />
<rect x="110" y="210" width="260" height="18" fill="#d33a3a" />
<rect x="610" y="210" width="20" height="18" fill="#d33a3a" />
<line x1="110" y1="240" x2="630" y2="240" stroke="currentColor" stroke-width="1" />
<line x1="110" y1="236" x2="110" y2="244" stroke="currentColor" />
<line x1="310" y1="236" x2="310" y2="244" stroke="currentColor" />
<line x1="350" y1="236" x2="350" y2="244" stroke="currentColor" />
<line x1="370" y1="236" x2="370" y2="244" stroke="currentColor" />
<line x1="570" y1="236" x2="570" y2="244" stroke="currentColor" />
<line x1="610" y1="236" x2="610" y2="244" stroke="currentColor" />
<line x1="630" y1="236" x2="630" y2="244" stroke="currentColor" />

<text x="110" y="258" text-anchor="middle" font-size="10" fill="currentColor">0</text>

<text x="310" y="258" text-anchor="middle" font-size="10" fill="currentColor">20</text>

<text x="350" y="258" text-anchor="middle" font-size="10" fill="currentColor">24</text>

<text x="370" y="258" text-anchor="middle" font-size="10" fill="currentColor">26</text>

<text x="570" y="258" text-anchor="middle" font-size="10" fill="currentColor">46</text>

<text x="610" y="258" text-anchor="middle" font-size="10" fill="currentColor">50</text>

<text x="630" y="258" text-anchor="middle" font-size="10" fill="currentColor">52</text>

<text x="370" y="274" text-anchor="middle" font-size="10" fill="currentColor">Time within one 52 s cycle (seconds)</text>

</svg>

The diagram shows that NS and EW never display green or yellow at the same time. The 2 s overlap of red on both approaches (24 to 26 s and 50 to 52 s) is the all-red clearance interval.

---

### Structured Text Implementation

The following implementation uses IEC 61131-3 Structured Text. Syntax details (enumeration scoping, timer instance declaration, `AT` addressing) differ slightly between CODESYS, TIA Portal, Studio 5000, and OpenPLC [Inference: adjust per target runtime].

#### State enumeration

```pascal
TYPE E_TL_State :
(
    ST_INIT := 0,
    ST_FLASH,
    ST_ALL_RED_START,
    ST_NS_GREEN,
    ST_NS_YELLOW,
    ST_ALL_RED_1,
    ST_EW_GREEN,
    ST_EW_YELLOW,
    ST_ALL_RED_2
);
END_TYPE
```

#### Main program

The scan is ordered deliberately: transitions are evaluated first, then state-change detection, then the state timer, then pedestrian logic, then outputs. This keeps the state, its timer, and its outputs consistent within every scan and avoids one-scan glitches on state entry.

```pascal
PROGRAM PRG_TrafficLight
VAR CONSTANT
    T_GREEN     : TIME := T#20s;
    T_YELLOW    : TIME := T#4s;
    T_ALLRED    : TIME := T#2s;
    T_STARTUP   : TIME := T#6s;
    T_WALK      : TIME := T#6s;
    T_PEDCLR    : TIME := T#10s;
END_VAR

VAR
    (* Physical I/O *)
    ixAuto       AT %IX0.0 : BOOL;
    ixReset      AT %IX0.1 : BOOL;
    ixPedNS      AT %IX0.2 : BOOL;
    ixPedEW      AT %IX0.3 : BOOL;
    ixFbNS_G     AT %IX1.0 : BOOL;
    ixFbEW_G     AT %IX1.1 : BOOL;

    qNS_R        AT %QX0.0 : BOOL;
    qNS_Y        AT %QX0.1 : BOOL;
    qNS_G        AT %QX0.2 : BOOL;
    qEW_R        AT %QX0.3 : BOOL;
    qEW_Y        AT %QX0.4 : BOOL;
    qEW_G        AT %QX0.5 : BOOL;
    qPedNS_Walk  AT %QX0.6 : BOOL;
    qPedNS_DW    AT %QX0.7 : BOOL;
    qPedEW_Walk  AT %QX1.0 : BOOL;
    qPedEW_DW    AT %QX1.1 : BOOL;

    (* State machine *)
    eState       : E_TL_State := ST_INIT;
    ePrevState   : E_TL_State := ST_FLASH;  (* differs from eState so first scan registers as a state entry *)
    xNew         : BOOL;
    tPreset      : TIME;
    tStateTimer  : TON;

    (* Flash clock *)
    tFlashA      : TON;
    tFlashB      : TON;
    xBlink       : BOOL;

    (* Fault handling *)
    xConflict    : BOOL;
    tFbFilter    : TON;
    xFault       : BOOL;
    rtReset      : R_TRIG;
    xForceFlash  : BOOL;

    (* Pedestrian logic *)
    xPedLatchNS  : BOOL;
    xPedLatchEW  : BOOL;
    xPedActNS    : BOOL;
    xPedActEW    : BOOL;
    xWalkNS      : BOOL;
    xWalkEW      : BOOL;
    xFlashDWNS   : BOOL;
    xFlashDWEW   : BOOL;

    (* Internal output image *)
    xNS_R, xNS_Y, xNS_G : BOOL;
    xEW_R, xEW_Y, xEW_G : BOOL;
END_VAR

(* ---------- 1. Flash clock: two cross-coupled on-delay timers, about 1 Hz ---------- *)
tFlashA(IN := NOT tFlashB.Q, PT := T#500ms);
tFlashB(IN := tFlashA.Q,     PT := T#500ms);
xBlink := tFlashA.Q;

(* ---------- 2. Fault detection (uses previous scan's output image) ---------- *)
xConflict := ((xNS_G OR xNS_Y) AND (xEW_G OR xEW_Y))
             OR (xNS_G AND xNS_Y)
             OR (xEW_G AND xEW_Y);

tFbFilter(IN := (xNS_G <> ixFbNS_G) OR (xEW_G <> ixFbEW_G), PT := T#1s);

rtReset(CLK := ixReset);

IF xConflict OR tFbFilter.Q THEN
    xFault := TRUE;
ELSIF rtReset.Q THEN
    xFault := FALSE;   (* reset accepted only when no fault condition is active *)
END_IF

xForceFlash := xFault OR (NOT ixAuto);

(* ---------- 3. State transitions ---------- *)
IF xForceFlash THEN
    eState := ST_FLASH;
ELSE
    CASE eState OF
        ST_INIT:
            eState := ST_ALL_RED_START;

        ST_FLASH:
            eState := ST_ALL_RED_START;      (* controlled restart: always via start-up all-red *)

        ST_ALL_RED_START:
            IF tStateTimer.Q THEN eState := ST_NS_GREEN;  END_IF

        ST_NS_GREEN:
            IF tStateTimer.Q THEN eState := ST_NS_YELLOW; END_IF

        ST_NS_YELLOW:
            IF tStateTimer.Q THEN eState := ST_ALL_RED_1; END_IF

        ST_ALL_RED_1:
            IF tStateTimer.Q THEN eState := ST_EW_GREEN;  END_IF

        ST_EW_GREEN:
            IF tStateTimer.Q THEN eState := ST_EW_YELLOW; END_IF

        ST_EW_YELLOW:
            IF tStateTimer.Q THEN eState := ST_ALL_RED_2; END_IF

        ST_ALL_RED_2:
            IF tStateTimer.Q THEN eState := ST_NS_GREEN;  END_IF
    END_CASE
END_IF

(* ---------- 4. State-entry detection ---------- *)
IF eState <> ePrevState THEN
    xNew       := TRUE;
    ePrevState := eState;
ELSE
    xNew := FALSE;
END_IF

(* ---------- 5. Timer preset for the current state ---------- *)
CASE eState OF
    ST_NS_GREEN, ST_EW_GREEN:       tPreset := T_GREEN;
    ST_NS_YELLOW, ST_EW_YELLOW:     tPreset := T_YELLOW;
    ST_ALL_RED_1, ST_ALL_RED_2:     tPreset := T_ALLRED;
    ELSE                            tPreset := T_STARTUP;
END_CASE

(* ---------- 6. State timer (reset on every state entry) ---------- *)
tStateTimer(IN := NOT xNew, PT := tPreset);

(* ---------- 7. Pedestrian request latching and service ---------- *)
IF ixPedNS THEN xPedLatchNS := TRUE; END_IF
IF ixPedEW THEN xPedLatchEW := TRUE; END_IF

IF eState = ST_FLASH THEN         (* discard stale requests during flash *)
    xPedLatchNS := FALSE;
    xPedLatchEW := FALSE;
END_IF

(* NS crossing: served at the start of NS green *)
IF eState = ST_NS_GREEN THEN
    IF xNew AND xPedLatchNS THEN
        xPedActNS   := TRUE;
        xPedLatchNS := FALSE;
    END_IF
ELSE
    xPedActNS := FALSE;
END_IF

(* EW crossing: served at the start of EW green *)
IF eState = ST_EW_GREEN THEN
    IF xNew AND xPedLatchEW THEN
        xPedActEW   := TRUE;
        xPedLatchEW := FALSE;
    END_IF
ELSE
    xPedActEW := FALSE;
END_IF

xWalkNS    := xPedActNS AND (tStateTimer.ET < T_WALK);
xFlashDWNS := xPedActNS AND (tStateTimer.ET >= T_WALK)
                        AND (tStateTimer.ET < (T_WALK + T_PEDCLR));

xWalkEW    := xPedActEW AND (tStateTimer.ET < T_WALK);
xFlashDWEW := xPedActEW AND (tStateTimer.ET >= T_WALK)
                        AND (tStateTimer.ET < (T_WALK + T_PEDCLR));

(* ---------- 8. Output image: default everything OFF (fail-safe), then set per state ---------- *)
xNS_R := FALSE; xNS_Y := FALSE; xNS_G := FALSE;
xEW_R := FALSE; xEW_Y := FALSE; xEW_G := FALSE;

CASE eState OF
    ST_NS_GREEN:   xNS_G := TRUE;   xEW_R := TRUE;
    ST_NS_YELLOW:  xNS_Y := TRUE;   xEW_R := TRUE;
    ST_EW_GREEN:   xEW_G := TRUE;   xNS_R := TRUE;
    ST_EW_YELLOW:  xEW_Y := TRUE;   xNS_R := TRUE;
    ST_FLASH:      xNS_Y := xBlink; xEW_R := xBlink;
    ELSE           (* ST_INIT, ST_ALL_RED_START, ST_ALL_RED_1, ST_ALL_RED_2 *)
                   xNS_R := TRUE;   xEW_R := TRUE;
END_CASE

(* ---------- 9. Map to physical outputs ---------- *)
qNS_R := xNS_R;  qNS_Y := xNS_Y;  qNS_G := xNS_G;
qEW_R := xEW_R;  qEW_Y := xEW_Y;  qEW_G := xEW_G;

qPedNS_Walk := xWalkNS;
qPedNS_DW   := (NOT xWalkNS) AND ((NOT xFlashDWNS) OR xBlink);

qPedEW_Walk := xWalkEW;
qPedEW_DW   := (NOT xWalkEW) AND ((NOT xFlashDWEW) OR xBlink);
END_PROGRAM
```

#### Design notes on the code

- **Default-off output image:** every scan begins by clearing all lamp bits and then setting only those required by the current state. A missing `CASE` branch therefore results in dark lamps instead of a stale (and possibly conflicting) pattern. The `ELSE` branch defaults to all-red.
- **Single shared timer:** only one state is ever active, so one `TON` instance with a state-dependent preset is enough. Resetting it through `NOT xNew` guarantees every state starts at 0 s.
- **Conflict check on previous outputs:** the check at the top of the scan inspects the output image from the previous scan. If a logic error (or a corrupted state variable) produced conflicting lamps, the controller forces flash before the new outputs are written to the physical module.
- **Reset acceptance:** the `ELSIF rtReset.Q` branch only runs when neither fault condition is active in that scan, so holding reset cannot mask a persistent fault.
- **Restart path:** `ST_FLASH` always exits through `ST_ALL_RED_START`, so drivers see red on both approaches before normal cycling resumes.
- **Pedestrian timing constraint:** `T_WALK + T_PEDCLR` (16 s) must be less than or equal to `T_GREEN` (20 s). Add a configuration check if these values are adjustable.

#### Parameter clamping (Requirement R12)

When timing values are editable from an HMI, apply safe lower bounds before use:

```pascal
VAR
    tYellowSet  : TIME := T#4s;   (* HMI-adjustable *)
    tAllRedSet  : TIME := T#2s;   (* HMI-adjustable *)
    tGreenSet   : TIME := T#20s;  (* HMI-adjustable *)
    tYellowEff  : TIME;
    tAllRedEff  : TIME;
    tGreenEff   : TIME;
END_VAR

tYellowEff := MAX(tYellowSet, T#3s);
tAllRedEff := MAX(tAllRedSet, T#1s);
tGreenEff  := MAX(tGreenSet, T_WALK + T_PEDCLR);  (* green must fit the pedestrian sequence *)
```

The minimum values above are illustrative. Use the minimums that your local standard and your own calculations require.

---

### Ladder Logic Implementation

A step-flag (sequencer) approach maps the same cycle to ladder logic. Steps are defined as:

- `S1` = NS green
- `S2` = NS yellow
- `S3` = all-red A
- `S4` = EW green
- `S5` = EW yellow
- `S6` = all-red B

Timers `T1` to `T6` are on-delay timers enabled by their step flags.

#### Boolean equations for each rung

```text
RUN_OK  := AUTO AND NOT FAULT
START   := R_TRIG(RUN_OK)                           (* one-shot on entering normal operation *)

S1 := RUN_OK AND (T6.DN OR START OR S1) AND NOT T1.DN AND NOT S2
S2 := RUN_OK AND (T1.DN OR S2)          AND NOT T2.DN AND NOT S3
S3 := RUN_OK AND (T2.DN OR S3)          AND NOT T3.DN AND NOT S4
S4 := RUN_OK AND (T3.DN OR S4)          AND NOT T4.DN AND NOT S5
S5 := RUN_OK AND (T4.DN OR S5)          AND NOT T5.DN AND NOT S6
S6 := RUN_OK AND (T5.DN OR S6)          AND NOT T6.DN AND NOT S1

T1 : TON  IN := S1   PT := 20 s
T2 : TON  IN := S2   PT :=  4 s
T3 : TON  IN := S3   PT :=  2 s
T4 : TON  IN := S4   PT := 20 s
T5 : TON  IN := S5   PT :=  4 s
T6 : TON  IN := S6   PT :=  2 s
```

#### Output rungs

```text
NS_G := S1                      EW_G := S4
NS_Y := S2                      EW_Y := S5
NS_R := S3 OR S4 OR S5 OR S6    EW_R := S6 OR S1 OR S2 OR S3
```

#### Example rung in ladder notation (Step S1)

```text
|--[ RUN_OK ]--+--[ T6.DN ]-----+--[/ T1.DN ]--[/ S2 ]--( S1 )--|
                +--[ START ]-----+
                +--[ S1 ]--------+
```

**Key Points**

- Ladder sequencers depend on **rung scan order**. If a step rung is evaluated before the timer that sets its trigger, the trigger may be one scan late or may overlap with the previous step. Solving this with unlatch-on-next-step terms (as in the `NOT S2` condition above) or by using numbered-step compare instructions avoids dual-step conditions.
- The numbered-state approach used in the Structured Text version is easier to verify because exactly one state value exists at any time, so two steps cannot be active simultaneously.
- Ladder output rungs for red lamps should include a **default-red** term so that if no step is active the approach shows red, not dark.

---

### Fault Handling and Safety Features

| Feature | Mechanism | Response |
| --- | --- | --- |
| Conflicting outputs | Logic check on the output image (green or yellow on both approaches) | Latched fault, flash mode |
| Lamp feedback mismatch | Compare commanded vs. sensed green, filtered by 1 s | Latched fault, flash mode |
| Selector wire break | Fail-safe wiring so loss of signal reads FALSE | Flash mode |
| Power-up or restart | Mandatory 6 s all-red | Drivers see a defined state before cycling |
| Invalid parameters | `MAX` clamping of yellow, all-red, green | Safe minimums used |
| Watchdog | PLC CPU watchdog timer, plus external watchdog relay if required | Outputs de-energize or flash on CPU failure |
| Independent monitor | Hardware conflict monitor wired in parallel with the signal outputs | Overrides the PLC and forces flash |

**Key Points**

- Software conflict detection protects against logic errors but cannot protect against a failed output module, welded relay, or CPU failure. Those require an **independent hardware conflict monitor** or equivalent safety device.
- Dropping to flash is the standard "safe state" for signal controllers. The exact flash pattern and the pedestrian-head behavior during flash are jurisdiction-specific.
- A restart from flash must never jump straight to green. Always pass through an all-red interval.

---

### Example

**Scenario:** The controller starts in AUTO. A pedestrian presses the NS crossing button 3 s after the NS green begins, and another pedestrian presses it during the following all-red interval.

**Walk-through**

1. Power-up: `ST_INIT` moves immediately to `ST_ALL_RED_START`. Both approaches show red for 6 s.
2. `ST_NS_GREEN` begins. No request is latched at the entry scan, so `xPedActNS` stays FALSE and the head shows solid DON'T WALK.
3. At 3 s the button is pressed. `xPedLatchNS` is set, but WALK is not given because the green has already started. The request waits for the next NS green.
4. The cycle continues through yellow, all-red, EW green, EW yellow, and all-red.
5. On the next entry to `ST_NS_GREEN`, `xNew` and `xPedLatchNS` are both TRUE. `xPedActNS` is set and the latch is cleared.
6. WALK shows for 6 s, then DON'T WALK flashes for 10 s, then solid DON'T WALK for the final 4 s of green.

**Output (expected state trace, first cycle, no faults)**

| Elapsed time | State | NS | EW | NS pedestrian head |
| --- | --- | --- | --- | --- |
| 0 s | `ST_ALL_RED_START` | Red | Red | DON'T WALK |
| 6 s | `ST_NS_GREEN` | Green | Red | DON'T WALK (WALK if latched at entry) |
| 26 s | `ST_NS_YELLOW` | Yellow | Red | DON'T WALK |
| 30 s | `ST_ALL_RED_1` | Red | Red | DON'T WALK |
| 32 s | `ST_EW_GREEN` | Red | Green | DON'T WALK |
| 52 s | `ST_EW_YELLOW` | Red | Yellow | DON'T WALK |
| 56 s | `ST_ALL_RED_2` | Red | Red | DON'T WALK |
| 58 s | `ST_NS_GREEN` | Green | Red | WALK for 6 s, flashing DON'T WALK for 10 s if requested |

The steady-state cycle repeats every 52 s (the NS green starts at 6 s and again at 58 s).

---

### Extension: Vehicle-Actuated Control

Fixed-time control wastes green time when an approach is empty. A **vehicle-actuated** controller uses presence detectors (inductive loops, radar, or video) and three timing parameters per phase:

- **Minimum green:** the shortest green shown once a phase starts.
- **Gap time:** how long the detector may be vacant before the phase is allowed to end ("gap-out").
- **Maximum green:** the upper limit on green when demand continues ("max-out").

```pascal
VAR CONSTANT
    T_MIN_GREEN : TIME := T#10s;
    T_MAX_GREEN : TIME := T#40s;
    T_GAP       : TIME := T#3s;
END_VAR
VAR
    ixDetNS  : BOOL;   (* vehicle presence, NS approach *)
    ixDetEW  : BOOL;   (* vehicle presence, EW approach *)
    tGapNS   : TON;
    tGapEW   : TON;
END_VAR

(* The gap timer runs only while the detector is vacant; any vehicle resets it *)
tGapNS(IN := NOT ixDetNS, PT := T_GAP);
tGapEW(IN := NOT ixDetEW, PT := T_GAP);

(* In the preset section, use T_MAX_GREEN as the green preset so tStateTimer.Q means "max-out" *)

(* Replacement transition for ST_NS_GREEN *)
ST_NS_GREEN:
    IF tStateTimer.Q                                          (* max green reached *)
       OR ( (tStateTimer.ET >= T_MIN_GREEN)
            AND tGapNS.Q                                      (* approach has gapped out *)
            AND ixDetEW ) THEN                                (* and a conflicting call is waiting *)
        eState := ST_NS_YELLOW;
    END_IF
```

When extending to actuated control, confirm that minimum green is at least `T_WALK + T_PEDCLR` whenever a pedestrian request is being served, otherwise the pedestrian clearance interval would be cut short. A variant that rests in green on the main road when there is no demand is also common. Detector fault handling (stuck-on or stuck-off) should fall back to fixed-time behavior.

---

### Testing and Commissioning

#### Recommended development workflow

1. Write the requirements and calculate the intervals before touching the PLC.
2. Implement the program in a simulator or software PLC (for example, the vendor's simulator, CODESYS Control Win, or OpenPLC).
3. Build a simple input/output test panel or HMI with lamp indicators.
4. Run the test plan below, recording results.
5. Only then connect real lamps or a lamp-simulation board, repeating the tests with real I/O.

#### Test plan

| Test | Procedure | Expected result |
| --- | --- | --- |
| T1 Power-up | Cycle power with AUTO selected | 6 s all-red, then NS green |
| T2 Cycle timing | Measure each state with a trace or stopwatch | Matches the timing summary table within scan tolerance |
| T3 Exclusivity | Monitor NS and EW green/yellow over several cycles | Never active at the same time |
| T4 Pedestrian request | Press NS button during EW green | WALK at next NS green start, 6 s |
| T5 Late request | Press NS button 1 s after NS green starts | No WALK in this cycle; WALK in the next |
| T6 Selector to FLASH | Move the switch to FLASH mid-cycle | Immediate flash pattern |
| T7 Selector back to AUTO | Return the switch to AUTO | 6 s all-red, then NS green |
| T8 Selector wire break | Disconnect the selector input | Flash mode |
| T9 Forced conflict | Force an EW yellow bit TRUE during NS green (simulator only) | Fault latched, flash mode |
| T10 Feedback mismatch | Disconnect green feedback while green is commanded | Fault after about 1 s, flash mode |
| T11 Fault reset | Clear the cause, press reset | Fault cleared, restart through all-red |
| T12 Persistent fault | Press reset with the fault still present | Fault remains latched |
| T13 Parameter limits | Enter a yellow time below the minimum from the HMI | Clamped to the safe minimum |

**Key Points**

- Use the PLC's trace or data-logging function to verify transition timing, because stopwatch timing is imprecise at the 100 ms level.
- Forcing outputs is acceptable on a simulator. Never force outputs on live signal hardware without a controlled procedure.
- Scan time is typically small compared with the 500 ms flash half-period and the interval timers, but behavior varies by CPU and task configuration [Inference].

---

### Common Pitfalls

- **Missing all-red interval:** going directly from one approach's yellow to the other's green removes the clearance safeguard.
- **Timers not resetting between states:** reusing one timer without a reset on state entry produces shortened intervals.
- **Non-fail-safe default outputs:** leaving lamp bits unassigned in some states causes dark or stale signals.
- **Pedestrian sequence longer than green:** WALK + clearance exceeding the green time cuts the sequence off when the phase ends.
- **Retentive state memory:** if the state variable is retained across power cycles, the controller may resume in a green state. Always restart through all-red.
- **Relying only on software conflict checks:** software cannot detect a failed output stage. An independent hardware monitor is required in real installations.
- **Hard-coded timing values:** scattering time literals through the program makes validation and later changes error-prone. Use named constants or validated parameters.

---

### Capstone Deliverables Checklist

- Requirements document with traceable requirement IDs
- Timing calculations with stated assumptions (speed, grade, crossing width, walking speed)
- State diagram and state/output table
- I/O list with addresses and wiring notes
- Commented source code (Structured Text and/or ladder)
- Test plan with recorded results
- HMI or indicator panel screenshots showing normal, pedestrian, and fault operation
- Short written risk assessment describing what the design does and does not protect against

---

**Conclusion**

A traffic light controller reduces to a small set of reliable ideas: a state machine with exactly one active state, timer-driven transitions, default-safe outputs, and a defined restart path. The timing intervals come from simple kinematic calculations, and the safety features (flash fallback, conflict detection, feedback monitoring, parameter clamping) show how to build defensive behavior into PLC code. The project also scales naturally from fixed-time operation to detector-based actuation, which makes it a strong capstone for demonstrating sequencing, timing, I/O handling, and verification skills.

**Related Topics**

- IEC 61131-3 Sequential Function Chart (SFC) implementation of the same sequence
- Finite state machine design patterns in PLC programming
- Timer and counter instruction behavior across PLC platforms (TON, TOF, TP, RTO)
- Vehicle-actuated and adaptive signal control strategies
- Signal coordination between adjacent intersections (offsets and green waves)
- Emergency vehicle preemption and railroad preemption
- Functional safety concepts (IEC 61508, SIL levels) and independent conflict monitors
- HMI and SCADA design for signal monitoring
- Modbus TCP and OPC UA telemetry for remote status reporting
- Simulation and digital-twin testing for PLC programs
- Retentive memory and start-up behavior in PLC programs