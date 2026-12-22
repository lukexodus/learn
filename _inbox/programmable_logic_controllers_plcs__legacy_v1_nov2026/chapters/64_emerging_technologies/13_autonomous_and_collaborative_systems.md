## Autonomous and Collaborative Systems


### Introduction and Scope

Autonomous and collaborative systems are automation architectures in which machines make some operational decisions themselves, such as routing, task selection, parameter adaptation and obstacle avoidance. They also work alongside humans and other machines, sharing space, tasks or information. In PLC-based plants this typically covers:

- **Autonomous Mobile Robots (AMRs)** and Automated Guided Vehicles (AGVs) that navigate and exchange material with PLC-controlled stations.
- **Collaborative robots (cobots)** that operate without full physical fencing next to people.
- **Multi-agent coordination** of fleets, cells and modular machines.
- **AI and optimization services** (vision, scheduling, predictive control) that propose actions to the control layer.
- **Machine-to-machine (M2M) collaboration**, where modules self-describe and offer skills or services to an orchestrator.

The central engineering question is how to add adaptive, non-deterministic behavior to a plant without losing the determinism, safety integrity and diagnosability that PLCs provide. Behavior described below varies with vendor, firmware, runtime and fieldbus, so verify details against the documentation of the specific platform.

### Core Terminology

#### Automatic, Automated and Autonomous

| Term | Decision source | Behavior under unexpected conditions | Typical PLC realization |
| --- | --- | --- | --- |
| Automatic | Fixed program triggered by an event | Stops or faults | Interlocked sequence |
| Automated | Fixed program with branches and recipes | Follows predefined alternatives, then faults | State machine, SFC, PackML |
| Adaptive | Program plus parameter tuning from sensing | Adjusts within preset bounds | Vision-guided offsets, self-tuning loops |
| Autonomous | Software that selects goals or plans within constraints | Replans, degrades gracefully, or requests help | Edge planner plus PLC execution and validation |

#### Conceptual Autonomy Scale

[Inference: no single, universally adopted autonomy-level standard exists for industrial machines. The scale below is a teaching model, analogous to driving-automation taxonomies.]

| Level | Name | Description |
| --- | --- | --- |
| 0 | Manual | Operator performs every action |
| 1 | Assisted | Operator triggers PLC-executed sequences |
| 2 | Automated | Fixed sequences run without intervention |
| 3 | Adaptive | System adapts parameters, such as vision offsets or recipes, within bounds |
| 4 | Supervised autonomy | System plans tasks and routes; humans supervise and approve exceptions |
| 5 | Full autonomy | System selects goals and recovers from faults on its own; rare in regulated industrial settings |

Most industrial deployments operate at Levels 2–4 and keep safety functions deterministic and independent of the autonomy logic.

#### Forms of Collaboration

- **Human-robot collaboration (HRC):** humans and robots share a workspace under defined safety modes.
- **Machine-to-machine collaboration:** equipment negotiates, hands off material and synchronizes through standardized interfaces.
- **Multi-agent collaboration:** several autonomous agents, such as an AMR fleet, share resources like corridors, lifts and docking stations.
- **Human-machine teaming:** operators supervise, approve or override autonomous decisions through an HMI.

### Role of the PLC in Autonomous Systems

The guiding principle is **"autonomy proposes, the PLC disposes, the safety layer can always stop."**

- The **autonomy layer** (edge computer, fleet manager, AI model, ROS 2 stack) runs on general-purpose operating systems. Its timing is non-deterministic and its outputs may be wrong.
- The **standard PLC** owns sequencing, interlocks, mode handling, range and rate limits, watchdogs and fallback behavior.
- The **safety PLC (or safety-rated controller)** owns hazard-related functions: emergency stop, protective fields, safe speed limiting and safe torque off. It operates independently of autonomy software.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Autonomy Stack with Safety Envelope (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Autonomy Stack with Safety Envelope (svg_diagram)</text>
<rect x="30" y="45" width="520" height="55" rx="8" fill="#e3eefc" stroke="#3b6fb6" stroke-width="1.5" />
<text x="290" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">Enterprise / Cloud</text>
<text x="290" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">MES, ERP, analytics, digital twin</text>
<rect x="30" y="130" width="520" height="65" rx="8" fill="#fdebd3" stroke="#c27a1a" stroke-width="1.5" />
<text x="290" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">Edge Autonomy Layer (non-deterministic)</text>
<text x="290" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">fleet manager, task/motion planning, AI inference, ROS 2</text>
<rect x="30" y="225" width="520" height="65" rx="8" fill="#dff3e3" stroke="#2f8a4a" stroke-width="1.5" />
<text x="290" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">Standard PLC (deterministic)</text>
<text x="290" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">sequencing, interlocks, setpoint guard, watchdogs</text>
<rect x="30" y="320" width="520" height="65" rx="8" fill="#ececec" stroke="#666" stroke-width="1.5" />
<text x="290" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">Field Devices</text>
<text x="290" y="367" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">cobots, AMRs, drives, sensors, safety scanners, I/O</text>
<rect x="570" y="225" width="160" height="160" rx="8" fill="#fbdcdc" stroke="#b33a3a" stroke-width="1.5" />
<text x="650" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">Safety PLC</text>
<text x="650" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">E-Stop, safe zones</text>
<text x="650" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">SLS, STO, SS1/SS2</text>
<text x="650" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">Safe fieldbus (e.g.,</text>
<text x="650" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">PROFIsafe, CIP Safety,</text>
<text x="650" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">FSoE)</text>
<text x="650" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#222">Independent of autonomy</text>
<line x1="140" y1="100" x2="140" y2="130" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="420" y1="130" x2="420" y2="100" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="150" y="119" font-family="Arial, sans-serif" font-size="11" fill="#222">goals, schedules</text>
<text x="430" y="119" font-family="Arial, sans-serif" font-size="11" fill="#222">KPIs, state</text>
<line x1="140" y1="195" x2="140" y2="225" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="420" y1="225" x2="420" y2="195" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="150" y="214" font-family="Arial, sans-serif" font-size="11" fill="#222">proposed setpoints, missions</text>
<text x="430" y="214" font-family="Arial, sans-serif" font-size="11" fill="#222">validated state, status</text>
<line x1="140" y1="290" x2="140" y2="320" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="420" y1="320" x2="420" y2="290" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="150" y="309" font-family="Arial, sans-serif" font-size="11" fill="#222">commands (fieldbus)</text>
<text x="430" y="309" font-family="Arial, sans-serif" font-size="11" fill="#222">feedback, I/O</text>
<line x1="570" y1="352" x2="551" y2="352" stroke="#b33a3a" stroke-width="2" marker-end="url(#arr)" />
<line x1="551" y1="257" x2="570" y2="257" stroke="#b33a3a" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="380" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-style="italic" fill="#222">Autonomy proposes; the PLC validates; the safety layer can always stop.</text>
</svg>

The guarded decision loop works as follows:

```mermaid
flowchart LR
    S["Sense: sensors, vision, scanners"] --> P["Perceive and plan: edge autonomy"]
    P --> V{"PLC validation: limits, interlocks, mode, heartbeat"}
    V -- accepted --> A["Act: drives, robots, valves"]
    V -- rejected --> F["Fallback: known-good setpoint or hold"]
    A --> S
    F --> S
    SAFE["Safety PLC: independent monitoring"] -. can stop .-> A
```

### Reference Architecture Components

| Component | Function | Typical technologies |
| --- | --- | --- |
| Standard PLC / PAC | Deterministic sequencing, interlocks, validation | IEC 61131-3 runtimes, PLCopen motion |
| Safety controller | Safety functions to PL d/e or SIL 2/3 | Safety PLCs, safety I/O, safe drives |
| Edge compute | Planning, perception, ML inference, fleet management | Industrial PCs, containers, ROS 2 |
| Fleet / orchestration manager | Task allocation, traffic, charging | VDA 5050 masters, vendor fleet software |
| Information backbone | Semantic data exchange | OPC UA, MQTT (Sparkplug B), Asset Administration Shell |
| Digital twin / simulator | Virtual commissioning, what-if testing | PLC simulators, physics and 3D simulation |
| HMI / supervision | Approval, override, diagnostics | SCADA, web HMI |

### Collaborative Robots and Human-Robot Collaboration

#### The Four Collaborative Operation Modes

Industrial robot safety standards (ISO 10218 and, historically, ISO/TS 15066) define four collaborative modes. These can be combined within one application.

| Mode | Principle | Typical safety implementation |
| --- | --- | --- |
| Safety-rated monitored stop (SRMS) | Robot stops while a person is in the collaborative space and resumes when they leave | Safety scanner or light curtain → safety PLC → safe stop (SS2 or STO) |
| Hand guiding | Operator moves the robot by hand through a guiding device | Enabling device, E-stop on the handle, safely limited speed (SLS) |
| Speed and separation monitoring (SSM) | Robot speed decreases as the human approaches and the robot stops at the protective separation distance | Multi-zone safety scanner, safe speed monitoring, dynamic zone switching |
| Power and force limiting (PFL) | Contact is allowed but forces and pressures are limited to body-region thresholds | Inherently limited robot design, force/torque monitoring, risk assessment |

[Inference: the 2025 revisions of ISO 10218-1 and ISO 10218-2 are generally understood to have incorporated collaborative-operation requirements previously published separately in ISO/TS 15066. Verify the current editions, transition periods and regional adoptions, such as ANSI/A3 R15.06 in North America, before relying on a specific clause.]

#### Safe Motion Functions

Safety-rated drives and robot controllers commonly provide functions named in IEC 61800-5-2:

- **STO** (Safe Torque Off): removes torque-producing energy.
- **SS1 / SS2** (Safe Stop 1 / 2): controlled deceleration, then STO (SS1) or safe operating stop (SS2).
- **SOS** (Safe Operating Stop): standstill monitoring with torque still applied.
- **SLS** (Safely Limited Speed): monitors that speed stays below a limit.
- **SLP** (Safely Limited Position): monitors that position stays inside a safe range.
- **SDI** (Safe Direction): permits motion in one direction only.

#### Protective Separation Distance for SSM

The minimum distance between human and robot at which a protective stop must be initiated is:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the human travels during the reaction and stopping times, $S_r$ is the distance the robot travels during the reaction time, $S_s$ is the robot stopping distance, $C$ is the intrusion distance, and $Z_d$ and $Z_r$ are the position uncertainties of the human detection system and the robot. With constant speeds this simplifies to $S_h = v_h(T_r + T_s)$ and $S_r = v_r T_r$.

The system reaction time is the sum of the chain delays:

$$T_r = T_{\text{sensor}} + T_{\text{bus}} + T_{\text{safetyPLC}} + T_{\text{drive}}$$

**Example**

A cell uses $v_h = 1.6\ \text{m/s}$ (a commonly used approach speed), $T_r = 0.1\ \text{s}$, $T_s = 0.3\ \text{s}$, $v_r = 0.5\ \text{m/s}$, $S_s = 0.12\ \text{m}$, $C = 0.10\ \text{m}$ and $Z_d = Z_r = 0.05\ \text{m}$:

$$S_h = 1.6 \times 0.4 = 0.64\ \text{m}, \quad S_r = 0.5 \times 0.1 = 0.05\ \text{m}$$



$$S_p = 0.64 + 0.05 + 0.12 + 0.10 + 0.05 + 0.05 = 1.01\ \text{m}$$

The safety scanner's warning-to-stop boundary must therefore be at least about 1.01 m from the robot's hazardous reach. All values are illustrative; real values come from measurement and risk assessment.

The following function supports engineering calculations or diagnostics. It is **not** a safety function and must not replace a certified implementation:

```pascal
FUNCTION F_ProtectiveSeparation : REAL
VAR_INPUT
    rVh : REAL;  // human approach speed [m/s]
    rVr : REAL;  // robot speed toward human [m/s]
    rTr : REAL;  // system reaction time [s]
    rTs : REAL;  // robot stopping time [s]
    rSs : REAL;  // robot stopping distance [m]
    rC  : REAL;  // intrusion distance [m]
    rZd : REAL;  // human-detection position uncertainty [m]
    rZr : REAL;  // robot position uncertainty [m]
END_VAR

F_ProtectiveSeparation := rVh * (rTr + rTs) + rVr * rTr + rSs + rC + rZd + rZr;
```

#### Power and Force Limiting Considerations

- Permissible contact forces and pressures depend on the body region and on whether contact is transient or quasi-static.
- Compliance is verified by measurement with calibrated force and pressure measurement devices, not by calculation alone.
- The tool, workpiece and end-effector (sharp edges, payload) are part of the hazard, not only the robot arm.
- Reducing speed at the application level, for example with a PLC-controlled speed override, may lower contact energy but must be confirmed by the risk assessment.

#### Zone-Based Speed Switching

A common pattern uses a multi-zone safety scanner with a **safety PLC** that:

1. Evaluates the scanner's protective and warning fields through a safe fieldbus.
2. Selects the robot's safety configuration (for example, full speed, reduced speed, or stop).
3. Reports a non-safety status copy to the standard PLC for HMI, logging and sequencing.

The standard PLC may read the zone status, for instance to delay a pick sequence until the area is clear. It must never be the only element enforcing the stop.

### Autonomous Mobile Robots and AGVs

#### AGV and AMR Comparison

| Aspect | AGV | AMR |
| --- | --- | --- |
| Navigation | Fixed paths (magnetic tape, wire, reflectors) | Map-based, dynamic path planning (LiDAR SLAM) |
| Obstacle handling | Stops and waits | Replans around obstacles |
| Flexibility | Low (path changes need infrastructure work) | High (software-defined routes) |
| Integration with PLC | Typically digital I/O or fieldbus handshakes | Fleet API (such as VDA 5050), OPC UA, I/O, REST |

#### Integration Interfaces

- **VDA 5050:** an interface specification between a master control system and AGVs/AMRs using JSON messages over MQTT (orders, state, instant actions). Version 2.x is widely referenced [verify the version supported by your vendor].
- **OPC UA:** used for station-level information exchange and for robotics and machinery companion specifications.
- **Discrete handshake I/O:** a simple, robust fallback for docking and transfer stations.
- **Vendor REST or fieldbus interfaces:** common for specific AMR products.
- **Mapping:** a gateway usually maps the fleet-manager's messages to PLC tags, giving the station PLC a small, well-defined interface.

#### Station Handshake Pattern

A transfer station (conveyor, cobot pick cell, lift) coordinates with an arriving AMR through a handshake with these properties:

- **Explicit requests and acknowledgements** instead of implied timing.
- **Timeouts** on every wait state.
- **Heartbeat monitoring** of the partner after docking.
- **Safe-state defaults:** outputs de-energize on fault, and protective stops are left to the safety layer.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> AMR_REQUESTED: material needed
    AMR_REQUESTED --> TRANSFER_READY: AMR docked and locked
    AMR_REQUESTED --> FAULT: dock timeout
    TRANSFER_READY --> TRANSFERRING: cobot ready and zone clear
    TRANSFER_READY --> FAULT: heartbeat lost
    TRANSFERRING --> TRANSFER_DONE: cobot cycle done
    TRANSFERRING --> FAULT: heartbeat lost
    TRANSFER_DONE --> IDLE: AMR departed
    FAULT --> IDLE: reset
```

```mermaid
sequenceDiagram
    participant FM as Fleet Manager
    participant PLC as Station PLC
    participant AMR as AMR
    participant COB as Cobot
    participant SF as Safety PLC
    PLC->>FM: request material
    FM->>AMR: dispatch order
    AMR->>PLC: arrived and dock lock OK
    PLC->>SF: read zone status
    SF-->>PLC: zone clear
    PLC->>COB: start transfer
    COB-->>PLC: cycle done
    PLC->>AMR: release
    AMR->>FM: order complete
```

**Example**

The following IEC 61131-3 Structured Text follows CODESYS-style syntax. Other vendors, such as Siemens SCL, differ in declarations and enumeration handling.

```pascal
TYPE E_StnState :
(
    IDLE           := 0,
    AMR_REQUESTED  := 10,
    TRANSFER_READY := 30,
    TRANSFERRING   := 40,
    TRANSFER_DONE  := 50,
    FAULT          := 90
);
END_TYPE

FUNCTION_BLOCK FB_StationHandshake
VAR_INPUT
    xEnable          : BOOL;
    xNeedMaterial    : BOOL;
    xAmrArrived      : BOOL;  // docking confirmed by sensor/fleet interface
    xAmrDockLockOk   : BOOL;
    xAmrHeartbeatOk  : BOOL;  // derived from partner heartbeat watchdog
    xCobotReady      : BOOL;
    xCobotCycleDone  : BOOL;  // cobot clears this when start goes FALSE
    xSafetyZoneClear : BOOL;  // non-safety status copy from safety PLC
    xReset           : BOOL;
END_VAR
VAR_OUTPUT
    xRequestAmr : BOOL;
    xCobotStart : BOOL;
    xReleaseAmr : BOOL;
    eState      : E_StnState := E_StnState.IDLE;
    sFaultText  : STRING(60);
END_VAR
VAR
    tonDock : TON;
END_VAR

tonDock(IN := (eState = E_StnState.AMR_REQUESTED), PT := T#180S);

// Cross-cutting fault conditions
IF NOT xEnable AND eState <> E_StnState.IDLE AND eState <> E_StnState.FAULT THEN
    sFaultText := 'Station disabled during cycle';
    eState := E_StnState.FAULT;
ELSIF (eState = E_StnState.TRANSFER_READY OR eState = E_StnState.TRANSFERRING
       OR eState = E_StnState.TRANSFER_DONE) AND NOT xAmrHeartbeatOk THEN
    sFaultText := 'AMR heartbeat lost';
    eState := E_StnState.FAULT;
END_IF

CASE eState OF
    E_StnState.IDLE:
        xRequestAmr := FALSE;
        xCobotStart := FALSE;
        xReleaseAmr := FALSE;
        sFaultText  := '';
        IF xEnable AND xNeedMaterial THEN
            eState := E_StnState.AMR_REQUESTED;
        END_IF

    E_StnState.AMR_REQUESTED:
        xRequestAmr := TRUE;
        IF xAmrArrived AND xAmrDockLockOk THEN
            eState := E_StnState.TRANSFER_READY;
        ELSIF tonDock.Q THEN
            sFaultText := 'AMR dock timeout';
            eState := E_StnState.FAULT;
        END_IF

    E_StnState.TRANSFER_READY:
        IF xCobotReady AND xSafetyZoneClear THEN
            xCobotStart := TRUE;
            eState := E_StnState.TRANSFERRING;
        END_IF

    E_StnState.TRANSFERRING:
        // Protective stops are handled by the safety layer, not by this logic.
        IF xCobotCycleDone THEN
            xCobotStart := FALSE;
            eState := E_StnState.TRANSFER_DONE;
        END_IF

    E_StnState.TRANSFER_DONE:
        xReleaseAmr := TRUE;
        IF NOT xAmrArrived THEN
            xReleaseAmr := FALSE;
            xRequestAmr := FALSE;
            eState := E_StnState.IDLE;
        END_IF

    E_StnState.FAULT:
        xRequestAmr := FALSE;
        xCobotStart := FALSE;
        xReleaseAmr := FALSE;
        IF xReset THEN
            eState := E_StnState.IDLE;
        END_IF
END_CASE
```

**Output**

An illustrative trace of a normal cycle:

| Time (s) | eState | xRequestAmr | xCobotStart | xReleaseAmr | Event |
| --- | --- | --- | --- | --- | --- |
| 0.0 | IDLE | 0 | 0 | 0 | Station idle |
| 1.0 | AMR_REQUESTED | 1 | 0 | 0 | `xNeedMaterial` set |
| 42.5 | TRANSFER_READY | 1 | 0 | 0 | AMR docked and locked |
| 43.0 | TRANSFERRING | 1 | 1 | 0 | Cobot ready and zone clear |
| 58.2 | TRANSFER_DONE | 1 | 0 | 1 | Cobot cycle done |
| 63.0 | IDLE | 0 | 0 | 0 | AMR departed |

If the heartbeat is lost at 50 s, `eState` goes to FAULT and all three outputs drop to 0 until `xReset` is asserted.

### Multi-Agent Coordination

#### Centralized and Decentralized Strategies

| Strategy | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Centralized | One orchestrator plans for all agents | Global optimization, simple rules | Single point of failure, scaling limits |
| Decentralized | Agents negotiate locally (auctions, contract-net style) | Resilient, scalable | Harder to guarantee global properties such as deadlock freedom |
| Hybrid | Central goals, local conflict resolution | Balanced | More complex integration |

Fleet managers usually handle routing and traffic. The PLC typically arbitrates **shared physical infrastructure**: doors, lifts, crossings, docks and conveyors.

#### Task Allocation as an Assignment Problem

Assigning $m$ robots to $n$ tasks at minimum cost, where $c_{ij}$ may combine travel time, battery state and priority penalties:

$$\min \sum_{i=1}^{m}\sum_{j=1}^{n} c_{ij}\,x_{ij}$$



$$\begin{aligned}
\text{subject to}\quad & \sum_{j=1}^{n} x_{ij} \le 1 \quad \forall i \\
& \sum_{i=1}^{m} x_{ij} = 1 \quad \forall j \\
& x_{ij} \in \{0,1\}
\end{aligned}$$

This is typically solved on the edge or fleet manager (for example with the Hungarian algorithm or a solver), not in the PLC scan.

#### Fleet Sizing

A first-order estimate of the number of vehicles $N$ for a demand rate $\lambda$ (missions per hour), mean mission cycle time $T_c$ (hours) and target utilization $U$ is:

$$N = \left\lceil \frac{\lambda\,T_c}{U} \right\rceil$$

**Example**

With $\lambda = 120$ missions/h, $T_c = 4\ \text{min} = 0.0667\ \text{h}$ and $U = 0.8$:

$$N = \left\lceil \frac{120 \times 0.0667}{0.8} \right\rceil = \lceil 10 \rceil = 10 \text{ vehicles}$$

Charging time, congestion and peak demand typically raise the real requirement; simulation is recommended.

#### PLC-Based Zone Lock

A mutual-exclusion lock for a shared crossing, with alternating priority for fairness:

```pascal
FUNCTION_BLOCK FB_ZoneLock
VAR_INPUT
    xReqA    : BOOL;  // agent A requests the zone (held TRUE until it exits)
    xReqB    : BOOL;
    xFree    : BOOL;  // sensor confirms the zone is physically empty
    tMaxHold : TIME := T#60S;
END_VAR
VAR_OUTPUT
    xGrantA   : BOOL;
    xGrantB   : BOOL;
    xHoldAlarm : BOOL;  // zone held too long; raises alarm only
END_VAR
VAR
    nOwner    : INT := 0;   // 0 = none, 1 = A, 2 = B
    xLastWasA : BOOL;
    tonHold   : TON;
END_VAR

tonHold(IN := (nOwner <> 0), PT := tMaxHold);
xHoldAlarm := tonHold.Q;

CASE nOwner OF
    0:  IF xFree THEN
            IF xReqA AND xReqB THEN
                IF xLastWasA THEN nOwner := 2; ELSE nOwner := 1; END_IF
            ELSIF xReqA THEN
                nOwner := 1;
            ELSIF xReqB THEN
                nOwner := 2;
            END_IF
        END_IF
    1:  IF NOT xReqA THEN xLastWasA := TRUE;  nOwner := 0; END_IF
    2:  IF NOT xReqB THEN xLastWasA := FALSE; nOwner := 0; END_IF
END_CASE

xGrantA := (nOwner = 1);
xGrantB := (nOwner = 2);
```

The lock never releases itself on timeout, because force-releasing a zone that may still contain a vehicle is unsafe. It raises an alarm for operator or fleet-manager intervention instead.

### Guarded Autonomy: Integrating AI and Optimization

#### Integration Patterns

| Pattern | Description | Risk profile |
| --- | --- | --- |
| Advisory | AI displays recommendations; the operator decides | Lowest |
| Guarded setpoint | AI writes setpoints; the PLC clamps, rate-limits and gates them | Low to moderate |
| Supervised sequencing | AI selects among predefined PLC skills or recipes | Moderate |
| Direct actuation by AI | AI drives outputs directly | Not recommended for safety-relevant or hard real-time functions |

#### Guarded Setpoint Function Block

```pascal
FUNCTION_BLOCK FB_GuardedSetpoint
VAR_INPUT
    rRequested   : REAL;   // value proposed by the autonomy layer
    nHeartbeat   : UDINT;  // counter incremented by the autonomy layer
    xAutoMode    : BOOL;   // operator has enabled autonomous mode
    xInterlockOk : BOOL;   // process interlocks satisfied
    rMin         : REAL;
    rMax         : REAL;
    rMaxRate     : REAL;   // max change per second
    rFallback    : REAL;   // known-good setpoint
    rCycleS      : REAL;   // task cycle time in seconds
    tHbTimeout   : TIME := T#2S;
END_VAR
VAR_OUTPUT
    rApplied        : REAL;
    xAutonomyActive : BOOL;
    xRejected       : BOOL;  // proposal was out of range
END_VAR
VAR
    nHbLast  : UDINT;
    tonHb    : TON;
    rClamped : REAL;
    rTarget  : REAL;
    rStep    : REAL;
    rDelta   : REAL;
END_VAR

// Heartbeat watchdog: timer runs only while the counter is not changing
tonHb(IN := (nHeartbeat = nHbLast), PT := tHbTimeout);
IF nHeartbeat <> nHbLast THEN
    nHbLast := nHeartbeat;
END_IF

xAutonomyActive := xAutoMode AND xInterlockOk AND NOT tonHb.Q;

// Range validation
rClamped  := LIMIT(rMin, rRequested, rMax);
xRejected := (rClamped <> rRequested);

IF xAutonomyActive THEN
    rTarget := rClamped;
ELSE
    rTarget := rFallback;   // bumpless return to a known-good value
END_IF

// Rate limiting
rStep    := rMaxRate * rCycleS;
rDelta   := LIMIT(-rStep, rTarget - rApplied, rStep);
rApplied := rApplied + rDelta;
```

NaN or infinity handling for `REAL` inputs is platform-dependent. Validate with the vendor's recommended method (for example, dedicated check functions) before relying on `LIMIT` alone.

#### Edge-Side Client

A Python edge service writing a proposal and heartbeat over OPC UA (using the `asyncua` library):

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://192.168.10.20:4840"
NODE_SETPOINT  = "ns=4;s=GVL_Autonomy.rRequested"   # placeholder, vendor-specific
NODE_HEARTBEAT = "ns=4;s=GVL_Autonomy.nHeartbeat"   # placeholder, vendor-specific


def compute_setpoint() -> float:
    # Replace with optimizer or ML model output
    return 72.5


async def main():
    # In production, configure SignAndEncrypt with certificates before connecting.
    async with Client(url=URL) as client:
        sp = client.get_node(NODE_SETPOINT)
        hb = client.get_node(NODE_HEARTBEAT)
        counter = 0
        while True:
            await sp.write_value(ua.Variant(float(compute_setpoint()), ua.VariantType.Float))
            counter = (counter + 1) % 2**32
            await hb.write_value(ua.Variant(counter, ua.VariantType.UInt32))
            await asyncio.sleep(0.5)

asyncio.run(main())
```

Data types must match the PLC variables exactly (`REAL` maps to Float, `UDINT` to UInt32). If this process crashes or the network fails, `tonHb` expires and the PLC reverts to `rFallback` without any action from the edge side.

#### AI Inference Near the Controller

- Vision, anomaly detection and prediction typically run on edge computers, with results passed to the PLC as tags or OPC UA values.
- Some PLC platforms offer inference accelerator modules or machine-learning runtimes. [Unverified: availability, supported model formats and performance vary by vendor and firmware; consult current product documentation.]
- Keep the model's output interface narrow: classification flags, confidence values and bounded numeric proposals.
- Log inputs, outputs and PLC decisions to support audit and root-cause analysis.

#### Agentic and LLM-Assisted Patterns

[Inference: practices in this area are emerging and not standardized.]

- Expose a limited catalog of well-defined **skills** (for example, `StartTransfer`, `SelectRecipe`) as authenticated OPC UA methods or API calls instead of raw tag access.
- The PLC enforces preconditions, authorization, rate limits and mode checks on every call.
- Require human approval for state-changing actions with significant consequences.
- Keep safety-related functions outside the reach of any language-model-driven agent.

### Machine-to-Machine Collaboration and Self-Organizing Production

#### Concepts

- **Modular production:** self-contained modules (process or machine units) that can be added, removed or reordered.
- **Skill-based engineering:** each module advertises *capabilities* and exposes *skills* with a standard state machine (for example, idle, starting, execute, complete, hold, abort) and parameters.
- **Orchestration:** a higher-level system composes module skills into production sequences, while each module's PLC keeps local control.
- **Self-description:** modules provide machine-readable descriptions of identity, interfaces and capabilities.

#### Enabling Technologies

| Technology | Purpose |
| --- | --- |
| OPC UA information models | Semantic, vendor-neutral data and method access; companion specifications for machinery and robotics |
| OPC UA PubSub (UDP, MQTT, optionally with TSN) | Many-to-many and cyclic data distribution |
| OPC UA FX (Field eXchange) | Controller-to-controller communication [verify current release status] |
| MQTT with Sparkplug B | Lightweight edge-to-cloud telemetry with defined topic and state semantics |
| Module Type Package (MTP, VDI/VDE/NAMUR 2658) | Standardized integration of process modules into orchestration |
| PackML (ISA-TR88.00.02) | Standard machine state model and tags for packaging and discrete machines |
| Asset Administration Shell (AAS) | Digital representation of assets and their submodels |
| IEC 61499 | Event-driven function blocks for distributed control applications |
| PLCopen function blocks | Standardized motion control, including coordinated motion |

#### PackML-Style State Model

PackML defines states such as Idle, Starting, Execute, Held, Suspended, Aborting and Stopping, with modes such as production, maintenance and manual. Presenting each autonomous module through a common state model lets an orchestrator coordinate heterogeneous equipment without knowing its internals.

#### Software-Defined and Virtual Controllers

Containerized or virtualized PLC runtimes running on edge servers or industrial PCs are an emerging deployment model. They offer centralized lifecycle management and closer integration with AI workloads. [Inference: determinism, jitter and redundancy characteristics depend on the hypervisor, real-time kernel and hardware; validate against the application's cycle-time and safety requirements.] Safety functions generally remain on dedicated certified hardware.

### Communication Technologies

| Technology | Role | Determinism | Notes |
| --- | --- | --- | --- |
| PROFINET / EtherNet/IP / EtherCAT | Cyclic field-level I/O and drives | High | Safety variants: PROFIsafe, CIP Safety, FSoE |
| OPC UA client/server | Structured data and method calls | Not real-time | Strong security model, rich semantics |
| OPC UA PubSub with TSN | Real-time publish/subscribe | Bounded latency with TSN | Requires TSN-capable infrastructure |
| MQTT (with Sparkplug B) | Telemetry, fleet messaging | Not real-time | Broker-based, good for loosely coupled systems |
| VDA 5050 | Master control to AGV/AMR | Not real-time | JSON over MQTT |
| ROS 2 (DDS) | Robot middleware, perception and planning | Configurable QoS | Bridges to PLCs via OPC UA, ADS or vendor connectors |
| Private 5G / Wi-Fi 6 | Wireless connectivity for mobile assets | Varies | Latency and coverage need site validation |

For wireless links, never rely on the radio link as the sole path for safety-critical signals unless the safety protocol and risk assessment explicitly support it.

### Safety, Security and Regulation

#### Relevant Standards

| Standard | Scope | Relevance |
| --- | --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles | Foundation of every HRC and AMR risk assessment |
| ISO 10218-1 / -2 | Industrial robots and robot systems/integration | Collaborative operation and cell design (2025 editions exist; verify transition) |
| ISO/TS 15066 | Collaborative robots | PFL limits and SSM guidance; content has been largely absorbed into newer editions of ISO 10218 [verify] |
| ISO 13849-1 / -2 | Safety-related parts of control systems (Performance Level a–e) | Design and validation of safety functions |
| IEC 62061 | Functional safety of machinery control systems (SIL 1–3) | Alternative or complement to ISO 13849-1 |
| IEC 61508 | Functional safety of E/E/PE systems | Basis for safety components |
| ISO 13855 | Positioning of safeguards relative to approach speeds | Distance calculations for sensing devices |
| IEC 61496 series | Electro-sensitive protective equipment | Light curtains and safety laser scanners |
| ISO 3691-4 | Driverless industrial trucks | AGV/AMR safety requirements |
| ANSI/RIA R15.08 | Industrial mobile robots (North America) | AMR safety, performance and verification |
| IEC 62443 | Industrial automation and control system security | Zones, conduits, secure development |
| IEC 61131-3 / IEC 61499 | PLC languages / distributed function blocks | Programming models |
| EU Machinery Regulation 2023/1230 | Replaces the Machinery Directive; applies from 20 January 2027 | Addresses machinery with evolving behavior and cybersecurity aspects |
| EU AI Act (Regulation 2024/1689) | Horizontal AI regulation with phased obligations | May classify AI safety components as high-risk [verify scope, applicability dates and harmonized standards] |

#### Performance Levels and Integrity

Typical protective functions for collaborative applications target Performance Level d (Category 3) or an equivalent SIL 2, which corresponds to a probability of dangerous failure per hour in the range:

$$10^{-7} \le \text{PFH}_d < 10^{-6}$$

The achieved level depends on architecture, diagnostic coverage, component reliability and common-cause failure measures, so it must be calculated and validated for the specific implementation.

#### Cybersecurity

Autonomy increases the attack surface (edge nodes, fleet managers, wireless links, cloud connections). Recommended practices include:

- Segment networks into zones and conduits (IEC 62443) and restrict traffic with firewalls.
- Use OPC UA security modes with certificates, and disable anonymous access.
- Authenticate and authorize every command source, with role-based permissions.
- Patch and harden edge systems, and keep software bills of materials.
- Log and monitor all autonomy-to-PLC interactions.
- Treat a compromised autonomy layer as a credible failure mode: the PLC validation and the safety layer must still bound the consequences.

### Design Patterns and Best Practices

| Pattern | Description |
| --- | --- |
| Safety envelope | Safety functions are independent of, and take priority over, autonomy logic |
| Validate then apply | Range, rate, mode and interlock checks on every external command |
| Heartbeat and watchdog | Detect silent failure of the partner, with defined fallback |
| Explicit handshakes | Request, acknowledge, complete, release, each with a timeout |
| Graceful degradation | Defined modes: autonomous, supervised, manual, safe stop |
| Known-good fallback | Pre-qualified setpoints or states to which the PLC reverts |
| Idempotent commands | Repeated or delayed messages must not cause repeated physical actions |
| Separation of concerns | Planning at the edge, execution in the PLC, protection in the safety layer |
| Observability | Time-stamped logging of proposals, decisions and rejections |
| Operator override | Clear, always-available manual and stop paths |

### Validation, Simulation and Commissioning

- **Risk assessment first:** identify hazards for each collaborative or autonomous task, including foreseeable misuse and failure of the autonomy layer.
- **Virtual commissioning:** test PLC logic against simulated robots, vehicles and process models before site work. Simulating the autonomy layer's failure modes, such as latency spikes, wrong outputs and disconnection, is as important as simulating nominal behavior.
- **Fault injection:** deliberately drop heartbeats, send out-of-range values, and delay or duplicate messages during factory acceptance testing.
- **Safety validation:** verify stopping distances and times by measurement, verify protective field sizes against the calculated $S_p$, and measure contact forces for PFL applications.
- **Regression testing:** retest after changes to maps, speeds, payloads, tools, firmware or AI models. Model updates may alter behavior in ways that are not visible from code review.
- **Documentation:** keep the safety requirement specification, validation reports and change records current.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Station stuck in AMR_REQUESTED | Fleet interface not mapped to arrival tags, or the dock timeout is too short | Check tag mapping and gateway status; review the timeout against real travel times |
| Spurious heartbeat faults | Network jitter or heartbeat period too close to the timeout | Set the timeout to several heartbeat periods; monitor network quality |
| Robot repeatedly stops in collaborative mode | Protective field too large, or reaction time underestimated | Re-measure $T_r$ and $T_s$, recompute $S_p$, and verify field configuration |
| Autonomy proposals constantly rejected | Limits not aligned with the optimizer's operating range | Review `rMin`/`rMax` with process engineers; log rejection statistics |
| Deadlock at a shared crossing | Two agents wait on each other's resources | Use ordered or alternating arbitration and timeout alarms; add fleet-level traffic rules |
| Setpoint jumps when autonomy drops out | No rate-limited fallback | Ramp to the fallback value instead of switching instantly |
| Data type errors on OPC UA writes | Variant type does not match the PLC variable | Match types explicitly (Float, UInt32, and so on) |
| Behavior differs between simulation and plant | Unmodeled latency, friction, sensor noise | Calibrate simulation models with measurements; test with injected faults |

**Key Points**

- Autonomy belongs in layers that tolerate non-determinism; execution and protection belong in deterministic PLC and safety layers.
- Every external proposal, from an AI model, fleet manager or operator tool, is validated by the PLC for range, rate, mode and interlocks, and watched by a heartbeat.
- Collaborative operation relies on four modes (SRMS, hand guiding, SSM, PFL), each implemented with certified safety functions rather than standard logic.
- Protective separation distance is a calculation driven by measured reaction and stopping times; it must be validated on the actual system.
- Shared infrastructure (crossings, lifts, docks) is best arbitrated by PLC logic with timeouts and fairness rules.
- M2M collaboration scales through standardized information models, state machines and self-description (OPC UA, PackML, MTP, AAS).
- Cybersecurity, regulation (including the EU Machinery Regulation and AI-related rules) and thorough fault-injection testing are integral parts of the design.

**Conclusion**

Autonomous and collaborative systems extend the PLC's role from running fixed programs to guarding, validating and executing the decisions of adaptive software and cooperating machines. The PLC does this through bounded interfaces, handshakes, watchdogs, known-good fallbacks and an independent safety layer. Designs that keep this separation clear can adopt AI, mobile robots and cobots incrementally while preserving the determinism and safety integrity that production environments require.

**Related Topics**

- Safety PLC programming and safety function validation (ISO 13849-1, IEC 62061)
- OPC UA information models for machinery and robotics
- VDA 5050 integration and fleet management
- PackML and ISA-88 state modeling
- Module Type Package (MTP) and modular plants
- IEC 61499 distributed control
- Edge AI deployment and model lifecycle management
- Digital twins and virtual commissioning
- Industrial cybersecurity (IEC 62443) for autonomous systems
- Time-Sensitive Networking (TSN) and OPC UA PubSub
- Private 5G for industrial mobility
- Risk assessment for human-robot collaboration