## Start Stop Seal In Circuits


A **start/stop seal-in circuit** (also called a **three-wire control circuit**, **holding circuit**, or **latching circuit**) is the foundational memory circuit of relay logic. A momentary normally open (NO) **START** pushbutton energizes a relay or contactor coil. An auxiliary NO contact of that same coil, wired in parallel with START, then **seals in** (holds) the coil after START is released. A momentary normally closed (NC) **STOP** pushbutton in series with the coil breaks the circuit and drops the seal-in. The circuit remembers that the operator requested a run, using only a momentary input and the output's own contact. In PLC programming, the identical structure appears as a rung where the output bit is examined in parallel with the START input.

---

### 1. Why Seal-In Circuits Exist

A coil wired directly through a momentary pushbutton would energize only while the button is held. Industrial machines need the load to keep running after a brief command. A seal-in circuit provides:

| Function | Description |
| --- | --- |
| **Memory** | The circuit stores the "running" state using the coil's own auxiliary contact |
| **Momentary operation** | Operators use spring-return buttons, not maintained switches |
| **Low-voltage protection** | After a power loss or voltage dip drops the coil out, the load does not restart automatically when power returns |
| **Multiple control stations** | Several START buttons (parallel) and STOP buttons (series) can control one coil |
| **Protective interlocking** | Overloads, limit switches, and interlocks in series with the coil can break the seal at any time |

**Key Points**

- The seal-in contact must be an **auxiliary contact of the same coil** it holds. This is what turns the coil into its own memory element.
- STOP, overload, and interlock devices are wired as **NC contacts in series** with the coil so that any opening (including a broken wire) drops the circuit. This is fail-safe wiring.
- The three conductors that define a three-wire circuit are the three connections to the control station: the supply to STOP, the STOP/START junction, and the START/seal-in junction going to the coil.

---

### 2. Basic Circuit Anatomy

#### 2.1 Components

| Component | Contact Form | Position in Circuit | Role |
| --- | --- | --- | --- |
| **STOP pushbutton** | NC | In series, first in the rung | Opens the circuit and drops the seal-in |
| **START pushbutton** | NO | In parallel with the seal-in contact | Momentarily energizes the coil |
| **Seal-in contact (K1 aux, 13-14)** | NO | In parallel with START | Holds the coil energized after START is released |
| **Overload contact (OL, 95-96)** | NC | In series, near the coil | Opens on motor overload |
| **Coil (K1, A1-A2)** | Output | At the right, tied to the grounded rail | Operates the contactor main contacts and auxiliary contacts |
| **Run pilot light** | Output | Separate rung or parallel to the coil | Indicates that the circuit is sealed in |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, sans-serif" font-size="12">
<title>Start/Stop Seal-In Circuit (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Start/Stop Seal-In Circuit (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="50" y1="50" x2="50" y2="320" stroke-width="3" />
<line x1="730" y1="50" x2="730" y2="320" stroke-width="3" />
<line x1="50" y1="120" x2="130" y2="120" />
<line x1="130" y1="106" x2="130" y2="134" />
<line x1="150" y1="106" x2="150" y2="134" />
<line x1="124" y1="132" x2="156" y2="108" />
<line x1="150" y1="120" x2="240" y2="120" />
<line x1="210" y1="120" x2="210" y2="190" />
<line x1="210" y1="190" x2="260" y2="190" />
<line x1="260" y1="176" x2="260" y2="204" />
<line x1="280" y1="176" x2="280" y2="204" />
<line x1="280" y1="190" x2="360" y2="190" />
<line x1="360" y1="190" x2="360" y2="120" />
<line x1="240" y1="120" x2="260" y2="120" />
<line x1="260" y1="106" x2="260" y2="134" />
<line x1="280" y1="106" x2="280" y2="134" />
<line x1="280" y1="120" x2="420" y2="120" />
<line x1="420" y1="106" x2="420" y2="134" />
<line x1="440" y1="106" x2="440" y2="134" />
<line x1="414" y1="132" x2="446" y2="108" />
<line x1="440" y1="120" x2="660" y2="120" />
<circle cx="680" cy="120" r="20" />
<line x1="700" y1="120" x2="730" y2="120" />
<line x1="50" y1="270" x2="250" y2="270" />
<line x1="250" y1="256" x2="250" y2="284" />
<line x1="270" y1="256" x2="270" y2="284" />
<line x1="270" y1="270" x2="660" y2="270" />
<circle cx="680" cy="270" r="18" />
<line x1="667" y1="257" x2="693" y2="283" />
<line x1="693" y1="257" x2="667" y2="283" />
<line x1="698" y1="270" x2="730" y2="270" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="50" y="42">L1 (X1, fused)</text>
<text x="730" y="42">N (X2)</text>
<text x="140" y="92">S1 STOP (NC)</text>
<text x="270" y="92">S2 START (NO)</text>
<text x="430" y="92">F1 OL 95-96 (NC)</text>
<text x="680" y="124" font-weight="bold">K1</text>
<text x="680" y="158">K1 coil</text>
<text x="270" y="226">K1 13-14 (seal-in, NO)</text>
<text x="260" y="248">K1 aux (NO)</text>
<text x="680" y="304">H1 RUN</text>
<text x="390" y="345">Seal-in contact is wired in parallel with START. STOP and OL are in series with the coil.</text>
</g>
</svg>

---

### 3. Sequence of Operation

| Step | Event | Circuit Condition |
| --- | --- | --- |
| 1 | Power applied, no buttons pressed | STOP closed, START open, OL closed, K1 de-energized, seal-in open |
| 2 | Operator presses START | Current flows L1 → STOP → START → OL → K1 coil → N. K1 energizes |
| 3 | K1 operates | Main contacts close (motor runs). Aux 13-14 closes in parallel with START. Run lamp turns on |
| 4 | Operator releases START | Current continues through the closed K1 aux contact. K1 stays energized (**sealed in**) |
| 5 | Operator presses STOP | STOP opens and breaks the path. K1 de-energizes, the seal-in contact opens, main contacts open |
| 6 | Operator releases STOP | STOP recloses, but START is open and the seal-in is open, so K1 remains de-energized |
| 7 | Overload trips (alternative to step 5) | OL 95-96 opens, K1 drops out, and restart requires a reset and a new START |
| 8 | Power fails while running | K1 drops out. On power return the coil stays off until START is pressed (low-voltage protection) |

#### 3.1 State Table

| State | STOP | START | OL | K1 Aux (Seal-In) | K1 Coil | Motor |
| --- | --- | --- | --- | --- | --- | --- |
| Idle | Closed | Open | Closed | Open | Off | Stopped |
| START pressed | Closed | Closed | Closed | Open (transitions) | On | Running |
| Sealed, START released | Closed | Open | Closed | Closed | On | Running |
| STOP pressed | Open | Open | Closed | Closed, then opens | Off | Stopped |
| STOP released | Closed | Open | Closed | Open | Off | Stopped |
| Overload trip | Closed | Open | Open | Closed, then opens | Off | Stopped |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: START pressed (STOP and OL closed)
    Running --> Running: Seal-in contact holds coil
    Running --> Idle: STOP pressed
    Running --> Tripped: Overload opens
    Running --> Idle: Power loss (coil drops out)
    Tripped --> Idle: Overload reset and cooled
```

---

### 4. Boolean Representation

The seal-in circuit implements a **set-dominant-off, reset-dominant** latch. Using $S$ for START (pressed = 1), $R$ for the series stop chain (STOP and OL, healthy = 1), and $K$ for the coil state:

$$K = R \cdot (S + K)$$

Written with the stop chain expanded:

$$K = \overline{STOP_{pressed}} \cdot OL_{OK} \cdot (START + K)$$

- The term $(START + K)$ is the **OR** of the START button and the coil's own contact (the memory).
- The product with the stop chain is the **AND** that lets any stop condition override the latch.

Because the stop chain multiplies the entire expression, the circuit is **stop-dominant** (also called **reset-dominant**): if START and STOP are pressed simultaneously, the coil stays off.

#### 4.1 Truth Table (Next-State Behavior)

| STOP chain healthy ($R$) | START ($S$) | Previous $K$ | Next $K$ |
| --- | --- | --- | --- |
| 0 | X | X | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 (held) |
| 1 | 1 | 0 | 1 (set) |
| 1 | 1 | 1 | 1 |

---

### 5. Two-Wire vs Three-Wire Control

| Feature | Two-Wire Control | Three-Wire Control (Seal-In) |
| --- | --- | --- |
| **Operator device** | Maintained contact (selector switch, thermostat, float, pressure switch) | Momentary START and STOP pushbuttons |
| **Seal-in contact** | None | Required |
| **Restart after power loss** | **Automatic** if the maintained device is still closed | **No restart** until START is pressed |
| **Low-voltage protection** | No (low-voltage *release* only) | Yes |
| **Typical use** | Automatic control: thermostats, pumps on level switches, HVAC | Manual start of machinery: conveyors, saws, presses |
| **Hazard** | Unexpected restart | Lower, since a deliberate action is required |

**Key Points**

- **Low-voltage release** drops the load on power loss but allows automatic restart. **Low-voltage protection** drops the load on power loss and requires a deliberate restart.
- Use two-wire control only where automatic restart is acceptable and safe. Safety standards and codes can require that machines not restart unexpectedly after a power failure (see NFPA 79 and IEC 60204-1).

---

### 6. Design Rules and Best Practices

| Rule | Rationale |
| --- | --- |
| **STOP is NC and in series** | A broken wire or loose terminal in the STOP circuit stops the machine (fail-safe) |
| **START is NO and in parallel with the seal-in contact** | Any START station can start the circuit, and the seal-in holds it |
| **Overload contact is NC in series with the coil** | A trip removes coil power without relying on any other device |
| **Place switching devices on the hot side, coil on the grounded side** | A ground fault on the switching side cannot energize the coil and bypass STOP |
| **Use the contactor's own auxiliary contact** | The seal-in then confirms the contactor actually operated (unlike sealing with a separate relay) |
| **Keep STOP first in the rung** | Ensures it breaks the circuit for everything downstream |
| **Wire multiple STOP buttons in series, multiple START buttons in parallel** | Any stop wins, any start works |
| **Fuse the control circuit** | Protects the control wiring and the control transformer |
| **Suppress the coil** | RC snubber, varistor, or diode across the coil limits the inductive turn-off spike |
| **Use a E-stop outside the seal-in** | An emergency stop should be a latching mushroom button, wired with direct-opening NC contacts, and for safety functions placed in a dedicated safety circuit |

---

### 7. Circuit Variations

#### 7.1 Multiple Control Stations

Add START buttons in **parallel** and STOP buttons in **series**.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="Arial, sans-serif" font-size="12">
<title>Two-Station Start/Stop with Seal-In (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Two-Station Start/Stop with Seal-In (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="40" y1="50" x2="40" y2="340" stroke-width="3" />
<line x1="740" y1="50" x2="740" y2="340" stroke-width="3" />
<line x1="40" y1="130" x2="100" y2="130" />
<line x1="100" y1="116" x2="100" y2="144" />
<line x1="120" y1="116" x2="120" y2="144" />
<line x1="94" y1="142" x2="126" y2="118" />
<line x1="120" y1="130" x2="180" y2="130" />
<line x1="180" y1="116" x2="180" y2="144" />
<line x1="200" y1="116" x2="200" y2="144" />
<line x1="174" y1="142" x2="206" y2="118" />
<line x1="200" y1="130" x2="290" y2="130" />
<line x1="290" y1="130" x2="290" y2="130" />
<line x1="290" y1="130" x2="340" y2="130" />
<line x1="340" y1="116" x2="340" y2="144" />
<line x1="360" y1="116" x2="360" y2="144" />
<line x1="360" y1="130" x2="470" y2="130" />
<line x1="290" y1="130" x2="290" y2="200" />
<line x1="290" y1="200" x2="340" y2="200" />
<line x1="340" y1="186" x2="340" y2="214" />
<line x1="360" y1="186" x2="360" y2="214" />
<line x1="360" y1="200" x2="470" y2="200" />
<line x1="470" y1="200" x2="470" y2="130" />
<line x1="290" y1="200" x2="290" y2="270" />
<line x1="290" y1="270" x2="340" y2="270" />
<line x1="340" y1="256" x2="340" y2="284" />
<line x1="360" y1="256" x2="360" y2="284" />
<line x1="360" y1="270" x2="470" y2="270" />
<line x1="470" y1="270" x2="470" y2="200" />
<line x1="470" y1="130" x2="520" y2="130" />
<line x1="520" y1="116" x2="520" y2="144" />
<line x1="540" y1="116" x2="540" y2="144" />
<line x1="514" y1="142" x2="546" y2="118" />
<line x1="540" y1="130" x2="680" y2="130" />
<circle cx="700" cy="130" r="20" />
<line x1="720" y1="130" x2="740" y2="130" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="110" y="104">STOP A (NC)</text>
<text x="190" y="104">STOP B (NC)</text>
<text x="350" y="104">START A (NO)</text>
<text x="350" y="178">START B (NO)</text>
<text x="350" y="248">K1 13-14 (seal-in)</text>
<text x="530" y="104">OL (NC)</text>
<text x="700" y="134" font-weight="bold">K1</text>
<text x="390" y="320">STOP buttons in series (any one stops). START buttons and the seal-in contact in parallel.</text>
<text x="390" y="340">The junction after the STOP chain feeds all three parallel branches.</text>
</g>
</svg>

#### 7.2 Jog / Run Circuit

A **jog** function runs the motor only while the jog button is held. The jog button must **defeat the seal-in** so the circuit does not latch.

| Element | Wiring |
| --- | --- |
| **RUN (START) button** | NO, in parallel with the seal-in contact, as normal |
| **JOG button** | A double-contact pushbutton: NO contact in the coil path, plus an NC contact in series with the seal-in branch |
| **Effect** | Pressing JOG opens the seal-in path (NC) while closing the coil path (NO), so releasing JOG drops the coil |

Some designs use a **control relay (CR)** that is sealed in for RUN and not for JOG. The CR's contact feeds the main coil, and JOG bypasses the CR.

**Key Points**

- A common fault in jog circuits is a **race condition**: when JOG is released, the contactor can drop out slowly enough that the seal-in contact is still closed as the NC jog contact recloses, causing the motor to latch unexpectedly. A control relay arrangement avoids this [Inference: the severity depends on the relative speeds of the contactor and the pushbutton].

#### 7.3 Start/Stop with Run Lamp and Overload Lamp

| Rung | Function |
| --- | --- |
| Rung 1 | STOP, START, seal-in, OL, K1 coil |
| Rung 2 | K1 aux NO contact in series with the green or white RUN lamp |
| Rung 3 | OL aux NO contact (97-98) in series with the amber or red FAULT lamp |

#### 7.4 Start/Stop with Interlock (Reversing Starter)

Two seal-in circuits (forward and reverse) are cross-interlocked with NC auxiliary contacts.

```mermaid
flowchart LR
    L1["L1"] --> STOP["STOP (NC)"]
    STOP --> J{{"Junction"}}
    J --> FB["FWD (NO) || KF 13-14"]
    FB --> KR_NC["KR 21-22 (NC)"]
    KR_NC --> OL1["OL (NC)"]
    OL1 --> KF["KF coil"]
    J --> RB["REV (NO) || KR 13-14"]
    RB --> KF_NC["KF 21-22 (NC)"]
    KF_NC --> OL2["OL (NC)"]
    OL2 --> KR["KR coil"]
    KF --> N["N"]
    KR --> N
```

- Each coil's NC auxiliary contact is in series with the other coil, so the two contactors cannot be energized together.
- This is a **stop-before-reverse** arrangement. To change direction, the operator presses STOP and then the opposite START.
- A mechanical interlock between the contactors is normally added as well.

#### 7.5 Sequential Start (Permissive)

A second motor's coil is placed in series with an NO auxiliary contact of the first contactor, so the second motor can start only while the first is running.

| Element | Wiring |
| --- | --- |
| **Motor 2 START** | NO in parallel with K2 seal-in |
| **Permissive** | K1 aux NO in series with the K2 coil path |
| **Effect** | If K1 drops out, K2 also loses its permissive and stops |

#### 7.6 Start/Stop with a Timed Stop (Off-Delay Run-On)

An off-delay timer can hold a fan or cooling pump running for a preset time after the main motor stops. The timer coil is wired in parallel with the main coil.

#### 7.7 Hand-Off-Auto (HOA) with Seal-In

| HOA Position | Behavior |
| --- | --- |
| **HAND** | Local START/STOP seal-in controls the coil |
| **OFF** | Coil is disabled |
| **AUTO** | A maintained automatic contact (PLC output, level switch, thermostat) energizes the coil directly (two-wire behavior) |

**Key Points**

- Mixing two-wire (AUTO) and three-wire (HAND) behavior in one device means automatic restart is possible in AUTO. Evaluate the hazard.

---

### 8. Timing and Race Conditions

#### 8.1 Seal-In Contact Timing

When START is pressed, the coil begins to pull in. The auxiliary contact closes only after the armature moves. Two timing relationships matter:

| Condition | Result |
| --- | --- |
| **START held long enough** | The coil pulls in, the seal-in contact closes, and the circuit holds after release |
| **START released too early (very brief tap)** | If released before the seal-in contact closes, the coil may drop out without latching |

The pull-in time of a typical contactor is on the order of tens of milliseconds [Inference: varies widely by size and coil type]. A human button press normally lasts much longer, so the problem is rare in manual circuits. It matters for **PLC-driven** or electronically pulsed START signals, which can be very short.

#### 8.2 Short Pulse Starts

If a START signal comes from a PLC output or sensor and lasts only a few milliseconds, use a **pulse stretcher** (a one-shot or a minimum on-time) or ensure the pulse is longer than the contactor's pull-in time.

#### 8.3 Contact Bounce

Mechanical START and STOP contacts bounce briefly when they change state. In hardwired relay logic, the coil's inductance and the seal-in action absorb most bounce. In PLC logic, input filtering handles it.

#### 8.4 Brownouts and Chatter

A coil supplied with a marginal voltage can pull in, lose the seal-in contact as voltage dips, and drop out repeatedly (**chatter**). Check supply voltage during pull-in, which is the time of highest load on a control transformer.

---

### 9. Fail-Safe Design and Fault Analysis

| Fault | Effect in a Correctly Wired Circuit |
| --- | --- |
| **STOP wire breaks or terminal loosens** | The coil cannot energize or drops out. Machine stops. **Safe** |
| **OL contact opens** | The coil drops out. Machine stops. **Safe** |
| **START contact welds closed** | The coil remains energized. STOP still breaks the circuit. Machine stops on STOP, but restarts if STOP is released with START still shorted. **Unsafe**; inspect and replace |
| **Seal-in contact welds closed** | STOP still opens the circuit and drops the coil. After STOP is released, the welded contact would not re-energize without a supply path, because the stop chain feeds it. The fault is not self-evident [Inference: details depend on the exact wiring] |
| **Seal-in contact fails open** | The coil energizes while START is held and drops out on release. Machine will not stay running. **Annoying but safe** |
| **Ground fault on the switching (hot) side** | With coils on the grounded side, a ground fault on the hot side shorts to ground and opens the fuse. Coil is not energized. **Safe** |
| **Ground fault on the coil (neutral) side** | The coil's grounded end is already at ground, so the circuit is unaffected |
| **Loss of control voltage** | Coil drops out. Machine stops and does not restart until START is pressed |

**Key Points**

- Wiring switching devices **after** the coil on the grounded side is a classic mistake. A ground fault could then energize the coil with all switches open.
- **A seal-in circuit is not a safety circuit.** E-stops and safety interlocks that protect people must meet the applicable safety standards (for example ISO 13849-1 and IEC 60204-1) and generally use dedicated safety relays or safety PLCs with force-guided contacts.

---

### 10. PLC Implementation

#### 10.1 I/O Assignment

| Signal | Field Device | Contact Type | PLC Address (IEC) | Notes |
| --- | --- | --- | --- | --- |
| `Stop_PB` | STOP pushbutton | NC | `%I0.0` | TRUE = not pressed (healthy) |
| `Start_PB` | START pushbutton | NO | `%I0.1` | TRUE = pressed |
| `OL_OK` | Overload contact 95-96 | NC | `%I0.2` | TRUE = healthy |
| `K1_Fb` | Contactor aux 13-14 | NO | `%I0.3` | TRUE = contactor closed |
| `K1_Cmd` | Contactor coil | n/a | `%Q0.0` | Drives K1 coil |
| `PL_Run` | RUN pilot light | n/a | `%Q0.1` | Indicator |

#### 10.2 Ladder Logic

```text
| Stop_PB     Start_PB     OL_OK                                  K1_Cmd |
|---] [---+-----] [-----+----] [-------------------------------------( )--|
|         |             |                                                |
|         |   K1_Cmd    |                                                |
|         +-----] [-----+                                                |
|                                                                        |
| K1_Cmd                                                      PL_Run     |
|---] [-------------------------------------------------------( )--------|
```

All three field devices are examined with **XIC (examine-if-closed)**. The NC field contacts read TRUE when healthy, so they behave as "not stopped" conditions.

#### 10.3 Using Feedback as the Seal-In

Sealing on the **feedback input** instead of the command bit means the circuit holds only if the contactor actually closed.

```text
| Stop_PB     Start_PB     OL_OK                                  K1_Cmd |
|---] [---+-----] [-----+----] [-------------------------------------( )--|
|         |             |                                                |
|         |   K1_Fb     |                                                |
|         +-----] [-----+                                                |
```

[Inference] This arrangement can fail to latch if the contactor has a slow pull-in or if the feedback wiring is faulty, because the command drops before the feedback arrives. A short on-delay or a latched run request avoids this. Test on the actual hardware.

#### 10.4 Latch/Unlatch (OTL/OTU) Alternative

```text
| Start_PB     Stop_PB     OL_OK                           Run_Latch (L)  |
|---] [---------] [---------] [---------------------------------(L)-----|
|                                                                        |
| Stop_PB                                                   Run_Latch (U)|
|---]/[-----------------------------------------------------------(U)---|
|                                                                        |
| OL_OK                                                     Run_Latch (U)|
|---]/[-----------------------------------------------------------(U)---|
```

Latch/unlatch instructions are **retentive** on many platforms. After a PLC power cycle or mode change, the bit may come back TRUE and restart the machine. A seal-in rung using a normal coil (OTE) is **non-retentive** and returns to FALSE, which is generally safer [Inference: retentive behavior depends on the platform and memory configuration].

#### 10.5 Structured Text

```iecst
(* Start/Stop seal-in with overload, feedback supervision, and fault latch *)
VAR
    Stop_PB        : BOOL;   (* Field NC: TRUE = not pressed (healthy)  *)
    Start_PB       : BOOL;   (* Field NO: TRUE = pressed                *)
    OL_OK          : BOOL;   (* Field NC: TRUE = overload healthy       *)
    K1_Fb          : BOOL;   (* Field NO aux: TRUE = contactor closed   *)
    Fault_Reset_PB : BOOL;

    K1_Cmd         : BOOL;
    PL_Run         : BOOL;
    PL_Fault       : BOOL;

    Close_TON      : TON;
    Open_TON       : TON;
    Reset_Trig     : R_TRIG;
    Fail_To_Close  : BOOL;
    Fail_To_Open   : BOOL;
    Fault_Latched  : BOOL;
END_VAR

Reset_Trig(CLK := Fault_Reset_PB);

(* Core seal-in: stop chain AND (start OR own output) *)
K1_Cmd := Stop_PB AND OL_OK AND NOT Fault_Latched AND (Start_PB OR K1_Cmd);

(* Feedback supervision *)
Close_TON(IN := K1_Cmd AND NOT K1_Fb, PT := T#1s);
Open_TON(IN := NOT K1_Cmd AND K1_Fb,  PT := T#1s);
Fail_To_Close := Close_TON.Q;
Fail_To_Open  := Open_TON.Q;

IF Fail_To_Close OR Fail_To_Open THEN
    Fault_Latched := TRUE;
ELSIF Reset_Trig.Q AND NOT Fail_To_Close AND NOT Fail_To_Open THEN
    Fault_Latched := FALSE;
END_IF;

PL_Run   := K1_Fb;
PL_Fault := Fault_Latched OR NOT OL_OK;
```

[Inference] Because `K1_Cmd` is read in its own assignment, the seal-in uses the previous scan's value. This is the standard behavior, but evaluation order can vary between IEC 61131-3 runtimes, so test on the target platform.

#### 10.6 Set/Reset Function Block Alternative

IEC 61131-3 defines the **SR** (set-dominant) and **RS** (reset-dominant) bistable function blocks.

```iecst
VAR
    Run_RS : RS;   (* Reset-dominant bistable *)
END_VAR

Run_RS(SET := Start_PB, RESET1 := NOT Stop_PB OR NOT OL_OK);
K1_Cmd := Run_RS.Q1;
```

| Block | Dominant Input | Behavior if both inputs TRUE |
| --- | --- | --- |
| **RS** | Reset | Output FALSE (matches the stop-dominant seal-in) |
| **SR** | Set | Output TRUE |

Use **RS** to match the hardwired stop-dominant behavior.

#### 10.7 PLC Programming Guidelines

- Always keep the **stop conditions dominant** over the start condition.
- Wire stop and overload field devices as **NC** so a wire break reads FALSE and stops the machine.
- Use a **non-retentive** output coil for the seal-in so a power cycle does not restart the machine.
- Keep the **E-stop and guard-interlock circuit hardwired** or on a safety-rated controller. Do not rely on the seal-in rung to provide safety.
- Drive each output coil **once** in the program.
- Consider a **minimum start pulse** or one-shot if START comes from a signal that may be very short.
- Do not auto-restart after an overload trip. Require a deliberate reset and START.
- Add **start-count** and **run-hour** counters for maintenance.

---

### 11. Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Coil will not energize at all | STOP stuck open, overload tripped, no control power, open wire, blown control fuse | Measure voltage at the coil. Check each series device |
| Coil energizes while START is held, drops when released | Seal-in contact not closing, wrong auxiliary contact (NC used instead of NO), loose seal-in wire | Check the seal-in terminals and contact form (13-14 NO) |
| Coil will not drop out on STOP | STOP wired as NO, STOP bypassed by a jumper, welded STOP contact | Check STOP contact form and continuity |
| Machine restarts after power returns | Two-wire circuit or a maintained device in the START path, retentive latch in PLC | Verify the circuit type and PLC latch behavior |
| Circuit seals in without pressing START | START contact welded or shorted, wire short across START | Test START with the power off |
| Contactor chatters | Low coil voltage, loose terminal in the control circuit, undersized control transformer | Measure coil voltage during pull-in |
| Overload relay will not reset the circuit | Relay still hot, reset button not pressed, relay contact faulty | Wait for cooling and reset, then check the OL contacts |
| Fuse blows when START pressed | Shorted coil, short in control wiring, undersized fuse | Check the coil resistance and wiring insulation |
| Run lamp on but motor stopped | Lamp wired from the wrong point, seal-in contact closed but main contacts failed | Verify which contact drives the lamp and inspect the contactor |
| Motor runs but run lamp is off | Failed lamp, lamp circuit open, auxiliary contact not closing | Use push-to-test and check the lamp rung |

#### 11.1 Voltage Measurement Method

In a series circuit with the power on and the circuit not energized:

| Measurement | Interpretation |
| --- | --- |
| **Voltage across an open device** | Reads about full control voltage. This device is the open point |
| **Voltage across a closed device** | Reads near zero |
| **Voltage across the coil with START held** | Should read close to the coil's rated voltage. A low reading means a bad connection upstream |

**Key Points**

- Always follow lockout/tagout and applicable energized-work procedures before touching wiring.
- Use the half-split method: measure at the middle of the series chain to find which half contains the open device.

---

### 12. Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| STOP wired as NO | A wire break does not stop the machine | Use an NC STOP |
| Seal-in contact wired in series with START | The circuit can never start | Wire the seal-in in **parallel** with START |
| Seal-in taken from a different coil | The wrong coil holds the circuit | Use an auxiliary contact of the **same** coil |
| Overload contact omitted | No automatic motor protection in the control circuit | Add the NC OL contact in series |
| Switches on the neutral side of the coil | A ground fault can energize the coil | Switches on the hot side, coil on the grounded side |
| Using an NC auxiliary contact as the seal-in | Circuit fails to hold or behaves backwards | Use the NO contact (13-14) |
| Multiple START buttons wired in series | All must be pressed together | Wire START buttons in parallel |
| Multiple STOP buttons wired in parallel | All must be pressed to stop | Wire STOP buttons in series |
| Jog button without defeating the seal-in | Jog latches the motor | Use a double-contact jog button or a control relay |
| Treating a seal-in as an E-stop | Not a safety function | Use a certified safety circuit |

---

### 13. Standards Overview

| Standard | Relevance |
| --- | --- |
| **NFPA 79** | Electrical standard for industrial machinery: stop devices, restart prevention, control circuit grounding |
| **IEC 60204-1** | Electrical equipment of machines: start/stop functions, protection against unexpected restart |
| **IEC 60947-5-1** | Control circuit devices and switching elements, including pushbuttons and auxiliary contacts |
| **IEC 60947-4-1** | Contactors and motor starters |
| **NEMA ICS 2 / ICS 5** | Industrial control devices, starters, and pilot devices |
| **NEC / NFPA 70 Article 430** | Motor control circuits, including overload and control circuit protection |
| **ISO 13849-1 / IEC 62061** | Functional safety of machinery control systems |
| **IEC 61131-3** | PLC programming languages, including RS and SR bistable blocks |

Confirm current editions and local adoption before applying any standard to a design.

---

**Conclusion**

The start/stop seal-in circuit is the basic building block of relay logic and the origin of the PLC "latch" rung. A momentary NO START energizes the coil, the coil's own NO auxiliary contact in parallel with START holds it in, and NC STOP and overload contacts in series break it. This arrangement provides memory, momentary-button operation, stop-dominant behavior, and low-voltage protection that prevents automatic restart after power loss. Correct design follows a few rules: stops are NC and in series, starts are NO and in parallel, switching devices sit on the hot side with the coil on the grounded side, and the seal-in comes from an auxiliary contact of the same coil. The same logic translates directly to PLC ladder, structured text, and RS bistable blocks, where non-retentive outputs, NC field wiring for stops, and hardwired safety functions preserve the fail-safe intent. A seal-in circuit controls normal operation but is never a substitute for a certified emergency stop or safety circuit.

---

**Related Topics**

- Three-wire and two-wire motor control circuits
- Interlocking and mutual exclusion in relay logic
- Jog, inch, and reversing motor control circuits
- Latching relays, set/reset (SR/RS) logic, and retentive memory
- Motor starters and overload relays
- Pushbuttons, selector switches, and pilot lights
- Electromechanical relays and contactors
- Line diagrams and ladder wiring schematics
- Ladder logic fundamentals (XIC, XIO, OTE, OTL, OTU)
- Emergency stop circuits, safety relays, and restart prevention