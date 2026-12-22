## Muting, Bypass, and Reset Functions


### Introduction and Purpose

Safety functions on a machine do not operate in isolation. Real production requires that protective devices be temporarily suspended in controlled ways (muting), deliberately overridden by authorized personnel (bypass), or re-enabled after a protective stop (reset). Each of these functions can weaken or restore the protection provided by the safety system, so each must be designed to the same integrity level as the safety function it influences.

The three functions differ in who or what triggers them and in the risk they introduce:

- **Muting** is a temporary, automatic suspension of a safety function. It is triggered by process signals, and only when the machine's control system can establish that no person is exposed.
- **Bypass** is a deliberate, manual disabling or overriding of a safeguard. It is triggered by an authorized human for maintenance, commissioning, or fault finding.
- **Reset** is the controlled action that re-enables safety outputs after a protective stop or fault. It must never itself start hazardous motion.

Defeated, bypassed, or poorly reset safeguards are widely recognized in machine-accident investigations as a recurring root cause, which is why standards treat these functions as safety functions in their own right.

### Foundational Terms

| Term | Concise Definition |
| --- | --- |
| Safety function | A control function whose failure can increase risk (e.g., stop on light-curtain interruption). |
| ESPE | Electro-Sensitive Protective Equipment, such as a safety light curtain or laser scanner, per IEC 61496. |
| OSSD | Output Signal Switching Device, the safety-rated redundant output pair of an ESPE that switches OFF on detection. |
| PL (Performance Level) | ISO 13849-1 measure of safety function reliability, rated a through e. |
| SIL | IEC 62061 / IEC 61508 Safety Integrity Level, rated 1 through 3 for machinery. |
| Safety PLC | A PLC certified for safety functions, with redundant processing and diagnostics. |
| Passivation | Safe substitution of input values (typically 0) or output de-energization when a safety I/O fault is detected. |
| Hold-to-run | A control that permits hazardous motion only while it is actively held. |
| Enabling device | A three-position switch that permits motion only in its middle position. Releasing it or squeezing it fully (panic) stops motion. |

### Standards Landscape

Always verify the edition and regional adoption applicable to the machine.

| Standard | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles for machinery. |
| ISO 13849-1 / -2 | Safety-related parts of control systems (design) and validation. Defines safety function characteristics including manual reset and muting. |
| IEC 62061 | Functional safety of electrical, electronic, and programmable systems for machinery (SIL-based). |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines, covering stop categories, restart, and reset behavior. |
| IEC 61496-1/-2/-3 | ESPE requirements, including restart interlock and muting-related provisions. |
| IEC/TS 62046 | Application of protective equipment to detect the presence of persons, including muting guidance. |
| ISO 14119 | Interlocking devices associated with guards, including minimizing defeat (bypass) possibilities. |
| ISO 13850 | Emergency stop principles, including the requirement that resetting an E-stop must not restart the machine. |
| ISO 14118 | Prevention of unexpected start-up. |
| ISO 13855 | Positioning of safeguards with respect to approach speeds. |
| ISO 10218-1/-2 | Industrial robots, including manual reduced-speed operation (commonly 250 mm/s) and enabling devices. |
| ANSI B11.19, ANSI/RIA R15.06, OSHA 29 CFR 1910.212 / 1910.147 | North American safeguarding, robot, and energy-control requirements. |

### Comparing Muting, Bypass, Blanking, and Reset

| Aspect | Muting | Bypass | Blanking | Reset |
| --- | --- | --- | --- | --- |
| Initiator | Process sensors (automatic) | Authorized human | Configuration of the ESPE | Operator action after safe conditions |
| Duration | Seconds, limited by timer | Minutes, time-limited and supervised | Permanent while configured | Instantaneous event |
| Effect | Suspends detection during material passage | Disables or relaxes a safeguard | Ignores a fixed or floating object in the detection field | Re-enables safety outputs |
| Typical risk | Person passes with the material | Safeguard defeated while hazard is live | Reduced detection capability | Restart with a person in the danger zone |
| Typical control | Two or more plausible, independent signals | Mode selector, key, enabling device, timer, reduced speed | Teach-in plus verified resolution | Falling-edge, outside-hazard-zone button |

### Muting

#### Definition and Principle

Muting is the temporary automatic suspension of a safety function by the safety-related parts of the control system. The classic case is a safety light curtain at a conveyor pass-through. The curtain must stop the machine when a person enters, but must not stop it when a pallet enters. The control system distinguishes the two by evaluating signals from muting sensors, which establish that the object is material and not a person, based on sequence, timing, and direction.

#### Typical Applications

- Pallet or product pass-through at robotic palletizing and end-of-line cells
- Automated guided vehicle (AGV) crossings through a guarded boundary
- Material feed and removal on presses and packaging machines
- Machine tool loading through a guarded opening

#### Core Requirements

These are commonly specified requirements. The authoritative set comes from the application standard and the ESPE manufacturer's documentation.

- **Two independent signals.** Muting is initiated only by a valid combination of at least two independent signals in a defined sequence. A single sensor must not be able to start muting.
- **Safety integrity.** The muting function belongs to the safety function and must meet the same PL or SIL as that function, including diagnostics for short circuits, cross-faults, and stuck sensors.
- **Diversity.** Muting sensors should differ in technology or principle (e.g., photoelectric plus inductive or mechanical limit switch) to reduce common-cause failures.
- **Person discrimination.** Sensor positions and sequences must ensure a person cannot realistically trigger the muting condition, either by walking through or by deliberately activating the sensors.
- **Automatic termination.** Muting ends when the material has cleared, or when the maximum muting time expires.
- **Indication.** A muting indicator lamp, visible from the access side, shows that muting is active. Lamp failure is commonly monitored.
- **No muting during faults.** Muting must not start or continue if the ESPE or muting sensors have detected a fault.
- **Limited override.** Override for clearing stuck material is hold-to-run, time-limited, and restricted to authorized personnel.

#### Sensor Configurations

| Configuration | Sensors | Characteristics |
| --- | --- | --- |
| Sequential (4-sensor) | A1, A2 upstream, B1, B2 downstream | Strict sequence evaluation, good person discrimination, supports bidirectional flow with direction logic, requires material longer than the largest sensor gap. |
| Parallel / cross (2-sensor) | Two sensors with crossing beams in front of the ESPE | Lower hardware cost, relies on beam geometry and simultaneity monitoring, commonly used for entry or exit only. |
| T-arrangement (2-sensor) | Two sensors with crossing beams at the ESPE plane | Suitable for bidirectional passage, depends on precise alignment. |
| L-arrangement (2-sensor) | Two sensors, one on each side of the plane | Typically used for exit-only flow. |

[Inference] Which arrangement is acceptable for a given application depends on the application standard, the hazard, and the ESPE or muting-module manufacturer's approved arrangements.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img" aria-label="4-Sensor Sequential Muting Layout (svg_diagram)">
<title>4-Sensor Sequential Muting Layout (svg_diagram)</title>
<rect width="760" height="310" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">4-Sensor Sequential Muting Layout (svg_diagram)</text>
<rect x="30" y="200" width="700" height="24" fill="#cfd4da" stroke="#555555" />
<text x="380" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Conveyor</text>
<rect x="110" y="150" width="150" height="50" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="185" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Pallet (length L)</text>
<line x1="40" y1="130" x2="100" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="40" y="120" font-family="Arial, sans-serif" font-size="11" fill="#37474f">Direction of travel</text>
<line x1="380" y1="55" x2="380" y2="250" stroke="#c62828" stroke-width="3" stroke-dasharray="8 5" />
<text x="380" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">ESPE detection plane</text>
<line x1="200" y1="124" x2="200" y2="200" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="300" y1="124" x2="300" y2="200" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="460" y1="124" x2="460" y2="200" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="560" y1="124" x2="560" y2="200" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="4 3" />
<circle cx="200" cy="110" r="14" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="300" cy="110" r="14" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="460" cy="110" r="14" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="560" cy="110" r="14" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="200" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">A1</text>
<text x="300" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">A2</text>
<text x="460" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">B1</text>
<text x="560" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">B2</text>
<text x="250" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">d12</text>
<text x="510" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">d34</text>
<line x1="300" y1="238" x2="560" y2="238" stroke="#2e7d32" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="430" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">Typical muting window: A2 active until tail clears B2</text>
<text x="380" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Start and release rules are vendor-specific. The window shown is the common pattern.</text>
</svg>

#### Muting State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Armed: A1 active while A2, B1, B2 inactive
    Armed --> Muting: A2 active within sequence window and Enable true
    Armed --> Idle: A1 released, wrong order, or window expired
    Muting --> Muting: material present and timer below maximum
    Muting --> Idle: all muting sensors cleared (normal exit)
    Muting --> Fault: max time exceeded or sequence violation
    Fault --> Idle: sensors cleared and reset accepted
```

#### Timing and Geometry Calculations

Let $v$ be conveyor speed, $L$ the object length, and $x_k$ the position of sensor $k$ along the travel direction, measured from A1. The front edge of the object activates sensor $k$ at

$$t_k^{on} = \frac{x_k}{v}$$

and the tail releases it at

$$t_k^{off} = \frac{x_k + L}{v}$$

Design conditions for a 4-sensor sequential arrangement with ESPE plane at position $x_E$:

- **Continuity.** At least one muting sensor stays active while the object is in the zone. For the largest sensor gap $g_{max}$ (here the A2 to B1 gap, $x_{B1} - x_{A2}$), the object must satisfy $L > g_{max}$.
- **Early start.** Muting begins before the front edge reaches the ESPE, so $x_{A2} < x_E$.
- **Late end.** The tail clears the ESPE before muting ends, so $x_E \le x_{B2}$.
- **Sequence window.** The inter-sensor time satisfies $\frac{x_{A2}-x_{A1}}{v} \le T_{seq}$ and also exceeds the sensor response and debounce time.
- **Muting duration.** The window from A2 activation to B2 release is

$$T_{mute} = \frac{x_{B2} - x_{A2} + L}{v}$$

The configured maximum muting time must exceed $T_{mute}$ with margin for conveyor speed variation, while remaining short enough to limit exposure if material jams.

**Example**

Conveyor speed $v = 0.5\ \text{m/s}$, pallet length $L = 1.2\ \text{m}$. Sensor positions from A1: $x_{A1}=0$, $x_{A2}=0.3\ \text{m}$, $x_E = 0.7\ \text{m}$, $x_{B1}=1.1\ \text{m}$, $x_{B2}=1.4\ \text{m}$.

- Continuity: $g_{max} = 1.1 - 0.3 = 0.8\ \text{m}$, and $L = 1.2\ \text{m} > 0.8\ \text{m}$ ✓
- Early start: $0.3 < 0.7$ ✓
- Late end: $0.7 \le 1.4$ ✓
- $T_{mute} = \frac{1.4 - 0.3 + 1.2}{0.5} = 4.6\ \text{s}$

**Output**

| Event | Time (s) | State |
| --- | --- | --- |
| A1 on (front edge) | 0.0 | Armed |
| A2 on | 0.6 | Muting active, lamp on |
| ESPE plane interrupted | 1.4 | Muting active, OSSDs may switch OFF but stop is suppressed |
| B1 on | 2.2 | Muting active |
| A1 off (tail) | 2.4 | Muting active |
| B2 on | 2.8 | Muting active |
| A2 off | 3.0 | Muting active |
| ESPE plane cleared (tail) | 3.8 | Muting active |
| B1 off | 4.6 | Muting active |
| B2 off (all cleared) | 5.2 | Idle, muting ended |

Sensor coverage is continuous from 0.0 s to 5.2 s, and the ESPE interruption (1.4 to 3.8 s) lies fully inside the muting window (0.6 to 5.2 s), which is $4.6\ \text{s}$ long.

#### Muting Lamp, Override, and Direction Logic

- **Muting lamp.** Typically mounted where it is visible from all approach sides, and often monitored so that a burned-out lamp inhibits muting.
- **Direction logic.** For bidirectional flow, the sensor activation order (A to B or B to A) determines direction. Each direction requires its own valid sequence, and an exit-direction sequence must not be accepted as an entry.
- **Override (muting restart or clearing).** Used when material stops in the detection field, leaving the ESPE interrupted with muting conditions no longer valid. Typical safeguards are as follows:
  - Initiated by a key switch or protected pushbutton, preferably hold-to-run.
  - Allowed only when the area is visible and clear of personnel.
  - Time-limited, with the lamp flashing to indicate override.
  - Automatically cancelled when the ESPE returns to the clear state or the timer expires.
  - Logged or otherwise monitored where required by the risk assessment.
- **Tailgating.** A person following a load through the opening is a known threat. Mitigations include minimum gap spacing between loads, directional sensing, physical tunnel guarding, and sensors that detect the gap between loads.

#### Illustrative Structured Text for Sequential Muting

The following is a teaching sketch of the state machine. Production muting must be implemented with certified safety function blocks or certified muting modules on a safety controller. Behavior varies by vendor, sensor type, and standard.

```pascal
FUNCTION_BLOCK FB_SeqMuting4
VAR_INPUT
    Enable       : BOOL;   // muting permitted (mode, key, no active fault)
    ESPE_Healthy : BOOL;   // ESPE reports no internal fault
    A1, A2       : BOOL;   // upstream muting sensors (TRUE = material detected)
    B1, B2       : BOOL;   // downstream muting sensors
    Reset        : BOOL;   // validated reset pulse (edge/time checks done elsewhere)
END_VAR
VAR_OUTPUT
    MutingActive : BOOL;
    MutingLamp   : BOOL;
    Fault        : BOOL;
END_VAR
VAR
    State     : INT := 0;   // 0 Idle, 1 Armed, 2 Muting, 3 Fault
    tSeq      : TON;
    tMax      : TON;
    AnySensor : BOOL;
END_VAR
VAR CONSTANT
    T_SEQ_WINDOW : TIME := T#4s;
    T_MUTE_MAX   : TIME := T#60s;
END_VAR

AnySensor := A1 OR A2 OR B1 OR B2;
tSeq(IN := (State = 1), PT := T_SEQ_WINDOW);
tMax(IN := (State = 2), PT := T_MUTE_MAX);

CASE State OF
    0: // Idle
        MutingActive := FALSE;
        Fault := FALSE;
        IF Enable AND ESPE_Healthy AND A1 AND NOT (A2 OR B1 OR B2) THEN
            State := 1;
        END_IF;

    1: // Armed: A1 seen first, waiting for A2
        MutingActive := FALSE;
        IF A1 AND A2 AND NOT (B1 OR B2) AND Enable AND ESPE_Healthy THEN
            State := 2;
        ELSIF (NOT A1) OR tSeq.Q OR B1 OR B2 THEN
            State := 0;   // invalid sequence: no muting granted
        END_IF;

    2: // Muting
        MutingActive := TRUE;
        IF tMax.Q OR (NOT Enable) OR (NOT ESPE_Healthy) OR (B2 AND NOT B1) THEN
            State := 3;
        ELSIF NOT AnySensor THEN
            State := 0;   // normal exit
        END_IF;

    3: // Fault
        MutingActive := FALSE;
        Fault := TRUE;
        IF (NOT AnySensor) AND Reset THEN
            State := 0;
        END_IF;
END_CASE;

MutingLamp := MutingActive;   // lamp feedback monitoring is done externally
```

### Bypass

#### Definition and Legitimate Use

A bypass is an intentional, temporary disabling or overriding of a safeguard or safety function. Unlike muting, it is initiated by a person and not by process signals, so it must be governed by technical controls and administrative procedures. Legitimate scenarios include:

- Commissioning, where interlocked guards are open while axes are moved at reduced speed.
- Fault finding, where a failed sensor must be isolated while a compensating measure is in place.
- Maintenance tasks that require access with a protective device deactivated but other protection active.

Defeating a safeguard outside these controlled mechanisms (jumpers, taped switches, spare actuators, magnets on interlocks) is tampering. ISO 14119 requires designers to minimize the possibility of such defeat, for example through coded actuators, concealed mounting, or monitored guard systems.

#### Design Principles

1. **Avoid the need.** Design so that setup, adjustment, and maintenance can be done without disabling protection, for example by providing a dedicated mode with an alternative protective measure.
2. **Never bypass emergency stop.** Bypass must not be able to suppress an emergency stop function.
3. **Restrict access.** Use a mode selector plus a key switch, credential, or equivalent, protected against unauthorized or accidental use.
4. **Replace, don't just remove.** While a safeguard is bypassed, provide compensating measures: hold-to-run or enabling device, reduced speed, limited force, and limited motion range.
5. **Time-limit and indicate.** An active bypass is time-limited and visibly indicated (e.g., a flashing lamp), and it ends automatically.
6. **Monitor in the safety function.** The bypass path itself is safety-related and must be implemented in the safety controller with sufficient integrity, never as a standard-PLC logic override.
7. **Require reset on exit.** Returning to normal operation requires a deliberate reset sequence, as defined in the Reset section below.
8. **No forcing of safety I/O.** Forcing in standard PLC logic is an uncontrolled bypass. Safety CPUs typically block forcing of safety I/O or protect it by password and safety signature. [Unverified] Specific behavior depends on the platform and version.

#### Control Modes and Bypass Permissions

| Mode | Typical Protection State | Bypass Allowed | Typical Compensating Measures |
| --- | --- | --- | --- |
| Automatic | All safeguards active | None | Not applicable |
| Manual / setup (e.g., robot T1) | Guard interlocks may be relaxed | Limited, per mode design | Reduced speed (commonly 250 mm/s for robots), enabling device, local control |
| Maintenance | Specific interlocks bypassed | Controlled, time-limited | Enabling device, hold-to-run, area lockout, supervisor permit |
| Fault finding | Specific device isolated | Controlled, logged | Alternative protective measure, restricted motion, supervision |

Mode selection must itself be safety-rated, and selecting a mode must not cause motion by itself.

#### Bypass Authorization Flow

```mermaid
flowchart TD
    A["Bypass requested"] --> B{"Maintenance mode selected?"}
    B -- "No" --> X["Deny and log attempt"]
    B -- "Yes" --> C{"Authorized key or credential?"}
    C -- "No" --> X
    C -- "Yes" --> D{"Enabling device held in middle position?"}
    D -- "No" --> X
    D -- "Yes" --> E["Activate bypass - reduced speed and hold-to-run only"]
    E --> F{"Timer expired, mode changed, or enabling released?"}
    F -- "No" --> E
    F -- "Yes" --> G["Deactivate bypass and return to safe state"]
    G --> H["Require reset before restart"]
```

**Example**

Illustrative bypass supervision logic. In a real system this logic belongs in the safety program, and `BypassActive` should relax only the specific interlock the risk assessment allows, never an emergency stop.

```pascal
FUNCTION_BLOCK FB_TimedBypass
VAR_INPUT
    ModeMaintenance : BOOL;  // from safety-rated mode selector
    KeyAuthorized   : BOOL;  // key switch or authenticated credential
    EnableDevice    : BOOL;  // 3-position device in middle position
    EStopOK         : BOOL;  // no emergency stop active
    RequestBypass   : BOOL;
    Clock1Hz        : BOOL;  // flasher
END_VAR
VAR_OUTPUT
    BypassActive  : BOOL;
    BypassLamp    : BOOL;
    BypassExpired : BOOL;
END_VAR
VAR
    tLimit : TON;
    Permit : BOOL;
END_VAR

Permit := ModeMaintenance AND KeyAuthorized AND EnableDevice AND EStopOK;
tLimit(IN := BypassActive, PT := T#5m);

IF Permit AND RequestBypass AND NOT BypassExpired THEN
    BypassActive := TRUE;
END_IF;

IF (NOT Permit) OR tLimit.Q THEN
    BypassActive := FALSE;
END_IF;

IF tLimit.Q THEN
    BypassExpired := TRUE;
END_IF;

IF NOT KeyAuthorized THEN
    BypassExpired := FALSE;   // re-arm only after key removal
END_IF;

BypassLamp := BypassActive AND Clock1Hz;
```

#### Administrative Controls

Technical controls are necessary but not sufficient. Typical administrative controls include:

- A bypass register recording who, what, why, when, and for how long.
- A permit-to-work or supervisor authorization for non-routine bypass.
- Risk assessment for each foreseeable bypass scenario.
- Training and competence requirements for personnel allowed to operate bypass.
- Management of change so that any new bypass is reviewed.
- Periodic audits to detect physical defeat (jumpers, taped switches) as well as logical defeat.

### Reset

#### Definition and Types

A reset function restores the safety function after a protective stop or detected fault, once the cause has been removed. Reset is not the same as start: the reset re-enables the safety outputs, but the machine must then require a separate start command.

| Type | Behavior | Typical Use |
| --- | --- | --- |
| Automatic reset | Outputs re-enable as soon as inputs return to a safe state. | Only where risk assessment shows no person can be exposed after restoration, such as certain point-of-operation devices where the body cannot pass fully through the field. |
| Manual reset | A deliberate operator action re-enables outputs. | Perimeter guarding, E-stops, light curtains where a person can stand behind the plane. |
| Monitored manual reset | Reset is accepted only on a valid sequence (button open, pressed within a time window, then released). | Default for most safety applications. |
| Fault reset (diagnostic acknowledgment) | Clears a latched fault after the cause is removed. | Discrepancy faults, stuck contacts, feedback-loop faults. |
| I/O re-integration | Acknowledges return to normal after passivation. | Safety I/O after wiring or module faults. |

#### Core Requirements of a Manual Reset

The following are commonly specified features for the manual reset function. They paraphrase the intent of ISO 13849-1, IEC 60204-1, IEC 61496-1, and ISO 13850, so check the exact wording in the applicable edition.

- A separate, manually operated device within the safety-related control system.
- Accepted only when all safety functions and safety devices are operative.
- Never initiates motion or a hazardous situation by itself, because a start command is separate.
- Located outside the danger zone, out of reach from inside it, and with a clear view of the whole danger zone from the reset position.
- Protected against inadvertent operation (recessed, guarded, or otherwise designed to prevent accidental activation).
- Evaluated on the falling edge and within a plausible pulse-width window, so that a welded contact, shorted wire, or taped-down button cannot produce a reset.

If the danger zone cannot be fully seen from the reset position, additional measures are needed, such as a reset per zone, area scanning or presence verification, or a two-step procedure that confirms the area is clear.

#### Reset Contexts

- **Emergency stop.** ISO 13850 requires that resetting the E-stop device must not itself restart the machine. Reset only clears the latched stop state and a separate start is required.
- **Interlocked guard.** Closing a guard door must not restart a hazardous function by itself. This is the restart interlock principle, and an exception is possible only where no person can be inside once the guard is closed.
- **Light curtain, scanner, or safety mat.** A restart interlock is required when a person can pass the detection plane and remain in the danger zone undetected.
- **Fault reset.** After a dangerous failure detection, such as a contact discrepancy, reset is permitted only after the fault cause is eliminated and the diagnostic is verified.
- **Drive safe torque off (STO).** Removing STO normally requires a restart command to the drive in addition to re-enabling the safety path (per IEC 61800-5-2 behavior). [Unverified] Details vary by drive manufacturer.
- **Power-up.** Safety outputs normally remain off after power-up until a valid reset is given, unless a risk assessment justifies automatic start.

#### Reset State Machine

```mermaid
stateDiagram-v2
    [*] --> SafeState: power-up or safety trip
    SafeState --> ConditionsMet: all safety inputs healthy and no latched faults
    ConditionsMet --> ResetReady: reset lamp flashes
    ResetReady --> SafeState: any safety condition lost
    ResetReady --> Enabled: valid reset pulse then release
    Enabled --> SafeState: safety demand or fault
    Enabled --> [*]: machine requires separate start command
```

#### Selecting the Reset Type

Guidance only. The final determination comes from the risk assessment.

| Safeguard / Situation | Typical Reset Choice |
| --- | --- |
| Emergency stop | Manual, monitored |
| Interlocked guard with full-body access | Manual, monitored |
| Perimeter light curtain or scanner | Manual, monitored, with view of the zone |
| Point-of-operation light curtain, body cannot stand behind the plane | Automatic may be acceptable if justified |
| Safety mat | Manual, monitored |
| After latched fault | Manual with diagnostic confirmation |
| Power-up | Manual in most designs |

#### Monitored Reset Implementation

The block below is an illustrative sketch of a falling-edge, time-windowed monitored manual reset. The window values (100 ms to 3 s) are common examples and not mandated values. Use certified safety function blocks or modules in production, and verify the logic against the platform's reset and diagnostic behavior.

```pascal
FUNCTION_BLOCK FB_MonitoredReset
VAR_INPUT
    SafetyConditionOK : BOOL;   // all safety inputs healthy and not tripped
    FaultPresent      : BOOL;   // any latched safety fault
    ResetButton       : BOOL;   // reset pushbutton (NO contact)
END_VAR
VAR_OUTPUT
    SafeOut       : BOOL;       // safety enable (latched)
    ResetRequired : BOOL;       // drive a flashing reset lamp with this
END_VAR
VAR
    tMin       : TON;
    tMax       : TON;
    fTrig      : F_TRIG;
    WindowOK   : BOOL;
    ResetValid : BOOL;
END_VAR

tMin(IN := ResetButton, PT := T#100ms);   // reject glitches and EMI
tMax(IN := ResetButton, PT := T#3s);      // reject stuck or taped-down button

IF ResetButton AND tMin.Q AND NOT tMax.Q THEN
    WindowOK := TRUE;
END_IF;
IF tMax.Q THEN
    WindowOK := FALSE;
END_IF;

fTrig(CLK := ResetButton);                // reset acts on release
ResetValid := fTrig.Q AND WindowOK;

IF NOT ResetButton THEN
    WindowOK := FALSE;                    // cleared after the evaluation above
END_IF;

IF NOT SafetyConditionOK THEN
    SafeOut := FALSE;                     // trip is immediate
ELSIF ResetValid AND NOT FaultPresent THEN
    SafeOut := TRUE;                      // enables safety path, not motion
END_IF;

ResetRequired := SafetyConditionOK AND (NOT SafeOut) AND (NOT FaultPresent);
```

Initial value of `SafeOut` is FALSE, so a reset is required after power-up.

### Interplay of the Three Functions

| Situation | Required Behavior |
| --- | --- |
| Muting times out | The system goes to a fault or safe state, and clearing it requires cleared sensors plus a valid reset. |
| Muting override used | Hold-to-run, time-limited, and ends in a reset-required state once normal conditions return. |
| Bypass expires or is cancelled | Safeguards are restored immediately, and restart requires reset plus a separate start command. |
| Bypass active and E-stop pressed | The E-stop is never bypassed, and the machine stops. |
| Mode changes from maintenance to automatic | Bypass is cancelled and a reset is required before auto operation. |
| Safety I/O passivated | The affected function is safe, and re-integration or acknowledgment is needed after the fault is cleared. |

### Platform Implementation Notes

Function block names and parameters vary by vendor and version. Confirm against the current documentation of the specific platform.

| Platform / Standard | Relevant Elements (examples) |
| --- | --- |
| PLCopen Safety | `SF_MutingSeq`, `SF_MutingPar`, `SF_MutingPar_2Sensor`, `SF_EmergencyStop`, `SF_GuardMonitoring`, `SF_ESPE`, `SF_ModeSelector`, `SF_EnableSwitch`, `SF_OutControl` (inputs for reset and restart behavior). |
| Siemens (Distributed Safety / Safety Advanced) | `ESTOP1` with `ACK_NEC`, `ACK`, and `ACK_REQ`, muting blocks, acknowledgment blocks such as `ACK_OP` and `ACK_GL`, and F-I/O re-integration via `ACK_REI`. |
| Rockwell (GuardLogix) | Safety instructions with reset and reset-required handling, light curtain and muting-capable stop instructions (e.g., dual-channel stop with test and mute), and dedicated muting safety relays. |
| Dedicated safety relays / modular safety controllers | Muting modules and safety relay start types: automatic, manual, and monitored manual. |
| Safety networks (PROFIsafe, CIP Safety, FSoE) | Transport safety signals, including reset and acknowledgment, between safe devices and controller. |

### Verification and Validation

Validation per ISO 13849-2 (or the equivalent IEC 62061 verification) should include functional testing and fault injection.

| Function | Test | Expected Result |
| --- | --- | --- |
| Muting | Pass a correctly sequenced test load | Muting starts and ends correctly, with no stop. |
| Muting | Present a person-sized test piece, or walk a person through | The machine stops. |
| Muting | Activate sensors in the wrong order, or one sensor only | No muting is granted. |
| Muting | Hold a sensor active or block the path | Maximum muting time expires and a safe state follows. |
| Muting | Disconnect a muting sensor or short two signals | The fault is detected and muting is inhibited. |
| Muting | Remove the muting lamp | The fault is detected (if lamp monitoring is specified). |
| Muting override | Use override with area occupied or timer expired | Rejected or cancelled according to design. |
| Bypass | Attempt without mode or key | Rejected. |
| Bypass | Release the enabling device | Bypass ends and motion stops. |
| Bypass | Let the timer expire | The safeguard is restored and re-authorization is required. |
| Reset | Hold the button down or tape it | No reset is accepted. |
| Reset | Short-press below the minimum window | No reset is accepted. |
| Reset | Reset with a safety input still tripped or a fault latched | Rejected. |
| Reset | Reset at power-up | No motion occurs, only the safety enable is granted. |
| Reset | Check the view from the reset position | The whole danger zone is visible. |

Document results, test equipment, and the software version tested, and repeat the relevant tests after any change.

### Common Design Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Muting sensors reachable or triggerable by a person | A person can start muting deliberately | Reposition, shield, or use diverse sensing and sequence logic. |
| Both muting sensors on a shared cable or power | A single fault disables both signals | Separate wiring and add diagnostics. |
| Identical sensor type for both channels | Common-cause failure | Use diverse technologies. |
| No maximum muting time | Indefinite suspension if the load jams | Configure a time limit and a safe fault state. |
| Reset button visible or reachable only from inside the cell | Restart with a person inside | Relocate outside the zone with clear view. |
| Reset on rising edge or level | A stuck or taped button causes reset | Use falling edge with a time window. |
| Bypass implemented in standard PLC logic | The safety function is defeated without integrity | Implement in the safety program. |
| Key left in the bypass switch | Bypass available to anyone | Use captive-key concepts and procedural control. |
| Forcing used to defeat sensors | Uncontrolled and unlogged bypass | Block forcing and use the controlled bypass path. |
| Reset also starts the machine | Unexpected start-up | Separate reset and start commands. |

### Documentation and Lifecycle

- Record each function in the safety requirements specification with its safety function description, required PL or SIL, response time, and fault reactions.
- Document timing parameters (sequence window, maximum muting time, bypass limits, reset window) and the rationale for each value.
- Retain the risk assessment showing why automatic reset, muting, or each bypass scenario is acceptable.
- Maintain the bypass register, and apply management of change to any logic or parameter modification.
- Provide operator and maintenance instructions describing correct use of muting override, bypass, and reset.
- Schedule periodic functional testing and inspection, including checks for physical defeat.

**Key Points**

- Muting is automatic and process-driven, bypass is manual and human-driven, and reset re-enables protection after a safe stop. Each must be engineered to the integrity of the safety function it affects.
- Muting requires at least two independent, plausible signals in a defined sequence, with timing limits, lamp indication, and fault diagnostics.
- Sensor geometry matters: the continuity condition $L > g_{max}$, the early-start and late-end conditions, and the sequence window determine whether muting is valid.
- Bypass should be avoided by design. When unavoidable, it needs mode selection, authorization, an enabling device or hold-to-run, reduced hazard, a time limit, indication, and a reset on exit. Emergency stop is never bypassed.
- Reset must be manual (or justified automatic), outside the danger zone with a full view, falling-edge evaluated with a time window, and never combined with a start command.
- Implement all three functions in a safety-rated controller using certified blocks or modules, then verify with functional tests and fault injection.

**Conclusion**

Muting, bypass, and reset are the points where a safety system meets real production, maintenance, and human behavior. Well-designed muting lets material flow without exposing people. Well-controlled bypass supports maintenance without normalizing defeat of protection. A correctly implemented monitored reset prevents unintended restart after a protective stop. Treating each as a safety function, with defined requirements, diagnostics, validation, and procedural control, keeps the machine's protective measures effective throughout its lifecycle. Verify all parameters, block behavior, and standard clauses against the current editions and the specific product documentation for the application.

**Related Topics**

- Safety light curtain selection and safe distance calculation (ISO 13855)
- Blanking (fixed and floating) and resolution verification
- Safety mode selectors, enabling devices, and hold-to-run controls
- Emergency stop circuit design and stop categories (IEC 60204-1)
- Interlocked guard design, coded actuators, and defeat prevention (ISO 14119)
- Restart interlock and prevention of unexpected start-up (ISO 14118)
- Safety function block libraries (PLCopen Safety) and certified safety instructions
- Performance Level determination and verification (ISO 13849-1) and SIL (IEC 62061)
- Safe torque off and drive-integrated safety functions
- Safety networks and safe I/O passivation and re-integration
- Validation planning and fault-injection testing (ISO 13849-2)
- Bypass management procedures and lockout/tagout integration