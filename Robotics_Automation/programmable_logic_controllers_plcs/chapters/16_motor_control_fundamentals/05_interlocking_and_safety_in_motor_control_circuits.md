## Interlocking and Safety in Motor Control Circuits


An **interlock** is a mechanism, electrical, mechanical, or logical, that makes one action depend on the state of another so that a hazardous or damaging combination cannot occur. In motor control, interlocks stop opposing contactors from closing together, keep guards closed while machinery moves, enforce start sequences, and prevent restart after a fault. **Safety** in this context covers protecting people first and equipment second. Protection is layered: mechanical devices, hardwired electrical circuits, certified safety devices, and PLC logic each contribute, and the most critical protections must not depend on standard PLC software alone.

### Role in a PLC System

A PLC coordinates interlocks and diagnostics, but it is only one layer. Critical functions such as emergency stop, guard monitoring, and reversing-contactor exclusion are implemented in hardware or in certified safety devices that operate independently of the standard program.

```mermaid
flowchart LR
    A[Field Devices: E-Stop, Guard Switches, Light Curtains] --> B[Safety Relay or Safety PLC]
    B --> C[Safety Output: Removes Power via Redundant Contactors]
    C --> D[Motor Power Circuit]
    E[Standard PLC Program: Sequences, Permissives, Diagnostics] --> F[Standard Outputs]
    F --> G[Motor Contactor Coils]
    B --> G
    G --> D
    D --> H[Motor]
    C --> I[Monitoring Feedback]
    I --> B
    B --> J[Status to Standard PLC Inputs]
    J --> E
```

### Categories of Interlocks

| Category | Purpose | Typical Example |
| --- | --- | --- |
| Mutual exclusion | Two outputs must never be active together | Forward and reverse contactors, star and delta contactors |
| Permissive | An action is allowed only if conditions are met | Pump starts only if suction valve is open |
| Sequence | Steps must happen in order | Lubrication pump runs before main drive starts |
| Protective (trip) | Removes or blocks operation on abnormal condition | Overload, high temperature, low oil pressure |
| Guard interlock | Blocks access or motion while hazardous | Door switch stops a conveyor |
| Restart prevention | Prevents automatic restart after a stop or power loss | Manual reset required after e-stop |
| Mode interlock | Restricts functions to a selected mode | Jog allowed only in setup mode |

**Key Points**

- Distinguish **process interlocks** (protect equipment and product) from **safety interlocks** (protect people). Safety interlocks follow machinery safety standards and use safety-rated components.
- An interlock that can be bypassed by a program edit, a forced I/O point, or a single component failure is not a reliable safety measure.

### The Layered Protection Approach

| Layer | Implementation | Strength | Weakness |
| --- | --- | --- | --- |
| 1. Mechanical | Mechanical interlock linkage between contactors, guard locks | Independent of electrics and software | Fixed function, limited to specific devices |
| 2. Hardwired electrical | NC auxiliary contacts in coil circuits, series safety chain | Simple, verifiable, no software | Rewiring to change |
| 3. Safety-rated devices | Safety relays, safety PLCs, safety contactors | Certified architecture, diagnostics, fault detection | Cost, engineering effort |
| 4. Standard PLC logic | Software interlocks, permissives, diagnostics | Flexible, informative | Not safety-certified; vulnerable to program error and I/O faults |
| 5. Procedural | Lockout/tagout, training, signage | Covers maintenance tasks | Depends on human compliance |

A robust design uses several layers, so that a single failure in one layer does not defeat the protection.

### Mutual Exclusion Interlocks

#### Why Opposing Contactors Must Not Close Together

In a reversing starter, the reverse contactor exchanges two phases. If both close, line-to-line short circuits occur through the contactor contacts:

$$I_{fault} \approx \frac{V_{LL}}{Z_{source} + Z_{cable}}$$

The fault current can reach the kA range, limited only by supply and cable impedance, causing contact welding, arcing, and possible enclosure damage. The same danger applies to star and delta contactors and to two-speed motor contactors.

#### Layered Solution

1. **Mechanical interlock:** A linkage physically blocks one contactor while the other is closed.
2. **Electrical interlock:** The NC auxiliary contact of each contactor is placed in series with the other's coil.
3. **Pushbutton interlock:** Double-contact buttons open the opposite circuit when pressed.
4. **Software interlock:** Logic excludes the opposite output.

```plaintext
Forward coil rung:  L1 --[STOP NC]--[FWD NO]--[R aux NC]--[OL NC]--( F )-- L2
Reverse coil rung:  L1 --[STOP NC]--[REV NO]--[F aux NC]--[OL NC]--( R )-- L2
```

The NC auxiliary contact only helps if it truly reflects the contactor state. A **mirror contact** (IEC 60947-4-1 Annex F) is an NC auxiliary that cannot be closed while a main contact is welded closed, which makes it suitable for detecting welded main contacts in safety circuits.

#### Software Interlock with Feedback

```iecst
PROGRAM PRG_MutualExclusion
VAR
    FwdReq, RevReq   : BOOL;
    Permit           : BOOL;
    Fwd_FB, Rev_FB   : BOOL;   // auxiliary feedback (NO)
    FwdCoil, RevCoil : BOOL;
END_VAR

FwdCoil := FwdReq AND NOT RevReq AND NOT RevCoil AND NOT Rev_FB AND Permit;
RevCoil := RevReq AND NOT FwdReq AND NOT FwdCoil AND NOT Fwd_FB AND Permit;
END_PROGRAM
```

Using both the commanded output and the physical feedback in the exclusion catches cases where a contactor is still closed after its coil was dropped (for example, during contact opening delay or a weld).

**Example: Dead Time**

When switching directions, allow time for the first contactor to open and its arc to extinguish, and for the motor to decay, before closing the opposite contactor. Contactor release times are typically tens of milliseconds, but rotating-motor decay depends on inertia and can be seconds (see load coast-down data).

### Permissive and Sequence Interlocks

```iecst
PROGRAM PRG_Permissives
VAR
    LubePressureOK   : BOOL;
    DownstreamRunning: BOOL;
    GuardClosed      : BOOL;
    OL_OK, EStop_OK  : BOOL;
    StartReq         : BOOL;
    RunCmd           : BOOL;
    StartPermit      : BOOL;
    tLubeDelay       : TON;
END_VAR

tLubeDelay(IN := LubePressureOK, PT := T#5S);   // pressure must be stable
StartPermit := tLubeDelay.Q AND DownstreamRunning AND GuardClosed
               AND OL_OK AND EStop_OK;

// Start needs all permissives; running needs only the protective ones
RunCmd := (StartReq AND StartPermit) OR (RunCmd AND GuardClosed AND OL_OK AND EStop_OK);
END_PROGRAM
```

Distinguishing **start permissives** (needed only to begin) from **run permissives** (needed continuously) avoids nuisance stops while still blocking unsafe starts. Conveyor lines commonly start in reverse order of flow (downstream first) and stop in flow order (upstream first) so that material does not pile up.

### Emergency Stop Circuits

An emergency stop (e-stop) is a complementary protective measure, not a substitute for guarding or safe design. Requirements are defined in ISO 13850 and IEC 60204-1.

| Requirement | Detail |
| --- | --- |
| Device | Red mushroom-head pushbutton on a yellow background, with positive-opening NC contacts and a latching action |
| Action | Latches when pressed; release requires a deliberate action such as twisting or pulling |
| Reset | Releasing the e-stop must not restart the machine; a separate reset action and a fresh start command are required |
| Redundancy | Dual-channel NC contacts are commonly used, monitored by a safety relay |
| Stop categories (IEC 60204-1) | Category 0: immediate removal of power; Category 1: controlled stop, then removal of power; Category 2: controlled stop with power maintained |

The choice between stop categories depends on the risk assessment. For a motor with a VFD, a Category 1 stop may command deceleration and then remove power through the safe torque off function.

#### Hardwired E-Stop Chain

```plaintext
24V --[E-Stop 1 NC ch.A]--[Guard 1 ch.A]--> Safety relay input A
0V  --[E-Stop 1 NC ch.B]--[Guard 1 ch.B]--> Safety relay input B
Safety relay outputs (redundant, force-guided) --> in series with contactor coils K1, K2
K1 aux NC and K2 aux NC --> back to safety relay feedback (EDM) loop
```

The **external device monitoring (EDM)** or feedback loop confirms both contactors have released before allowing a reset, which detects a welded contact.

**Key Points**

- Do not route the only e-stop path through a standard PLC input and output. A standard input can be forced or fail undetected, and a standard output can fail closed (stuck on).
- The e-stop must operate correctly with the PLC in any state, including stopped, faulted, or being programmed.
- Monitoring the e-stop state in the PLC for diagnostics is good practice, provided the protective path itself does not depend on it.

### Safety Relays and Safety PLCs

| Device | Description | Typical Use |
| --- | --- | --- |
| Safety relay | Dedicated hardwired module with redundant, cross-monitored channels and force-guided output contacts | E-stop, guard doors, simple safety functions |
| Configurable safety controller | Modular safety logic with programmable functions | Several safety functions, muting, zone control |
| Safety PLC | PLC certified for safety functions, running a certified runtime and safety program | Complex machines, networked safety (for example over a safety fieldbus profile) |
| Safe drive functions | Safe torque off (STO), safe stop 1 (SS1), safely limited speed (SLS) in drives | Removing torque without opening contactors, safe motion monitoring |

#### Safety Function Properties

| Feature | Meaning |
| --- | --- |
| Redundancy | Two channels so a single fault does not remove the safety function |
| Cross-monitoring | Channels compare each other to detect faults such as a short between channels |
| Diagnostic coverage (DC) | Fraction of dangerous failures detected by self-test or monitoring |
| Force-guided contacts | NO and NC contacts mechanically linked so they cannot both be closed (IEC 60947-5-1 Annex L) |
| Fault detection at start | Some relays test channels and feedback before enabling outputs |

### Functional Safety Concepts

Machinery safety functions are specified by risk assessment and rated by achieved integrity.

| Standard | Scope | Rating Scheme |
| --- | --- | --- |
| ISO 13849-1 | Safety-related parts of control systems (machinery) | Performance Level (PL a to e) and Category (B, 1, 2, 3, 4) |
| IEC 62061 | Functional safety of electrical control systems for machinery | Safety Integrity Level (SIL 1 to 3) |
| IEC 61508 | General functional safety of electrical, electronic, and programmable systems | SIL 1 to 4 |
| IEC 60204-1 | Electrical equipment of machines | Stop categories, e-stop, wiring and protection rules |
| ISO 12100 | Risk assessment and risk reduction | Methodology |

#### Risk Assessment and Required PL

The required performance level ($PL_r$) is determined from a risk graph using severity of injury, frequency of exposure, and possibility of avoiding the hazard. The achieved performance level depends on the architecture category, mean time to dangerous failure of the components, diagnostic coverage, and common-cause failure measures. The achieved PL of the safety function must be at least $PL_r$.

| Category | Architecture | Behavior on Fault |
| --- | --- | --- |
| B | Basic, single channel | A fault can lose the safety function |
| 1 | Single channel with well-tried components | Reliability relies on component quality |
| 2 | Single channel with periodic test | Fault between tests can lose the function |
| 3 | Dual channel, single fault does not lose the function | Fault is detected where practicable |
| 4 | Dual channel, single fault does not lose the function, accumulation of faults does not | Higher diagnostic coverage, faults detected in time |

For low-demand process safety functions, PFDavg governs:

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_i}{2}$$

for a single-channel (1oo1) architecture, where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_i$ is the proof-test interval. Values for actual devices come from the manufacturer's safety manual.

**Example**

A device has $\lambda_{DU} = 2\times10^{-7}\ \text{h}^{-1}$ and is proof-tested every year ($T_i = 8760$ h):

$$PFD_{avg} \approx \frac{2\times10^{-7}\times8760}{2} \approx 8.8\times10^{-4}$$

Interpretation against SIL bands depends on the standard and the demand mode, and hardware architecture constraints (SFF and HFT) also apply, so this number alone does not establish a SIL.

**Key Points**

- A safety-rated design is the result of an assessed architecture, certified components, and verified diagnostics; it is not obtained by adding a relay to a standard circuit.
- Standard PLC logic, standard pushbuttons, and standard contactors are not safety-rated on their own.
- Safety functions must be designed, validated, and documented by competent personnel, following the applicable regional regulations.

### Guard Interlocking

| Device Type | Behavior | Notes |
| --- | --- | --- |
| Non-contact coded magnetic or RFID switch | Detects door closure through a coded actuator | Difficult to defeat; dual-channel outputs |
| Tongue (key) interlock switch | Mechanical actuator enters the switch head | Robust, positive-opening contacts |
| Guard-locking interlock (solenoid) | Keeps the guard locked until the hazard has stopped | Needed where motion continues after power removal (run-down) |
| Hinge and trapped-key systems | Mechanical key exchange sequence | Isolation and access control |
| Light curtain / laser scanner | Detects presence in an opening or area | Requires calculated safety distance |
| Safety mat / edge | Contact detection | Specific applications |

Where a motor coasts for a significant time after power removal, the guard must stay locked until motion has stopped, using a guard-locking device with a timer or a standstill monitor.

Safety distance for a light curtain, in the general form used by ISO 13855:

$$S = K\,T + C$$

where $S$ is the minimum distance from the hazard, $K$ is the approach speed constant (commonly 1600 mm/s for the general case, per the standard), $T$ is the total stopping time of the machine and safety system, and $C$ is an additional distance depending on detection capability. The standard's exact method and constants govern.

**Example**

For $K = 1600$ mm/s, $T = 0.3$ s, and $C = 200$ mm:

$$S = 1600\times0.3 + 200 = 680\ \text{mm}$$

Stopping time must be measured on the real machine, since a motor with a long coast-down needs a larger distance or a brake.

### Restart Prevention and Reset Handling

| Concept | Description |
| --- | --- |
| Manual reset | After a safety stop, a deliberate reset action, located where the operator can see the danger zone, is required |
| Start-up prevention | The machine does not restart on release of the e-stop or closing of a guard without a separate start command |
| Unexpected start-up prevention (ISO 14118) | Isolation and energy dissipation during maintenance |
| Low-voltage release | The motor does not restart automatically when power returns after an outage |

```iecst
PROGRAM PRG_SafetyReset
VAR
    SafetyOK      : BOOL;    // DI: status from safety relay (TRUE = safe to run)
    ResetPB       : BOOL;
    StartPB       : BOOL;
    rReset        : R_TRIG;
    rStart        : R_TRIG;
    ResetDone     : BOOL;
    RunCmd        : BOOL;
END_VAR

rReset(CLK := ResetPB);
rStart(CLK := StartPB);

IF NOT SafetyOK THEN
    ResetDone := FALSE;
    RunCmd    := FALSE;
ELSIF rReset.Q THEN
    ResetDone := TRUE;       // reset acknowledged only when the chain is healthy
END_IF;

// A fresh start edge is needed after every reset
IF rStart.Q AND ResetDone AND SafetyOK THEN
    RunCmd := TRUE;
END_IF;
END_PROGRAM
```

The standard PLC logic here handles operational restart behavior. The safety relay's own reset function governs the safety output, and the two should not be confused. Using edge detection (not level) on reset and start prevents a stuck or bridged button from causing automatic restart. Reset buttons for safety functions are commonly required to be positioned outside the hazard zone with a view of it.

### Feedback Monitoring and Fault Detection

| Fault | Detection Method |
| --- | --- |
| Contactor fails to close | Commanded but auxiliary feedback not received within timeout |
| Contactor welded closed | Coil off but feedback still on; mirror or NC contact monitoring |
| Stuck-on PLC output | Feedback active without command |
| Interlock contact defective | Discrepancy between redundant channels |
| Wire break in NC circuit | Circuit opens and is treated as a stop or fault |
| Cross-short between channels | Safety relay cross-monitoring or pulsed test signals |
| Forced I/O in use | Program flag or HMI banner while forces are active |

```iecst
PROGRAM PRG_FeedbackMonitor
VAR
    Cmd          : BOOL;
    FB           : BOOL;
    tNoClose     : TON;
    tWelded      : TON;
    FaultNoClose : BOOL;
    FaultWelded  : BOOL;
END_VAR

tNoClose(IN := Cmd AND NOT FB, PT := T#400MS);
tWelded (IN := NOT Cmd AND FB, PT := T#400MS);

IF tNoClose.Q THEN FaultNoClose := TRUE; END_IF;
IF tWelded.Q  THEN FaultWelded  := TRUE; END_IF;
END_PROGRAM
```

**Output**

If the contactor does not report closed within 400 ms of command, `FaultNoClose` latches. If it still reports closed 400 ms after the command is removed, `FaultWelded` latches, and the design should prevent further starts and, for safety circuits, disable the safety reset until the contactor is repaired. Timer values must match the contactor's real operate and release times.

### Safe Torque Off and Drive-Based Safety

Modern VFDs and servo drives include **Safe Torque Off (STO)** (IEC 61800-5-2), which removes the ability of the drive to produce torque through dual, monitored hardware channels, without opening a contactor.

| Function | Behavior |
| --- | --- |
| STO | Torque-producing power to the motor is removed; the motor coasts |
| SS1 | Drive decelerates on a monitored ramp, then STO |
| SS2 | Drive decelerates and holds position with monitored standstill |
| SLS | Speed is monitored and limited |
| SBC | Safe brake control |

STO inputs are wired from a safety relay or safety PLC, not from standard PLC outputs, if the STO is being relied on as part of a safety function. A standard "drive enable" or "run" signal is not equivalent to STO. STO does not isolate the motor electrically, so lockout/tagout is still needed for maintenance.

### Lockout/Tagout and Energy Isolation

Interlocks protect during operation; **lockout/tagout (LOTO)** protects during maintenance.

| Step | Description |
| --- | --- |
| Prepare | Identify all energy sources: electrical, pneumatic, hydraulic, gravitational, stored (capacitors, springs) |
| Notify | Inform affected personnel |
| Shut down | Stop the machine normally |
| Isolate | Open the lockable disconnect, close and lock pneumatic and hydraulic isolation valves |
| Lock and tag | Apply personal locks and tags |
| Dissipate stored energy | Bleed pressure, discharge capacitors, block suspended loads |
| Verify | Try to start the machine and test for the absence of voltage with a proper tester, following site procedure |

A PLC stop, an e-stop, or an open contactor is not a substitute for isolation. VFD DC-bus capacitors can hold a dangerous voltage for minutes after power removal; follow the drive manufacturer's discharge wait time.

### PLC Programming Practices for Safety

| Practice | Reason |
| --- | --- |
| Wire stops, e-stops, guards, and overloads as NC and read them as TRUE = healthy | Wire break or device failure produces a stop |
| Keep run and reset bits non-retentive | Avoids restart after power cycle or mode change |
| Use edge-triggered resets and starts | Prevents a held or bridged button from restarting |
| Give protective permissives priority over start commands | Stop-dominant logic |
| Do not use PLC forcing to bypass interlocks in production | Forces persist and defeat protection |
| Show active forces, bypasses, and maintenance modes on the HMI and log them | Visibility and accountability |
| Separate safety program from standard program on a safety PLC | Certified and standard code stay isolated |
| Use watchdog and heartbeat monitoring where PLC-to-drive communication is relied upon | Detect communication loss and drive to a safe state |
| Define output states on PLC stop, fault, and communication loss | Outputs go to a known safe state |
| Version-control and formally review interlock logic | Changes to interlocks are safety-relevant |

#### Bypass Management

Temporary bypasses are sometimes necessary for commissioning or maintenance. A controlled approach limits risk:

```iecst
// Time-limited bypass for a non-safety process interlock only
BypassActive := BypassKey AND BypassEnabledByLevel2 AND NOT tBypassMax.Q;
tBypassMax(IN := BypassKey, PT := T#30M);

InterlockOK := ProcessCondition OR BypassActive;
BypassAlarm := BypassActive;   // continuous annunciation and event log entry
```

Bypass logic is appropriate only for process interlocks. Safety functions (e-stop, guard interlocks) must not be bypassed through standard PLC logic. Where muting or a bypass of a safety function is truly needed (for example, for setup), it must be designed within the safety system using approved methods, with the risk assessment defining the conditions.

### Common Circuit Examples

| Circuit | Interlock Elements |
| --- | --- |
| Reversing starter | Mechanical interlock, cross NC auxiliaries, pushbutton interlock, software exclusion, dead time |
| Star-delta starter | Star/delta contactor mutual exclusion, timer changeover, interlock between main and star |
| Two-speed motor | High/low contactor mutual exclusion, speed-change delay |
| Conveyor line | Sequential start (downstream first), cascade stop, pull-cord e-stop along the length |
| Machine with guard door | Guard-locking switch, safety relay, redundant contactors with feedback |
| Crane or hoist | Limit switches (upper and lower), overload (load) limiter, brake interlock, hold-to-run controls |
| Pump with dry-run protection | Level or flow permissive, delay, trip on low suction pressure |
| Motor with lubrication system | Lube pressure permissive, delayed start, trip on pressure loss |

#### Conveyor Cascade Example

```iecst
// Three conveyors; C3 is furthest downstream.
// Start: C3, then C2, then C1. Stop: C1 first, then C2, then C3.
C3_Run := StartReq AND SafetyOK;
C2_Run := StartReq AND SafetyOK AND C3_FB;
C1_Run := StartReq AND SafetyOK AND C2_FB;

// If a downstream conveyor faults or trips, upstream stops automatically
// because its permissive (feedback of the downstream unit) is lost.
```

The dependency on downstream feedback means a downstream trip stops upstream conveyors automatically, which prevents material pile-up. Add delays so that a brief feedback flicker does not stop the whole line.

### Fail-Safe Design Principles

| Principle | Application |
| --- | --- |
| De-energize to trip | Protective circuits open on loss of power or wire break |
| Normally closed wiring for protective inputs | A broken wire looks like a demand |
| Redundancy | Two channels or two contactors so one failure does not defeat the function |
| Diversity | Different technologies or contact types reduce common-cause failure |
| Fault detection | Feedback and cross-monitoring reveal faults before the next demand |
| Defined safe state | Every output has a known, documented state on loss of power, air, or signal |
| Separation | Safety wiring is separated from power and noisy circuits, with proper segregation to reduce common-cause faults |
| Proof testing | Scheduled tests reveal hidden failures |
| Avoid dependence on software for critical protection | Hardware or certified logic provides the last line of defense |

### Testing, Validation, and Maintenance

| Activity | Purpose |
| --- | --- |
| Functional testing of each interlock | Verify that each interlock prevents the hazardous combination |
| E-stop test | Confirm removal of power, latching, and no restart on release |
| Guard switch test | Confirm stop on opening and inhibition of start while open |
| Feedback fault simulation | Confirm fault detection and inhibit behavior |
| Stopping-time measurement | Validate safety distances and guard-lock release timing |
| Mechanical interlock check | Confirm that the second contactor physically cannot close, under lockout rules |
| Proof tests at defined intervals | Detect dangerous undetected failures; interval comes from safety calculations |
| Change control | Any change to safety logic or wiring triggers review and re-validation |
| Documentation | Keep schematics, safety calculations, test records, and safety manuals up to date |

Do not test reversing interlocks by forcing outputs on a coupled, powered machine without lockout/tagout and an approved procedure, since a failed test can cause a short circuit or unexpected motion.

### Troubleshooting

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| Machine will not start after e-stop release | Reset not performed, safety relay awaiting feedback (EDM), a channel discrepancy, guard open | Check safety relay LEDs and diagnostics, feedback contacts, and reset wiring |
| Safety relay will not reset | Contactor welded (feedback loop open), channel fault, wiring error, timing discrepancy between channels | Test mirror or NC feedback contacts, measure channel timing |
| Both reversing contactors energize | Missing interlocks, forced outputs, wiring error | Lock out immediately; inspect interlock wiring and program forces |
| Nuisance safety stops | Misaligned guard switch, loose wiring, vibration, marginal sensor | Realign, inspect connections, check switch diagnostics |
| Motor restarts unexpectedly after outage | Retentive run bit, two-wire control, auto restart configured | Remove retention, review restart design |
| Guard opens while motor still coasting | Guard is not locked, timer or standstill monitor is missing | Use guard locking with a standstill or timer release |
| PLC shows safe but the circuit is open | Status wiring or logic inverted, auxiliary contact fault | Verify NC/NO conventions and physical contact state |
| Interlock works on the bench but not on site | Field wiring differences, different contactor auxiliary types | Compare drawings to as-built wiring |
| Drive does not run with STO wired | STO channels not both energized, wiring polarity, safety chain open | Check both STO inputs and the drive's diagnostics |

### Diagram: Layered Interlock and Safety Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 320" width="740" height="320" font-family="sans-serif" font-size="12">
<title>Layered Interlock and Safety Architecture (svg_diagram)</title>
<text x="370" y="20" text-anchor="middle" font-size="14" font-weight="bold">Layered Interlock and Safety Architecture (svg_diagram)</text>
<rect x="10" y="50" width="130" height="70" fill="#fce8e6" stroke="#333" />
<text x="75" y="78" text-anchor="middle">E-Stop, Guard</text>
<text x="75" y="96" text-anchor="middle">Switches (NC)</text>
<rect x="180" y="50" width="130" height="70" fill="#fef3e0" stroke="#333" />
<text x="245" y="78" text-anchor="middle">Safety Relay /</text>
<text x="245" y="96" text-anchor="middle">Safety PLC</text>
<rect x="350" y="50" width="140" height="70" fill="#e6f4ea" stroke="#333" />
<text x="420" y="78" text-anchor="middle">Redundant</text>
<text x="420" y="96" text-anchor="middle">Contactors K1, K2</text>
<rect x="530" y="50" width="100" height="70" fill="#f3e8fd" stroke="#333" />
<text x="580" y="78" text-anchor="middle">Motor</text>
<text x="580" y="96" text-anchor="middle">Power Circuit</text>
<rect x="180" y="190" width="130" height="70" fill="#e8f0fe" stroke="#333" />
<text x="245" y="218" text-anchor="middle">Standard PLC</text>
<text x="245" y="236" text-anchor="middle">Logic</text>
<rect x="350" y="190" width="140" height="70" fill="#e8f0fe" stroke="#333" />
<text x="420" y="218" text-anchor="middle">Mechanical +</text>
<text x="420" y="236" text-anchor="middle">NC Cross-Interlock</text>
<line x1="140" y1="85" x2="180" y2="85" stroke="#333" marker-end="url(#sf)" />
<line x1="310" y1="85" x2="350" y2="85" stroke="#333" marker-end="url(#sf)" />
<line x1="490" y1="85" x2="530" y2="85" stroke="#333" marker-end="url(#sf)" />
<line x1="310" y1="225" x2="350" y2="225" stroke="#333" stroke-dasharray="5,3" marker-end="url(#sf)" />
<line x1="420" y1="190" x2="420" y2="120" stroke="#333" stroke-dasharray="5,3" marker-end="url(#sf)" />
<line x1="420" y1="120" x2="245" y2="120" stroke="#188038" stroke-dasharray="2,3" />
<text x="330" y="140" fill="#188038">Feedback (EDM)</text>
<text x="370" y="300" text-anchor="middle">Solid = protective path; dashed = control and monitoring; standard PLC logic cannot override the safety path</text>
</svg>

### Quick Selection Guide

| Need | Recommended Approach |
| --- | --- |
| Prevent shorting reversing contactors | Mechanical interlock plus NC auxiliary cross-interlock, supplemented by software exclusion and dead time |
| Emergency stop | Dual-channel e-stop device into a safety relay or safety PLC, redundant force-guided contactors, monitored feedback |
| Access to moving machinery | Coded guard switches or guard locking with safety relay, standstill or timer release |
| Motor with long coast-down | Guard locking, brake, or safe stop function with standstill monitoring |
| Drive-controlled motor | STO wired from safety relay, SS1 where a controlled stop is needed |
| Process protection (low oil, dry run) | Permissive and trip interlocks in the PLC with hardwired backup for critical motors |
| Prevent automatic restart | Non-retentive run bits, edge-triggered reset and start, safety relay manual reset |
| Maintenance isolation | Lockable disconnect, lockout/tagout, stored energy dissipation, verification |
| Temporary bypass for commissioning | Time-limited, logged, key-controlled bypass for process interlocks only |

### Common Pitfalls

- Relying solely on PLC software to prevent opposing contactors from closing.
- Routing the only emergency stop path through standard PLC inputs and outputs.
- Wiring protective devices NO, so a wire break removes protection silently.
- Omitting feedback monitoring, so welded contacts go undetected and defeat redundancy.
- Allowing the emergency stop release to restart the machine.
- Using retentive run bits and restarting after a power cycle.
- Leaving forced I/O or bypasses active and unannounced.
- Treating a standard "drive enable" input as Safe Torque Off.
- Placing a guard switch without guard locking on a machine that coasts.
- Assuming a stopped machine is safe without isolation and lockout/tagout.
- Modifying interlock logic without change control and revalidation.
- Bypassing safety functions through standard PLC logic during commissioning.
- Ignoring stopping-time measurement when calculating safety distances.
- Mixing up the reset of a safety relay with a standard PLC fault reset.

### Conclusion

Interlocking and safety in motor control circuits rely on layers that fail independently: mechanical interlocks, hardwired NC and cross-interlock circuits, certified safety relays and safety PLCs, drive-based safe functions, standard PLC permissives and diagnostics, and procedural controls such as lockout/tagout. Fail-safe wiring, redundant and monitored channels, edge-triggered reset and start behavior, non-retentive run commands, and disciplined bypass management keep a single fault or a single mistake from becoming an injury or a short circuit. The formulas, timings, and structures shown are illustrative; the risk assessment, the applicable standards and regional regulations, manufacturer safety manuals, and qualified functional-safety review remain the authoritative basis for any real safety function.

**Related Topics**

- Safety relays, safety PLCs, and safety fieldbus profiles
- ISO 13849-1 performance level calculation and IEC 62061 SIL verification
- Emergency stop circuits and stop categories (IEC 60204-1)
- Guard interlocking, light curtains, and safety distance calculation (ISO 13855)
- Safe Torque Off and drive-based safety functions (IEC 61800-5-2)
- Reversing, star-delta, and two-speed starter circuits
- Lockout/tagout and unexpected start-up prevention (ISO 14118)
- Contactor mirror contacts and welded-contact detection
- Risk assessment methodology (ISO 12100)
- Change management and validation of safety-related control logic