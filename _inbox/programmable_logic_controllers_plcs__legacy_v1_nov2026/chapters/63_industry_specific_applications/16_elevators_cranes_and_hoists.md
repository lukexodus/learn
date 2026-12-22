## Elevators, Cranes, and Hoists


### Overview

Elevators, cranes, and hoists are **vertical and overhead material/personnel transport systems**. They share one core problem: moving a suspended or supported mass safely under controlled speed, position, and torque, with a mechanical brake as the last line of defense. A Programmable Logic Controller (PLC) is a ruggedized industrial computer that executes cyclic scan logic (read inputs, run program, write outputs). In these systems it coordinates sequencing, positioning, interlocks, drive commands, and diagnostics. Dedicated safety circuits or safety-rated controllers handle the functions whose failure could injure people or drop a load.

| Attribute | Elevators | Overhead/Gantry Cranes | Hoists (stand-alone) |
| --- | --- | --- | --- |
| Primary hazard | Passenger entrapment, free fall, door/shaft hazards | Load drop, collision, swing, overload | Load drop, overtravel, brake failure |
| Motions | 1 axis (car) + door axes | Hoist, trolley, bridge (and slew on jib/tower types) | 1 axis (hoist), optional trolley |
| Positioning | Floor-accurate (mm level) | Moderate; operator-guided or automatic | Limit-based, operator-guided |
| Typical drive | VVVF (variable-voltage variable-frequency) AC drive, closed-loop | VFD, wound-rotor with resistors, 2-speed contactor | 2-speed, VFD, or single speed |
| Governing standards (examples) | EN 81-20/-50, ASME A17.1/CSA B44 | IEC 60204-32, EN 15011, ASME B30.2, ISO 4301/FEM | EN 14492-2, ASME B30.16, ASME B30.17 |
| Safety philosophy | Safety chain plus governor, safety gear, UCM protection | Limiters, brakes, overload protection, E-stop | Brake, limit switches, overload clutch/limiter |

**Key Points**

- The PLC provides **control** (sequencing, dispatch, speed references, diagnostics). **Safety functions** must meet the integrity level required by the applicable standard (for example, Performance Level (PL) d/e under ISO 13849-1 or SIL 2/3 under IEC 62061/IEC 61508) through safety relays, safety PLCs, or certified safety drive functions.
- Mechanical protection (brakes, overspeed governors, safety gears, overload clutches) is independent of the PLC and must work even if every electronic component fails.
- Always verify local code, edition, and authority-having-jurisdiction requirements. Whether a programmable system may perform a given safety function varies by standard edition and jurisdiction.

### System Architecture

(svg_diagram) Elevator Control Architecture is shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Elevator Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Elevator Control Architecture (svg_diagram)</text>
<rect x="20" y="50" width="160" height="70" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="100" y="75" text-anchor="middle" fill="#111111" font-weight="bold">Hall / Car Calls</text>
<text x="100" y="94" text-anchor="middle" fill="#111111">Buttons, card readers,</text>
<text x="100" y="109" text-anchor="middle" fill="#111111">load weighing</text>
<rect x="20" y="140" width="160" height="70" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="100" y="165" text-anchor="middle" fill="#111111" font-weight="bold">Position Sensing</text>
<text x="100" y="184" text-anchor="middle" fill="#111111">Encoder, door-zone,</text>
<text x="100" y="199" text-anchor="middle" fill="#111111">slowdown, final limits</text>
<rect x="20" y="230" width="160" height="70" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="100" y="255" text-anchor="middle" fill="#111111" font-weight="bold">Door Operator</text>
<text x="100" y="274" text-anchor="middle" fill="#111111">Open/close limits,</text>
<text x="100" y="289" text-anchor="middle" fill="#111111">light curtain, locks</text>
<rect x="290" y="80" width="200" height="150" rx="8" fill="#fff4e0" stroke="#c05621" stroke-width="2" />
<text x="390" y="105" text-anchor="middle" fill="#111111" font-weight="bold">Control PLC</text>
<text x="390" y="127" text-anchor="middle" fill="#111111">Call registration</text>
<text x="390" y="145" text-anchor="middle" fill="#111111">Dispatch / direction logic</text>
<text x="390" y="163" text-anchor="middle" fill="#111111">Door sequencing</text>
<text x="390" y="181" text-anchor="middle" fill="#111111">Speed / target commands</text>
<text x="390" y="199" text-anchor="middle" fill="#111111">Diagnostics / event log</text>
<rect x="290" y="270" width="200" height="90" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="390" y="295" text-anchor="middle" fill="#111111" font-weight="bold">Safety Chain / Safety PLC</text>
<text x="390" y="315" text-anchor="middle" fill="#111111">Door locks, governor, final</text>
<text x="390" y="331" text-anchor="middle" fill="#111111">limits, E-stop, STO, UCM</text>
<rect x="590" y="50" width="170" height="80" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="675" y="75" text-anchor="middle" fill="#111111" font-weight="bold">VVVF Drive</text>
<text x="675" y="94" text-anchor="middle" fill="#111111">Speed profile, torque,</text>
<text x="675" y="109" text-anchor="middle" fill="#111111">STO input, regen</text>
<rect x="590" y="160" width="170" height="70" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="675" y="185" text-anchor="middle" fill="#111111" font-weight="bold">Motor + Machine Brake</text>
<text x="675" y="204" text-anchor="middle" fill="#111111">Traction sheave, ropes</text>
<text x="675" y="219" text-anchor="middle" fill="#111111">Car, counterweight</text>
<rect x="590" y="270" width="170" height="90" rx="6" fill="#f2f2f2" stroke="#555555" />
<text x="675" y="295" text-anchor="middle" fill="#111111" font-weight="bold">Mechanical Safeguards</text>
<text x="675" y="315" text-anchor="middle" fill="#111111">Overspeed governor,</text>
<text x="675" y="331" text-anchor="middle" fill="#111111">safety gear, buffers</text>
<line x1="180" y1="85" x2="288" y2="120" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="180" y1="175" x2="288" y2="165" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="180" y1="265" x2="288" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="490" y1="120" x2="588" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="675" y1="130" x2="675" y2="158" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="390" y1="270" x2="390" y2="232" stroke="#c53030" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="490" y1="315" x2="588" y2="110" stroke="#c53030" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="590" y1="315" x2="492" y2="315" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<text x="540" y="380" text-anchor="middle" fill="#444444">Red dashed: safety path to STO / brake, independent of normal control</text>
</svg>

### Elevator Control

#### Elevator Types and Their Control Implications

- **Traction elevators** use a machine-room or machine-room-less (MRL) hoisting machine with ropes over a sheave and a counterweight. Most mid- and high-rise systems use this type.
- **Hydraulic elevators** use a pump and valve block driving a piston. The PLC controls pump motor start (star-delta or soft starter), up/down valves, leveling valves, oil temperature, and low-pressure/stall protection. Valve timing, not drive profiles, determines ride comfort.
- **Group systems** coordinate several cars under a dispatcher (collective, destination dispatch, or AI-assisted algorithms).

#### Typical I/O

| Category | Examples |
| --- | --- |
| Digital inputs | Car calls, hall up/down calls, door open/close limits, door-zone sensors (DZ), up/down slowdown limits, terminal final limits, inspection switch, fire-service key switches, safety chain status feedback, brake feedback, drive-ready/fault, load-weighing thresholds (light/full/overload) |
| Analog inputs | Car load (load cell), motor temperature, hydraulic oil temperature |
| High-speed/encoder inputs | Incremental or absolute (SSI, EnDat, BiSS) encoders on the sheave, or shaft-mounted absolute position systems (magnetic tape, coded tape) |
| Digital outputs | Main contactors (if used), drive run/direction/speed-select, brake control, door open/close commands, hall lanterns, car position indicator, gong, fan/lighting |
| Serial/network | Group controller link, car-top and car-panel nodes (CAN-based networks such as CANopen Lift per CiA 417 are common), drive fieldbus, building management (BACnet/Modbus) |

#### Position Measurement

A PLC needs a reliable position reference in meters or counts.

- **Incremental encoder plus shaft landmarks:** The encoder counts pulses. Floor-level magnets or vanes re-synchronize the count and verify it at each floor. A **corrective run** to a known reference (for example, the bottom terminal floor) is required after power loss.
- **Absolute shaft system:** A tape or coded track gives absolute position at standstill and during travel, with no homing needed.
- **Door-zone (DZ) sensors:** Two sensors straddling a floor vane indicate the car is within the permitted door-opening zone (typically ±150–250 mm depending on standard and design). They also gate pre-opening and re-leveling.

Distance conversion, with $D_s$ the sheave diameter, $R$ the roping ratio, and $N_{ppr}$ the encoder pulses per revolution:

$$\Delta x = \frac{\pi D_s}{R \cdot N_{ppr}} \cdot \Delta N$$

where $\Delta N$ is the number of counted pulses (after any quadrature multiplication, for example $\times4$).

#### Collective Control Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| Single automatic | Serves one call at a time; ignores others until complete | Small freight, legacy |
| Down collective | Stops for car calls in both directions but answers only down hall calls going down, up hall calls only to return upward | Low-traffic residential (historic) |
| Full (selective) collective | Answers hall calls in the travel direction, then reverses at the last call | Most modern single-car/duplex/simplex systems |
| Duplex/Group | Two or more cars coordinated, assignment by estimated time of arrival | Medium/large buildings |
| Destination dispatch | Passengers enter the destination at the lobby; the system assigns a car | High-traffic offices |

**Direction Logic (Full Collective):**

1. Keep the current direction while any registered request (car call, or hall call in the same direction) exists ahead of the car.
2. If none exist ahead but a hall call in the opposite direction exists farther ahead, continue to the farthest such call.
3. Otherwise reverse if requests exist behind the car; else go idle.

#### Elevator Car State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Idle: Self-test OK and position valid
    Init --> CorrectiveRun: Position invalid
    CorrectiveRun --> Idle: Reference reached
    Idle --> CloseDoors: Call registered
    CloseDoors --> PrepareRun: Doors locked and safety chain OK
    PrepareRun --> Accelerate: Drive ready and brake released
    Accelerate --> Cruise: Rated speed reached
    Cruise --> Decelerate: Slowdown point reached
    Decelerate --> Leveling: Creep speed in door zone
    Leveling --> BrakeSet: Speed zero at floor
    BrakeSet --> OpenDoors
    OpenDoors --> Dwell: Doors fully open
    Dwell --> CloseDoors: Timeout or calls pending
    Dwell --> Idle: No calls
    Accelerate --> Fault: Safety or drive fault
    Cruise --> Fault: Safety or drive fault
    Decelerate --> Fault: Safety or drive fault
    Fault --> Init: Reset and conditions cleared
```

#### Speed Profile and Slowdown Distance

Passenger comfort depends on limiting acceleration $a$ and jerk $j$ (rate of change of acceleration). Typical comfort-oriented design values are roughly $a \le 1.0\ \mathrm{m/s^2}$ and $j \le 1.0$–$1.5\ \mathrm{m/s^3}$, though values vary by product and application. For a symmetric S-curve deceleration from speed $v$ to zero, the required distance is:

$$d_{dec} = \frac{v^2}{2a} + \frac{v\,a}{2j}$$

**Example:** For $v = 1.6\ \mathrm{m/s}$, $a = 0.8\ \mathrm{m/s^2}$, $j = 1.0\ \mathrm{m/s^3}$:

$$d_{dec} = \frac{1.6^2}{2 \cdot 0.8} + \frac{1.6 \cdot 0.8}{2 \cdot 1.0} = 1.6 + 0.64 = 2.24\ \mathrm{m}$$

The control must start deceleration at least this distance (plus creep distance and a margin) before the target floor level.

Many installations let the drive generate the S-curve internally and send only a speed/target command and a "decelerate now" or "distance-to-go" signal. Others stream a position-based reference from the controller. Behavior and tuning interfaces vary by drive manufacturer.

#### Motor Power Estimate

With a counterweight balanced at the balance factor $\phi$ (typically 0.4–0.5 of rated load $Q$), full-load shaft power is approximately:

$$P = \frac{(1-\phi)\,Q\,g\,v}{\eta}$$

**Example:** $Q = 1000\ \mathrm{kg}$, $v = 1.6\ \mathrm{m/s}$, $\phi = 0.45$, $\eta = 0.75$:

$$P = \frac{0.55 \cdot 1000 \cdot 9.81 \cdot 1.6}{0.75} \approx 11.5\ \mathrm{kW}$$

This is a first-pass estimate. Final sizing needs acceleration torque, rope and sheave inertia, duty cycle, and thermal checks.

#### Traffic Estimation

A common estimate of the expected number of stops for $P$ passengers over $N$ upper floors (uniform destinations assumed) is:

$$S_1 = N - N\left(\frac{N-1}{N}\right)^{P}$$

**Example:** $N = 10$, $P = 8$: $S_1 = 10 - 10(0.9)^8 \approx 5.7$ stops.

#### Structured Text: Direction and Target Selection

The following Structured Text (ST, the IEC 61131-3 text language) function block implements full-collective target selection for an 8-floor installation. Floors are indexed 1–8.

```iecst
FUNCTION_BLOCK FB_CollectiveTarget
VAR_INPUT
    iPos      : INT;                    // current floor (last floor passed or stopped at), 1..8
    iDirPrev  : INT;                    // previous direction: +1 up, -1 down, 0 none
END_VAR
VAR_IN_OUT
    aCar : ARRAY[1..8] OF BOOL;         // car calls
    aUp  : ARRAY[1..8] OF BOOL;         // hall up calls
    aDn  : ARRAY[1..8] OF BOOL;         // hall down calls
END_VAR
VAR_OUTPUT
    iTarget : INT;                      // next stop floor (0 = none)
    iDir    : INT;                      // +1, -1, 0
END_VAR
VAR
    i : INT;
    xAbove, xBelow : BOOL;
END_VAR

xAbove := FALSE; xBelow := FALSE; iTarget := 0;

FOR i := 1 TO 8 DO
    IF aCar[i] OR aUp[i] OR aDn[i] THEN
        IF i > iPos THEN xAbove := TRUE; END_IF
        IF i < iPos THEN xBelow := TRUE; END_IF
    END_IF
END_FOR

// Choose direction (keep direction while work remains ahead)
IF iDirPrev >= 0 AND xAbove THEN
    iDir := 1;
ELSIF iDirPrev <= 0 AND xBelow THEN
    iDir := -1;
ELSIF xAbove THEN
    iDir := 1;
ELSIF xBelow THEN
    iDir := -1;
ELSE
    iDir := 0;
END_IF

// Choose target
IF iDir = 1 THEN
    // nearest car call or up call above
    FOR i := iPos + 1 TO 8 DO
        IF iTarget = 0 AND (aCar[i] OR aUp[i]) THEN iTarget := i; END_IF
    END_FOR
    // otherwise farthest down call above (turnaround)
    IF iTarget = 0 THEN
        FOR i := iPos + 1 TO 8 DO
            IF aDn[i] THEN iTarget := i; END_IF
        END_FOR
    END_IF
ELSIF iDir = -1 THEN
    FOR i := iPos - 1 TO 1 BY -1 DO
        IF iTarget = 0 AND (aCar[i] OR aDn[i]) THEN iTarget := i; END_IF
    END_FOR
    IF iTarget = 0 THEN
        FOR i := iPos - 1 TO 1 BY -1 DO
            IF aUp[i] THEN iTarget := i; END_IF
        END_FOR
    END_IF
END_IF
```

**Notes:**

- A production dispatcher also handles a stop request at the *current* floor, calls that become unreachable because slowdown has already begun, and priority services. Calls are cleared by a separate routine on door open, not by this block.
- Loop bounds for `FOR i := iPos + 1 TO 8` produce zero iterations when `iPos = 8` on IEC-compliant runtimes, but verify on the target platform.

#### Structured Text: Distance-to-Go Speed Reference

```iecst
// Called every control cycle while the car is running
rDistToGo := ABS(rTargetPos - rPos);                      // m
rCreepDist := 0.05;                                       // m, final creep distance
rVdecel   := SQRT(2.0 * rADecel * MAX(rDistToGo - rCreepDist, 0.0));
rVref     := MIN(rVRated, rVdecel);                       // m/s
IF rDistToGo <= rCreepDist THEN
    rVref := rVCreep;                                     // m/s, leveling speed
END_IF
```

This kinematic limit, $v = \sqrt{2ad}$, ignores jerk. Add distance margin equal to the jerk term $\frac{v\,a}{2j}$ or let the drive profile generator handle smoothing, otherwise the car may overshoot or ride harshly.

#### Door Control

- A door operator cycles through **opening, open (dwell), closing, locked**. Closing must stop and reverse on obstruction detection (light curtain, safety edge, or torque/current monitoring).
- Car and landing door locks and contacts are in series in the **safety chain**, so the car cannot run unless doors are closed and locked.
- **Pre-opening and re-leveling** may bridge door contacts only inside the door zone, and only through a certified, redundant door-bridging module or equivalent safety circuit, not through ordinary PLC logic alone.

#### Safety Chain and Protective Functions

| Function | Purpose | Typical Implementation |
| --- | --- | --- |
| Safety chain | Interrupts the machine/brake power if any safety contact opens | Series safety switches: pit stop, car-top stop, governor, safety gear, final limits, door locks |
| Overspeed governor and safety gear | Mechanically arrests the car in free fall/overspeed | Governor rope trips the safety gear; independent of electronics |
| Emergency terminal slowing/stopping | Prevents overtravel at terminal floors | Redundant limit switches, sometimes monitored by a safety controller |
| Unintended Car Movement (UCM) protection | Detects and stops uncontrolled movement away from a landing with doors open | Brake monitoring, safety circuit, door-zone detection; requirements are mandated in modern editions of EN 81-20 and ASME A17.1 |
| Brake monitoring | Detects a brake that fails to open/close | Microswitch or position feedback on each brake element |
| Safe Torque Off (STO) | Removes the drive's ability to produce torque | Dual-channel hardware inputs on the drive, wired from the safety chain |
| Inspection mode | Limits car speed and disables automatic dispatch during maintenance | Key switch, speed limited, car-top control, pit access |
| Fire service | Recalls cars to the designated floor (Phase I) and allows firefighter control (Phase II) | Keyed switches, smoke detector inputs; sequence mandated by code |
| Emergency rescue | Moves the car to a landing during power failure | Battery-powered drive (ARD), manual brake release, or hand-wind |

Which safety functions may be implemented on programmable electronic systems and at which integrity level varies by standard edition and jurisdiction (for example, EN 81-20 together with EN 81-50 in Europe). Confirm the requirement with the applicable code and notified body.

**Key Points**

- The safety chain must remain functional even if the PLC fails or its outputs stick.
- Re-leveling and pre-opening are only permissible with redundant, monitored door-bridging.
- After any power cycle, position integrity must be verified (corrective run or absolute position validation) before normal dispatch.

#### Elevator Fault Handling

1. Log the fault code, timestamp, car position, speed, direction, and state-machine state.
2. Classify the fault: *recoverable* (door obstruction retry), *latching* (safety chain open), *hard lockout* (brake or UCM fault requiring a technician).
3. Define the safe response for each class, for example an immediate stop with brake set, a controlled stop at the next floor, or an inspection-only restart.
4. Keep the safe response independent of the fault-detection logic wherever possible.

### Crane Control

#### Crane Types and Motions

- **Overhead (bridge) cranes:** a bridge on runway rails (long travel), a trolley on the bridge (cross travel), and a hoist on the trolley.
- **Gantry cranes:** a bridge on legs, running on floor rails, often with skew control on wide spans.
- **Jib/slewing cranes:** hoist, luffing or trolley, and slew motions.
- **Mobile and tower cranes:** typically use dedicated, certified load-moment and rated-capacity limiter systems; PLCs are used for auxiliary logic and diagnostics.

Each motion usually has its own drive and brake. The PLC coordinates permissives, speed references, limits, and zones.

#### Drive Technologies

| Technology | Speed Control | Characteristics | Typical Application |
| --- | --- | --- | --- |
| Single/2-speed contactor | Fixed speeds via pole-changing | Simple, rough starts, wear on brakes and contactors | Light-duty hoists |
| Wound-rotor with rotor resistors | Stepped resistance | Rugged, inefficient, legacy | Older heavy-duty cranes |
| VFD, open-loop (V/Hz or sensorless vector) | Continuous | Low cost; limited low-speed/zero-speed torque | Travel motions |
| VFD, closed-loop vector (encoder) | Continuous with full torque at zero speed | Precise load holding, field-weakening for light-load fast speeds | Hoist motions |
| Regenerative/active front end | As above, with energy returned to the grid | Reduces braking resistor losses | High-duty hoisting, lowering |

#### Hoist Motion Fundamentals

Hoist shaft power for lifting mass $m$ at speed $v$ with overall efficiency $\eta$:

$$P = \frac{m\,g\,v}{\eta}$$

**Example:** $m = 10000\ \mathrm{kg}$, $v = 8\ \mathrm{m/min} = 0.133\ \mathrm{m/s}$, $\eta = 0.85$:

$$P = \frac{10000 \cdot 9.81 \cdot 0.133}{0.85} \approx 15.4\ \mathrm{kW}$$

Drum motor torque with drum radius $r$, gear ratio $i$, and gear efficiency $\eta$ (lifting):

$$T_{motor} = \frac{m\,g\,r}{i\,\eta\,n_{falls}}$$

where $n_{falls}$ is the number of rope falls carrying the load (reeving). Lowering torque uses $\eta$ in the numerator instead, which matters because braking torque and regeneration must be sized for lowering.

#### Hoist Brake Sequencing (Critical)

A hoist must never be allowed to drop the load when the brake opens. With a closed-loop vector drive, the sequence is:

1. Enable the drive and **establish flux and holding torque** while the brake is still closed.
2. Wait for the drive's "torque established" confirmation (and optionally a torque-proving check against the load).
3. Release the brake and wait for brake feedback and a mechanical delay.
4. Ramp the speed reference.
5. On stop: ramp to zero, **hold torque**, set the brake, wait for the brake-closed feedback and mechanical delay, then disable the drive.

```mermaid
flowchart TD
    A[Idle: brake set, drive disabled] --> B{Run command and permissives OK}
    B -- No --> A
    B -- Yes --> C[Enable drive and magnetize]
    C --> D{Torque established within timeout}
    D -- No --> X[Fault: keep brake set, STO]
    D -- Yes --> E[Release brake]
    E --> F{Brake feedback released within timeout}
    F -- No --> X
    F -- Yes --> G[Run: ramp speed reference]
    G --> H{Stop command, limit, or fault}
    H -- No --> G
    H -- Yes --> I[Ramp to zero speed, hold torque]
    I --> J[Set brake]
    J --> K{Brake feedback set and delay elapsed}
    K -- Yes --> L[Disable drive]
    L --> A
    K -- No --> X
```

#### Structured Text: Hoist Sequencer

```iecst
FUNCTION_BLOCK FB_HoistSequencer
VAR_INPUT
    xRunUp, xRunDn       : BOOL;   // operator commands (maintained)
    rSpeedSetpoint       : REAL;   // 0..100 % of rated hoist speed
    xSafetyOK            : BOOL;   // from safety circuit (TRUE = healthy)
    xUpperLimitOK        : BOOL;   // TRUE = not tripped (normally-closed wiring)
    xLowerLimitOK        : BOOL;
    xOverload            : BOOL;
    xDriveReady          : BOOL;
    xTorqueEstablished   : BOOL;   // from drive status
    xZeroSpeed           : BOOL;   // from drive status
    xBrakeFbReleased     : BOOL;
    xBrakeFbSet          : BOOL;
END_VAR
VAR_OUTPUT
    xDriveEnable         : BOOL;
    xBrakeRelease        : BOOL;
    rSpeedRef            : REAL;   // signed, % rated (+ = hoist up)
    xFault               : BOOL;
    iFaultCode           : INT;
END_VAR
VAR
    iState   : INT := 0;
    tFlux    : TON;
    tRel     : TON;
    tRelDly  : TON;
    tSetDly  : TON;
    tSet     : TON;
    xRunPermit : BOOL;
END_VAR

tFlux(IN := (iState = 10), PT := T#2S);
tRel(IN := (iState = 20 AND NOT xBrakeFbReleased), PT := T#1S);
tRelDly(IN := (iState = 20 AND xBrakeFbReleased), PT := T#200MS);
tSet(IN := (iState = 50 AND NOT xBrakeFbSet), PT := T#1S);
tSetDly(IN := (iState = 50 AND xBrakeFbSet), PT := T#300MS);

// Safety loss: brake sets immediately, independent of the state machine
IF NOT xSafetyOK THEN
    xBrakeRelease := FALSE;
    xDriveEnable  := FALSE;
    rSpeedRef     := 0.0;
    iState        := 0;
END_IF

xRunPermit := xSafetyOK AND xDriveReady AND NOT xFault AND NOT xOverload
              AND ((xRunUp AND xUpperLimitOK) OR (xRunDn AND xLowerLimitOK))
              AND NOT (xRunUp AND xRunDn);

CASE iState OF
0:  // Idle
    xBrakeRelease := FALSE; xDriveEnable := FALSE; rSpeedRef := 0.0;
    IF xRunPermit THEN iState := 10; END_IF

10: // Magnetize with brake closed
    xDriveEnable := TRUE;
    IF xTorqueEstablished THEN
        iState := 20;
    ELSIF tFlux.Q THEN
        xFault := TRUE; iFaultCode := 10; iState := 90;
    END_IF

20: // Release brake
    xBrakeRelease := TRUE;
    IF tRelDly.Q THEN
        iState := 30;
    ELSIF tRel.Q THEN
        xFault := TRUE; iFaultCode := 20; iState := 90;
    END_IF

30: // Run
    IF xRunPermit THEN
        IF xRunUp THEN rSpeedRef :=  rSpeedSetpoint;
        ELSE           rSpeedRef := -rSpeedSetpoint; END_IF
    ELSE
        iState := 40;
    END_IF

40: // Ramp down, torque held
    rSpeedRef := 0.0;
    IF xZeroSpeed THEN iState := 50; END_IF

50: // Set brake, then disable drive
    xBrakeRelease := FALSE;
    IF tSetDly.Q THEN
        xDriveEnable := FALSE; iState := 0;
    ELSIF tSet.Q THEN
        xFault := TRUE; iFaultCode := 50; iState := 90;
    END_IF

90: // Fault: brake set; STO is handled by the safety circuit
    xBrakeRelease := FALSE; rSpeedRef := 0.0;
    // Fault reset logic is application-specific
END_CASE
```

**Notes:**

- The upper limit is a *stopping* limit, not the final safety limit. A separate final (emergency) limit must cut power and set the brake independently of the PLC.
- Normally-closed limit contacts make a broken wire look like a tripped limit, which is the fail-safe direction.
- Whether the drive disables itself on STO and how it reports torque proving varies by manufacturer.

#### Limit Switches and Travel Protection

| Protection | Function | Notes |
| --- | --- | --- |
| Rotary geared limit switch (hoist) | Upper and lower slowdown/stop based on drum or gear rotation | Adjustable cams; check calibration after reeving changes |
| Upper final limit (weight-operated/lever) | Cuts power if the hook block overtravels | Independent of PLC, often hardwired to the main contactor |
| Slack-rope detection | Detects a lost load or rope on the drum | Load cell or tension switch |
| Travel limits (trolley, bridge) | Stop travel before the end stop | Slowdown plus stop, buffers as mechanical backup |
| Anti-collision (crane-to-crane, crane-to-obstacle) | Maintains minimum distance | Laser, ultrasonic, or radio; often slows then stops |
| Zone restriction ("no-go" zones) | Prevents travel over restricted areas | Position-based software zones in the PLC; use certified safety functions if personnel protection depends on them |

#### Load Measurement and Overload Protection

- A load cell or drive-current/torque estimate measures hook load. Direct load sensing is preferred because torque-based estimates include friction and acceleration effects.
- **Overload limiter:** blocks hoisting (and usually allows lowering) when the load exceeds a threshold relative to rated capacity. The threshold is set per standard and manufacturer instructions (commonly at or slightly above rated load). Confirm the value for the specific crane.
- Digital filtering avoids false trips from dynamic load swing:

```iecst
// First-order low-pass on load signal, with hysteresis on the trip
rAlpha := rDt / (rTau + rDt);
rLoadFilt := rLoadFilt + rAlpha * (rLoadRaw - rLoadFilt);   // kg

IF NOT xOverload AND rLoadFilt > rTripLevel THEN
    xOverload := TRUE;
ELSIF xOverload AND rLoadFilt < (rTripLevel * 0.95) THEN
    xOverload := FALSE;
END_IF
```

A filtered, software-only overload trip is typically a *control* function. If regulations require a certified overload limiter, use a certified device with its own safety integrity.

#### Anti-Sway Control

A suspended load behaves like a pendulum. For rope length $L$ (hook to center of mass) the natural frequency and period are:

$$\omega_n = \sqrt{\frac{g}{L}} \qquad T = 2\pi\sqrt{\frac{L}{g}}$$

**Example:** $L = 9.81\ \mathrm{m}$ gives $\omega_n = 1\ \mathrm{rad/s}$ and $T \approx 6.28\ \mathrm{s}$.

Common approaches:

- **Input shaping (open-loop):** convolve the operator command with impulses so the residual oscillation cancels. A Zero-Vibration (ZV) shaper uses two impulses at $t = 0$ and $t = T_d/2$, where $T_d$ is the damped period. The amplitudes are:

$$A_1 = \frac{1}{1+K},\quad A_2 = \frac{K}{1+K},\quad K = e^{-\zeta\pi/\sqrt{1-\zeta^2}}$$

With no damping ($\zeta = 0$), $K = 1$ and both amplitudes are $0.5$.

- **Closed-loop (feedback):** a camera, laser, or inclinometer measures the swing angle, and a controller corrects the trolley/bridge acceleration. This copes with disturbances and varying rope length but needs a sensor.
- **Gain scheduling:** the controller recalculates shaper parameters as the rope length changes during lifting.

```iecst
FUNCTION_BLOCK FB_ZVShaper
VAR_INPUT
    rCmd     : REAL;     // unshaped velocity command
    rRopeLen : REAL;     // m, effective pendulum length
    rDt      : REAL;     // task cycle time, s
    rZeta    : REAL;     // damping ratio (0 if unknown)
END_VAR
VAR_OUTPUT
    rShaped  : REAL;
END_VAR
VAR
    aBuf   : ARRAY[0..1999] OF REAL;
    iHead  : INT := 0;
    iRead  : INT;
    iDelay : INT;
    rWn, rTd, rK, rA1, rA2 : REAL;
END_VAR

rWn := SQRT(9.81 / MAX(rRopeLen, 0.5));
rTd := 3.14159265 / (rWn * SQRT(1.0 - rZeta * rZeta));   // half of damped period
rK  := EXP(-rZeta * 3.14159265 / SQRT(1.0 - rZeta * rZeta));
rA1 := 1.0 / (1.0 + rK);
rA2 := rK / (1.0 + rK);
iDelay := LIMIT(1, REAL_TO_INT(rTd / rDt), 1999);

aBuf[iHead] := rCmd;
iRead := iHead - iDelay;
IF iRead < 0 THEN iRead := iRead + 2000; END_IF
rShaped := rA1 * rCmd + rA2 * aBuf[iRead];
iHead := (iHead + 1) MOD 2000;
```

**Notes:**

- Input shaping assumes a single dominant pendulum mode and a known length. Errors in $L$ degrade performance; double-hump or ZVD shapers are more robust at the cost of a longer delay.
- The delay is $T_d/2$ (for example 3.14 s in the $L = 9.81\ \mathrm{m}$ example), which the operator feels as added response lag. Effectiveness in practice varies with load geometry and rigging.

#### Synchronization and Skew Control

- **Dual-hoist or dual-drive gantry:** an "electronic shaft" keeps both sides aligned. Compare position feedback from each side and apply a PI correction:

$$u_{corr} = K_p\,e + K_i \int e\,dt, \quad e = x_{left} - x_{right}$$

- Define a **skew warning** and a **skew stop** limit. Beyond the stop limit, the PLC (or a safety function) shuts down the drives.
- **Tandem lifts** with two cranes need master-follower speed and load sharing, load monitoring on both hooks, and a defined operator procedure. Many sites require engineered lift plans for these.

#### Operator Interfaces

- **Pendant control:** push buttons with two-step speed, an emergency-stop, and a main contactor "power on".
- **Radio remote:** needs a safe pairing/identification scheme, loss-of-signal stop, and stop function of at least the required category. Many systems use dedicated safety-rated radio.
- **Cab control:** joysticks (potentiometer or CAN), deadman, and a console E-stop.
- **Semi-/fully-automatic cranes:** positioning via laser/absolute encoders, a pick-and-place sequence from a warehouse or production management system, and a defined human-exclusion zone in automatic mode.

#### Crane Safety and Maintenance Considerations

- **E-stop and power isolation:** Category 0 (immediate removal of power) or Category 1 (controlled stop, then removal of power) stops per IEC 60204-32, depending on the motion and risk assessment. Brakes close on power removal.
- **Duty classification:** ISO 4301/FEM/CMAA classes define expected use. A PLC can accumulate **motor run hours, starts, lifted load spectrum, and brake counts** to estimate remaining design life (an approach used in "safe working period" tracking). Treat the estimate as a maintenance aid and not a certified remaining-life calculation unless validated.
- **Periodic inspection:** brake wear and torque, rope condition, limit switch operation, load limiter calibration, and runway alignment.

### Hoist Control

#### Hoist Categories

| Hoist Type | Typical Capacity | Control Notes |
| --- | --- | --- |
| Electric chain hoist | 0.125–5+ t | Pendant control, 2-speed or VFD, rotary limit, friction/slip clutch |
| Wire rope hoist (standalone or on trolley) | 1–100+ t | Geared limit, load limiter, brake with redundancy at higher capacities |
| Construction/personnel hoist | Various | Governor-and-safety-device similar to elevators, door interlocks; typically governed by hoist-specific regulations |
| Winch/mine hoist | Large | Depth/position control, overwind protection, brake torque proving, often specialized safety systems |
| Air/hydraulic hoist | Various | Valve sequencing, safe pressure monitoring, used where electrics are restricted |

#### Typical Hoist Control Scheme (2-Speed with Contactors)

- Slow/fast motion uses a pole-changing motor (for example 8/2 pole) or a VFD.
- Interlocks prevent simultaneous up and down contactors from energizing.
- A sequence timer enforces the slow speed before the fast speed and a slow speed before stopping.
- The brake is powered through the "motor running" circuit so that it sets on power loss.

#### Ladder Logic Concept for a Basic Hoist (Description)

| Rung | Logic |
| --- | --- |
| Up permissive | `UP_OK = SAFETY_OK AND UPPER_LIMIT_OK AND NOT OVERLOAD AND NOT DN_CMD` |
| Down permissive | `DN_OK = SAFETY_OK AND LOWER_LIMIT_OK AND NOT UP_CMD` |
| Up contactor | `UP_CONTACTOR = UP_CMD AND UP_OK AND NOT DN_CONTACTOR` |
| Down contactor | `DN_CONTACTOR = DN_CMD AND DN_OK AND NOT UP_CONTACTOR` |
| Brake | `BRAKE_RELEASE = (UP_CONTACTOR OR DN_CONTACTOR) AND TORQUE_OK_DELAY` |
| Fast speed | `FAST = (UP_CMD OR DN_CMD) AND STEP2 AND SLOWDOWN_LIMIT_OK` |

Wire the safety contactor path and the final limit through hardware, not just PLC logic. The software rungs above add convenience interlocks.

#### Common Hoist Protections

| Protection | Description |
| --- | --- |
| Overload clutch/limiter | Slips or blocks lifting when the load exceeds the threshold |
| Brake redundancy and wear check | Dual brakes or a monitored holding brake plus a service brake |
| Overtemperature | Thermistor/thermal switch in the motor; trip and block lifting |
| Phase monitoring | Phase loss or incorrect rotation blocks operation |
| Hook-block limits | Upper "two-block" limit and lower limit to prevent rope unspooling from the drum |
| Emergency lowering | Manual or battery-powered brake release for stuck loads, with controlled speed |

### Network and Integration

| Layer | Examples | Notes |
| --- | --- | --- |
| Controller to drive | PROFINET, EtherNet/IP, EtherCAT, CANopen, Modbus | Real-time speed/torque references and status. Safety traffic (PROFIsafe, CIP Safety, FSoE) uses certified protocol layers. |
| Elevator car/hall nodes | CANopen Lift (CiA 417), proprietary serial links | Distributed call, display, and door nodes |
| Group control | Ethernet or proprietary bus | Allocation messages and heartbeat |
| Building integration | BACnet/IP, Modbus TCP, OPC UA | Status, alarms, traffic data, fire-service coordination |
| Remote monitoring | VPN gateway, cloud telemetry | Needs authentication, segmentation, and role-based access. Elevators and cranes are safety-relevant, so remote *writes* typically need strict restrictions. |

### Commissioning and Testing

**Elevator Commissioning Sequence**

1. Verify wiring, grounding, and the safety chain continuity with the controller de-energized.
2. Check each safety input by opening its contact and confirming the chain drops.
3. Run in **inspection mode** at reduced speed. Verify direction, encoder polarity, and brake operation.
4. Learn the shaft (floor positions, slowdown points, terminal limits).
5. Tune the drive (motor autotune, speed loop, S-curve, start/stop torque compensation, load-weighing preload).
6. Test leveling accuracy, door timing, and ride comfort.
7. Verify code-mandated tests such as governor and safety gear trip tests, UCM function, buffer tests, fire service, and emergency operation. Witnessed acceptance tests are usually required.

**Crane/Hoist Commissioning Sequence**

1. Confirm motor and encoder rotation, brake setting, and brake torque.
2. Check limit switch settings: slowdown, stop, and final limits.
3. Calibrate the load cell with known test weights.
4. Test hoisting and lowering unloaded, then with partial loads, then with the rated load.
5. Load tests commonly include a static test at about 125% and a dynamic test at about 110% of rated load, but confirm the figures and procedure against the standard applicable to the crane.
6. Verify E-stop, radio loss stop, overload trip, and anti-collision behavior.
7. Record test results and baseline measurements (brake torque, trip currents, positions).

### Troubleshooting Guide

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Elevator stops between floors, safety chain open | Door contact, governor, or final limit; faulty cable | Trace the chain with a meter or the controller's chain diagnostic; check landing door locks |
| Floor overshoot or undershoot | Encoder slippage, wrong slowdown distance, brake lag, poor drive tuning | Review the speed profile, DZ sensor alignment, and brake timing |
| Rollback or jolt at start | Brake releases before torque is established, load-weighing preload is incorrect | Review brake sequence timing and preload settings |
| Hoist drops slightly at start | Brake released before holding torque is established | Check the torque-proving logic and drive flux time |
| Hoist overload trips falsely | Load cell noise, dynamic swing, a threshold too tight | Look at raw versus filtered load and increase filtering or the trip delay within permitted limits |
| Crane load swings excessively | Command ramps too aggressive, wrong rope length value | Check shaper length, accelerations, and sensor feedback |
| Skew faults on a gantry | Unequal wheel wear, encoder mismatch, poor PI tuning | Compare encoder counts, rail condition, and gain settings |
| Random trips on VFD | EMI, poor shielding, regen overvoltage | Check grounding, cable shields, and braking resistor sizing |

### Programming Best Practices

- **Structure by function:** separate blocks for call management, position, motion sequencing, doors, safety status, and diagnostics. Keep the safety-critical code isolated and simple.
- **Fail-safe wiring:** normally-closed contacts for safety and limit devices, so wire breaks and power loss lead to a safe state.
- **Deterministic behavior:** use a fixed cyclic task for motion and sequencing, with watchdog monitoring. Avoid blocking functions or long loops in time-critical tasks.
- **Plausibility checks:** compare encoder speed against drive feedback, DZ sensors against position, and commanded against measured brake state.
- **Debounce and filter** hall buttons, limit inputs, and load signals appropriately, without lengthening safety-critical response times.
- **Retentive memory:** retain calls, position, and fault history through power loss as appropriate, but require position validation on restart.
- **Change control:** version-control program and parameters, log modifications, and re-validate safety functions after any change, since software changes can invalidate certification.
- **Cybersecurity:** restrict remote access, segment networks, and require authenticated, logged changes.

### Common Mistakes

- Using a standard (non-safety) PLC output to open the brake or energize a safety contactor without hardware backup.
- Releasing a hoist brake before verifying holding torque.
- Treating the software limit as the only overtravel protection.
- Ignoring jerk and deceleration distance when placing slowdown points.
- Bridging door contacts in logic instead of using a certified bridging circuit.
- Failing to re-verify position after power loss or encoder replacement.
- Using input shaping with an incorrect rope length or without accounting for hoisting during travel.

**Conclusion**

Elevators, cranes, and hoists rely on the same principles: a controlled drive, a fail-safe brake, redundant protective devices, and PLC logic for sequencing and diagnostics. Elevators emphasize floor-accurate positioning, passenger comfort, and code-mandated safety functions. Cranes emphasize multi-axis coordination, load handling, anti-sway, and travel protection. Hoists emphasize brake integrity, limits, and overload protection. In all three, a safety function must not depend on ordinary PLC logic alone. Behavior, tuning, and compliance details vary by drive, controller, standard edition, and jurisdiction, so always validate against the manufacturer documentation and applicable codes.

**Related Topics**

- Functional Safety for Machinery (ISO 13849-1, IEC 62061, IEC 61508)
- Safety PLCs and Safe Drive Functions (STO, SS1, SLS, SBC)
- Variable Frequency Drive Tuning and Closed-Loop Vector Control
- Motion Control and S-Curve Profile Generation
- Absolute Encoders and Position Feedback Interfaces (SSI, EnDat, BiSS)
- Destination Dispatch and Group Control Algorithms
- Anti-Sway Control and Input Shaping Theory
- Load Cells, Signal Conditioning, and Calibration
- Industrial Radio Remote Control and Safety Communication
- Predictive Maintenance and Condition Monitoring for Lifting Equipment
- CANopen Lift (CiA 417) and Fieldbus Integration
- Commissioning, Acceptance Testing, and Documentation for Lifting Systems