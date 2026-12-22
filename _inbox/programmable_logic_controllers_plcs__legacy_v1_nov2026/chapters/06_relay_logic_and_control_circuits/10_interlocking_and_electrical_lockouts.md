## Interlocking and Electrical Lockouts

Interlocking is a control technique in which the state of one device, contact, or condition permits or prevents the operation of another. An electrical lockout is a condition, usually latched, that keeps equipment from operating until a defined cause is cleared and a deliberate reset is made. "Lockout" is also used for lockout/tagout (LOTO), the procedure that physically isolates hazardous energy so people can work safely. This reference covers both meanings, because PLC technicians and programmers must understand how they differ and how they interact.

**Key Points**

- An interlock enforces a dependency: device A may operate only if device B is (or is not) in a specified state.
- Interlocks exist for three reasons: personnel safety, equipment protection, and process or sequence integrity.
- A robust design layers interlocks: hardwired electrical, mechanical where applicable, and PLC software. Software alone should never be the only protection against a hazardous or destructive condition.
- A lockout, in the control sense, is a latched state requiring a manual reset. A lockout/tagout is a physical energy-isolation procedure. Neither replaces the other.
- Control-circuit devices (stop buttons, selector switches, PLC outputs) are not energy-isolating devices for LOTO purposes.
- Safety-rated functions (guard interlocks, emergency stops) require safety-rated components and architectures, not standard PLC logic.

### Terminology

| Term | Meaning | Typical Example |
| --- | --- | --- |
| Interlock | A condition that must be satisfied to allow (or must be absent to allow) an action | Reverse contactor cannot energize while forward contactor is energized |
| Permissive | A condition that must be true before a start is allowed; it is not required once running | Lube oil pressure OK before starting a compressor |
| Run interlock | A condition that must stay true while running; loss causes a stop or trip | Downstream conveyor must remain running |
| Trip | An automatic shutdown triggered by an abnormal condition | Motor overload trip |
| Lockout (control) | A latched inhibit that persists after the cause clears until manually reset | Lockout relay after a fault |
| Lockout/Tagout (LOTO) | Physical isolation of energy sources with personal locks and tags | Locking an open motor disconnect |
| Seal-in (holding) circuit | A contact in parallel with a start button that keeps a coil energized after the button is released | Three-wire motor control |
| Bypass / override | Intentional, controlled defeat of an interlock | Key-switch bypass during commissioning |

### Interlock Categories

| Category | Implementation | Strength | Weakness |
| --- | --- | --- | --- |
| Electrical (hardwired) | NC auxiliary contacts in series with coils | Independent of software; simple to verify | Adds wiring; limited to simple logic |
| Mechanical | Physical linkage between contactors or switches | Prevents simultaneous closure even if the electrical circuit fails | Specific hardware; wear; not usable for complex conditions |
| Software (PLC logic) | Contacts and bits in the ladder or structured text program | Flexible; easily modified and annunciated | Depends on program correctness, scan behavior, and I/O health |
| Safety-rated | Safety relays, safety PLCs, guard-locking switches | Meets required performance level or SIL | Higher cost; demands design and validation discipline |
| Key (trapped-key) | Mechanical key transfer between lockable devices | Enforces procedural sequence without power | Procedural; depends on key control |
| Process/sequence | Permissives and run interlocks in logic | Protects the process and equipment | Not sufficient alone for personnel safety |

### Hardwired Electrical Interlocks

#### The NC Auxiliary Contact Principle

The classic electrical interlock places a normally closed (NC) auxiliary contact of one contactor in series with the coil of the opposing contactor. When contactor F is energized, its NC auxiliary contact opens and breaks the circuit to coil R, so R cannot energize. The reverse is also true.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 415" width="100%" role="img" aria-label="Reversing starter electrical interlock ladder diagram (svg_diagram)">
<title>Reversing Starter Electrical Interlock Ladder (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Reversing Starter Electrical Interlock Ladder (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="40" y1="80" x2="40" y2="385" />
<line x1="720" y1="80" x2="720" y2="385" />
<path d="M40 130 H90 M110 130 H210 M230 130 H350 M370 130 H470 M490 130 H604 M636 130 H720" />
<path d="M160 130 V190 H210 M230 190 H270 V130" />
<path d="M90 118 V142 M110 118 V142 M86 146 L114 114" />
<path d="M210 118 V142 M230 118 V142" />
<path d="M210 178 V202 M230 178 V202" />
<path d="M350 118 V142 M370 118 V142 M346 146 L374 114" />
<path d="M470 118 V142 M490 118 V142 M466 146 L494 114" />
<circle cx="620" cy="130" r="16" />
<path d="M40 280 H90 M110 280 H210 M230 280 H350 M370 280 H470 M490 280 H604 M636 280 H720" />
<path d="M160 280 V340 H210 M230 340 H270 V280" />
<path d="M90 268 V292 M110 268 V292 M86 296 L114 264" />
<path d="M210 268 V292 M230 268 V292" />
<path d="M210 328 V352 M230 328 V352" />
<path d="M350 268 V292 M370 268 V292 M346 296 L374 264" />
<path d="M470 268 V292 M490 268 V292 M466 296 L494 264" />
<circle cx="620" cy="280" r="16" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12" text-anchor="middle">
<text x="40" y="70">L1</text>
<text x="720" y="70">L2</text>
<text x="100" y="100">STOP (NC)</text>
<text x="220" y="100">FWD PB (NO)</text>
<text x="220" y="222">F (NO) seal-in</text>
<text x="360" y="100">R (NC) interlock</text>
<text x="480" y="100">OL (NC)</text>
<text x="620" y="135" font-size="14">F</text>
<text x="620" y="168">Forward contactor coil</text>
<text x="100" y="250">STOP (NC)</text>
<text x="220" y="250">REV PB (NO)</text>
<text x="220" y="372">R (NO) seal-in</text>
<text x="360" y="250">F (NC) interlock</text>
<text x="480" y="250">OL (NC)</text>
<text x="620" y="285" font-size="14">R</text>
<text x="620" y="318">Reverse contactor coil</text>
<text x="380" y="405" font-size="12">Each coil rung contains the opposing contactor's NC auxiliary contact</text>
</g>
</svg>

The equations below describe the steady-state logic of the diagram. The overbar denotes NOT, $+$ denotes OR, and $\cdot$ denotes AND.

$$F = (PB_{F} + F) \cdot STOP_{OK} \cdot OL_{OK} \cdot \overline{R}$$



$$R = (PB_{R} + R) \cdot STOP_{OK} \cdot OL_{OK} \cdot \overline{F}$$

The design goal is the invariant $F \cdot R = 0$: the two coils are never energized at the same time.

#### Mechanical Interlocks

A mechanical interlock is a rocker or sliding bar (usually supplied as an accessory by the contactor manufacturer) that physically blocks one contactor's armature from closing while the other is closed. It protects against failures the electrical interlock cannot cover:

- A welded or stuck contactor whose NC auxiliary contact failed to reopen as expected
- A simultaneous-energization race, where both coils receive voltage at the same instant
- Wiring errors that bypass the electrical interlock

Reversing starters on three-phase motors are normally protected by both a mechanical and an electrical interlock, because simultaneous closure shorts two phases together through the contactors.

#### Race Conditions in Relay Circuits

If both start buttons are pressed simultaneously from an idle state, both NC interlock contacts are still closed, and both coils begin to energize. Whichever contactor picks up first opens its NC auxiliary contact and drops out the other, but marginal timing can still let both close. This is why the mechanical interlock is retained as a second, independent layer.

#### Mirror (Positively Guided) Contacts

Standard auxiliary contacts can fail in ways that mislead a monitoring circuit. Mirror contacts (specified in IEC 60947-4-1, Annex F; confirm against the current edition) are constructed so that an NC auxiliary contact cannot be closed while a main contact is welded closed. Using mirror-contact auxiliaries as feedback lets a safety relay or PLC detect a welded main contact reliably.

### PLC-Based (Software) Interlocks

#### Why Hardwiring Is Still Retained

A PLC program can implement the same mutual exclusion, but software alone has limitations:

- Output modules can fail shorted (a transistor output) or welded (a relay output), energizing the load regardless of program state.
- Online edits, forced I/O, or faulty program changes can defeat logic.
- A processor fault or stop mode may leave outputs in a state determined by module configuration.

[Inference] For this reason, hazardous or equipment-damaging interlocks (reversing contactors, star-delta contactors, motor starters on shared supply) are commonly implemented in both hardware and software, with the software layer providing diagnostics, annunciation, and graceful behavior.

#### Ladder Logic for a Reversing Starter

In the ladder below, `] [` is a normally open examine (XIC) contact, `]/[` is a normally closed examine (XIO) contact, and `( )` is an output coil (OTE). `STOP_OK` and `OL_OK` are wired NC to the input card, so they read TRUE when healthy; this keeps a broken wire from looking like a healthy circuit. `FWD_K_NC` and `REV_K_NC` are inputs from the NC auxiliary contacts of each contactor and read TRUE when that contactor is de-energized.

```text
Rung 1: Forward
|  STOP_OK   OL_OK    PB_FWD     REV_RUN   REV_HOLD.Q  REV_K_NC           FWD_RUN
|--] [-------] [--+---] [----+----]/[-------]/[---------] [--------------( )--|
|                 |  FWD_RUN |
|                 +---] [----+

Rung 2: Reverse
|  STOP_OK   OL_OK    PB_REV     FWD_RUN   FWD_HOLD.Q  FWD_K_NC           REV_RUN
|--] [-------] [--+---] [----+----]/[-------]/[---------] [--------------( )--|
|                 |  REV_RUN |
|                 +---] [----+

Rung 3: Dead-time timers (TOF: Q stays TRUE for PT after IN falls)
|  FWD_RUN ---[ TOF FWD_HOLD  PT=1s ]
|  REV_RUN ---[ TOF REV_HOLD  PT=1s ]

Rung 4: Output mapping
|  FWD_RUN ----------------------------------------------( ) Q_K_FWD
|  REV_RUN ----------------------------------------------( ) Q_K_REV
```

#### Structured Text Equivalent

```iecst
(* Inputs (BOOL):
   STOP_OK, OL_OK       : NC-wired, TRUE = healthy
   PB_FWD, PB_REV       : NO start pushbuttons
   FWD_K_NC, REV_K_NC   : NC auxiliary contacts, TRUE = contactor de-energized
   Outputs: Q_K_FWD, Q_K_REV *)

FWD_RUN := (PB_FWD OR FWD_RUN)
           AND STOP_OK AND OL_OK
           AND NOT REV_RUN AND NOT REV_HOLD.Q
           AND REV_K_NC;

REV_RUN := (PB_REV OR REV_RUN)
           AND STOP_OK AND OL_OK
           AND NOT FWD_RUN AND NOT FWD_HOLD.Q
           AND FWD_K_NC;

FWD_HOLD(IN := FWD_RUN, PT := T#1s);   (* TOF *)
REV_HOLD(IN := REV_RUN, PT := T#1s);   (* TOF *)

Q_K_FWD := FWD_RUN;
Q_K_REV := REV_RUN;
```

#### Why Both a Bit Check and a Hold Timer Are Needed

The timer output `FWD_HOLD.Q` reflects the value computed earlier in the scan. If both start buttons are pressed on the same scan from idle, `FWD_RUN` becomes TRUE in the first assignment, but `FWD_HOLD.Q` is still FALSE. The explicit `NOT FWD_RUN` term in the reverse statement sees the just-updated bit and blocks it. Without this direct term, both outputs could be set on the same scan. [Inference] Scan-order priority of this kind (first rung or statement wins) is common, but exact evaluation and output-update behavior varies by PLC platform and programming environment.

**Important Note:** Execution order, I/O update timing, retentive-memory defaults, and instruction behavior vary between PLC platforms and firmware versions. Always verify against the manufacturer's documentation and test on the actual hardware.

#### Changeover Dead Time

When reversing a motor, a short dead time between de-energizing one contactor and energizing the other allows the arc across the opening contacts to extinguish and, for larger loads, allows the motor to decelerate. [Inference] The appropriate value depends on motor size, load inertia, starter type, and application; typical values range from a fraction of a second to several seconds. Determine it from the starter manufacturer's data and commissioning tests.

#### Feedback Monitoring (Command vs. Status)

A PLC output that is energized does not prove the contactor closed. A robust design compares the command with the auxiliary-contact feedback and faults on a mismatch after an allowed time. The condition can be expressed as follows, where $\oplus$ is exclusive OR and $PT$ is the allowed discrepancy time.

$$FB\_FAULT = TON(CMD \oplus FB,\ PT)$$

```mermaid
flowchart TD
    A["Start request"] --> B{"All permissives true?"}
    B -- "No" --> X["Inhibit start and annunciate blocked permissive"]
    B -- "Yes" --> C{"Run interlocks healthy?"}
    C -- "No" --> X
    C -- "Yes" --> D["Energize output"]
    D --> E{"Feedback confirms within time limit?"}
    E -- "Yes" --> F["Running"]
    E -- "No" --> G["Latch feedback fault and de-energize output"]
    G --> H["Lockout until cause cleared and manual reset"]
    F --> I{"Interlock lost?"}
    I -- "Yes" --> J["Trip output"] --> H
    I -- "No" --> F
```

### Common Interlock Patterns

#### Mutual Exclusion

Two devices must never be active together. Examples include forward/reverse contactors, open/close commands on a motorized valve, and heat/cool outputs on a zone controller. The pattern is an NC (or negated) reference to the opposing device in each device's enable path, plus a hardware interlock where the consequence is severe.

#### Star-Delta (Wye-Delta) Starter

In a star-delta starter, closing the star and delta contactors simultaneously creates a short circuit across the supply lines. The star and delta contactors are therefore interlocked, with a short open-transition gap between them.

```iecst
K1_RUN   := (PB_START OR K1_RUN) AND STOP_OK AND OL_OK;

STAR_TMR (IN := K1_RUN,       PT := T#8s);     (* TON: star duration *)
TRANS_TMR(IN := STAR_TMR.Q,   PT := T#100ms);  (* TON: open-transition gap *)

K3_STAR  := K1_RUN AND NOT STAR_TMR.Q AND NOT K2_DELTA AND K2_K_NC;
K2_DELTA := K1_RUN AND TRANS_TMR.Q    AND NOT K3_STAR  AND K3_K_NC;
```

[Inference] The timer values shown are illustrative; set them per the motor and starter manufacturer's guidance. As with the reversing starter, the star and delta contactors should also carry electrical (and often mechanical) interlocks in hardware.

#### Sequential Start and Stop

Conveyor lines are started from the discharge end back toward the feed end, and stopped in the opposite order, so material is never fed onto a stopped conveyor. Each upstream conveyor has a permissive (downstream running) and a run interlock (downstream trip stops upstream).

#### Hand-Off-Auto Selection

A three-position selector provides physical mutual exclusion between Hand and Auto. The PLC should still treat the case of both inputs TRUE (selector failure or wiring fault) as an invalid state and fault or inhibit the output.

#### Switchgear and Transfer Interlocks

Power distribution uses interlocks to prevent paralleling sources unintentionally or backfeeding the utility. Examples are main-tie-main breaker schemes and automatic transfer switches between utility and generator power. These use electrical interlocks, mechanical interlocks, and sometimes key interlocks (such as trapped-key systems) in combination. In protection schemes these functions appear under ANSI/IEEE C37.2 device numbers (for example, device 3 for a checking or interlocking relay).

### Interlock Matrix

An interlock matrix (or cause-and-effect matrix) documents each device's permissives and trips in a single table. It is the primary tool for design review and commissioning.

| Equipment | Start Permissives | Run Interlocks (Trip) | Notes |
| --- | --- | --- | --- |
| Conveyor C3 (discharge) | E-stop healthy, guards closed, no active fault | E-stop, motor overload, belt misalignment | Starts first |
| Conveyor C2 | C3 running | Same as C3, plus C3 stopped | Starts second |
| Conveyor C1 (feed) | C2 running | Same as C3, plus C2 stopped | Starts last, stops first |
| Pump P1 | Suction valve open, tank level above low-low | Low-low level, high discharge pressure | Dry-run protection |

### Safety Interlocks (Guards and Emergency Stops)

Safety interlocks protect people and are governed by machine safety standards. Relevant standards include ISO 14119 (interlocking devices associated with guards), ISO 13849-1 and IEC 62061 (safety-related control system performance), ISO 14118 (prevention of unexpected start-up), and IEC 60204-1 or NFPA 79 (electrical equipment of machines). Verify the current editions and which apply in your jurisdiction.

**Key Points**

- A guard-door interlock switch removes the hazardous function when the guard opens.
- Guard-locking interlocks keep the guard locked until the hazard has ceased (for example, rotation has stopped).
- Dual-channel wiring with monitoring detects single faults such as a stuck contact or a shorted cable.
- A standard PLC input is not a safety input. Safety functions should be handled by safety relays or a safety-rated PLC with certified components and a validated architecture.
- Interlock devices must be mounted and actuated so they cannot be easily defeated (ISO 14119 addresses defeat resistance).

ISO 14119 classifies interlocking devices into four types: mechanically actuated and uncoded (Type 1), mechanically actuated and coded (Type 2), non-mechanically actuated and uncoded (Type 3), and non-mechanically actuated and coded (Type 4). Confirm the classification against the current edition of the standard.

### Electrical Lockouts in Control Logic

#### Lockout Relays

A lockout relay (ANSI/IEEE device 86) is a hand-reset or electrically reset auxiliary relay that operates on an abnormal condition and keeps associated equipment inoperative until it is reset. Mechanically latched versions retain their tripped state even through loss of control power. They are common in motor protection, transformer protection, and generator protection.

#### PLC Fault Latch (Software Lockout)

A software lockout latches on a fault and blocks restart until the cause clears and a reset is issued. The reset should be set-dominant, so a persisting fault cannot be reset away, and edge-triggered, so a stuck reset button cannot defeat the lockout.

```iecst
(* IEC 61131-3 SR block: set-dominant latch *)
RESET_EDGE(CLK := RESET_PB);                       (* R_TRIG *)
FAULT_LATCH(SET1  := FAULT_COND,
            RESET := RESET_EDGE.Q);                (* SR: Q1 stays TRUE while SET1 is TRUE *)

START_PERMISSIVE := NOT FAULT_LATCH.Q1 AND OTHER_PERMISSIVES;
```

**Design considerations for software lockouts:**

- Decide whether the latch is retentive. A lockout that must survive a power cycle should be placed in retentive memory (for example, `VAR RETAIN`); the available mechanism and default behavior vary by platform.
- A start request that exists when a lockout clears should not start the machine automatically. Require a new, deliberate start command.
- Provide an annunciation that identifies the first-out fault so operators can diagnose the cause.
- Restart after power restoration should be an intentional design choice. Three-wire (seal-in) control provides no-voltage release by default, while software logic may or may not, depending on retentive settings.

### Lockout/Tagout (Energy Isolation)

LOTO is a procedure and a physical practice, not a control-logic feature. Its purpose is to ensure equipment cannot be energized or release stored energy while people service it. In the United States, general-industry LOTO is addressed by OSHA 29 CFR 1910.147 (control of hazardous energy), and electrical-specific lockout/tagging appears in 29 CFR 1910.333. NFPA 70E (Article 120) defines establishing an electrically safe work condition. Other jurisdictions have their own regulations (for example, CSA Z460 in Canada), so verify what applies.

#### Control Devices Are Not Isolation

An energy-isolating device is a mechanical device that physically prevents the transmission or release of energy, such as a manually operated disconnect, circuit breaker, or line valve. Per OSHA's definition, push buttons, selector switches, and other control-circuit-type devices are not energy-isolating devices. For PLC technicians, the consequences are:

- Pressing STOP, placing a selector in OFF, or forcing a PLC output FALSE does not constitute lockout.
- A PLC "lockout" bit or software interlock is not LOTO.
- A safety relay or safety PLC that has stopped a machine has not isolated its energy.

#### Procedure

```mermaid
flowchart TD
    A["Prepare: identify energy sources and notify affected personnel"] --> B["Shut down equipment using the normal stop procedure"]
    B --> C["Open energy-isolating devices: disconnects, breakers, valves"]
    C --> D["Apply personal locks and tags"]
    D --> E["Release or restrain stored energy"]
    E --> F["Verify isolation: attempt start, then test for absence of voltage"]
    F --> G{"Isolation verified?"}
    G -- "No" --> C
    G -- "Yes" --> H["Perform work"]
    H --> I["Restore: inspect, clear personnel, remove own locks, notify, re-energize"]
```

#### Electrically Safe Work Condition

For electrical work, NFPA 70E describes a sequence that includes determining all possible sources of supply, interrupting the load and opening the disconnects, visually verifying the open position where possible, applying lockout/tagout devices, testing for the absence of voltage with a properly rated tester, and applying temporary protective grounds where needed. The "live-dead-live" practice is to test the meter on a known live source, test the circuit under work, then retest on the known source to confirm the meter functioned.

#### Hazards Specific to PLC Panels and Machines

- **Multiple sources:** A panel may be fed from more than one supply (main power, a separate 24 V DC supply, power from another panel for interlock circuits, UPS or battery backup). Opening only the main disconnect may leave circuits energized.
- **Conductor color conventions:** NFPA 79 uses yellow, and IEC 60204-1 uses orange, to mark conductors that may remain energized from an external source when the main disconnect is off. Verify the applicable convention.
- **Stored energy:** Variable frequency drive DC bus capacitors can hold dangerous voltage after power is removed. Follow the manufacturer's stated discharge wait time and verify with a meter. Other stored energy includes capacitors, springs, raised loads, and pneumatic or hydraulic pressure.
- **Door-interlocked disconnects:** Many enclosures prevent the door from opening while the disconnect handle is on. A defeat mechanism exists for qualified persons and should be used under a controlled procedure.
- **Unexpected motion:** A PLC with live outputs can cause motion at any time. Do not rely on stopped-program or forced-off states as protection.

#### Group Lockout and Responsibilities

For crews, each authorized person applies their own lock to a hasp or lockbox. The principle is one person, one lock, one key. Shift changes require a documented transfer, and only the person who applied a lock removes it, except under a defined exceptional-removal procedure.

### Bypass and Override Management

Interlock bypasses are sometimes necessary for commissioning, maintenance, or testing a faulty sensor, but they are a leading source of incidents. Good practice includes:

- Provide bypasses only where justified, and never for safety-rated functions without an approved procedure and alternative protective measures.
- Use key-operated bypass switches, with key control.
- Annunciate an active bypass with an alarm or persistent indication.
- Time-limit bypasses so they expire automatically.
- Log bypass activations and review them.
- Process-industry safety instrumented functions follow bypass and management-of-change requirements in standards such as IEC 61511.
- Never leave a software force active as a substitute for a controlled bypass.

### Design Guidelines

1. **Layer protections.** Use hardwired and mechanical interlocks for hazardous conditions, with software for diagnostics and sequencing.
2. **Wire fail-safe.** Use NC contacts for stop, overload, and safety devices so that a broken wire or lost power results in a stop.
3. **Monitor feedback.** Compare commands with contactor or valve status and fault on mismatch.
4. **Use set-dominant, edge-triggered resets** for lockout latches.
5. **Avoid automatic restart** after a trip or power loss unless it is explicitly designed and risk-assessed.
6. **Standardize** naming, interlock logic structure, and annunciation so that technicians can troubleshoot consistently.
7. **Document** interlocks in a matrix and keep it synchronized with the program.
8. **Keep safety separate.** Do not mix safety functions with standard control logic or rely on standard I/O for them.
9. **Provide a dead time** for changeover where load or starter type requires it.
10. **Control changes.** Apply management of change to modifications of interlock logic.

### Worked Example: Reversing Conveyor Motor

**Example**

Scenario: A reversing conveyor motor is controlled by contactors K_F (forward) and K_R (reverse). The design uses a PLC with the logic shown in the Structured Text above, plus hardware layers:

- NC auxiliary contact of K_R in series with coil K_F, and NC auxiliary contact of K_F in series with coil K_R
- A mechanical interlock bar between the two contactors
- NC-wired stop and overload contacts feeding the PLC and also in the coil circuits
- A guard-door circuit through a safety relay that removes coil power directly, independent of the PLC
- A 1 second dead time between direction changes

**Output**

| Step | Event | K_F | K_R | Explanation |
| --- | --- | --- | --- | --- |
| 1 | Idle | Off | Off | No command active |
| 2 | PB_FWD pressed | On | Off | Forward seals in; K_F NC auxiliary opens |
| 3 | PB_REV pressed while running forward | On | Off | Blocked by `FWD_RUN` and `FWD_K_NC` |
| 4 | STOP pressed | Off | Off | `FWD_HOLD.Q` stays TRUE for 1 s |
| 5 | PB_REV pressed 0.3 s after stop | Off | Off | Blocked by dead time |
| 6 | PB_REV pressed after 1 s | Off | On | Dead time elapsed; reverse seals in |
| 7 | PB_FWD and PB_REV pressed together from idle | On | Off | First statement wins on the scan; the mechanical and electrical layers back this up |
| 8 | K_F contacts welded closed, then PB_REV pressed | Closed | Off | `FWD_K_NC` is FALSE and the hardware NC contact is open; feedback fault raised |
| 9 | Overload trips | Off | Off | `OL_OK` FALSE; both coils drop out |
| 10 | Guard door opens | Off | Off | Safety relay removes coil power independent of the PLC |

[Inference] Exact behavior in steps 7 and 8 depends on the platform's scan and output update behavior and the physical contactor characteristics; verify by testing.

### Testing and Commissioning

- Verify every interlock against the interlock matrix, with each condition both satisfied and violated.
- With power off and locked out, test continuity of NC contacts and confirm correct state when the contactor is manually actuated.
- Test simultaneous start commands to confirm mutual exclusion.
- Simulate a welded contactor (by blocking its auxiliary contact feedback or using a test method approved for your equipment) and verify the feedback fault.
- Test the response to loss of control power, loss of input power, broken NC wires, and PLC stop mode.
- Verify that no restart occurs after power restoration unless designed.
- Prove the safety circuits by functional test with documented results, including guard switch actuation and the stopping time.
- Perform periodic proof tests on interlocks and safety devices per the maintenance plan.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Motor will not start in either direction | Open permissive; tripped overload; opposing contactor stuck or its NC auxiliary open | Walk the interlock chain; check status bits; measure coil voltage |
| One direction works, the other does not | Failed NC auxiliary on the working direction's contactor; wiring error; interlock bit stuck | Check NC contact continuity; view logic online |
| Both contactors pull in | Missing or bypassed interlock; wiring error | Lock out and inspect wiring against the schematic; verify mechanical interlock |
| Contactor chatters | Low control voltage; interlock contact bouncing; marginal feedback loop | Measure voltage at the coil under load; inspect contacts |
| Start allowed while an interlock is believed active | Forced I/O; bypass active; inverted polarity of NC input | Check force lists and bypass indicators; confirm input polarity |
| Machine restarts unexpectedly after power returns | Retentive run bit or automatic-restart logic | Review retentive memory settings and restart design |
| Nuisance trips from a latched lockout | Reset not edge-triggered; intermittent fault condition | Review reset logic; log first-out events |

### Common Mistakes

- Relying only on PLC logic to prevent simultaneous opposing contactors.
- Wiring stop or overload devices NO, so a wire break looks like a healthy circuit.
- Using a short-circuit-capable pair (reversing, star-delta) without hardware interlocks.
- Forgetting the same-scan race, so both outputs energize on simultaneous commands.
- Allowing an auto-reset after a fault with a persistent cause, or a stuck reset button that defeats the lockout.
- Treating a stop button, a PLC output being off, or a software "lockout" as energy isolation for LOTO.
- Leaving forces or bypasses active after commissioning.
- Assuming opening the main disconnect de-energizes everything in the panel, ignoring external supplies and stored energy.
- Using standard (non-safety) PLC inputs and logic for a safety function.
- Failing to update the interlock matrix and documentation after program changes.

**Conclusion**

Interlocks prevent conflicting or unsafe operation by making one device's action depend on the state of another, and lockouts keep equipment inoperative until a fault is cleared and deliberately reset. Reliable designs layer hardwired, mechanical, and software protections, wire inputs fail-safe, monitor feedback, and keep safety-rated functions on safety-rated hardware. Lockout/tagout is a separate, physical energy-isolation discipline: only energy-isolating devices with applied locks, stored-energy release, and verified absence of energy protect people during service. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- Seal-in (holding) circuits and three-wire motor control
- Motor starter types: DOL, reversing, star-delta, soft starter
- Safety relays, dual-channel monitoring, and safety PLCs
- Emergency stop circuits and stop categories (IEC 60204-1)
- Performance Level (ISO 13849-1) and SIL (IEC 62061, IEC 61511)
- PLC scan cycle, I/O update timing, and retentive memory
- Forcing I/O: risks and controls
- Alarm management and first-out annunciation
- OSHA 1910.147, NFPA 70E Article 120, and NFPA 79 overview
- Cause-and-effect matrices and interlock documentation
- Key interlock (trapped-key) systems and switchgear interlocking