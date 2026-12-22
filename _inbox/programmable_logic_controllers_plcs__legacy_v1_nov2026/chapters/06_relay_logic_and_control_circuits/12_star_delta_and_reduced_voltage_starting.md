## Star Delta and Reduced Voltage Starting


Reduced voltage starting is a family of motor-starting methods that apply less than full line voltage to an AC induction motor at start, then transition to full voltage once the motor has accelerated. The goal is to limit inrush current, reduce mechanical shock to the drive train, and lessen the voltage dip on the supply. Star-delta (wye-delta) starting is the most common electromechanical reduced-voltage method on three-phase squirrel-cage motors, and it is a classic application of relay logic, timers, and contactor interlocking that PLCs now commonly implement.

**Key Points**

- A squirrel-cage induction motor started across the line draws locked-rotor current commonly in the range of 5 to 8 times full-load current, though values vary by design letter and efficiency class.
- Starting torque varies with the square of the applied voltage, so every reduced-voltage method trades lower inrush for lower starting torque.
- Star-delta starting reduces line current and starting torque to about one third of their direct-on-line (DOL) values.
- Star-delta requires a motor with all six winding terminals accessible and a delta rating at the supply voltage.
- The star and delta contactors must never close together, because that shorts the supply lines. Hardware interlocks are required in addition to PLC logic.
- Open transition produces a brief current and torque transient at switchover. Closed transition and soft starters avoid or soften it.
- Reduced-voltage starting is unsuitable for loads that need high breakaway torque at start unless the torque margin is verified.

### Why Reduced Voltage Starting Is Used

When an induction motor is energized at full voltage with the rotor stationary, the rotor slip is 1 and the motor behaves like a short-circuited transformer. The resulting inrush causes several problems:

- **Supply voltage dip:** Large inrush through source and cable impedance lowers voltage for other equipment, which can trip contactors, reset drives, or cause light flicker.
- **Utility or generator limits:** Many supply authorities limit starting current or starting kVA. Generators and small transformers can stall or sag under heavy starting loads.
- **Thermal stress:** Repeated high-current starts heat the windings.
- **Mechanical stress:** Full starting torque can shock couplings, gearboxes, belts, and pipe systems (for example, pump water hammer).

The relationship between applied voltage and starting performance for a fixed motor, ignoring saturation effects, is:

$$I_{start} \propto V \qquad T_{start} \propto V^{2}$$

If the applied voltage is a fraction $k$ of rated voltage, then:

$$I_{start,k} = k \cdot I_{LR} \qquad T_{start,k} = k^{2} \cdot T_{LR}$$

where $I_{LR}$ and $T_{LR}$ are locked-rotor current and torque at full voltage. Note that this is the motor-side relationship. The line current seen by the supply depends on the starting method, as described later for autotransformer starters.

### Starting Method Overview

| Method | Voltage Applied at Start | Line Current at Start (% of DOL) | Starting Torque (% of DOL) | Relative Cost | Transition |
| --- | --- | --- | --- | --- | --- |
| Direct-on-line (DOL) | 100% | 100% | 100% | Lowest | None |
| Star-delta (open transition) | 57.7% of line voltage ($1/\sqrt{3}$) | About 33% | About 33% | Low | Open |
| Primary resistor | Adjustable, typically about 65-80% | About 65-80% | About 42-64% | Moderate | Usually closed |
| Primary reactor | Adjustable | About equal to tap voltage | About equal to tap voltage squared | Moderate | Usually closed |
| Autotransformer (compensator) | Taps commonly 50, 65, 80% | About $k^{2}$ (plus magnetizing) | About $k^{2}$ | Higher | Open or closed |
| Part-winding | Full voltage on partial winding | About 60-70% | About 45-50% | Low to moderate | Closed |
| Soft starter (SCR) | Ramped 0-100% | Adjustable (often 2 to 4 times full-load current) | Adjustable | Moderate to high | Smooth |
| VFD | Ramped voltage and frequency | Often at or below full-load current | Up to rated torque or more | Highest | Smooth |

[Inference] The percentage ranges for resistor, reactor, and part-winding starters are typical figures; actual values depend on the starter design, tap settings, and motor characteristics. Verify against manufacturer data.

### Star-Delta Starting

#### Principle of Operation

A three-phase motor has three stator windings (U1-U2, V1-V2, W1-W2). In a **delta** connection, each winding receives the full line-to-line voltage $V_L$. In a **star** (wye) connection, each winding receives the phase voltage:

$$V_{ph,star} = \frac{V_L}{\sqrt{3}}$$

The motor is started in star, so each winding sees 57.7% of line voltage. After acceleration, it is switched to delta for normal running. The motor must therefore be rated for delta operation at the supply voltage (for example, a 400 V/690 V motor on a 400 V supply, a nameplate often written "Δ 400 V / Y 690 V").

#### Current and Torque Reduction

In delta, line current is $\sqrt{3}$ times the winding (phase) current. In star, line current equals the winding current. With winding impedance $Z$ and line voltage $V_L$:

$$I_{L,\Delta} = \sqrt{3}\cdot\frac{V_L}{Z} \qquad I_{L,Y} = \frac{V_L/\sqrt{3}}{Z} = \frac{V_L}{\sqrt{3}\,Z}$$



$$\frac{I_{L,Y}}{I_{L,\Delta}} = \frac{1}{3}$$

Torque scales with the square of winding voltage, so:

$$\frac{T_{Y}}{T_{\Delta}} = \left(\frac{1}{\sqrt{3}}\right)^{2} = \frac{1}{3}$$

**Example**

A motor has a delta-connected DOL locked-rotor current of 6.5 times full-load current (FLC) at 400 V, and FLC of 30 A.

$$I_{LR,DOL} = 6.5 \times 30 = 195\ \text{A}$$



$$I_{LR,star} = \frac{195}{3} = 65\ \text{A}$$

**Output**

| Quantity | DOL | Star start |
| --- | --- | --- |
| Starting line current | 195 A | 65 A |
| Starting torque | 100% of locked-rotor torque | About 33% of locked-rotor torque |

If the connected load requires more than about 33% of the motor's locked-rotor torque at standstill (more precisely, if the load torque exceeds the star-connected motor torque at any speed during acceleration), the motor will not reach full speed in star and the changeover will produce a large current spike.

#### Star-Delta Power Circuit

The standard power circuit uses three contactors:

- **K1 (main):** Connects the supply to the motor terminals U1, V1, W1.
- **K2 (delta):** Connects the winding ends in delta (U1 to W2, V1 to U2, W1 to V2).
- **K3 (star):** Shorts the winding ends U2, V2, W2 together to form the star point.
- **F1:** Thermal or electronic overload relay, normally in the winding circuit when sized for $I_{FLC}/\sqrt{3}$ or in the line when sized for FLC (see Overload Protection).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="100%" role="img" aria-label="Star-delta starter power circuit (svg_diagram)">
<title>Star-Delta Starter Power Circuit (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Star-Delta Starter Power Circuit (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="60" y1="60" x2="300" y2="60" />
<line x1="100" y1="60" x2="100" y2="110" />
<line x1="180" y1="60" x2="180" y2="110" />
<line x1="260" y1="60" x2="260" y2="110" />
<rect x="70" y="110" width="220" height="40" rx="4" />
<line x1="100" y1="150" x2="100" y2="190" />
<line x1="180" y1="150" x2="180" y2="190" />
<line x1="260" y1="150" x2="260" y2="190" />
<rect x="70" y="190" width="220" height="36" rx="4" />
<line x1="100" y1="226" x2="100" y2="290" />
<line x1="180" y1="226" x2="180" y2="290" />
<line x1="260" y1="226" x2="260" y2="290" />
<circle cx="180" cy="340" r="50" />
<line x1="100" y1="290" x2="140" y2="316" />
<line x1="180" y1="290" x2="180" y2="290" />
<line x1="260" y1="290" x2="220" y2="316" />
<rect x="430" y="110" width="120" height="40" rx="4" />
<rect x="430" y="200" width="120" height="40" rx="4" />
<line x1="490" y1="150" x2="490" y2="200" />
<line x1="490" y1="240" x2="490" y2="290" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12" text-anchor="middle">
<text x="100" y="52">L1</text>
<text x="180" y="52">L2</text>
<text x="260" y="52">L3</text>
<text x="180" y="135">K1 main contactor</text>
<text x="180" y="213">F1 overload relay</text>
<text x="180" y="345">M 3~</text>
<text x="180" y="360" font-size="11">(U1 V1 W1 / U2 V2 W2)</text>
<text x="490" y="135">K3 star contactor</text>
<text x="490" y="225">K2 delta contactor</text>
<text x="490" y="95" font-size="11">Winding ends U2 V2 W2</text>
<text x="490" y="310" font-size="11">K3 closed: ends joined (star point)</text>
<text x="490" y="328" font-size="11">K2 closed: ends cross-connected (delta)</text>
<text x="490" y="350" font-size="11">K2 and K3 must never be closed together</text>
<text x="390" y="440" font-size="12">Simplified schematic. See the connection table for the exact terminal wiring.</text>
</g>
</svg>

#### Winding Connection Table

| Contactor | Closed During | Connects | Result |
| --- | --- | --- | --- |
| K1 | Start and run | Supply L1, L2, L3 to U1, V1, W1 | Supplies the motor |
| K3 | Start only | U2, V2, W2 together | Star (wye) connection |
| K2 | Run only | U1 to W2, V1 to U2, W1 to V2 | Delta connection |

If K2 and K3 close together, the delta contactor connects U1-W2 (and so on) while the star contactor shorts U2, V2, and W2 together, creating a phase-to-phase short circuit through the contactors. This is the reason for both mechanical and electrical interlocks.

#### Operating Sequence

```mermaid
flowchart TD
    A["Start command"] --> B["Energize K3 star contactor"]
    B --> C["Energize K1 main contactor"]
    C --> D["Motor accelerates in star; start timer T1 running"]
    D --> E{"T1 elapsed?"}
    E -- "No" --> D
    E -- "Yes" --> F["De-energize K3 star contactor"]
    F --> G["Open-transition gap timer T2"]
    G --> H{"T2 elapsed and K3 confirmed open?"}
    H -- "No" --> G
    H -- "Yes" --> I["Energize K2 delta contactor"]
    I --> J["Motor runs in delta"]
    J --> K{"Stop, overload, or fault?"}
    K -- "No" --> J
    K -- "Yes" --> L["De-energize K1 and K2"]
```

Closing K3 before K1 ensures the star point is formed before voltage is applied, so K3 closes with no current flowing (reducing contact wear). K1 breaks the supply when the motor stops.

### Relay Logic Implementation

In a hardwired relay circuit, the sequence uses a star-delta timer (a timing relay with one delayed contact and one instantaneous or short-delay contact) plus the interlocking NC auxiliary contacts of K2 and K3.

```text
Rung 1: Main contactor K1 (seal-in)
 L1 --[ STOP NC ]--[ OL NC ]--+--[ START NO ]--+--( K1 )-- L2
|                |
                              +--[ K1 NO aux ]-+

Rung 2: Star contactor K3
 L1 --[ K1 NO aux ]--[ T1 NC (timed-open) ]--[ K2 NC aux ]--( K3 )-- L2

Rung 3: Timer T1 (on-delay, runs while K1 energized)
 L1 --[ K1 NO aux ]----------------------------------------( T1 coil, 6-10 s )-- L2

Rung 4: Delta contactor K2
 L1 --[ K1 NO aux ]--[ T1 NO (timed-closed) ]--[ K3 NC aux ]--( K2 )-- L2
```

Behavior: after START, K1 seals in; T1 begins timing. While T1 is timing, its NC contact (which opens after the delay) keeps K3 energized. When T1 times out, the NC contact opens (K3 drops out) and the NO contact closes. Because K3 has dropped out, its NC auxiliary contact closes, which then permits K2 to energize. The K2 NC auxiliary contact in the K3 rung locks K3 out while K2 is energized.

**Important Note:** In practice a star-delta timing relay includes a short transition delay (commonly tens of milliseconds, adjustable) between K3 dropping out and K2 pulling in. The NC-auxiliary-contact interlocks alone give some separation, but a dedicated transition delay is the usual design practice. [Inference] Typical transition times of roughly 50 to 100 ms are widely used; confirm against the contactor manufacturer's data and the arc-extinction requirements.

### PLC Implementation

#### Ladder Logic

The PLC version typically uses an on-delay timer for the star period and a second on-delay timer for the open-transition gap, together with feedback from the auxiliary contacts of K2 and K3. Input addressing assumes stop and overload are wired normally closed so that TRUE means healthy.

```text
Rung 1: Run request (seal-in)
|  STOP_OK   OL_OK    PB_START                                     RUN_REQ
|--] [-------] [--+---] [-------------------------------------------( )--|
|                 |  RUN_REQ                                         |
|                 +---] [--------------------------------------------+

Rung 2: Star period timer (TON)
|  RUN_REQ ----------------------------[ TON  T_STAR  PT=8 s ]

Rung 3: Open-transition gap timer (TON, starts when star period ends)
|  T_STAR.Q ---------------------------[ TON  T_GAP   PT=100 ms ]

Rung 4: Star contactor output
|  RUN_REQ   T_STAR.Q   K2_FB_NC (delta open)                      Q_K3
|--] [---------]/[----------] [-------------------------------------( )--|

Rung 5: Delta contactor output
|  RUN_REQ   T_GAP.Q   K3_FB_NC (star open)   Q_K3                 Q_K2
|--] [---------] [--------] [------------------]/[-----------------( )--|

Rung 6: Main contactor output
|  RUN_REQ ----------------------------------------------------------( ) Q_K1
```

`K2_FB_NC` and `K3_FB_NC` are inputs from the NC auxiliary contacts of K2 and K3, and read TRUE when the respective contactor is open. Using these feedback signals ensures the delta contactor only closes after the star contactor is confirmed open (proving the contact opened, not merely that the PLC output dropped).

#### Structured Text

```iecst
(* Inputs (BOOL):
   STOP_OK, OL_OK       : NC-wired, TRUE = healthy
   PB_START             : NO start pushbutton
   K2_FB_NC, K3_FB_NC   : NC auxiliary contacts, TRUE = contactor open
   Outputs: Q_K1 (main), Q_K2 (delta), Q_K3 (star) *)

RUN_REQ := (PB_START OR RUN_REQ) AND STOP_OK AND OL_OK AND NOT FB_FAULT;

T_STAR(IN := RUN_REQ,   PT := T#8s);       (* TON: star period *)
T_GAP (IN := T_STAR.Q,  PT := T#100ms);    (* TON: open-transition gap *)

Q_K3 := RUN_REQ AND NOT T_STAR.Q AND K2_FB_NC;
Q_K2 := RUN_REQ AND T_GAP.Q AND K3_FB_NC AND NOT Q_K3;
Q_K1 := RUN_REQ;

(* Feedback fault: contactor commanded but not confirmed, or both closed *)
CMP_TMR(IN := (Q_K2 AND NOT K2_FB_CLOSED) OR (Q_K3 AND NOT K3_FB_CLOSED), PT := T#500ms);
FB_FAULT := CMP_TMR.Q OR (NOT K2_FB_NC AND NOT K3_FB_NC);
```

[Inference] The 8 s star period and 100 ms gap are illustrative. The star period should be set during commissioning so the motor reaches roughly 85-90% of full speed before changeover (commonly stated guidance). Gap time depends on contactor size and arc-extinction behavior.

The additional signals `K2_FB_CLOSED` and `K3_FB_CLOSED` represent auxiliary NO contacts (or an equivalent closed-state input) from each contactor, used to verify the contactor actually closed after being commanded. They are not shown in the sample I/O list above; add them to the I/O map if this fault monitoring is used.

**Important Note:** Scan timing, timer resolution, output update behavior, and retentive-memory defaults vary between PLC platforms. The software interlocks (`K2_FB_NC`, `K3_FB_NC`, `NOT Q_K3`) supplement, but do not replace, the hardwired NC interlocks between the K2 and K3 coil circuits and the mechanical interlock fitted between those two contactors.

#### Recommended Hardware Protections

| Layer | Implementation | Purpose |
| --- | --- | --- |
| Mechanical interlock | Interlock bar between K2 and K3 | Prevents simultaneous closure even with a welded contact or wiring error |
| Electrical interlock | K3 NC auxiliary in K2 coil circuit; K2 NC auxiliary in K3 coil circuit | Hardwired mutual exclusion independent of the PLC |
| Software interlock | Feedback-verified logic above | Diagnostics and sequencing |
| Overload relay | Thermal or electronic, see below | Protects the motor |
| Short-circuit protection | Motor-rated fuses or circuit breaker | Protects wiring and contactors |

### Changeover Behavior and Transients

At the moment K3 opens and before K2 closes, the motor is momentarily disconnected from the star connection and carries residual flux. If the motor has not accelerated sufficiently, the delta closing can occur with the residual voltage out of phase with the supply, which can produce a transient current peak that approaches or exceeds DOL inrush and a torque spike.

```mermaid
flowchart LR
    A["Star start: line current about 1/3 of DOL"] --> B["Speed rises toward 85-90% of rated"]
    B --> C["Star contactor opens: open-transition gap"]
    C --> D["Delta contactor closes: transient current peak"]
    D --> E["Run in delta: normal full-voltage operation"]
```

Factors that influence the transient magnitude:

- **Speed at changeover:** Switching too early (low speed) gives a large second peak. Switching later reduces it.
- **Load torque:** If the load slows the motor significantly during the open gap, the transient is larger.
- **Gap duration:** Longer gaps allow more speed decay and more flux decay, which can change the transient phase relationship.
- **Load inertia:** A high-inertia load maintains speed during the gap; a low-inertia, high-friction load decelerates.

[Inference] Closed-transition star-delta starters (which insert resistors across the transition) reduce this transient but add cost and complexity. Their availability and detailed behavior vary by manufacturer.

### Overload Protection in Star-Delta Circuits

Overload relay placement affects the required current setting:

| Placement | Current Seen | Relay Setting |
| --- | --- | --- |
| In the line (before K1 or in series with the supply) | Line current: FLC in run (delta) and about one third of DOL starting current in star | Set to motor FLC (nameplate current) |
| In the winding (in series with each winding, after the K1 contacts and inside the delta loop) | Winding current: $I_{FLC}/\sqrt{3}$ in run (delta) | Set to $I_{FLC}/\sqrt{3}$, approximately $0.58\times$ FLC |

$$I_{set,winding} = \frac{I_{FLC}}{\sqrt{3}} \approx 0.58\,I_{FLC}$$

**Example:** A motor with FLC of 30 A and an overload relay in the winding circuit needs a setting near $30/1.732 = 17.3$ A. A relay in the line is set to 30 A.

The winding placement offers better protection because it senses the actual winding current, but it requires access to all six motor leads at the starter and wiring that can be more complex. Check overload class (for example, Class 10 or 20) against the starting time, and note that long star periods may require a higher trip class to avoid nuisance trips. Set the overload per the manufacturer's instructions and applicable code.

### Selection and Application Criteria

**When star-delta is suitable:**

- Motors with six accessible terminals and a delta nameplate rating at the supply voltage.
- Light-start loads such as centrifugal pumps, fans (with caution for high-inertia fans), unloaded compressors, and machine tools.
- Applications that need inrush reduction at low cost.

**When star-delta is unsuitable or marginal:**

- Loads requiring high breakaway torque (loaded conveyors, crushers, positive displacement pumps started against pressure, loaded compressors, hoists).
- Applications that need frequent starts with precise acceleration control.
- Motors with only three accessible terminals.
- Very high-inertia loads that take a long time to accelerate in star. [Inference] These may overheat in star or reach delta before sufficient speed.
- Cases where the changeover transient is not acceptable to the supply or to the mechanical system.

**Torque-margin check:**

$$T_{motor,star}(\omega) > T_{load}(\omega) \quad \text{for all } \omega \text{ from 0 to the changeover speed}$$

Where the motor's star-connected speed-torque curve is about one third of the delta curve at each speed. The margin between motor and load torque is what accelerates the rotor.

### Other Reduced Voltage Methods

#### Primary Resistor Starting

Resistors in series with each stator phase drop voltage at start. As the motor accelerates and current falls, the voltage drop across the resistors decreases, so motor terminal voltage rises automatically. After a timed delay, a run contactor bypasses the resistors.

- **Advantages:** Smooth acceleration, closed transition (motor stays connected during bypass), simple.
- **Limitations:** Resistor heat dissipation, wasted energy at start, torque reduction is proportional to the voltage squared. Not suited to frequent starts unless resistors are rated for it.

#### Primary Reactor Starting

Reactors (inductors) replace resistors. They drop voltage with less power loss and a more favorable power factor characteristic than resistors, but they are larger and costlier.

#### Autotransformer (Compensator) Starting

An autotransformer supplies taps (commonly 50, 65, and 80% of line voltage). At a tap ratio $k$, the motor sees $kV$ and draws $k\cdot I_{LR}$ at the motor terminals, but the supply line current is reduced by the transformer ratio:

$$I_{line,start} \approx k^{2}\, I_{LR} \quad (\text{ignoring magnetizing current})$$



$$T_{start} = k^{2}\, T_{LR}$$

**Example:** At the 65% tap, starting torque is about $0.65^{2} = 42\%$ of DOL and line current is also about 42%, so the line current reduction is more favorable per unit torque than with a resistor starter, where line current equals motor current.

Autotransformer starters can be wired for closed transition (Korndörfer method) and require a timer and a minimum of two or three contactors (start, run, and an autotransformer common/star point), with appropriate interlocking.

#### Part-Winding Starting

A motor wound with two parallel windings (commonly two equal halves) is started by connecting only the first winding, then closing the second winding after a short delay. Starting current is typically around 60 to 70% of DOL and torque around 45 to 50%. It uses a motor with dual-wound design (commonly rated for dual voltage) and has limited speed range (for example, only two steps). Verify against the motor's nameplate and manufacturer data.

#### Soft Starters

A soft starter uses back-to-back thyristors (SCRs) in each phase to ramp the voltage applied to the motor.

- **Voltage ramp:** Initial voltage (torque) setting, ramp-up time, and optionally current limit.
- **Kick start:** Brief high-voltage pulse to overcome breakaway torque.
- **Soft stop:** Ramps voltage down so pumps stop without water hammer.
- **Bypass contactor:** Once full voltage is reached, an internal or external bypass contactor shorts across the SCRs, reducing heat in the starter.
- **Protection features:** Overload, phase loss, phase imbalance, stall, and thermal protection. [Inference] Available features vary widely across products.
- **PLC integration:** Typically a start/stop command, a "bypassed" or "at speed" status, and a fault output through discrete I/O, or fieldbus communications.

#### Variable Frequency Drives (VFDs)

A VFD controls both voltage and frequency, so the motor can produce rated torque at low speed with very low line current. It is the only method here offering continuous speed control. Even when only soft-start behavior is needed, a VFD gives full torque control but at higher cost and with harmonic and EMC considerations.

### Comparison Summary

| Criterion | Star-Delta | Autotransformer | Soft Starter | VFD |
| --- | --- | --- | --- | --- |
| Starting current reduction | About 1/3 of DOL | Adjustable by tap | Adjustable | Can be below FLC |
| Starting torque | About 1/3 of DOL | Adjustable by tap | Adjustable | Up to or above rated |
| Transition | Open (transient) | Open or closed | Smooth | Smooth |
| Motor requirement | Six leads, delta rating | Standard | Standard | Inverter-duty suitability recommended |
| Complexity | Moderate (3 contactors, timer) | Moderate to high | Low to moderate | Moderate to high |
| Speed control | No | No | No | Yes |
| Frequent starts | Limited | Limited by thermal rating | Limited by thermal rating | Good |

### Commissioning and Setup

1. **Verify motor nameplate:** Confirm delta rating at the supply voltage, FLC, and six-lead terminal arrangement.
2. **Lock out and verify wiring:** With the circuit isolated and verified de-energized, confirm terminal wiring (U1 to W2, V1 to U2, W1 to V2 in delta). Check that the star point shorts only U2, V2, W2.
3. **Verify interlocks:** Manually check the mechanical interlock between K2 and K3, and test continuity of the NC auxiliary contacts.
4. **Check rotation:** Confirm direction in a safe manner (for example, uncoupled or with a motor rotation tester). A wiring error that reverses phase sequence between star and delta can cause the motor to attempt to change direction at changeover, producing a severe transient.
5. **Set overload relay:** Based on placement (line or winding).
6. **Set the star period:** Start with a conservative estimate, then monitor motor speed and current. Adjust so changeover occurs when the current has dropped near its steady star value.
7. **Set the transition gap:** Use manufacturer's data and observe contactor behavior.
8. **Observe the transient:** Use a clamp meter or power analyzer with a capture function.
9. **Test fault responses:** Simulate overload trip, stop during star, stop during delta, loss of control power, and a feedback mismatch.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Motor hums but does not start in star | Load torque exceeds star torque; low supply voltage; single phase | Measure voltage and current on each phase; check load breakaway torque; reduce load if possible |
| Large current spike at changeover | Star period too short; motor not at speed; open-transition transient | Lengthen star time; observe speed; consider soft starter |
| Motor changes direction or buzzes at changeover | Winding connections swapped (star-delta phase sequence error) | Lock out and recheck terminal wiring, especially delta connection |
| Star contactor stays closed in run | Welded K3 contacts; coil stuck; timer fault | Check K3 NC feedback; inspect contacts; verify mechanical interlock |
| Short circuit when delta closes | K3 not open when K2 closed (interlock failure) | Immediately lock out; inspect interlocks and contacts |
| Overload trips during star | Star period too long; relay setting wrong | Check relay placement and setting; shorten star period |
| Nuisance trips at changeover | Transient peak exceeds instantaneous trip | Review protection settings and starting method |
| Timer never expires | Timer fault; RUN_REQ dropping out; control voltage low | Check coil voltage and timer power |
| Contactors chatter | Low control voltage; poor contact | Measure coil voltage during starting |
| Motor runs but delta never engages | K3 NC feedback stuck FALSE; K2 coil open | Check feedback inputs, coil wiring, and output module |

### Common Mistakes

- Using star-delta with a motor rated for star connection at the supply voltage (a motor with a 400 V/690 V nameplate must be supplied at 400 V for star-delta starting; the delta rating must match the line voltage).
- Applying star-delta to a loaded start where the star torque is too low.
- Omitting the mechanical interlock between star and delta contactors.
- Relying only on PLC logic for K2/K3 mutual exclusion.
- Setting the changeover too early, so the delta transient approaches DOL inrush.
- Mismatching overload relay setting to its placement (line vs. winding).
- Miswiring the delta connection, causing phase reversal at changeover.
- Ignoring the need for a gap between star opening and delta closing.
- Using star-delta where frequent starts exceed the contactor and motor thermal limits.
- Forgetting that K2 and K3 control-circuit feedback inputs should read healthy when wires break (fail-safe wiring).

### Safety Considerations

- **Lockout/tagout:** Before inspecting or working on the starter or motor terminals, isolate and lock out the supply and verify the absence of voltage. A PLC output, a stop button, or a software interlock is not an energy-isolating device.
- **Stored and induced energy:** Motors can generate voltage while coasting, and capacitors (for example, power factor correction capacitors, if fitted) can hold charge.
- **Arc flash and short-circuit hazard:** A simultaneous K2/K3 closure creates a phase-to-phase short circuit. Apply proper short-circuit protection and PPE per applicable standards (such as NFPA 70E).
- **Qualified persons:** Work on power circuits should be done only by qualified personnel under the applicable codes, standards, and regulations. This reference is educational and does not replace manufacturer instructions or local electrical code.

**Conclusion**

Reduced voltage starting limits inrush current and mechanical shock by lowering the voltage applied to a motor at start, at the cost of reduced starting torque. Star-delta starting is a low-cost, widely used approach that cuts starting current and torque to about one third of DOL values by starting the windings in star and running them in delta. Reliable implementation relies on correct six-lead wiring, a torque margin during star acceleration, a properly timed changeover, a short open-transition gap, and layered mutual-exclusion interlocking between the star and delta contactors (mechanical, electrical, and software). Where changeover transients, high breakaway torque, or speed control matter, soft starters, autotransformers, or VFDs are better choices.

**Related Topics**

- Direct-on-line (DOL) and reversing starters
- Interlocking and electrical lockouts
- Motor overload protection and trip classes
- Motor speed-torque characteristics and load torque curves
- Soft starter configuration and bypass operation
- Variable frequency drive fundamentals and PLC integration
- Autotransformer and Korndörfer closed-transition starters
- On-delay and off-delay timers in ladder logic
- Contactor selection (AC-3 and AC-4 utilization categories)
- Short-circuit coordination (Type 1 and Type 2) for motor starters
- Power quality, voltage dip, and supply limits for motor starting