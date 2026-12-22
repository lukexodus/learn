## Elevator Control System


### Overview and Learning Objectives

An elevator controller moves a car between landings in response to passenger calls. It manages the traction drive and brake, the car and landing doors, call registration, and a hardwired safety system. It is a strong capstone project because it combines event-driven sequencing, motion control with a distance-based braking curve, position measurement, queue and dispatch logic, door interlocking, fault handling, and operator feedback.

This reference builds a five-floor (indices 0 to 4) single-car controller using *collective-selective* control. The car answers car calls and hall calls in the direction of travel and reverses only when no further requests exist ahead. The design covers the equipment model, I/O, software architecture, kinematics, encoder-based positioning and homing, the dispatch algorithm, the car state machine, door control, complete IEC 61131-3 Structured Text, a simulated plant, test cases, commissioning, and troubleshooting.

**Important scope and safety notice.** This is a training and model-scale controller. A real passenger elevator is governed by lift safety codes (for example ASME A17.1/CSA B44 in North America and EN 81-20/EN 81-50 in Europe, plus local regulations). It requires a certified safety circuit with positive-opening contacts, an overspeed governor with safety gear, buffers, terminal limit devices, door-lock devices, unintended-car-movement protection, and certified safety-related electronics. The standard PLC program here must never be the only protection for people. Requirements vary by jurisdiction and installation, and all real installations must be designed, installed, tested, and inspected by qualified, authorized personnel.

After working through this material you should be able to:

- Turn a lift specification into a control narrative, I/O list, and state machine.
- Generate a speed reference from a braking curve that depends on the remaining distance.
- Track car position with an incremental encoder, home it at power-up, and validate it against level sensors.
- Implement a collective-selective dispatcher with correct call-clearing and direction-reversal rules.
- Sequence the drive, brake, and doors with feedback checks and timeouts.
- Layer software interlocks over an independent hardwired safety chain.
- Validate the program on a simulated plant before any hardware is energized.

**Key Points**

- The controller commands a *stop at a floor* from a distance-to-go braking curve, not from timers.
- Hall calls are served only in the direction of travel. A hall call in the opposite direction is served on the return trip, unless it is the farthest request, in which case it becomes a reversal point.
- Doors may open only when the car is stopped inside a level zone, and the car may move only when the doors are closed and locked.
- Faults latch, drop to a safe state, and require a deliberate reset followed by re-homing.
- The software safety logic is a convenience layer. The hardwired safety chain is the protective layer.

---

### System Description

| Tag | Equipment | Function |
| --- | --- | --- |
| M-301 | Traction machine (gearless or geared) | Moves the car via ropes over the traction sheave |
| BR-301 | Machine brake | Holds the car when stopped, with a lifted-feedback contact |
| VFD-301 | Closed-loop vector drive | Controls motor speed from an analog speed reference |
| ENC-301 | Incremental encoder | Position and speed feedback to a high-speed counter input |
| CAR | Car with operating panel (COP) | Car call buttons, door buttons, load device |
| DM-301 | Door operator | Opens and closes car and landing doors together |
| LS-OPEN / LS-CLOSED | Door limit switches | Fully open and fully closed detection |
| LC-301 | Door light curtain or safety edge | Obstruction detection while closing |
| LVL-0 to LVL-4 | Level (door-zone) sensors | One zone per floor, active when the car is near level |
| SLOW-T / SLOW-B | Terminal slowdown switches | Cap speed near the ends of travel |
| FIN-T / FIN-B | Final limit switches | Hardwired into the safety chain |
| LW-301 | Load device | Overload (above 100 percent) and full-load bypass (about 80 percent) |
| HS-0 to HS-4 | Hall stations | Up and down call buttons and lamps |
| SC-301 | Safety chain relay | E-stop, governor, final limits, pit stop, and similar series contacts |
| GOV | Overspeed governor | Mechanical overspeed protection (not controlled by the PLC) |

Model parameters used throughout this reference:

| Parameter | Value |
| --- | --- |
| Floors | 5 (indices 0 to 4) |
| Floor pitch | 3.0 m |
| Rated speed | 1.0 m/s |
| Acceleration and deceleration | 0.6 m/s² |
| Creep speed | 0.05 m/s |
| Homing speed | 0.15 m/s |
| Encoder resolution (at the car) | 10 counts/mm |
| Control task period | 10 ms |

---

### Control Narrative

1. **Power-up and homing.** After power-up the position is unknown. The controller closes the doors, then drives down slowly until the floor-0 level sensor is active, stops, and defines position from that point.
2. **Idle.** The car waits at a floor with the doors closed. Registered calls are held in latches and shown on the lamps.
3. **Direction selection.** When calls exist and running is permitted, the dispatcher selects a direction. If the car is idle, it chooses the nearest request, preferring up when distances tie.
4. **Departure.** The drive is enabled at zero speed, the brake is released after the drive is magnetized, and the speed reference follows an acceleration limit toward rated speed.
5. **Travel.** The target is the nearest reachable floor ahead with a service request. A nearer request that appears later can retarget the car if it is still reachable at the current stopping distance.
6. **Stopping.** The speed reference follows a braking curve based on the remaining distance. The car creeps in, stops inside a small window, holds at zero speed briefly, sets the brake, and confirms it.
7. **Arrival.** The car call and the hall call for the direction of travel are cleared. A hall call in the opposite direction is also cleared if the car has reached its reversal point.
8. **Doors.** The doors open, dwell, and close. An obstruction, a new call at the same floor, an overload, or the door-open button reopens them.
9. **Next trip.** At the end of the dwell the direction is re-evaluated. It continues, reverses, or the car goes idle.
10. **Faults.** Safety-chain loss, drive fault, door fault, brake fault, lost position, or an inconsistent sensor state stops the car, clears calls, latches the fault, and requires a reset and re-homing.

---

### Hoistway Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 670" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Elevator hoistway and control equipment schematic (svg_diagram)</title>
<text x="20" y="22" font-size="15" font-weight="bold" fill="currentColor">Elevator Hoistway and Control Equipment (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="280" y="36" width="180" height="44" />
<rect x="280" y="80" width="180" height="530" />
<circle cx="385" cy="62" r="12" />
<polyline points="345,372 345,62 425,62 425,235" />
<rect x="295" y="372" width="100" height="78" />
<rect x="412" y="235" width="26" height="90" stroke-dasharray="5 4" />
<line x1="150" y1="150" x2="280" y2="150" />
<line x1="150" y1="250" x2="280" y2="250" />
<line x1="150" y1="350" x2="280" y2="350" />
<line x1="150" y1="450" x2="280" y2="450" />
<line x1="150" y1="550" x2="280" y2="550" />
<rect x="165" y="88" width="26" height="44" />
<rect x="165" y="188" width="26" height="44" />
<rect x="165" y="288" width="26" height="44" />
<rect x="165" y="388" width="26" height="44" />
<rect x="165" y="488" width="26" height="44" />
<rect x="300" y="600" width="80" height="10" />
<rect x="405" y="600" width="40" height="10" />
<rect x="520" y="130" width="240" height="330" />
<rect x="540" y="165" width="200" height="60" />
<rect x="540" y="255" width="200" height="60" />
<rect x="540" y="345" width="200" height="60" />
<line x1="640" y1="225" x2="640" y2="253" marker-end="url(#elArr)" />
<polyline points="540,285 500,285 500,58 460,58" marker-end="url(#elArr)" />
<polyline points="540,375 485,375 485,72 460,72" marker-end="url(#elArr)" />
</g>
<g fill="currentColor" stroke="none">
<rect x="280" y="144" width="8" height="12" />
<rect x="280" y="244" width="8" height="12" />
<rect x="280" y="344" width="8" height="12" />
<rect x="280" y="444" width="8" height="12" />
<rect x="280" y="544" width="8" height="12" />
<rect x="452" y="111" width="10" height="8" />
<rect x="452" y="585" width="10" height="8" />
<rect x="452" y="93" width="10" height="8" />
<rect x="452" y="603" width="10" height="8" />
</g>
<g fill="currentColor" stroke="none">
<text x="20" y="154">Floor 4</text>
<text x="20" y="254">Floor 3</text>
<text x="20" y="354">Floor 2</text>
<text x="20" y="454">Floor 1</text>
<text x="20" y="554">Floor 0</text>
<text x="178" y="114" text-anchor="middle" font-size="11">HS</text>
<text x="178" y="214" text-anchor="middle" font-size="11">HS</text>
<text x="178" y="314" text-anchor="middle" font-size="11">HS</text>
<text x="178" y="414" text-anchor="middle" font-size="11">HS</text>
<text x="178" y="514" text-anchor="middle" font-size="11">HS</text>
<text x="295" y="58" font-size="11">Machine room</text>
<text x="345" y="408" text-anchor="middle">Car</text>
<text x="345" y="426" text-anchor="middle" font-size="11">COP</text>
<text x="425" y="342" text-anchor="middle" font-size="11">CW</text>
<text x="466" y="119" font-size="10">SLOW-T</text>
<text x="466" y="593" font-size="10">SLOW-B</text>
<text x="466" y="101" font-size="10">FINAL-T</text>
<text x="466" y="611" font-size="10">FINAL-B</text>
<text x="300" y="626" font-size="11">Pit buffers</text>
<text x="640" y="150" text-anchor="middle" font-weight="bold">Control cabinet</text>
<text x="640" y="190" text-anchor="middle">PLC</text>
<text x="640" y="208" text-anchor="middle" font-size="11">10 ms task, HSC input</text>
<text x="640" y="280" text-anchor="middle">VFD</text>
<text x="640" y="298" text-anchor="middle" font-size="11">closed-loop vector</text>
<text x="640" y="370" text-anchor="middle">Safety chain relay</text>
<text x="640" y="388" text-anchor="middle" font-size="11">hardwired, independent</text>
<text x="640" y="436" text-anchor="middle" font-size="11">I/O: calls, level, door limits</text>
<text x="20" y="646" font-size="11">HS hall station | COP car operating panel | CW counterweight | black tick on shaft wall = level magnet (one per floor)</text>
<text x="20" y="662" font-size="11">SLOW terminal slowdown switch | FINAL hardwired final limit | door operator and limit switches are on the car and landing doors</text>
</g>
</svg>

---

### Instrumentation and I/O List

Design to the *fail-safe convention*: a broken wire or lost supply should produce the cautious reading (for example "doors not locked" or "chain open").

#### Digital Inputs

| Tag | Description | Convention |
| --- | --- | --- |
| `I_CarCall[0..4]` | Car call buttons | Normally open |
| `I_HallUp[0..4]` | Hall up buttons (index 4 not wired) | Normally open |
| `I_HallDown[0..4]` | Hall down buttons (index 0 not wired) | Normally open |
| `I_FloorLvl[0..4]` | Level sensor per floor | TRUE = car inside the level zone |
| `I_SlowTop`, `I_SlowBot` | Terminal slowdown switches | TRUE = car in the slowdown region |
| `I_DoorOpenLS`, `I_DoorClosedLS` | Door limit switches | TRUE = fully open or fully closed |
| `I_DoorLockOK` | Door-lock and closed-contact series feedback | TRUE = all doors closed and locked |
| `I_DoorClearOK` | Light curtain or safety edge | TRUE = clear (a broken wire reads as an obstruction) |
| `I_DoorOpenPB`, `I_DoorClosePB` | Car door buttons | Normally open |
| `I_ResetPB` | Fault reset | Normally open |
| `I_Overload`, `I_LoadFull` | Load device outputs | TRUE = above 100 percent, TRUE = above about 80 percent |
| `I_SafetyChainOK` | Safety relay feedback (E-stop, governor, final limits, pit stop) | TRUE = chain closed |
| `I_VFDOK` | Drive healthy and ready | TRUE = OK |
| `I_BrakeFB` | Brake lifted feedback | TRUE = brake lifted |

#### Counter and Analog

| Tag | Description |
| --- | --- |
| `I_EncCount` | High-speed counter value (DINT), 10 counts per mm of car travel |
| `Q_SpeedRef` | Analog output to the drive, 0 to 27648 counts for 0 to 100 percent of rated speed |

At 1 m/s and 10 counts/mm, the counter advances about 10000 counts per second, or about 100 counts per 10 ms scan. Verify the counter input frequency rating for your hardware, because ratings differ by module.

#### Digital Outputs

| Tag | Description |
| --- | --- |
| `Q_RunUp`, `Q_RunDown` | Drive run commands |
| `Q_BrakeRelease` | Brake lift command |
| `Q_DoorOpen`, `Q_DoorClose` | Door operator commands |
| `Q_CarLamp[0..4]`, `Q_HallUpLamp[0..4]`, `Q_HallDownLamp[0..4]` | Call acknowledgement lamps |
| `Q_DirUp`, `Q_DirDown` | Direction arrows |
| `Q_Buzzer`, `Q_FaultLamp` | Overload buzzer and out-of-service lamp |
| `Q_FloorDisplay` | Floor indicator value (INT) |

Sizing note: this design needs about 32 digital inputs, 22 digital outputs, 1 analog output, and 1 high-speed counter input. Module selection varies by vendor.

---

### Software Architecture

Modular design keeps the logic testable. Function blocks hold the reusable behavior (dispatching, motion, doors), and one program owns the state machine and the output mapping.

```mermaid
flowchart LR
    BTN["Car and hall buttons"] --> REG["Call registration latches"]
    ENC["Encoder counter"] --> POS["Position and level logic"]
    LVL["Level sensors"] --> POS
    REG --> DSP["FB_Dispatcher"]
    POS --> DSP
    DSP --> SM["Car state machine"]
    SAF["Safety feedback and fault detection"] --> SM
    SM --> MOT["FB_Motion"]
    SM --> DOR["FB_Door"]
    MOT --> VFD["Drive run, speed reference, brake"]
    DOR --> DOP["Door operator"]
    SM --> LMP["Lamps, display, buzzer"]
```

Scan structure (single cyclic task, 10 ms):

1. Input conditioning, edge detection, and call registration
2. Position calculation and level-sensor evaluation
3. Dispatcher evaluation
4. Fault detection and permissives
5. Call clearing at the current floor
6. Car state machine (sets command flags only)
7. Function block calls (motion, doors, timers)
8. Output mapping with safety permissives and lamp driving

**Command flags are rebuilt every scan.** At the start of the state machine the program clears `bMotionGo`, `bDoorReqOpen`, and `bDoorReqClose`. Each state sets only the commands it needs. A state that is no longer active therefore cannot leave a stale command behind.

---

### Kinematics and Motion Profile

#### Distance-Based Braking Curve

Elevators stop accurately by tracking the *remaining distance* rather than elapsed time. For constant deceleration $a$, the speed from which the car can stop in remaining distance $d$ is:

$$v_{brake}(d) = \sqrt{2\,a\,d}$$

Equivalently, the stopping distance from speed $v$ is:

$$d_{stop} = \frac{v^2}{2a}$$

The speed reference each scan is the rated speed (or a cap), limited by the braking curve and floored at a creep speed:

$$v_{ref} = \max\big(v_{creep},\ \min(v_{limit},\ v_{brake}(d))\big)$$

Acceleration is rate-limited: $v_{out} \leftarrow \min(v_{ref},\ v_{out} + a\,T_s)$. Deceleration follows the curve directly, with a rate limit of about $1.5\,a\,T_s$ per scan so the output can track the curve despite discretization.

**Example**

With $a = 0.6$ m/s², $v_{creep} = 0.05$ m/s, and $v_{limit} = 1.0$ m/s:

| Remaining distance | $v_{brake}$ | Commanded speed |
| --- | --- | --- |
| 3.0 m | 1.34 m/s | 1.00 m/s (limit) |
| 0.83 m | 1.00 m/s | 1.00 m/s (braking begins) |
| 0.50 m | 0.77 m/s | 0.77 m/s |
| 0.10 m | 0.35 m/s | 0.35 m/s |
| 2.1 mm | 0.05 m/s | 0.05 m/s (creep) |

The braking curve meets the creep speed at a remaining distance of $v_{creep}^2/(2a) = 0.0025/1.2 \approx 2.1$ mm. The stop window of 3 mm is set just above this value, so the final cut from creep to zero speed happens close to the target.

#### Run Time Versus Distance

The time to travel distance $d$ with a trapezoidal speed profile (acceleration, cruise, deceleration) is:

$$t(d) = \begin{cases} \dfrac{d}{v} + \dfrac{v}{a}, & d \ge \dfrac{v^2}{a} \\[2mm] 2\sqrt{\dfrac{d}{a}}, & d < \dfrac{v^2}{a} \end{cases}$$

The profile reaches rated speed only if $d \ge v^2/a = 1.667$ m. Shorter moves use a triangular profile with peak speed $v_{peak} = \sqrt{a\,d}$.

| Trip | Distance | Pure motion time |
| --- | --- | --- |
| 1 floor | 3 m | $3/1 + 1/0.6 = 4.67$ s |
| 2 floors | 6 m | 7.67 s |
| 3 floors | 9 m | 10.67 s |
| 4 floors | 12 m | 13.67 s |
| Short re-level | 1 m | $2\sqrt{1/0.6} = 2.58$ s, with $v_{peak} = 0.77$ m/s |

Each run also includes fixed overhead for drive magnetizing, brake lift, torque proving, zero-speed hold, and brake set. With the delays used in this program that overhead is roughly 1.9 s per run.

#### Comfort and Jerk

The trapezoidal profile has abrupt acceleration changes, so the jerk is large at the transitions. Passenger comfort improves with an S-curve profile that limits jerk. Comfort-oriented designs commonly limit acceleration to roughly 1 m/s² and jerk to roughly 1 m/s³ [Inference: typical design targets, which vary by application and drive]. In this project the drive's own ramps are set short so that the PLC's reference defines the motion, and S-curve shaping is listed as an extension.

---

### Position Measurement and Homing

#### Encoder-Based Position

Car position is derived from the high-speed counter and a stored offset:

$$x\,[\text{mm}] = \frac{N - N_{offset}}{c}$$

Here $N$ is the counter value, $N_{offset}$ the offset captured at homing, and $c$ the resolution in counts per millimetre. The nominal position of floor $i$ is $i \times 3000$ mm.

**Example**

With $c = 10$ counts/mm, $N = 22500$, and $N_{offset} = 0$, the position is 2250 mm. That is 750 mm below floor 1 at 3000 mm... the car is at 2250 mm, between floor 0 (0 mm) and floor 1 (3000 mm), and the controller rounds this to floor index 1 as the nearest floor for dispatching.

#### Homing Procedure

An incremental encoder loses its absolute reference at power-down, so every power-up and every fault reset performs homing:

1. Close the doors and prove the lock circuit.
2. Drive down at homing speed (0.15 m/s) until the floor-0 level sensor is active.
3. Command a controlled stop. The stopping distance at 0.15 m/s and 0.6 m/s² is $0.15^2/(2 \times 0.6) = 18.75$ mm, so the level zone must be wider than this.
4. Capture the counter value as the offset, minus a commissioned trim, so position equals the trim at the stopping point.

The stopping point is repeatable because the approach direction and speed are always the same. The *home trim* parameter compensates for the distance between that stopping point and the true floor-0 level. Trim is positive when the car stops above true level.

#### Position Plausibility Check

Whenever the car is stopped inside a level zone, the encoder position must agree with the nominal floor position within a window (50 mm here). A larger disagreement means position was lost, and the controller faults and re-homes. A more accurate production design learns the encoder value at each level-magnet edge during a learning run and stores a per-floor position table.

---

### Call Registration and Dispatching

#### Call Registration

Each button press is detected with a *rising-edge detector* (R_TRIG, a standard function block that pulses its output for one scan when its input changes from FALSE to TRUE) and latched into a registered-call array. Latched calls drive the lamps. A call is cleared only when the car serves it. Calls are not accepted in the FAULT state.

#### Collective-Selective Rules

*Collective-selective control* serves calls in the direction of travel. The rules implemented are:

| Rule | Behavior |
| --- | --- |
| Car call | Served when reached, in either direction |
| Hall call in the direction of travel | The car stops for it |
| Hall call opposite to the direction of travel | Skipped while requests exist farther ahead, and served on the return trip |
| Farthest request | An opposite-direction hall call is a *reversal point* and is served, because nothing lies beyond it |
| Reachability | A floor can be a stop only if it is at least the stopping distance plus a 200 mm margin ahead of the car |
| Full car | Hall calls are ignored for stopping decisions when the load device reports about 80 percent, and they stay registered |
| Idle car | Chooses the nearest request, preferring up when distances tie |

#### Dispatch Decision for a Stopped Car

```mermaid
flowchart TD
    A["Car stopped, doors closed"] --> B{"Call here serviceable in committed direction?"}
    B -- Yes --> C["Open doors and clear calls"]
    B -- No --> D{"Committed direction UP?"}
    D -- Yes --> E{"Request above?"}
    E -- Yes --> F["Continue UP"]
    E -- No --> G{"Request below?"}
    G -- Yes --> H["Reverse to DOWN"]
    G -- No --> I["Direction NONE, park"]
    D -- No --> J{"Committed direction DOWN?"}
    J -- Yes --> K["Mirror of the UP logic"]
    J -- No --> L{"Any request?"}
    L -- Yes --> M["Choose nearest request"]
    L -- No --> I
```

**Call clearing at arrival** uses the *approach direction*. The car call is always cleared. If the direction is up, the up hall call is cleared, and the down hall call is also cleared if no request exists above (the reversal case). The down direction mirrors this. When the committed direction is none, both hall calls are cleared. The direction is re-evaluated at the end of the dwell, which gives a passenger who boards at a reversal floor time to press a car call before the direction flips.

**Example scenario.** The car is idle at floor 0.

1. A passenger at floor 2 presses UP. The car travels up and stops at floor 2, which clears the up call.
2. The passenger presses car call 4. During the trip, another passenger at floor 3 presses DOWN.
3. The car travels up past floor 3, because a down call at floor 3 is not served while a request (floor 4) lies farther ahead.
4. At floor 4 the car clears the car call. At the end of the dwell, the down call at floor 3 is below, so the direction becomes DOWN.
5. The car travels down, stops at floor 3, clears the down call, and goes idle.

---

### Car State Machine

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> IDLE: Homing complete
    IDLE --> DEPART: Direction chosen and run permitted
    IDLE --> DOORS_OPENING: Call at this floor or open button
    DEPART --> TRAVEL: Target set
    DEPART --> IDLE: No stop available
    TRAVEL --> DOORS_OPENING: Motion done at level
    DOORS_OPENING --> DOORS_OPEN: Fully open
    DOORS_OPEN --> DOORS_CLOSING: Dwell elapsed or close button
    DOORS_CLOSING --> DOORS_OPENING: Obstruction, call here, overload, open button
    DOORS_CLOSING --> IDLE: Fully closed and locked
    INIT --> FAULT: Fault
    IDLE --> FAULT: Fault
    DEPART --> FAULT: Fault
    TRAVEL --> FAULT: Fault
    DOORS_OPENING --> FAULT: Fault
    DOORS_OPEN --> FAULT: Fault
    DOORS_CLOSING --> FAULT: Fault
    FAULT --> INIT: Reset with cause cleared
```

| State | Purpose | Exit condition |
| --- | --- | --- |
| INIT | Close doors, home to floor 0 | Floor-0 sensor reached and car stopped |
| IDLE | Wait at a floor with closed doors | Call here, or direction chosen with run permitted |
| DEPART | Set the target for the committed direction | Target selected |
| TRAVEL | Run to the target, accept nearer stops | Motion controller reports done |
| DOORS_OPENING | Open the doors, clear served calls | Fully-open limit |
| DOORS_OPEN | Dwell with hold conditions | Dwell timer done or close button |
| DOORS_CLOSING | Close the doors, reopen on demand | Fully closed, or a reopen condition |
| FAULT | Safe state, latched faults | Reset released with the cause cleared |

---

### Door Control

The door controller is a function block that receives open and close *requests* and produces motor commands, using limit switches and a travel timeout.

| Condition | Result |
| --- | --- |
| Open request | Open until the fully-open limit |
| Close request, no obstruction | Close until the fully-closed limit |
| Close request, obstruction while not fully closed | Reverse and reopen |
| Both limit switches active | Door fault (contradictory feedback) |
| Motor command longer than the travel timeout (10 s) | Door fault |

Command outputs are mutually exclusive by construction, because the block selects a single command code each scan.

Door-related behavior in the car state machine:

- The dwell is 4 s after a car-call arrival, 2.5 s after a hall-only arrival, and 2 s after a reopen. These values are configurable.
- The dwell timer is held (restarts) while the light curtain is blocked, the car is overloaded, the door-open button is pressed, or a new serviceable call appears at the current floor.
- The door-close button can shorten the dwell if there is no obstruction.
- Doors can open only when the car is stopped and a level sensor is active.
- A prolonged obstruction is a common place for a nudging mode (slow closing with a buzzer), which is listed as an extension.

---

### Data Structures and Constants

Enumerations make the state machine readable. Enumeration syntax varies by platform, and some platforms require qualified access (`E_Dir.UP`), which this code uses throughout.

```iecst
TYPE E_Dir :
(
    NONE := 0,
    UP   := 1,
    DOWN := 2
);
END_TYPE
```

```iecst
TYPE E_CarState :
(
    INIT          := 0,
    IDLE          := 10,
    DEPART        := 20,
    TRAVEL        := 30,
    DOORS_OPENING := 50,
    DOORS_OPEN    := 60,
    DOORS_CLOSING := 70,
    FAULT         := 99
);
END_TYPE
```

```iecst
VAR_GLOBAL CONSTANT
    c_Ts_s          : REAL := 0.01;     // task period, s
    c_Pitch_mm      : REAL := 3000.0;   // floor-to-floor distance
    c_CountsPerMm   : REAL := 10.0;     // encoder resolution
    c_VRated_mps    : REAL := 1.0;
    c_VHome_mps     : REAL := 0.15;
    c_VCreep_mps    : REAL := 0.05;
    c_VSlow_mps     : REAL := 0.30;     // cap inside terminal slowdown zones
    c_Accel_mps2    : REAL := 0.6;
    c_Decel_mps2    : REAL := 0.6;
    c_StopWin_mm    : REAL := 3.0;      // stop window around the target
    c_ResyncWin_mm  : REAL := 50.0;     // plausibility window at standstill
    c_AoFullScale   : REAL := 27648.0;  // analog output counts at 100 percent
    c_DwellCar      : TIME := T#4S;
    c_DwellHall     : TIME := T#2500MS;
    c_DwellReopen   : TIME := T#2S;
END_VAR
```

(Assume this block is a global constant list, and that the arrays below use fixed bounds 0..4 for the five floors.)

```iecst
VAR_GLOBAL
    // Digital inputs
    I_CarCall, I_HallUp, I_HallDown, I_FloorLvl : ARRAY[0..4] OF BOOL;
    I_SlowTop, I_SlowBot                         : BOOL;
    I_DoorOpenLS, I_DoorClosedLS, I_DoorLockOK   : BOOL;
    I_DoorClearOK                                : BOOL;
    I_DoorOpenPB, I_DoorClosePB, I_ResetPB       : BOOL;
    I_Overload, I_LoadFull                       : BOOL;
    I_SafetyChainOK, I_VFDOK, I_BrakeFB          : BOOL;
    I_EncCount                                   : DINT;
    // Outputs
    Q_RunUp, Q_RunDown, Q_BrakeRelease           : BOOL;
    Q_SpeedRef                                   : INT;
    Q_DoorOpen, Q_DoorClose                      : BOOL;
    Q_CarLamp, Q_HallUpLamp, Q_HallDownLamp      : ARRAY[0..4] OF BOOL;
    Q_DirUp, Q_DirDown, Q_Buzzer, Q_FaultLamp    : BOOL;
    Q_FloorDisplay                               : INT;
END_VAR
```

(Assume this block is declared as the global variable list `GVL_IO`.)

---

### Structured Text Implementation

#### Dispatcher Function Block

```iecst
FUNCTION_BLOCK FB_Dispatcher
VAR_INPUT
    eDir        : E_Dir;
    iCurFloor   : INT;
    rPos_mm     : REAL;
    rSpeed_mps  : REAL;
    rDecel_mps2 : REAL := 0.6;
    rPitch_mm   : REAL := 3000.0;
    bFull       : BOOL;
END_VAR
VAR_IN_OUT
    aCar  : ARRAY[0..4] OF BOOL;
    aUp   : ARRAY[0..4] OF BOOL;
    aDown : ARRAY[0..4] OF BOOL;
END_VAR
VAR_OUTPUT
    bCallHere : BOOL;     // serviceable call at the current floor
    bAbove    : BOOL;     // service request above the current floor
    bBelow    : BOOL;     // service request below the current floor
    iNextStop : INT;      // nearest reachable stop in the direction, or -1
    eDirNext  : E_Dir;    // recommended direction for a stopped car
END_VAR
VAR
    aSvcUp, aSvcDown, aAny : ARRAY[0..4] OF BOOL;
    i, j, iF, iNearUp, iNearDown : INT;
    rStopDist_mm, rDist_mm : REAL;
    bBeyond : BOOL;
END_VAR

iF := LIMIT(0, iCurFloor, 4);

// 1. Service flags (hall calls are ignored for stopping while the car is full)
FOR i := 0 TO 4 DO
    aSvcUp[i]   := aCar[i] OR ((NOT bFull) AND aUp[i]);
    aSvcDown[i] := aCar[i] OR ((NOT bFull) AND aDown[i]);
    aAny[i]     := aSvcUp[i] OR aSvcDown[i];
END_FOR

// 2. Requests relative to the current floor
bAbove := FALSE;  bBelow := FALSE;
iNearUp := -1;    iNearDown := -1;
FOR i := 0 TO 4 DO
    IF aAny[i] THEN
        IF i > iF THEN
            bAbove := TRUE;
            IF iNearUp < 0 THEN iNearUp := i; END_IF
        ELSIF i < iF THEN
            bBelow := TRUE;
            iNearDown := i;               // last assignment is the nearest below
        END_IF
    END_IF
END_FOR

// 3. Call at the current floor that the committed direction can serve now
CASE eDir OF
    E_Dir.UP:   bCallHere := aSvcUp[iF]   OR (aSvcDown[iF] AND (NOT bAbove));
    E_Dir.DOWN: bCallHere := aSvcDown[iF] OR (aSvcUp[iF]   AND (NOT bBelow));
    ELSE        bCallHere := aAny[iF];
END_CASE

// 4. Nearest reachable stop in the committed direction
rStopDist_mm := rSpeed_mps * rSpeed_mps / (2.0 * rDecel_mps2) * 1000.0 + 200.0;
iNextStop := -1;

IF eDir = E_Dir.UP THEN
    FOR i := 0 TO 4 DO
        rDist_mm := INT_TO_REAL(i) * rPitch_mm - rPos_mm;
        IF (iNextStop < 0) AND (rDist_mm >= rStopDist_mm) THEN
            IF aSvcUp[i] THEN
                iNextStop := i;
            ELSIF aSvcDown[i] THEN        // reversal point only if nothing lies beyond
                bBeyond := FALSE;
                FOR j := i + 1 TO 4 DO
                    IF aAny[j] THEN bBeyond := TRUE; END_IF
                END_FOR
                IF NOT bBeyond THEN iNextStop := i; END_IF
            END_IF
        END_IF
    END_FOR
ELSIF eDir = E_Dir.DOWN THEN
    FOR i := 4 TO 0 BY -1 DO              // nearest below the car first
        rDist_mm := rPos_mm - INT_TO_REAL(i) * rPitch_mm;
        IF (iNextStop < 0) AND (rDist_mm >= rStopDist_mm) THEN
            IF aSvcDown[i] THEN
                iNextStop := i;
            ELSIF aSvcUp[i] THEN
                bBeyond := FALSE;
                FOR j := 0 TO i - 1 DO
                    IF aAny[j] THEN bBeyond := TRUE; END_IF
                END_FOR
                IF NOT bBeyond THEN iNextStop := i; END_IF
            END_IF
        END_IF
    END_FOR
END_IF

// 5. Direction recommendation for a stopped car
CASE eDir OF
    E_Dir.UP:
        IF bAbove THEN       eDirNext := E_Dir.UP;
        ELSIF bBelow THEN    eDirNext := E_Dir.DOWN;
        ELSE                 eDirNext := E_Dir.NONE;
        END_IF
    E_Dir.DOWN:
        IF bBelow THEN       eDirNext := E_Dir.DOWN;
        ELSIF bAbove THEN    eDirNext := E_Dir.UP;
        ELSE                 eDirNext := E_Dir.NONE;
        END_IF
    ELSE
        IF bAbove AND bBelow THEN
            IF (iNearUp - iF) <= (iF - iNearDown) THEN
                eDirNext := E_Dir.UP;
            ELSE
                eDirNext := E_Dir.DOWN;
            END_IF
        ELSIF bAbove THEN    eDirNext := E_Dir.UP;
        ELSIF bBelow THEN    eDirNext := E_Dir.DOWN;
        ELSE                 eDirNext := E_Dir.NONE;
        END_IF
END_CASE
```

**Behavior notes** (behavior may vary by platform): a `FOR` loop whose start value exceeds its end value executes zero times on standard-conforming platforms, which the inner `FOR j := i + 1 TO 4` loop relies on at the top floor. The `REAL_TO_INT` rounding mode used by the caller to derive `iCurFloor` is implementation-dependent, so confirm it on your target.

#### Motion Controller Function Block

The block sequences drive magnetizing, brake lift, travel with the braking curve, a controlled stop, and brake set. Each wait step has a timeout or feedback check. A *TON* is the standard on-delay timer, whose output Q goes TRUE after its input has been TRUE for the preset time and resets when the input drops.

```mermaid
sequenceDiagram
    participant PLC
    participant VFD
    participant Brake
    PLC->>VFD: Run direction, speed zero
    Note over PLC,VFD: Magnetizing delay 0.5 s
    PLC->>Brake: Release
    Brake-->>PLC: Lifted feedback
    Note over PLC: Torque delay 0.3 s
    PLC->>VFD: Speed reference from braking curve
    Note over PLC,VFD: Travel
    PLC->>VFD: Speed zero at the stop window
    Note over PLC: Zero-speed hold 0.5 s
    PLC->>Brake: Drop
    Brake-->>PLC: Dropped feedback
    Note over PLC: Settle 0.3 s
    PLC->>VFD: Run off
```

```iecst
FUNCTION_BLOCK FB_Motion
VAR_INPUT
    bGo          : BOOL;      // TRUE = run to rTarget_mm; FALSE = stop
    bPermissive  : BOOL;      // safety chain and door locks proven
    bVfdOK       : BOOL;
    bBrakeFB     : BOOL;      // TRUE = brake lifted
    bReset       : BOOL;
    rTarget_mm   : REAL;
    rPos_mm      : REAL;
    rVLimit_mps  : REAL := 1.0;
    rAccel_mps2  : REAL := 0.6;
    rDecel_mps2  : REAL := 0.6;
    rVCreep_mps  : REAL := 0.05;
    rStopWin_mm  : REAL := 3.0;
    rTs_s        : REAL := 0.01;
END_VAR
VAR_OUTPUT
    bRunUp, bRunDown, bBrakeRel : BOOL;
    rSpeedRef_mps : REAL;
    bBusy, bDone, bFault : BOOL;
    wFault        : WORD;      // 1 permissive, 2 drive, 4 brake lift, 8 brake set, 16 travel timeout
END_VAR
VAR
    iStep : INT;
    iSign : INT := 1;          // +1 up, -1 down
    rRem_mm, rVBrake, rVRef, rVOut : REAL;
    fbFlux, fbLift, fbTorque, fbTravel, fbZero, fbSet, fbSettle : TON;
END_VAR

// Fault reset (only when not commanded to run)
IF bReset AND (iStep = 90) AND (NOT bGo) THEN
    iStep := 0;
    wFault := 16#0000;
END_IF

// Permissive or drive lost while the sequence is active
IF (iStep >= 10) AND (iStep <= 50) THEN
    IF NOT bPermissive THEN
        wFault := wFault OR 16#0001;  iStep := 90;
    ELSIF NOT bVfdOK THEN
        wFault := wFault OR 16#0002;  iStep := 90;
    END_IF
END_IF

CASE iStep OF

0:  // Idle
    rVOut := 0.0;
    IF bGo AND bPermissive AND bVfdOK THEN
        IF ABS(rTarget_mm - rPos_mm) <= rStopWin_mm THEN
            iStep := 80;                           // already at the target
        ELSE
            iSign := SEL(rTarget_mm >= rPos_mm, -1, 1);
            iStep := 10;
        END_IF
    END_IF

10: // Magnetize the drive at zero speed
    rVOut := 0.0;
    IF NOT bGo THEN
        iStep := 50;
    ELSIF fbFlux.Q THEN
        iStep := 20;
    END_IF

20: // Lift the brake, then wait for the torque delay
    rVOut := 0.0;
    IF NOT bGo THEN
        iStep := 50;
    ELSIF fbTorque.Q THEN
        iStep := 30;
    ELSIF fbLift.Q THEN
        wFault := wFault OR 16#0004;  iStep := 90;  // brake did not lift
    END_IF

30: // Travel along the braking curve
    IF NOT bGo THEN
        iStep := 35;
    ELSIF fbTravel.Q THEN
        wFault := wFault OR 16#0010;  iStep := 90;  // travel timeout
    ELSE
        rRem_mm := INT_TO_REAL(iSign) * (rTarget_mm - rPos_mm);
        IF rRem_mm <= rStopWin_mm THEN
            rVOut := 0.0;
            iStep := 40;
        ELSE
            rVBrake := SQRT(2.0 * rDecel_mps2 * rRem_mm / 1000.0);
            rVRef   := MAX(MIN(rVLimit_mps, rVBrake), rVCreep_mps);
            IF rVRef > rVOut THEN
                rVOut := MIN(rVRef, rVOut + rAccel_mps2 * rTs_s);
            ELSE
                rVOut := MAX(rVRef, rVOut - 1.5 * rDecel_mps2 * rTs_s);
            END_IF
        END_IF
    END_IF

35: // Controlled stop (command removed during travel)
    rVOut := MAX(rVOut - rDecel_mps2 * rTs_s, 0.0);
    IF rVOut <= 0.0 THEN
        iStep := 40;
    END_IF

40: // Zero-speed hold with the brake still lifted
    rVOut := 0.0;
    IF fbZero.Q THEN
        iStep := 50;
    END_IF

50: // Brake set, confirm dropped feedback
    rVOut := 0.0;
    IF fbSettle.Q THEN
        iStep := 80;
    ELSIF fbSet.Q THEN
        wFault := wFault OR 16#0008;  iStep := 90;  // brake did not set
    END_IF

80: // Done, latched until the command is removed
    rVOut := 0.0;
    IF NOT bGo THEN
        iStep := 0;
    END_IF

90: // Fault
    rVOut := 0.0;

END_CASE

bBusy     := (iStep >= 10) AND (iStep <= 50);
bDone     := (iStep = 80);
bFault    := (iStep = 90);
bRunUp    := (iSign > 0) AND (iStep >= 10) AND (iStep <= 50);
bRunDown  := (iSign < 0) AND (iStep >= 10) AND (iStep <= 50);
bBrakeRel := (iStep >= 20) AND (iStep <= 40);
rSpeedRef_mps := rVOut;

fbFlux(IN   := (iStep = 10), PT := T#500MS);
fbLift(IN   := (iStep = 20), PT := T#2S);
fbTorque(IN := (iStep = 20) AND bBrakeFB, PT := T#300MS);
fbTravel(IN := (iStep = 30) OR (iStep = 35), PT := T#60S);
fbZero(IN   := (iStep = 40), PT := T#500MS);
fbSet(IN    := (iStep = 50), PT := T#2S);
fbSettle(IN := (iStep = 50) AND (NOT bBrakeFB), PT := T#300MS);
```

**Behavior notes** (behavior may vary by platform): when a software fault is declared, the block removes run, brake lift, and speed together. That acts as an emergency stop through the machine brake. The hardwired safety chain independently removes power to the drive contactor and brake, so the real stopping behavior is determined by the safety circuit and the mechanical design, not by this block. The block must be called from a fixed periodic task so that `rTs_s` matches the real sample time.

#### Door Function Block

```iecst
FUNCTION_BLOCK FB_Door
VAR_INPUT
    bEnable      : BOOL;
    bReqOpen     : BOOL;
    bReqClose    : BOOL;
    bFullyOpen   : BOOL;
    bFullyClosed : BOOL;
    bObstructed  : BOOL;
    bReset       : BOOL;
    tTravelMax   : TIME := T#10S;
END_VAR
VAR_OUTPUT
    bOpenCmd, bCloseCmd : BOOL;
    bOpen, bClosed      : BOOL;
    bReopened           : BOOL;   // a close request is being reversed or blocked
    bFault              : BOOL;
END_VAR
VAR
    iCmd : INT;                   // 0 none, 1 open, 2 close
    fbOpenTO, fbCloseTO : TON;
END_VAR

bOpen   := bFullyOpen   AND (NOT bFullyClosed);
bClosed := bFullyClosed AND (NOT bFullyOpen);

IF bReset THEN
    bFault := FALSE;
END_IF

iCmd := 0;
bReopened := bReqClose AND (NOT bReqOpen) AND bObstructed AND (NOT bFullyClosed);

IF bEnable AND (NOT bFault) THEN
    IF bReqOpen THEN
        IF NOT bFullyOpen THEN iCmd := 1; END_IF
    ELSIF bReqClose THEN
        IF bObstructed THEN
            IF (NOT bFullyClosed) AND (NOT bFullyOpen) THEN
                iCmd := 1;                        // reverse an obstructed closing door
            END_IF
        ELSIF NOT bFullyClosed THEN
            iCmd := 2;
        END_IF
    END_IF
END_IF

bOpenCmd  := (iCmd = 1);
bCloseCmd := (iCmd = 2);

fbOpenTO(IN  := bOpenCmd,  PT := tTravelMax);
fbCloseTO(IN := bCloseCmd, PT := tTravelMax);

IF fbOpenTO.Q OR fbCloseTO.Q OR (bFullyOpen AND bFullyClosed) THEN
    bFault := TRUE;
END_IF
```

#### Main Program

```iecst
PROGRAM PRG_Elevator
VAR
    eState : E_CarState := E_CarState.INIT;
    eDir   : E_Dir      := E_Dir.NONE;

    // Registered (latched) calls
    aCar, aUp, aDown : ARRAY[0..4] OF BOOL;
    rtCar, rtUp, rtDn : ARRAY[0..4] OF R_TRIG;
    rtOpenPB, rtClosePB : R_TRIG;
    ftReset : F_TRIG;

    // Position
    diOffset  : DINT;
    bPosValid : BOOL;
    rPos_mm   : REAL;
    iLevelFloor, iCurFloor, iArrFloor, iLvlCount, i : INT;
    bAtLevel, bStopped : BOOL;

    // Command flags (rebuilt every scan)
    bMotionGo, bDoorReqOpen, bDoorReqClose : BOOL;
    rMotionTarget_mm, rMotionVLimit_mps, rNewTarget_mm : REAL;
    tDwell : TIME := T#4S;

    // Permissives and faults
    bRunPerm, bCanRun, bObstructed, bDwellHold : BOOL;
    wFaultNow, wFaultLatched : WORD;

    fbDisp   : FB_Dispatcher;
    fbMotion : FB_Motion;
    fbDoor   : FB_Door;
    fbDwell, fbHomeTO, fbNoLevel : TON;
END_VAR
VAR RETAIN
    rHomeTrim_mm : REAL := 0.0;   // commissioned: positive if the homing stop is above true level
END_VAR

//================ 1. INPUT CONDITIONING AND CALL REGISTRATION ================
rtOpenPB(CLK  := GVL_IO.I_DoorOpenPB);
rtClosePB(CLK := GVL_IO.I_DoorClosePB);
ftReset(CLK   := GVL_IO.I_ResetPB);          // fault reset acts on button release

FOR i := 0 TO 4 DO
    rtCar[i](CLK := GVL_IO.I_CarCall[i]);
    rtUp[i](CLK  := GVL_IO.I_HallUp[i]);
    rtDn[i](CLK  := GVL_IO.I_HallDown[i]);
    IF eState <> E_CarState.FAULT THEN
        IF rtCar[i].Q THEN aCar[i]  := TRUE; END_IF
        IF rtUp[i].Q  THEN aUp[i]   := TRUE; END_IF
        IF rtDn[i].Q  THEN aDown[i] := TRUE; END_IF
    END_IF
END_FOR

//================ 2. POSITION AND LEVEL EVALUATION ================
rPos_mm := DINT_TO_REAL(GVL_IO.I_EncCount - diOffset) / c_CountsPerMm;

iLevelFloor := -1;
iLvlCount   := 0;
FOR i := 0 TO 4 DO
    IF GVL_IO.I_FloorLvl[i] THEN
        iLevelFloor := i;
        iLvlCount   := iLvlCount + 1;
    END_IF
END_FOR
bAtLevel  := (iLevelFloor >= 0);
bStopped  := NOT fbMotion.bBusy;
iCurFloor := LIMIT(0, REAL_TO_INT(rPos_mm / c_Pitch_mm), 4);

// Plausibility: encoder position must agree with the level sensor at standstill
IF bPosValid AND bStopped AND bAtLevel AND (iLvlCount = 1) THEN
    IF ABS(rPos_mm - INT_TO_REAL(iLevelFloor) * c_Pitch_mm) > c_ResyncWin_mm THEN
        bPosValid := FALSE;
    END_IF
END_IF

//================ 3. DISPATCHER ================
fbDisp(eDir := eDir, iCurFloor := iCurFloor, rPos_mm := rPos_mm,
       rSpeed_mps := fbMotion.rSpeedRef_mps, rDecel_mps2 := c_Decel_mps2,
       rPitch_mm := c_Pitch_mm, bFull := GVL_IO.I_LoadFull,
       aCar := aCar, aUp := aUp, aDown := aDown);

//================ 4. PERMISSIVES AND FAULT DETECTION ================
bRunPerm    := GVL_IO.I_SafetyChainOK AND GVL_IO.I_DoorLockOK;
bObstructed := NOT GVL_IO.I_DoorClearOK;

fbHomeTO(IN  := (eState = E_CarState.INIT), PT := T#90S);
fbNoLevel(IN := (eState = E_CarState.DOORS_OPENING) AND (NOT bAtLevel), PT := T#2S);

wFaultNow := 16#0000;
IF NOT GVL_IO.I_SafetyChainOK THEN wFaultNow := wFaultNow OR 16#0001; END_IF
IF NOT GVL_IO.I_VFDOK         THEN wFaultNow := wFaultNow OR 16#0002; END_IF
IF fbMotion.bFault            THEN wFaultNow := wFaultNow OR 16#0004; END_IF
IF fbDoor.bFault              THEN wFaultNow := wFaultNow OR 16#0008; END_IF
IF fbHomeTO.Q OR ((NOT bPosValid) AND (eState <> E_CarState.INIT)
                  AND (eState <> E_CarState.FAULT)) THEN
    wFaultNow := wFaultNow OR 16#0010;
END_IF
IF iLvlCount > 1              THEN wFaultNow := wFaultNow OR 16#0020; END_IF
IF fbMotion.bBusy AND (NOT GVL_IO.I_DoorLockOK) THEN
    wFaultNow := wFaultNow OR 16#0040;
END_IF
IF fbNoLevel.Q                THEN wFaultNow := wFaultNow OR 16#0080; END_IF

bCanRun := bRunPerm AND GVL_IO.I_VFDOK AND bPosValid AND fbDoor.bClosed
           AND (NOT GVL_IO.I_Overload) AND (wFaultNow = 16#0000);

IF (eState <> E_CarState.FAULT) AND (wFaultNow <> 16#0000) THEN
    wFaultLatched := wFaultLatched OR wFaultNow;
    FOR i := 0 TO 4 DO
        aCar[i] := FALSE;  aUp[i] := FALSE;  aDown[i] := FALSE;
    END_FOR
    eDir   := E_Dir.NONE;
    eState := E_CarState.FAULT;
END_IF

//================ 5. CALL CLEARING AT THE CURRENT FLOOR ================
IF ((eState = E_CarState.DOORS_OPENING) OR (eState = E_CarState.DOORS_OPEN))
   AND (iLevelFloor >= 0) THEN
    aCar[iLevelFloor] := FALSE;
    CASE eDir OF
        E_Dir.UP:
            aUp[iLevelFloor] := FALSE;
            IF NOT fbDisp.bAbove THEN aDown[iLevelFloor] := FALSE; END_IF
        E_Dir.DOWN:
            aDown[iLevelFloor] := FALSE;
            IF NOT fbDisp.bBelow THEN aUp[iLevelFloor] := FALSE; END_IF
        ELSE
            aUp[iLevelFloor]   := FALSE;
            aDown[iLevelFloor] := FALSE;
    END_CASE
END_IF

//================ 6. CAR STATE MACHINE ================
bMotionGo     := FALSE;
bDoorReqOpen  := FALSE;
bDoorReqClose := FALSE;
rMotionVLimit_mps := SEL(GVL_IO.I_SlowTop OR GVL_IO.I_SlowBot,
                         c_VRated_mps, c_VSlow_mps);

CASE eState OF

E_CarState.INIT:
    bDoorReqClose := TRUE;
    IF GVL_IO.I_FloorLvl[0] THEN
        bMotionGo := FALSE;                          // controlled stop on the sensor
        IF bStopped THEN
            diOffset  := GVL_IO.I_EncCount - REAL_TO_DINT(rHomeTrim_mm * c_CountsPerMm);
            bPosValid := TRUE;
            eState    := E_CarState.IDLE;
        END_IF
    ELSIF fbDoor.bClosed AND bRunPerm AND GVL_IO.I_VFDOK THEN
        rMotionTarget_mm  := rPos_mm - 100000.0;     // far below: drive down at homing speed
        rMotionVLimit_mps := c_VHome_mps;
        bMotionGo := TRUE;
    END_IF

E_CarState.IDLE:
    bDoorReqClose := TRUE;
    IF fbDisp.bCallHere OR rtOpenPB.Q THEN
        tDwell := c_DwellHall;
        eState := E_CarState.DOORS_OPENING;
    ELSE
        eDir := fbDisp.eDirNext;
        IF (eDir <> E_Dir.NONE) AND bCanRun THEN
            eState := E_CarState.DEPART;
        END_IF
    END_IF

E_CarState.DEPART:
    bDoorReqClose := TRUE;
    IF (NOT bCanRun) OR (fbDisp.iNextStop < 0) THEN
        eState := E_CarState.IDLE;
    ELSE
        rMotionTarget_mm := INT_TO_REAL(fbDisp.iNextStop) * c_Pitch_mm;
        bMotionGo := TRUE;
        eState    := E_CarState.TRAVEL;
    END_IF

E_CarState.TRAVEL:
    bMotionGo := TRUE;
    IF fbMotion.bDone THEN
        iArrFloor := LIMIT(0, REAL_TO_INT(rMotionTarget_mm / c_Pitch_mm), 4);
        tDwell    := SEL(aCar[iArrFloor], c_DwellHall, c_DwellCar);
        eState    := E_CarState.DOORS_OPENING;
    ELSIF fbMotion.bBusy AND (fbDisp.iNextStop >= 0) THEN
        // Accept only nearer stops that are still reachable
        rNewTarget_mm := INT_TO_REAL(fbDisp.iNextStop) * c_Pitch_mm;
        IF ((eDir = E_Dir.UP)   AND (rNewTarget_mm < rMotionTarget_mm))
        OR ((eDir = E_Dir.DOWN) AND (rNewTarget_mm > rMotionTarget_mm)) THEN
            rMotionTarget_mm := rNewTarget_mm;
        END_IF
    END_IF

E_CarState.DOORS_OPENING:
    bDoorReqOpen := bAtLevel;
    IF fbDoor.bOpen THEN
        eState := E_CarState.DOORS_OPEN;
    END_IF

E_CarState.DOORS_OPEN:
    bDoorReqOpen := TRUE;
    IF fbDwell.Q OR (rtClosePB.Q AND (NOT bObstructed)) THEN
        IF NOT GVL_IO.I_Overload THEN
            eDir   := fbDisp.eDirNext;               // re-evaluate direction at the end of the dwell
            eState := E_CarState.DOORS_CLOSING;
        END_IF
    END_IF

E_CarState.DOORS_CLOSING:
    bDoorReqClose := TRUE;
    IF fbDoor.bReopened OR fbDisp.bCallHere OR GVL_IO.I_Overload OR rtOpenPB.Q THEN
        tDwell := c_DwellReopen;
        eState := E_CarState.DOORS_OPENING;
    ELSIF fbDoor.bClosed THEN
        eState := E_CarState.IDLE;
    END_IF

E_CarState.FAULT:
    // Let passengers out only if the car is stopped inside a level zone
    bDoorReqOpen := bAtLevel AND bStopped AND (NOT fbDoor.bFault);
    IF ftReset.Q AND (wFaultNow = 16#0000) THEN
        wFaultLatched := 16#0000;
        bPosValid := FALSE;                          // re-home after any fault
        eState    := E_CarState.INIT;
    END_IF

END_CASE

//================ 7. FUNCTION BLOCK CALLS ================
fbMotion(bGo := bMotionGo, bPermissive := bRunPerm, bVfdOK := GVL_IO.I_VFDOK,
         bBrakeFB := GVL_IO.I_BrakeFB, bReset := GVL_IO.I_ResetPB,
         rTarget_mm := rMotionTarget_mm, rPos_mm := rPos_mm,
         rVLimit_mps := rMotionVLimit_mps, rAccel_mps2 := c_Accel_mps2,
         rDecel_mps2 := c_Decel_mps2, rVCreep_mps := c_VCreep_mps,
         rStopWin_mm := c_StopWin_mm, rTs_s := c_Ts_s);

fbDoor(bEnable := TRUE, bReqOpen := bDoorReqOpen, bReqClose := bDoorReqClose,
       bFullyOpen := GVL_IO.I_DoorOpenLS, bFullyClosed := GVL_IO.I_DoorClosedLS,
       bObstructed := bObstructed, bReset := GVL_IO.I_ResetPB);

bDwellHold := bObstructed OR GVL_IO.I_Overload OR GVL_IO.I_DoorOpenPB
              OR fbDisp.bCallHere;
fbDwell(IN := (eState = E_CarState.DOORS_OPEN) AND (NOT bDwellHold), PT := tDwell);

//================ 8. OUTPUT MAPPING ================
GVL_IO.Q_RunUp        := fbMotion.bRunUp    AND bRunPerm;
GVL_IO.Q_RunDown      := fbMotion.bRunDown  AND bRunPerm;
GVL_IO.Q_BrakeRelease := fbMotion.bBrakeRel AND bRunPerm;
GVL_IO.Q_SpeedRef     := REAL_TO_INT(LIMIT(0.0, fbMotion.rSpeedRef_mps / c_VRated_mps, 1.0)
                                     * c_AoFullScale);

GVL_IO.Q_DoorOpen  := fbDoor.bOpenCmd AND bAtLevel AND bStopped;
GVL_IO.Q_DoorClose := fbDoor.bCloseCmd;

FOR i := 0 TO 4 DO
    GVL_IO.Q_CarLamp[i]      := aCar[i];
    GVL_IO.Q_HallUpLamp[i]   := aUp[i];
    GVL_IO.Q_HallDownLamp[i] := aDown[i];
END_FOR

GVL_IO.Q_DirUp         := (eDir = E_Dir.UP);
GVL_IO.Q_DirDown       := (eDir = E_Dir.DOWN);
GVL_IO.Q_FloorDisplay  := iCurFloor;
GVL_IO.Q_Buzzer        := GVL_IO.I_Overload
                          AND ((eState = E_CarState.DOORS_OPEN)
                               OR (eState = E_CarState.DOORS_OPENING));
GVL_IO.Q_FaultLamp     := (eState = E_CarState.FAULT);
```

#### Design Rationale

- **Function blocks are called every scan, outside the CASE statement.** An instance called only in its active state would keep stale internal state, such as a latched done flag, into the next trip.
- **Commands are rebuilt every scan.** A state that stops running automatically drops its commands, which reduces the chance of a stuck output.
- **Outputs are written in one place** and gated by the run permissive, so the safe state always wins.
- **Fault reset acts on button release.** The function blocks reset while the button is held, so the fault conditions are already clear when the release event is evaluated.
- **Direction is re-evaluated at the end of the dwell,** so a passenger boarding at a reversal floor has time to press a car call.
- **Re-homing after every fault** is a conservative choice because position knowledge after a fault is not trusted.

**Behavior notes** (behavior may vary by platform): arrays of function block instances such as `R_TRIG` are supported by common IEC 61131-3 runtimes, but some platforms require them to be declared differently. Passing arrays to `VAR_IN_OUT` parameters uses the `:=` call syntax shown, and some platforms require an `=>` or different form. Confirm syntax on your target.

---

### Ladder Logic Equivalents

Permissive and output gating translate naturally to ladder diagram (LD). The sequencing and dispatch logic are better kept in Structured Text. Each rung uses a normally open contact `] [` and an output coil `( )`.

```plaintext
Rung 1: Run permissive
| I_SafetyChainOK   I_DoorLockOK                          bRunPerm |
|--------] [------------] [-------------------------------( )-----|

Rung 2: Brake release output
| bBrakeRel(FB)   bRunPerm                          Q_BrakeRelease |
|------] [----------] [---------------------------------( )-------|

Rung 3: Door open output (interlocked)
| bOpenCmd(FB)   bAtLevel   bStopped                   Q_DoorOpen |
|------] [---------] [--------] [-----------------------( )------|

Rung 4: Car call latch for one floor (seal-in)
| rtCar[i].Q      bClearCar[i]                           aCar[i]  |
|------] [-----------]/[----------------------------------( )----|
|   aCar[i]                                                       |
|------] [--------------------------------------------------------|
```

**SFC alternative.** In Sequential Function Chart (SFC), the IEC 61131-3 graphical language of steps and transitions, the car state machine maps directly: each state becomes a step with an action, and each exit condition becomes a transition.

---

### Safety Architecture, Interlocks, and Faults

#### Layers of Protection

The PLC program is an operational layer. The protective layers are independent of it.

| Layer | Function | Implemented by |
| --- | --- | --- |
| Hardwired safety chain | E-stop, final limits, governor switch, pit stop, door locks in series, removing power to the drive contactor and brake | Safety relay and hardwired contacts |
| Mechanical protection | Overspeed governor and safety gear, buffers, brake | Mechanical system |
| Unintended-movement protection | Detects and stops car movement away from a landing with doors open | Certified device or function, per applicable code |
| Door protection | Landing door locks, door-closed proving, reopening devices | Hardware locks and the door controller |
| Operational interlocks | Permissives, timeouts, plausibility checks, latched faults | This PLC program |

Software is never a substitute for the hardware layers. Safety-related programmable electronics in lift safety circuits are assigned integrity levels by the applicable lift standards and require certified components and validation. Requirements vary by jurisdiction.

#### Software Interlocks

| Interlock | Condition | Purpose |
| --- | --- | --- |
| Run permissive | Safety chain and door locks proven | The drive and brake can be energized only with a closed, locked safety circuit |
| Door-open permissive | Car stopped and a level sensor active | Doors never open between floors |
| Door-lock proving while running | Loss of lock feedback during motion is a fault | Detects unsafe door state during travel |
| Start permissive | Doors closed, position valid, no overload, no faults | Prevents departure in an unsafe or unknown state |
| Overload hold | Overload keeps the doors open and blocks departure | Prevents moving an overloaded car |
| Position plausibility | Encoder must agree with the level sensor at standstill | Detects lost counts or slip |
| Brake feedback | Lift and set are both confirmed with timeouts | Detects brake failure |

#### Fault Table

| Code | Condition | Action |
| --- | --- | --- |
| 0x0001 | Safety chain open | Fault, outputs off, hardware has already removed power |
| 0x0002 | Drive fault or not ready | Fault |
| 0x0004 | Motion sequence fault (see motion sub-codes) | Fault |
| 0x0008 | Door fault (travel timeout or contradictory limits) | Fault |
| 0x0010 | Position lost or homing timeout | Fault, re-home after reset |
| 0x0020 | More than one level sensor active | Fault |
| 0x0040 | Door lock lost while running | Fault |
| 0x0080 | Stopped outside a level zone | Fault |

Motion sub-codes: 0x0001 permissive lost, 0x0002 drive fault, 0x0004 brake failed to lift, 0x0008 brake failed to set, 0x0010 travel timeout.

Fault codes are bit masks, so several simultaneous causes can be shown at once. The first-out cause is the one the HMI should highlight.

#### Standard Additions Not Implemented Here

- **Speed deviation monitoring:** compare estimated speed (position change over the sample time, filtered) with the commanded speed, and fault on a sustained large deviation, which can indicate rope slip or drive failure.
- **Encoder stall detection:** fault when a speed command is present but position does not change.
- **Slowdown verification:** check that speed is below a limit when a terminal slowdown switch is reached.
- **Door re-close limit:** after repeated obstructions, switch to nudging mode instead of reopening forever.
- **Rescue procedures:** battery-powered automatic rescue operation and manual brake release, so that passengers stopped between floors can be brought to a landing.
- **Emergency communication:** alarm bell and intercom for passengers, which are required by lift codes and independent of the PLC.

---

### Traffic Analysis and Performance

#### Round-Trip Time Estimate

For design checks, an *up-peak* round-trip time estimate assumes all passengers board at the lobby and choose destinations at random. For $N$ floors above the lobby and $P$ passengers in the car, the expected number of stops is:

$$S = N\left[1 - \left(\frac{N-1}{N}\right)^{P}\right]$$

and the expected highest reversal floor is:

$$H = N - \sum_{i=1}^{N-1}\left(\frac{i}{N}\right)^{P}$$

A simplified round-trip time is:

$$RTT = \frac{2\,H\,h}{v} + (S+1)\,t_s + 2\,P\,t_p$$

where $h$ is the floor pitch, $v$ the rated speed, $t_s$ the time lost per stop (door open, dwell, door close, and speed-change penalty), and $t_p$ the passenger transfer time. The five-minute handling capacity of one car is:

$$HC_{5} = \frac{300\,P}{RTT}$$

**Example**

For $N = 4$, $P = 4$, $h = 3$ m, $v = 1$ m/s, with door open 2.5 s, dwell 4 s, door close 2.5 s, speed-change penalty $v/a = 1.67$ s, and $t_p = 1.2$ s:

- $S = 4[1 - (3/4)^4] = 4 \times 0.684 = 2.73$ stops
- $H = 4 - (1 + 16 + 81)/256 = 3.62$ floors
- $t_s = 2.5 + 4 + 2.5 + 1.67 = 10.67$ s
- $RTT = 2(3.62)(3)/1 + 3.73(10.67) + 2(4)(1.2) = 21.7 + 39.8 + 9.6 \approx 71$ s
- $HC_5 = 300 \times 4/71 \approx 17$ passengers per five minutes

These are standard simplified estimates, and real traffic patterns, door timing, and passenger behavior change the result [Inference]. The dwell and door times are the largest levers a controller designer controls directly.

#### Group Control Cost Function

With several cars, a group controller assigns each new hall call to the car with the lowest estimated time of arrival (ETA):

$$ETA_k = t_{travel}(d_k) + n_{stops,k}\,t_{stop}$$

Here $t_{travel}$ is the trapezoidal travel time for the distance $d_k$ from car $k$ to the call, $n_{stops,k}$ the stops that car must make first, and $t_{stop}$ the average time per stop. Practical systems add penalties for direction mismatch, full cars, and long waiting calls.

---

### HMI and Service Tool Design

#### Passenger Interfaces

| Interface | Content |
| --- | --- |
| Car operating panel | Floor buttons with acknowledgement lamps, door open and close, alarm, floor and direction indicator, overload indicator |
| Hall station | Up and down buttons with lamps, hall lantern or direction arrow |
| Out-of-service indication | Fault lamp and indicator message |

#### Technician Service Screens

| Screen | Content |
| --- | --- |
| Overview | Car position, speed, state name, direction, door state, registered calls |
| I/O diagnostics | Live inputs and outputs with forcing disabled in normal operation |
| Faults | Active and latched fault bits with timestamps |
| Parameters | Speeds, accelerations, dwell times, home trim (access-controlled) |
| Counters | Trips, door cycles, brake cycles, for maintenance planning |

Guidelines:

- Show the reason a car cannot run (a list of unmet permissives) instead of a generic message.
- Restrict parameter changes by user level and log them.
- Never place safety functions behind an HMI-only control.
- Avoid forcing outputs on a car in service, and lock any manual-move function behind a hardwired inspection mode.

---

### Simulation and Testing

#### Simulated Plant

This program models the hoistway, drive lag, brake delays, doors, level zones, and counter. It starts with the car between floors 0 and 1 so that homing is exercised. It writes input variables, so it must be removed before real I/O is connected.

```iecst
PROGRAM PRG_ElevatorSim
VAR
    rTs_s       : REAL := 0.01;
    rPosSim_mm  : REAL := 1200.0;
    rVel_mps, rVelCmd_mps : REAL;
    rDoor_pct   : REAL := 0.0;        // 0 = closed, 100 = open
    rDoorRate   : REAL := 40.0;       // percent per second (2.5 s full travel)
    iSign, i    : INT;
    fbBrkLift   : TON;
    fbBrkDrop   : TOF;
    // Test harness switches
    bSimChainOK : BOOL := TRUE;
    bSimVfdOK   : BOOL := TRUE;
    bSimObstruct, bSimOverload, bSimFull : BOOL;
END_VAR

// Brake feedback with lift and drop delays
fbBrkLift(IN := GVL_IO.Q_BrakeRelease, PT := T#300MS);
fbBrkDrop(IN := fbBrkLift.Q, PT := T#300MS);
GVL_IO.I_BrakeFB := fbBrkDrop.Q;

// Drive and car motion
rVelCmd_mps := INT_TO_REAL(GVL_IO.Q_SpeedRef) / c_AoFullScale * c_VRated_mps;
IF GVL_IO.Q_RunUp THEN
    iSign := 1;
ELSIF GVL_IO.Q_RunDown THEN
    iSign := -1;
ELSE
    iSign := 0;
END_IF

IF (iSign <> 0) AND fbBrkDrop.Q THEN
    rVel_mps := rVel_mps + (rVelCmd_mps - rVel_mps) * rTs_s / 0.1;   // drive lag
ELSE
    rVel_mps := 0.0;                                                  // brake holds
END_IF
rPosSim_mm := rPosSim_mm + INT_TO_REAL(iSign) * rVel_mps * 1000.0 * rTs_s;
rPosSim_mm := LIMIT(-100.0, rPosSim_mm, 12100.0);

// Hoistway sensors and counter
FOR i := 0 TO 4 DO
    GVL_IO.I_FloorLvl[i] := ABS(rPosSim_mm - INT_TO_REAL(i) * 3000.0) <= 30.0;
END_FOR
GVL_IO.I_SlowBot  := (rPosSim_mm < 600.0);
GVL_IO.I_SlowTop  := (rPosSim_mm > 11400.0);
GVL_IO.I_EncCount := REAL_TO_DINT(rPosSim_mm * c_CountsPerMm);

// Doors
IF GVL_IO.Q_DoorOpen AND (NOT GVL_IO.Q_DoorClose) THEN
    rDoor_pct := MIN(rDoor_pct + rDoorRate * rTs_s, 100.0);
ELSIF GVL_IO.Q_DoorClose AND (NOT GVL_IO.Q_DoorOpen) THEN
    rDoor_pct := MAX(rDoor_pct - rDoorRate * rTs_s, 0.0);
END_IF
GVL_IO.I_DoorOpenLS   := (rDoor_pct >= 100.0);
GVL_IO.I_DoorClosedLS := (rDoor_pct <= 0.0);
GVL_IO.I_DoorLockOK   := GVL_IO.I_DoorClosedLS;
GVL_IO.I_DoorClearOK  := NOT bSimObstruct;

// Safety, drive, and load
GVL_IO.I_SafetyChainOK := bSimChainOK;
GVL_IO.I_VFDOK         := bSimVfdOK;
GVL_IO.I_Overload      := bSimOverload;
GVL_IO.I_LoadFull      := bSimFull;
```

Button inputs (`I_CarCall`, `I_HallUp`, `I_HallDown`, door and reset buttons) are driven by the test harness or by forcing, because the simulation does not model passengers. The 60 mm level zone is wider than the 18.75 mm homing stopping distance, as the homing procedure requires.

#### Test Case Matrix

| ID | Scenario | Expected result |
| --- | --- | --- |
| TC-01 | Power-up with the car between floors | Doors close, car homes down at 0.15 m/s, stops at floor-0 sensor, state IDLE |
| TC-02 | Single car call to floor 3 | Car runs up, stops at floor 3, car lamp clears on arrival, doors cycle |
| TC-03 | Hall up at floor 2 while car idle at floor 0 | Car serves floor 2 and clears the up call |
| TC-04 | Hall down at floor 3 while car travels up to floor 4 | Car passes floor 3, serves floor 4, reverses and serves floor 3 |
| TC-05 | Car calls registered below the direction of travel | Calls are served after the upward calls, on the return trip |
| TC-06 | New nearer car call appears while traveling | Car retargets only if the floor is still reachable at the current stopping distance |
| TC-07 | Call registered too late to stop at the next floor | Floor is skipped, the call stays registered and is served later |
| TC-08 | Idle car with calls above and below | Car chooses the nearest request |
| TC-09 | Obstruction while doors are closing | Doors reverse, dwell restarts, no departure |
| TC-10 | Door-close button during dwell, no obstruction | Dwell ends early, doors close |
| TC-11 | Overload while doors are open | Buzzer on, doors stay open, no departure |
| TC-12 | Full-load input with hall call below | Hall call is ignored for stopping and stays registered, car calls still served |
| TC-13 | Safety chain opens during travel | Run, brake, and speed outputs off immediately, fault 0x0001, calls cleared |
| TC-14 | Door lock lost during travel | Fault 0x0040, outputs off |
| TC-15 | Brake feedback never confirms lift | Fault from motion block (sub-code 0x0004) after 2 s |
| TC-16 | Drive fault during travel | Fault 0x0002, outputs off |
| TC-17 | Door limit switch pair both active | Door fault 0x0008, motor commands off |
| TC-18 | Fault reset while the cause persists | Reset refused, car stays in FAULT |
| TC-19 | Fault reset after cause cleared | Car re-homes and returns to IDLE |
| TC-20 | Encoder offset corrupted by more than 50 mm | Position lost fault 0x0010 at the next stop |
| TC-21 | Power cycle during travel | Car restarts in INIT, re-homes, calls are lost |
| TC-22 | Call at the current floor while doors are closing | Doors reopen and the call clears |

**Output**

A trace for TC-04 shows this sequence of events and state changes:

| Event | State | Direction | Registered calls |
| --- | --- | --- | --- |
| Car idle at floor 0 | IDLE | NONE | none |
| Hall up pressed at floor 2 | DEPART then TRAVEL | UP | up call 2 |
| Car arrives at floor 2 | DOORS_OPENING | UP | up call 2 cleared |
| Car call 4 pressed in dwell | DOORS_OPEN | UP | car 4 |
| Doors close, car departs | TRAVEL | UP | car 4 |
| Hall down pressed at floor 3 in travel | TRAVEL | UP | car 4, down 3 |
| Car passes floor 3, arrives floor 4 | DOORS_OPENING | UP | down 3 |
| Dwell ends, request below | DOORS_CLOSING | DOWN | down 3 |
| Car arrives at floor 3 | DOORS_OPENING | DOWN | none |
| Dwell ends, no requests | IDLE | NONE | none |

---

### Commissioning Procedure

Commissioning a real lift must be done by qualified, authorized personnel under the applicable code and inspection regime. The sequence below is a reference for a model or training installation.

1. **Pre-power checks:** verify wiring against drawings, fuse ratings, and that the hardwired safety chain opens the drive contactor and brake independently of the PLC.
2. **Safety chain test:** operate each series contact (E-stop, final limits, door locks) and confirm the PLC feedback and the removal of power.
3. **I/O checkout:** force each output in a safe state (brake held, drive disabled) and confirm field devices respond. Move each input device and confirm the tag changes.
4. **Encoder and counter:** move the car slowly in inspection mode and verify the count direction, resolution (counts per millimetre), and counter input frequency rating.
5. **Level zones:** verify one active level sensor per floor, the zone width, and that the zone is wider than the stopping distance at homing speed.
6. **Drive setup:** set drive ramps shorter than the PLC profile so the PLC reference defines the motion, set torque limits, and confirm magnetizing and zero-speed holding torque before brake release.
7. **Brake timing:** measure lift and drop times, and set the torque delay and zero-speed hold so the car does not roll back at start or drop at stop.
8. **Homing and trim:** run homing several times, measure the stopping point against true level, and enter the home trim value. Repeatability of the stopping point confirms the approach is consistent.
9. **Slow-speed runs:** run between floors at reduced speed, verify the floor positions against the level sensors, and check the terminal slowdown switch positions against the stopping distance at rated speed.
10. **Profile tuning:** raise speed in steps, check levelling accuracy at each floor from both directions, and adjust the stop window and creep speed. Levelling accuracy targets are typically a few millimetres and must satisfy the applicable code.
11. **Door tuning:** set door speeds and travel timeouts, test obstruction reversal, and verify the closed-and-locked proving.
12. **Call logic tests:** execute TC-02 through TC-12 with real calls.
13. **Fault tests:** execute TC-13 through TC-22 where safe, with witnessed acceptance.
14. **Documentation:** archive the program, parameter set, safety-circuit test records, and test results.

---

### Troubleshooting

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| Car overshoots the floor | Drive ramps slower than the PLC profile, deceleration set too high, brake delay | Drive ramp settings, deceleration parameter, brake timing |
| Car stops short of level | Cut from creep to zero too early, stop window too wide | Stop window, creep speed, home trim |
| Floor levels differ by direction | Level magnet offset, encoder backlash or slip | Magnet position, encoder coupling, trim |
| Rollback at start | Brake lifted before torque is established | Magnetizing delay, torque delay, pre-torque or load compensation |
| Jerky start or stop | Trapezoidal profile, drive tuning | Acceleration, S-curve option, drive gains |
| Car skips a called floor | Call registered inside the stopping distance | Reachability margin, expected behavior for late calls |
| Doors reopen repeatedly | Light curtain contaminated, failing sensor, stuck button | Curtain alignment and cleaning, button input, door-close logic |
| Door travel fault | Door limit switch misadjusted, obstruction, slow operator | Limit switch positions, door speed, travel timeout |
| Car will not depart | Door lock not proven, overload, position invalid, fault latched | Permissive list (`bCanRun` terms), lock feedback, load device |
| Position lost fault | Lost counts, loose coupling, wrong resolution | Counter input rating, wiring and shielding, counts per millimetre |
| Homing never completes | Level-0 sensor failure, homing speed too fast for the zone | Sensor feedback, zone width versus stopping distance |
| Call lamp lit but call never served | Hall call suppressed by full-load bypass, wrong direction logic | Load input, dispatcher flags, direction state |
| Spurious chain fault | Intermittent contact, wiring | Safety chain feedback, terminal tightness |

---

### Extensions

- **Learning run:** record the encoder value at each level-magnet edge and store a per-floor position table, replacing the uniform pitch assumption.
- **S-curve profile and pre-torque:** limit jerk and use load-weighing pre-torque for rollback-free starts.
- **Early door opening:** begin opening the doors during the final levelling approach when inside the door zone and below a speed limit, as permitted by code.
- **Inspection mode:** a hardwired key switch and up/down buttons for car-top or machine-room maintenance runs at reduced speed with limited travel.
- **Fire service and independent service:** recall, firefighter operation, and attendant or VIP modes. These are strictly regulated and must follow the applicable code.
- **Parking and zoning:** move idle cars to a defined parking floor depending on time of day.
- **Group control:** assign hall calls among several cars with the cost function, and use destination dispatch for high-traffic buildings.
- **Door nudging:** slow closing with a buzzer after a prolonged obstruction.
- **Condition monitoring:** trend door cycle time, brake lift and drop time, trip counts, and start-up current to schedule maintenance.
- **Remote monitoring:** publish state and faults via OPC UA or MQTT, with network segmentation and authentication.
- **Certified safety controller:** move safety-related functions to a safety-rated controller or certified lift safety circuit.

---

### Common Pitfalls

- Stopping from timers or fixed distances instead of a remaining-distance braking curve, which makes levelling depend on load and speed.
- Ignoring the stopping distance when deciding whether a call can still be served, which causes late stops and passenger discomfort.
- Opening doors without confirming the car is stopped inside a level zone.
- Allowing movement without proving the door locks, or ignoring loss of the lock circuit during travel.
- Calling function blocks only inside their active state, leaving stale latched state.
- Clearing the wrong hall call at arrival, which causes calls to be lost or doors to cycle forever.
- Re-evaluating direction at arrival instead of at the end of the dwell, which sends boarding passengers the wrong way.
- Forgetting timeouts on every wait (brake, doors, travel, homing).
- Treating the PLC as the safety system, or leaving a software fault as the only path to remove power.
- Trusting the encoder position after a fault or power loss without re-homing.
- Choosing a counter input that cannot handle the encoder frequency at rated speed.
- Automatically restarting after a fault instead of requiring a deliberate reset.

---

**Conclusion**

An elevator controller brings together motion control, queue logic, and safety interlocking in one compact system. The key design decisions are a distance-based braking curve for accurate stopping, a collective-selective dispatcher with clear reversal and call-clearing rules, a state machine that separates operational states from fault handling, door and drive sequencing with feedback and timeouts, and output mapping that lets the hardwired safety chain and permissives always win. Validated first against a simulated plant and then commissioned step by step by qualified personnel, this design forms a solid foundation for understanding larger, certified lift controllers and group-control systems.

**Related Topics**

- Group control and destination dispatch algorithms
- S-curve motion profiles and jerk-limited trajectory generation
- Absolute encoders, tape-based position systems, and learning runs
- Lift safety standards (ASME A17.1, EN 81-20, EN 81-50) and safety-related programmable electronics
- Safety PLCs and safety circuits for lift applications
- Vector drives, permanent-magnet gearless machines, and regenerative drives
- Door operator design and nudging modes
- Fire service, emergency recall, and rescue operation
- Traffic analysis methods and handling-capacity calculations
- Condition monitoring and predictive maintenance for lifts