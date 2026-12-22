## Marine and Offshore Control


### Overview

Marine and offshore control applies PLC technology to ships, drilling units, fixed production platforms, floating production units (FPSOs), and offshore support vessels. It combines three disciplines that are normally separate on land: **machinery and power automation**, **process and safety shutdown systems**, and **unattended-operation supervision**. The work happens in a harsh, motion-affected environment under the oversight of classification societies and maritime or offshore regulators.

Several features separate this field from land-based industrial automation:

- **Environment:** vibration, salt-laden humidity, wide temperature swings, hull inclination, and strict electromagnetic compatibility (EMC) requirements.
- **Isolated power systems:** the ship or platform generates its own electricity, so the controller must manage the grid it depends on.
- **No external help:** a failed controller at sea cannot be replaced by a technician within hours, so redundancy and onboard spares are design requirements.
- **Approval and change control:** equipment and software are type-approved and surveyed by a class society. Software changes follow a controlled procedure.
- **Layered protection:** alarm, then slowdown (load reduction), then shutdown. The final protective layer is usually independent of the standard PLC.
- **Remote and low-bandwidth operation:** satellite links and cybersecurity constraints shape how data leaves the vessel or platform.

**Learning objectives**

- Describe the marine and offshore operating environment, the standards landscape, and the effect of both on PLC selection and installation.
- Design a redundant automation architecture and quantify its availability.
- Implement power management logic: load-dependent generator start/stop, heavy-consumer permits, preferential trip, and blackout recovery.
- Implement machinery control building blocks: standby pump changeover, alarm state handling, and sensor-fault-aware analog scaling.
- Apply tank, ballast, bilge, and oily-water logic with fail-safe defaults.
- Explain offshore emergency shutdown (ESD), fire and gas (F&G), voting logic, and safety integrity level (SIL) concepts.
- Apply cybersecurity zoning and software change control practices expected on classed vessels and installations.
- Commission and verify a marine or offshore control system with a structured test plan.

> **Safety disclaimer:** This reference is educational. Marine and offshore installations are regulated, and safety-critical functions (emergency shutdown, fire detection, engine overspeed protection, watertight door control, steering gear, and similar) must be implemented with certified equipment approved for the applicable flag state, class society, and offshore regulator. A general-purpose PLC program is not a substitute for independent protective systems. Numerical limits, thresholds, and time values shown here are typical or illustrative and vary by class society, rule edition, vessel type, and operator philosophy. Verify them against the current rules before design. Behavior may vary by PLC vendor, runtime, and scan configuration.

---

### Scope and Terminology

| Term | Meaning |
| --- | --- |
| IAS | Integrated Automation System: the combined control, alarm, and monitoring system of a vessel or platform |
| AMS | Alarm and Monitoring System |
| PMS | Power Management System: generator, bus, and load control |
| ECR | Engine Control Room |
| UMS | Unattended (periodically unattended) Machinery Space operation |
| DP | Dynamic Positioning: automatic position and heading keeping using thrusters |
| ESD | Emergency Shutdown System |
| PSD | Process Shutdown System |
| F&G | Fire and Gas detection and protection system |
| SIS | Safety Instrumented System |
| FPSO | Floating Production, Storage and Offloading unit |
| MODU | Mobile Offshore Drilling Unit |
| NUI | Normally Unattended Installation |
| BNWAS | Bridge Navigational Watch Alarm System |
| Class society | Independent body that sets technical rules and surveys vessels (examples: DNV, ABS, Lloyd's Register, Bureau Veritas, ClassNK, RINA) |
| Type approval | Certification that a product design passes the class and statutory test program |
| FAT / HAT / SAT | Factory, Harbour, and Sea Acceptance Tests |

---

### Operating Environment and Equipment Requirements

Equipment installed on classed vessels is tested to a type-approval program. The IACS (International Association of Classification Societies) unified requirement for type testing of electrical and electronic equipment is **UR E10**. Class societies publish their own equivalents. The table shows typical values, which differ between societies and rule editions.

| Condition | Typical requirement | Typical test reference |
| --- | --- | --- |
| Ambient temperature | About 0 to +55 °C in machinery spaces, wider ranges for exposed decks | IEC 60068-2-1, -2-2 |
| Humidity | Cyclic damp heat, high relative humidity at +55 °C | IEC 60068-2-30 |
| Vibration | Roughly 2 to 13.2 Hz with about ±1 mm displacement, 13.2 to 100 Hz with about 0.7 g | IEC 60068-2-6 |
| Inclination | Operation at static list and trim (about 15° to 22.5°) and dynamic rolling and pitching | IACS UR E10 |
| Salt mist | Exposure for corrosion resistance | IEC 60068-2-52 |
| EMC | Immunity (ESD, radiated, conducted, burst, surge) and emission limits | IEC 60945, IEC 61000-4-x |
| Supply variation | Steady voltage about +6% / −10%, frequency about ±5%, with short transient excursions | IACS UR E5 |
| Supply interruption | Behavior verified for brief loss of supply | IACS UR E10 |

**Key Points**

- Choose controllers, power supplies, and communication modules that carry **class type-approval certificates**, or that the class society will accept after additional tests. Commercial-grade hardware often fails the vibration, temperature, or EMC tests [Inference: acceptance varies by product and society].
- Use vibration-resistant terminals (spring-clamp or screw terminals with locking), secure plug-in modules with retaining clips, and conformal-coated boards where the supplier specifies it.
- Enclosure protection is chosen by location. IP54 is common for machinery spaces and IP56 or IP66 for weather decks. Verify against the applicable rules.
- Use marine-approved, flame-retardant cable (the IEC 60092-350, -353, and -376 families are typical references) with low-smoke, halogen-free sheaths where required. Segregate power, control, and instrumentation cables, and separate redundant routes physically.
- Equipment in hazardous areas must be certified for the zone (ATEX or IECEx, IEC 60079 series), or placed outside the area behind intrinsically safe barriers or galvanic isolators.

#### Earthing and insulation monitoring

Ship power distribution is commonly an **insulated (IT) system** with insulation monitoring, so a first earth fault raises an alarm and does not trip the supply. Isolated 24 V DC control supplies often follow the same philosophy. Verify that the PLC power supply, I/O modules, and any DC-referenced field devices are compatible with a floating supply, and that the insulation monitoring device is not defeated by a hard earth connection on the control side.

#### Control power autonomy

The control system should keep running through a blackout so that the blackout recovery sequence can execute. Controllers are supplied from redundant 24 V DC power supplies backed by batteries or an uninterruptible power supply (UPS). Class rules commonly specify an autonomy of 30 minutes or more for essential automation [Inference: verify the requirement with the applicable rules].

$$C_{Ah} = \frac{P\,t\,k_{age}}{V\,\eta\,DoD}$$

where $P$ is the DC load in watts, $t$ is the autonomy in hours, $k_{age}$ is an ageing and temperature margin (for example 1.25), $V$ is the battery voltage, $\eta$ is the converter efficiency, and $DoD$ is the usable depth of discharge.

**Example:** $P = 600$ W, $t = 0.5$ h, $k_{age} = 1.25$, $V = 24$ V, $\eta = 0.90$, $DoD = 0.80$:

$$C_{Ah} = \frac{600 \times 0.5 \times 1.25}{24 \times 0.90 \times 0.80} = \frac{375}{17.28} \approx 21.7 \text{ Ah}$$

Select the next standard battery size above this value (for example 26 Ah).

---

### Regulatory and Standards Landscape

| Domain | Typical documents | Relevance to PLC work |
| --- | --- | --- |
| International maritime law | IMO SOLAS (Chapter II-1 Parts C, D, E cover machinery, electrical installations, and periodically unattended machinery spaces; Chapter II-2 covers fire protection), MARPOL Annex I and VI | Defines what must be automated, alarmed, and protected |
| Class rules | Rules of DNV, ABS, LR, BV, ClassNK and others; IACS Unified Requirements (UR E5, E10, E22, E26, E27) | Equipment approval, software control, automation notations such as UMS-type notations (for example ABS ACCU, LR UMS, DNV E0) |
| Electrical installation | IEC 60092 series (ships), IEC 61892 series (mobile and fixed offshore units) | Cables, protection, hazardous areas, power distribution |
| Navigation and bridge | IEC 60945, IEC 61162 (digital interfaces), IEC 61996 (voyage data recorder), IMO MSC.302(87) and IEC 62923 (bridge alarm management) | Bridge alarm interface, data to VDR |
| Functional safety | IEC 61508, IEC 61511; in Norway, the industry guideline on applying them (Norwegian Oil and Gas 070) | SIL targets, proof testing, SIS design |
| Offshore process safety | API RP 14C (safety systems for offshore production), API RP 14G (fire prevention and control), ISO 10418, ISO 13702, NORSOK S-001 and I-002 | ESD, PSD, F&G philosophy, cause and effect matrices |
| Cybersecurity | IMO MSC.428(98), IACS UR E26 and E27, IEC 62443, IEC 63154 | Network segmentation, access control, security testing |
| Dynamic positioning | IMO MSC.1/Circ.1580 (and earlier MSC.1/Circ.645), class DP notations | Redundancy concept, DP equipment class |

**Key Points**

- Class societies publish rules and require type-approved equipment. The flag state or coastal state is the legal authority, and class often acts on its behalf [Inference: delegation arrangements vary].
- IACS UR E26 and E27 (cyber resilience of ships and of onboard systems) apply to new ships contracted from 1 July 2024. Verify the applicability date and current text with the class society.
- Rule editions change. Always design against the edition specified in the contract and class agreement.

---

### Marine Automation Architecture

A typical integrated automation system uses a layered, redundant structure:

```mermaid
flowchart TB
    subgraph BRIDGE["Bridge"]
        BR1["Bridge alarm panel and BNWAS"]
        BR2["Propulsion remote control"]
    end
    subgraph ECR["Engine control room"]
        OP["Operator stations A and B"]
        GW["Historian and shore gateway"]
    end
    subgraph NET["Redundant control network"]
        SW["Managed switches in ring"]
    end
    subgraph CTRL["Controllers"]
        PMS["PMS controller pair"]
        MAC["Machinery control PLC pair"]
        TNK["Tank and ballast PLC"]
    end
    subgraph FIELD["Field level"]
        RIO["Remote I/O stations"]
        GOV["Governors and AVRs"]
        MCC["Motor starters and VFDs"]
        INS["Sensors and valves"]
    end
    subgraph SAFE["Independent safety and class systems"]
        ENG["Engine safety systems"]
        FIRE["Fire detection panel"]
        ESD["ESD logic solver"]
    end
    BR1 <--> SW
    BR2 <--> SW
    OP <--> SW
    GW <--> SW
    SW <--> PMS
    SW <--> MAC
    SW <--> TNK
    PMS <--> RIO
    MAC <--> RIO
    TNK <--> RIO
    PMS <--> GOV
    RIO <--> MCC
    RIO <--> INS
    SAFE -. "hardwired and serial status" .-> CTRL
```

| Layer | Typical equipment | Function |
| --- | --- | --- |
| Field | Transmitters, RTDs, level switches, valve actuators, limit switches | Measurement and actuation |
| Remote I/O | Distributed I/O stations in machinery spaces, switchboards, deck areas | Reduces cable length, keeps I/O close to equipment |
| Control | Redundant PLCs for PMS, machinery, tanks, deck | Sequences, interlocks, regulation, alarm generation |
| Network | Managed Ethernet switches in a ring or parallel redundant paths | Deterministic communication with fault tolerance |
| Supervision | Operator stations in ECR and bridge, historian, alarm printers or logs | Visualization, alarm handling, reporting |
| Independent systems | Engine safety, fire detection, ESD, watertight doors, steering gear | Certified functions that must work without the IAS |

#### Control locations and command arbitration

Machinery can be controlled from several places. Only one location may command a given item at a time, and local control must always be possible.

| Location | Typical use | Rule |
| --- | --- | --- |
| Local (at the machine) | Maintenance, emergency, manual start | Always takes priority and cannot be locked out remotely |
| ECR (remote) | Normal supervised operation | Active when selected at the equipment and accepted by the system |
| Bridge | Propulsion and thruster control during maneuvering | Transfer requires a handshake between bridge and ECR |
| Automatic | PMS, standby changeover, sequences | Active only when the equipment is in remote or automatic mode |

```pascal
(* Command arbitration: only the active control location may issue a start command *)
xStartCmd := ((eLoc = LOC_BRIDGE) AND xBridgeStart)
          OR ((eLoc = LOC_ECR)    AND xEcrStart)
          OR ((eLoc = LOC_LOCAL)  AND xLocalStart);
```

**Key Points**

- A control location transfer should be a visible, acknowledged action, and each location should show which location is in command.
- Do not let two locations command the same output simultaneously. The last write wins and creates unpredictable behavior.
- Loss of communication to a remote location must leave the machine in a defined state (usually continuing the last safe state, with local control available).

---

### Redundancy and Availability

A ship in mid-ocean cannot rely on a replacement part arriving. Critical controllers, power supplies, networks, and I/O are therefore duplicated so that **no single failure causes loss of an essential function**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif">
<title>Redundant Controller and Ring Network Topology (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Redundant Controller and Ring Network Topology (svg_diagram)</text>
<rect x="30" y="55" width="130" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="95" y="79" text-anchor="middle" font-size="11" fill="currentColor">CPU A (primary)</text>
<rect x="30" y="185" width="130" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="95" y="209" text-anchor="middle" font-size="11" fill="currentColor">CPU B (standby)</text>
<line x1="95" y1="95" x2="95" y2="185" stroke="currentColor" stroke-dasharray="4 3" />
<text x="103" y="144" font-size="10" fill="currentColor">sync link</text>
<rect x="260" y="60" width="80" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="79" text-anchor="middle" font-size="11" fill="currentColor">Switch 1</text>
<rect x="440" y="60" width="80" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="79" text-anchor="middle" font-size="11" fill="currentColor">Switch 2</text>
<rect x="440" y="190" width="80" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="209" text-anchor="middle" font-size="11" fill="currentColor">Switch 3</text>
<rect x="260" y="190" width="80" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="209" text-anchor="middle" font-size="11" fill="currentColor">Switch 4</text>
<line x1="340" y1="75" x2="440" y2="75" stroke="currentColor" stroke-width="1.5" />
<line x1="480" y1="90" x2="480" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="440" y1="205" x2="340" y2="205" stroke="currentColor" stroke-width="1.5" />
<line x1="300" y1="190" x2="300" y2="90" stroke="currentColor" stroke-width="1.5" />
<line x1="160" y1="75" x2="260" y2="75" stroke="currentColor" />
<line x1="160" y1="205" x2="260" y2="205" stroke="currentColor" />
<text x="390" y="140" text-anchor="middle" font-size="11" fill="currentColor">Redundant ring</text>
<text x="390" y="156" text-anchor="middle" font-size="10" fill="currentColor">(MRP, RSTP, or HSR)</text>
<rect x="580" y="55" width="110" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="635" y="72" text-anchor="middle" font-size="11" fill="currentColor">Remote I/O 1</text>
<text x="635" y="87" text-anchor="middle" font-size="10" fill="currentColor">engine room</text>
<rect x="580" y="185" width="110" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="635" y="202" text-anchor="middle" font-size="11" fill="currentColor">Remote I/O 2</text>
<text x="635" y="217" text-anchor="middle" font-size="10" fill="currentColor">switchboard room</text>
<line x1="520" y1="75" x2="580" y2="75" stroke="currentColor" />
<line x1="520" y1="205" x2="580" y2="205" stroke="currentColor" />
<text x="360" y="262" text-anchor="middle" font-size="10" fill="currentColor">Dual 24 V DC feeds (A and B) supply every node</text>
<text x="360" y="282" text-anchor="middle" font-size="10" fill="currentColor">A single cable, switch, CPU, or power-supply failure leaves all nodes reachable</text>
</svg>

#### Redundancy options

| Element | Common approach | Notes |
| --- | --- | --- |
| Controller | Hot-standby CPU pair with synchronized state, or two independent controllers in a master/backup arrangement | Verify bumpless switchover time and that outputs hold during changeover |
| I/O | Redundant I/O modules for critical signals, or duplicated field devices on separate modules | Redundant signals should use different modules and, ideally, different cable routes |
| Power supply | Two supplies in parallel with decoupling, each fed from a separate source (main and emergency, or two UPS units) | Monitor each feed and alarm on loss of one |
| Network | Ring protocols (MRP, RSTP) or parallel redundancy (PRP, HSR) | MRP has defined recovery profiles (for example 200 ms), and PRP and HSR provide seamless recovery with no switchover time. RSTP recovery time depends on topology [Inference] |
| Physical routing | Redundant cables and equipment in separate fire zones | Prevents one fire or flooding event from removing both |
| Function allocation | Each generator and each essential service controlled from a separate cabinet | Loss of one cabinet affects only one machine |

#### Availability calculations

Steady-state availability of a repairable unit:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent units where either one is sufficient (parallel redundancy):

$$A_{sys} = 1 - (1 - A)^2$$

**Example:** a controller with $MTBF = 50{,}000$ h.

| Case | MTTR | Unit availability | System unavailability | Expected downtime per year |
| --- | --- | --- | --- | --- |
| Single controller, spare onboard | 24 h | 0.99952 | $4.8\times10^{-4}$ | about 4.2 h |
| Single controller, no spare (7 days to repair) | 168 h | 0.99665 | $3.35\times10^{-3}$ | about 29 h |
| Redundant pair, spare onboard | 24 h | n/a | $2.3\times10^{-7}$ | about 7 s |

The redundant figure assumes independent failures. In practice, **common-cause failures** (shared power, shared software defect, shared environment, a configuration error) dominate. Redundancy is only as good as its independence, so separate power sources, cable routes, and software update procedures matter as much as the duplicated hardware.

**Key Points**

- Redundancy needs monitoring. A silently failed standby unit removes the protection while the system looks healthy, so alarm on every loss of redundancy.
- Keep spare modules onboard and keep a verified offline backup of every program and parameter set.
- Test failover on a schedule. An untested switchover may not work when needed.

---

### Power Management System

The PMS keeps the electrical plant stable. A ship or platform typically has several diesel or gas-turbine generators, a main switchboard with bus-tie breakers, shaft generators or shore connection (ships), and large consumers such as thrusters, compressors, and pumps.

| Function | Purpose |
| --- | --- |
| Generator auto start/stop (load-dependent) | Match the number of running generators to the load |
| Standby start on fault or high load | Replace a failed generator quickly |
| Synchronizing and breaker control | Connect a generator to the live bus safely |
| Load sharing | Distribute active and reactive load among generators |
| Heavy consumer permit | Allow large motors to start only when enough power is available |
| Preferential trip (load shedding) | Disconnect non-essential loads to prevent blackout |
| Blackout detection and recovery | Restore power and restart essential auxiliaries in sequence |
| Bus-tie and breaker interlocking | Prevent unsafe connections |

#### Generator set sequence

```mermaid
stateDiagram-v2
    [*] --> GEN_STOPPED
    GEN_STOPPED --> GEN_PRELUBE: Start request and permissives OK
    GEN_PRELUBE --> GEN_CRANKING: Prelube pressure OK
    GEN_CRANKING --> GEN_RUNNING_IDLE: Speed above start threshold
    GEN_CRANKING --> GEN_START_FAIL: Start attempts exhausted
    GEN_RUNNING_IDLE --> GEN_SYNC: Voltage and frequency stable and breaker permit
    GEN_SYNC --> GEN_ON_BUS: Breaker closed within sync window
    GEN_SYNC --> GEN_RUNNING_IDLE: Sync timeout
    GEN_ON_BUS --> GEN_COOLDOWN: Stop request and load transferred
    GEN_COOLDOWN --> GEN_STOPPED: Cooldown time elapsed
    GEN_ON_BUS --> GEN_STOPPED: Shutdown by engine safety system
    GEN_START_FAIL --> GEN_STOPPED: Operator reset
```

The generator sequencer **latches** a start request once the start is in progress, so that a brief load dip does not abort a start that was already initiated.

#### Load-dependent start and stop

For $N$ identical running generators of rating $P_r$ carrying a total load $P$:

$$L = \frac{P}{N P_r} \times 100\% \qquad L_{stop} = \frac{P}{(N-1) P_r} \times 100\%$$

- **Start another generator** when $L$ exceeds the start threshold (for example 80%) for a start delay (for example 30 s).
- **Stop a generator** when $L_{stop}$, the load percentage the remaining machines would carry, falls below the stop threshold (for example 70%) for a longer stop delay (for example 5 minutes).
- The stop threshold must be below the start threshold. Otherwise the plant **hunts**: it stops a generator, the remaining machines exceed the start threshold, and the generator is started again.
- A settling timer after every change in the number of running generators prevents decisions based on transient values.

**Example:** three 1500 kW generators, start threshold 80%, stop threshold 70%.

| Step | Running | Load (kW) | $L$ | $L_{stop}$ | Decision |
| --- | --- | --- | --- | --- | --- |
| 1 | 2 | 2300 | 76.7% | 153% (not applicable, need N>2 only to stop below 2) | No change |
| 2 | 2 | 2500 | 83.3% | n/a | Above 80% for 30 s: start Generator 3 |
| 3 | 3 | 2500 | 55.6% | 83.3% | Stop blocked (83.3% is above 70%) |
| 4 | 3 | 1900 | 42.2% | 63.3% | Below 70% for 300 s: stop one generator |
| 5 | 2 | 1900 | 63.3% | n/a | Below 80%: no restart (stable) |

In step 1, $L_{stop}$ is not evaluated for stopping because stopping one of two running generators would leave one machine at 153% of its rating. The logic requires that the remaining capacity is adequate before any stop request.

```pascal
FUNCTION_BLOCK FB_LoadDepStartStop
VAR_INPUT
    xAuto       : BOOL;
    rLoad_kW    : REAL;                 (* total active power on the bus *)
    iRunning    : INT;                  (* generators connected to the bus *)
    iAvailable  : INT;                  (* generators in auto, stopped, fault-free *)
    rRated_kW   : REAL := 1500.0;       (* rating per set; identical sets assumed *)
    rStartPct   : REAL := 80.0;
    rStopPct    : REAL := 70.0;
    tStartDelay : TIME := T#30s;
    tStopDelay  : TIME := T#300s;
    tSettle     : TIME := T#120s;       (* quiet time after any change in running count *)
END_VAR
VAR_OUTPUT
    xStartReq      : BOOL;
    xStopReq       : BOOL;
    rLoadPct       : REAL;
    rLoadPctIfStop : REAL;
END_VAR
VAR
    iRunPrev   : INT;
    xChanged   : BOOL;
    rStopEff   : REAL;
    tSettled   : TON;
    tStart     : TON;
    tStop      : TON;
    xStartCond : BOOL;
    xStopCond  : BOOL;
END_VAR

(* Percent loading with all running sets, and with one set fewer *)
IF (iRunning > 0) AND (rRated_kW > 0.0) THEN
    rLoadPct := 100.0 * rLoad_kW / (INT_TO_REAL(iRunning) * rRated_kW);
ELSE
    rLoadPct := 0.0;       (* a dead bus is handled by blackout logic, not here *)
END_IF

IF (iRunning > 1) AND (rRated_kW > 0.0) THEN
    rLoadPctIfStop := 100.0 * rLoad_kW / (INT_TO_REAL(iRunning - 1) * rRated_kW);
ELSE
    rLoadPctIfStop := 999.0;    (* never stop the last running set *)
END_IF

(* The stop threshold must stay below the start threshold to avoid hunting *)
rStopEff := MIN(rStopPct, rStartPct - 5.0);

(* Settling timer: Q becomes TRUE tSettle after the last change in running count *)
xChanged := (iRunning <> iRunPrev);
iRunPrev := iRunning;
tSettled(IN := NOT xChanged, PT := tSettle);

xStartCond := xAuto AND (iRunning > 0) AND (iAvailable > 0) AND (rLoadPct > rStartPct);
xStopCond  := xAuto AND (iRunning > 1) AND (rLoadPctIfStop < rStopEff);

tStart(IN := xStartCond AND tSettled.Q, PT := tStartDelay);
tStop (IN := xStopCond  AND tSettled.Q, PT := tStopDelay);

xStartReq := tStart.Q;
xStopReq  := tStop.Q AND (NOT tStart.Q);     (* start has priority over stop *)
END_FUNCTION_BLOCK
```

**Key Points**

- This block only issues **requests**. Selecting which generator to start or stop (priority list, running hours, availability) and running the start sequence belong to each generator's own sequencer.
- Separate fast-start criteria are needed in addition to the slow load-dependent logic. For example, a generator trip, high-high load, or low frequency should start the standby set immediately with no delay.
- The stop delay is deliberately longer than the start delay, so the plant favors availability over fuel savings.

#### Load sharing and droop

Parallel generators share active power through **speed droop** (frequency falls as load rises) or through isochronous governors with load-sharing communication. With droop:

$$f = f_{nl} - R\,f_{rated}\,\frac{P}{P_{rated}}$$

where $f_{nl}$ is the no-load frequency, $R$ is the droop (for example 0.04 for 4%), and $P/P_{rated}$ is the load fraction.

**Example:** $f_{nl} = 61.2$ Hz, $R = 0.04$, $f_{rated} = 60$ Hz. At 50% load $f = 61.2 - 2.4(0.5) = 60.0$ Hz. At full load $f = 58.8$ Hz. Machines with the same droop and setpoint share load in proportion to their ratings. A machine with a larger droop takes a smaller load fraction at a common frequency.

Fast load sharing is normally done by dedicated governor or load-sharing hardware. The PLC performs the slower **secondary control**, restoring frequency to 60 Hz (or 50 Hz) by adjusting speed setpoints equally, and balancing reactive power through the voltage regulator setpoints [Inference: partitioning varies by supplier].

#### Synchronizing permissives

A generator breaker closes only when the generator and bus voltage, frequency, and phase are within limits. Typical limits are a frequency difference of about 0.1 to 0.3 Hz, a voltage difference of about 5 to 10%, and a phase difference within about 10 to 15° [Inference: values are set by the equipment supplier and class]. The closing command is issued ahead of zero phase difference to compensate for breaker closing time:

$$\phi_{lead} = 360\,\Delta f\,t_{cb}$$

**Example:** $\Delta f = 0.2$ Hz and $t_{cb} = 0.08$ s give $\phi_{lead} = 360 \times 0.2 \times 0.08 = 5.76°$.

A **hardwired check-synchronizing relay** is normally in series with the breaker closing circuit as the final authority, independent of the PLC.

#### Heavy consumer permit

A large motor (bow thruster, compressor, large pump) may only start if the running generators have enough spare capacity, otherwise the start can cause a blackout.

$$P_{avail} = \sum P_{rated,running} - P_{load} \qquad \text{permit if } P_{avail} - P_{reserve} \ge P_{start}$$

**Example:** two 1500 kW generators running, load 1900 kW, reserve 10% of running capacity, thruster start demand 1000 kW.

- $P_{avail} = 3000 - 1900 = 1100$ kW
- $P_{reserve} = 0.10 \times 3000 = 300$ kW
- $1100 - 300 = 800$ kW is less than 1000 kW: **start denied**, and the PMS starts a third generator.

After the third generator connects: $P_{avail} = 4500 - 1900 = 2600$ kW, $P_{reserve} = 450$ kW, and $2600 - 450 = 2150 \ge 1000$ kW, so the start is **permitted**.

$P_{start}$ is a parameter per consumer. It depends on the starting method (direct-on-line, star-delta, soft starter, or variable frequency drive) and on the motor, and is configured or measured during commissioning [Inference].

#### Preferential trip and fast load reduction

When generation is lost or the plant is overloaded, the PMS sheds non-essential loads in groups, in a defined order, to keep essential services alive.

| Group | Typical content | Trip priority |
| --- | --- | --- |
| Group 1 | Galley, accommodation HVAC, general ventilation | First |
| Group 2 | Non-essential deck machinery, some process loads | Second |
| Group 3 | Large auxiliary loads | Third |
| Essential | Steering, lubrication, cooling, fuel, ballast and bilge pumps | Not shed |

Frequency falls quickly after a generator loss in a small isolated grid. A simplified swing equation gives the initial rate of change of frequency (ROCOF):

$$\frac{df}{dt} \approx \frac{f_0\,\Delta P_{pu}}{2H}$$

where $\Delta P_{pu}$ is the power deficit in per unit of the remaining machine rating and $H$ is the inertia constant in seconds.

**Example:** two 1500 kW sets each carry 1200 kW. One trips, so the survivor must supply 2400 kW and is initially short by 1200 kW. With $f_0 = 60$ Hz, $H = 1.5$ s [Inference: typical diesel set inertia constants are in the range of about 1 to 3 s]:

$$\frac{df}{dt} \approx \frac{60 \times 0.8}{2 \times 1.5} = 16 \text{ Hz/s}$$

The frequency would reach 57.5 Hz in about $2.5/16 \approx 0.16$ s. The calculation ignores governor response and load damping, but it shows why load shedding on small grids is triggered by **breaker status and generator trip signals (feed-forward)** in addition to frequency, and why response time, including scan time and I/O latency, must be measured [Inference: required speed depends on the plant].

#### Blackout recovery

| Time | Action |
| --- | --- |
| 0 s | Detect dead bus (no voltage, generator breakers open) |
| about 1 s | Open non-essential feeders and heavy consumer breakers |
| 0 to 15 s | Start the standby generator (or the already-running standby), close its breaker onto the dead bus after speed and voltage are stable |
| After bus live | Restart essential auxiliaries in groups at fixed intervals (for example every 2 to 5 s): steering gear, lubrication pumps, fuel pumps, cooling water, then other services |
| Last | Release non-essential loads |

Stepped restart limits the combined starting current so the generator voltage and frequency do not collapse again. Rules typically require a standby generator to start and connect within a stated time (commonly in the range of 30 to 45 seconds), and the emergency generator to start and supply the emergency switchboard within 45 s [Inference: confirm the exact requirement and its scope with the applicable rules].

---

### Machinery Control and Alarm Systems

#### Alarm, slowdown, and shutdown hierarchy

| Level | Meaning | Typical action |
| --- | --- | --- |
| Alarm | Abnormal condition requiring attention | Audible and visual annunciation |
| Slowdown (load reduction) | Condition may damage machinery if load continues | Reduce engine load or speed automatically |
| Shutdown (trip) | Condition will damage machinery or endanger safety | Stop the machine |
| Emergency override | Operator may override certain shutdowns in an emergency | Normally not available for overspeed |

Example for a main engine (values are illustrative, set by the engine builder): low lubricating oil pressure raises an alarm, then a slowdown at a lower value, then a shutdown at a still lower value. Overspeed shutdown is independent of the IAS and typically cannot be overridden. A high oil mist level in the crankcase normally requests a slowdown, not an immediate stop. The final trip is performed by the engine safety system, not by the PLC.

#### Alarm states and acknowledgement

An alarm has more than two states. The common lifecycle (the state names follow ISA-18.2) is:

| State | Meaning | Indication |
| --- | --- | --- |
| Normal | No alarm condition | None |
| Unacknowledged alarm | Condition present and not yet acknowledged | Flashing indication and audible |
| Acknowledged alarm | Condition present and acknowledged | Steady indication, audible silenced |
| Return-to-normal unacknowledged | Condition gone before acknowledgement | Flashing (or distinct indication) until acknowledged |

```pascal
TYPE E_AlmState :
(
    ALM_NORMAL := 0,
    ALM_ACTIVE_UNACK,
    ALM_ACTIVE_ACK,
    ALM_RTN_UNACK
);
END_TYPE

FUNCTION_BLOCK FB_Alarm
VAR_INPUT
    xCond     : BOOL;                 (* raw alarm condition *)
    xInhibit  : BOOL;                 (* authorised inhibit, for example during start-up *)
    xAck      : BOOL;                 (* acknowledge input *)
    tOnDelay  : TIME := T#2s;         (* qualification delay against spikes *)
END_VAR
VAR_OUTPUT
    xActive   : BOOL;                 (* condition present and annunciated *)
    xUnack    : BOOL;                 (* needs attention: flash and audible *)
    eState    : E_AlmState := ALM_NORMAL;
END_VAR
VAR
    tDly      : TON;
    rtAck     : R_TRIG;
    xQual     : BOOL;
END_VAR

tDly(IN := xCond AND (NOT xInhibit), PT := tOnDelay);
xQual := tDly.Q;
rtAck(CLK := xAck);

CASE eState OF
    ALM_NORMAL:
        IF xQual THEN eState := ALM_ACTIVE_UNACK; END_IF

    ALM_ACTIVE_UNACK:
        IF rtAck.Q THEN
            IF xQual THEN eState := ALM_ACTIVE_ACK; ELSE eState := ALM_NORMAL; END_IF
        ELSIF NOT xQual THEN
            eState := ALM_RTN_UNACK;
        END_IF

    ALM_ACTIVE_ACK:
        IF NOT xQual THEN eState := ALM_NORMAL; END_IF

    ALM_RTN_UNACK:
        IF rtAck.Q THEN
            eState := ALM_NORMAL;
        ELSIF xQual THEN
            eState := ALM_ACTIVE_UNACK;
        END_IF
END_CASE

xActive := (eState = ALM_ACTIVE_UNACK) OR (eState = ALM_ACTIVE_ACK);
xUnack  := (eState = ALM_ACTIVE_UNACK) OR (eState = ALM_RTN_UNACK);
END_FUNCTION_BLOCK
```

**Extension alarm.** In UMS operation, an alarm that is not acknowledged in the machinery space within a set time is repeated at the duty engineer's cabin and public rooms:

```pascal
tExt(IN := xAnyUnack AND xUmsMode, PT := T#120s);    (* time is a class and owner setting *)
qExtensionAlarm := tExt.Q AND (xDutyEngineerSelected);
```

Bridge-level alarms follow bridge alarm management rules (IMO MSC.302(87) and IEC 62923), including the grouping of alarms and the handling of acknowledgement at the bridge.

**Key Points**

- Qualification delays prevent spikes from producing alarms, but must be shorter than the time available to react.
- Alarm inhibits need authorization, a visible indication, and automatic expiry (for example after start-up completes).
- Alarm rationalization matters. A common reference point is about one alarm per ten minutes at steady state as manageable [Inference: widely cited from EEMUA 191, verify before using as a design limit].

#### Analog signals and sensor-fault handling

A 4–20 mA loop provides a built-in fault indication, because currents well below 4 mA or above 20 mA indicate a fault. NAMUR NE43 uses roughly 3.6 mA and 21 mA as failure limits.

$$EU = EU_{lo} + \frac{I - 4}{16}\,(EU_{hi} - EU_{lo})$$

**Example:** a 0–10 bar transmitter reading 12 mA gives $EU = 0 + \frac{12-4}{16} \times 10 = 5.0$ bar. A reading of 3.2 mA indicates a broken wire or failed transmitter.

```pascal
FUNCTION_BLOCK FB_Analog420
VAR_INPUT
    rmA     : REAL;                 (* current in mA after module scaling *)
    rEuLo   : REAL;
    rEuHi   : REAL;
    rFailLo : REAL := 3.6;
    rFailHi : REAL := 21.0;
END_VAR
VAR_OUTPUT
    rEu        : REAL;
    xValid     : BOOL;
    xWireBreak : BOOL;
    xOverRange : BOOL;
END_VAR
VAR
    rLastGood  : REAL;
END_VAR

xWireBreak := rmA < rFailLo;
xOverRange := rmA > rFailHi;
xValid     := (NOT xWireBreak) AND (NOT xOverRange);

IF xValid THEN
    rLastGood := rEuLo + ((rmA - 4.0) / 16.0) * (rEuHi - rEuLo);
END_IF

rEu := rLastGood;      (* hold last good value; consumers must also check xValid *)
END_FUNCTION_BLOCK
```

Raw module counts and the conversion from counts to milliamps differ between vendors and modules, so consult the data sheet of the specific input module [Inference]. Every control and alarm function that uses an analog value should also use its `xValid` flag. The policy for an invalid signal (alarm only, start the standby, or request a slowdown) is a design decision that depends on the function.

#### Automatic standby pump changeover

Duty and standby pairs (lubricating oil, fuel oil, cooling water, bilge, fire) are among the most common marine automation functions. The logic starts the standby pump when the duty pump trips, fails to confirm running, or when system pressure remains low.

```pascal
FUNCTION_BLOCK FB_StandbyPumpPair
VAR_INPUT
    xAuto         : BOOL;              (* TRUE = automatic duty and standby control *)
    iDuty         : INT := 1;          (* 1 = pump A is duty, 2 = pump B is duty *)
    xRunPermit    : BOOL;              (* the service is needed *)
    xAvailA       : BOOL;              (* breaker closed, remote selected, no overload trip *)
    xAvailB       : BOOL;
    xFbA          : BOOL;              (* contactor feedback *)
    xFbB          : BOOL;
    rPress_bar    : REAL;
    xPressValid   : BOOL;              (* from the analog scaling block *)
    rLowPress_bar : REAL := 2.0;
    tLowDelay     : TIME := T#3s;      (* must exceed normal pressure build-up time *)
    tFbTimeout    : TIME := T#5s;
    xReset        : BOOL;
END_VAR
VAR_OUTPUT
    xRunA, xRunB    : BOOL;
    xStandbyRunning : BOOL;
    xAlmLowPress    : BOOL;
    xAlmFailA       : BOOL;
    xAlmFailB       : BOOL;
    xAlmNoPump      : BOOL;
    xAlmSensor      : BOOL;
END_VAR
VAR
    rtReset     : R_TRIG;
    tLow        : TON;
    tFbA, tFbB  : TON;
    xFailA      : BOOL;
    xFailB      : BOOL;
    xStandbyReq : BOOL;
    xDutyIsA    : BOOL;
    xDutyAvail  : BOOL;
    xStbyAvail  : BOOL;
    xDutyFailed : BOOL;
    xCmdDuty    : BOOL;
    xCmdStby    : BOOL;
END_VAR

rtReset(CLK := xReset);
xDutyIsA := (iDuty = 1);

(* Supervision timers use the previous scan's run commands, which is acceptable here *)
tFbA(IN := xRunA AND (NOT xFbA), PT := tFbTimeout);
tFbB(IN := xRunB AND (NOT xFbB), PT := tFbTimeout);
tLow(IN := xRunPermit AND xPressValid AND (xFbA OR xFbB)
           AND (rPress_bar < rLowPress_bar), PT := tLowDelay);

(* Pump failure latches: reset first, set second, so a persistent fault wins *)
IF rtReset.Q THEN
    IF xAvailA THEN xFailA := FALSE; END_IF
    IF xAvailB THEN xFailB := FALSE; END_IF
END_IF
IF tFbA.Q OR (xRunA AND (NOT xAvailA)) THEN xFailA := TRUE; END_IF
IF tFbB.Q OR (xRunB AND (NOT xAvailB)) THEN xFailB := TRUE; END_IF

(* Availability of the duty and standby pumps *)
xDutyAvail  := (xDutyIsA AND xAvailA AND (NOT xFailA))
            OR ((NOT xDutyIsA) AND xAvailB AND (NOT xFailB));
xStbyAvail  := (xDutyIsA AND xAvailB AND (NOT xFailB))
            OR ((NOT xDutyIsA) AND xAvailA AND (NOT xFailA));
xDutyFailed := (xDutyIsA AND xFailA) OR ((NOT xDutyIsA) AND xFailB);

(* Standby request: latched; cleared only by a deliberate reset when the duty pump is healthy *)
IF rtReset.Q AND xDutyAvail AND (NOT tLow.Q) THEN
    xStandbyReq := FALSE;
END_IF
IF xAuto AND xRunPermit AND (tLow.Q OR xDutyFailed OR (NOT xDutyAvail)) THEN
    xStandbyReq := TRUE;
END_IF

xCmdDuty := xAuto AND xRunPermit AND xDutyAvail;
xCmdStby := xAuto AND xRunPermit AND xStandbyReq AND xStbyAvail;

xRunA := (xDutyIsA AND xCmdDuty) OR ((NOT xDutyIsA) AND xCmdStby);
xRunB := ((NOT xDutyIsA) AND xCmdDuty) OR (xDutyIsA AND xCmdStby);

xStandbyRunning := xStandbyReq AND xCmdStby;
xAlmFailA    := xFailA;
xAlmFailB    := xFailB;
xAlmLowPress := tLow.Q;
xAlmNoPump   := xAuto AND xRunPermit AND (NOT xDutyAvail) AND (NOT xStbyAvail);
xAlmSensor   := xRunPermit AND (NOT xPressValid);
END_FUNCTION_BLOCK
```

**Ladder-equivalent seal-in for the standby request:**

```text
SetCond := Auto AND RunPermit AND (LowPress.DN OR DutyFailed OR NOT DutyAvail)
ClrCond := Reset_OneShot AND DutyAvail AND NOT LowPress.DN

StbyReq := SetCond OR ( StbyReq AND NOT ClrCond )      (* set-dominant *)
```

**Key Points**

- The pressure criterion supplements, and does not replace, the pump-failure criteria. A pump can run and still fail to build pressure (blocked suction, air, relief valve open).
- The standby request is latched so the standby pump does not stop the moment pressure recovers, which would cause cycling.
- In manual mode this block drives both pumps off. The real wiring ORs the manual or local start commands with the automatic outputs.
- Duty alternation (for example weekly, or by running hours) equalizes wear and proves that both pumps work.

#### Engine start permissives (typical)

| Permissive | Reason |
| --- | --- |
| Prelubrication pressure or timer complete | Protects bearings during start |
| Turning gear disengaged | Prevents mechanical damage |
| Starting air pressure above minimum | Ensures start capability (rules typically require capacity for several consecutive starts) |
| No active shutdown or trip latch | Prevents start into a fault |
| Control location accepts command | Prevents conflicting commands |
| Cooling water and fuel services available | Protects engine after start |

---

### Tanks, Ballast, Bilge, and Oily Water

#### Level measurement

Bottom-mounted pressure transmitters are common for tank gauging:

$$h = \frac{P}{\rho g}$$

**Example:** a gauge pressure of 0.35 bar ($35{,}000$ Pa).

- Seawater ($\rho = 1025$ kg/m³): $h = \frac{35000}{1025 \times 9.81} = 3.48$ m
- Fuel oil ($\rho = 900$ kg/m³): $h = \frac{35000}{900 \times 9.81} = 3.96$ m

The same pressure corresponds to different levels, so density must be known (fixed value, manual entry, or density sensor). Volume comes from a **tank calibration (sounding) table** and linear interpolation between table points:

$$V = V_i + \frac{h - h_i}{h_{i+1} - h_i}\,(V_{i+1} - V_i)$$

Heel and trim change the apparent level. High-accuracy systems apply heel and trim corrections from the vessel's motion sensors or use multi-dimensional tables. Ship stability calculations are performed by a class-approved loading computer, and the PLC provides measured data rather than being the stability authority [Inference: practice varies by vessel type].

#### Ballast and valve control

| Rule | Purpose |
| --- | --- |
| Remote valves report open and closed limit feedback | Operator sees true position |
| Travel-time supervision with alarm on timeout | Detects stuck valves |
| Interlock to prevent connecting incompatible lines (for example overboard to internal tanks without the correct lineup) | Prevents flooding or cross-contamination |
| High-level interlock stops filling and closes the tank valve | Prevents overflow |
| Pumps start only after the valve lineup is confirmed | Protects pumps and prevents dead-heading |
| Fail-safe valve positions on power or air loss (fail-close or fail-last as designed) | Predictable behavior on failure |

Ballast operations are often executed as sequences (valve lineup, pump start, monitor level, pump stop, valve closure) that are supervised and can be paused or aborted by the operator at any step.

#### Bilge systems

Machinery space bilge wells have high-level alarms and automatic bilge pump start. Counting pump starts per hour and totalizing run time reveals leaks early. An abnormally high start rate raises an alarm. Bilge level alarm and fire-fighting pumping capabilities are also subject to class and statutory requirements.

#### Oily water separator (MARPOL Annex I)

Discharge of treated bilge water overboard is allowed only if the effluent oil content is no more than 15 ppm, the ship is en route, and it is outside special areas (among other conditions in the regulation). The oil content meter is a type-approved device, and the discharge is automatically stopped or diverted back to the bilge when the 15 ppm limit is exceeded, typically within a very short time after the alarm (on the order of 20 seconds; verify the performance standard for the equipment).

```pascal
(* Overboard discharge permit: illustrative logic. De-energised three-way valve = recirculate to bilge. *)
xOverboardPermit := xOwsRunning
                AND xPpmValid
                AND (rPpm < rPpmLimit)            (* rPpmLimit := 15.0 *)
                AND xEnRoute
                AND (NOT xInSpecialArea);

qThreeWayOverboard := xOverboardPermit;           (* single assignment, spring return *)
```

Position and zone information must come from a validated source. In practice, oily water separator control is part of certified separator equipment, and the PLC usually integrates and logs rather than replaces it [Inference]. An invalid sensor, a lost signal, or any false condition defaults to recirculation.

---

### Deck Machinery, Winches, and Cranes

| Equipment | PLC role | Key safety points |
| --- | --- | --- |
| Anchor windlass | Speed and torque supervision, brake interlocks, remote control | Brake must be applied on loss of power, overload protection stays independent |
| Mooring winch | Constant-tension or auto-mooring control using load cell feedback and a PID loop | Load limit and brake independent of software, manual override available |
| Deck crane (ships) | Motion control, interlocks, limit handling | Safe working load and overload cut-out are certified functions independent of general logic |
| Offshore pedestal crane | Load and radius limits, wind limits, anti-two-block, anti-collision | Designed to the applicable crane standard (for example API Spec 2C) with certified safety functions |
| Heave-compensated winch | Active compensation using a motion reference unit | Fail-safe fallback to passive or brake mode on sensor loss |

Constant-tension control compares measured tension $T_m$ with the setpoint $T_{sp}$. The PID output drives the winch torque or speed reference, and a deadband avoids hunting under wave motion.

---

### Dynamic Positioning and Propulsion Interfaces

DP systems use dedicated, class-approved control computers with redundant position references (GNSS, acoustic, laser), motion sensors, and heading sensors. The general PLC does not replace the DP computer. It interfaces with it through the PMS (available power, bus-tie status), thruster controls, and alarm systems.

| DP equipment class | Meaning (summary) |
| --- | --- |
| Class 1 | A single fault can cause loss of position |
| Class 2 | No loss of position on a single fault of an active component or system (for example generators, thrusters, switchboards, remote-controlled valves) |
| Class 3 | Also tolerates the loss of a whole compartment by fire or flooding |

**Power-limited thruster operation.** For a fixed-pitch propeller, thrust varies with the square of speed and power with the cube of speed. When the PMS has only $P_{avail}$ available for the thruster, the speed limit is:

$$n_{max} = n_{rated}\sqrt[3]{\frac{P_{avail}}{P_{rated}}}$$

**Example:** rated power 1000 kW and 600 kW available gives $n_{max} = n_{rated}\sqrt[3]{0.6} = 0.843\,n_{rated}$. The available thrust is about $0.843^2 = 0.71$ of rated thrust. This is why power limiting must be coordinated with DP, so the DP controller knows the real thrust limit and does not command thrust that the plant cannot deliver.

**Key Points**

- DP "consequence analysis" and the DP redundancy concept depend on the bus-tie and power plant configuration, so the PMS must expose accurate status to DP.
- Propulsion remote control, engine telegraph, and controllable-pitch propeller systems are normally supplied as certified packages. The IAS acts as a gateway and permissive provider.

---

### Offshore Process Safety and Shutdown

Offshore installations handle hydrocarbons in confined, crowded structures. They rely on **independent layers of protection**: process control, alarms and operator response, process shutdown, emergency shutdown, fire and gas detection and protection, and physical relief and mitigation.

#### Shutdown hierarchy

The levels, naming, and exact content vary by operator and design. The structure below is typical:

```mermaid
flowchart TD
    GD["Gas detectors"] --> FG["Fire and gas logic solver"]
    FD["Flame and heat detectors"] --> FG
    MP["Manual call points"] --> FG
    PT["Process transmitters and switches"] --> PSDL["PSD logic"]
    FG --> ESD1["ESD1 platform shutdown"]
    ESD0["ESD0 abandon platform"] --> ESD1
    ESD1 --> ESD2["ESD2 process area isolation"]
    ESD2 --> PSDL
    PSDL --> VLV["Close shutdown valves and shut in wells"]
    ESD1 --> PWR["Isolate non-Ex electrical equipment"]
    ESD1 --> FIRE["Start fire pumps and release deluge per C and E"]
    ESD0 --> TOT["Total power shutdown and abandonment alarms"]
```

| Level | Typical meaning |
| --- | --- |
| PSD | Shutdown of part of the process due to abnormal process conditions |
| ESD2 | Isolation and shutdown of the process area |
| ESD1 | Total platform shutdown, isolating hydrocarbons and non-essential electrical equipment |
| ESD0 | Platform abandonment, shutting down also essential power |

Higher levels initiate the lower levels. Shutdown systems are **de-energize-to-trip** and fail safe, and trips are latched and require deliberate reset.

#### Cause and effect matrix (example)

A cause and effect (C&E) matrix defines which detected cause initiates which action. It is a design document, a test document, and the basis of the logic.

| Cause | Export ESDV closes | Wells shut in | Separator inlet closes | Non-Ex equipment isolated | Fire pumps start | Deluge released | General alarm |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Gas, low level on one detector |  |  |  |  |  |  | X (alarm only) |
| Confirmed gas (2oo3 high) | X | X | X | X |  |  | X |
| Confirmed fire (2oo3 flame) | X | X | X | X | X | X | X |
| Manual ESD pushbutton (ESD1) | X | X | X | X |  |  | X |
| Separator level high-high |  |  | X |  |  |  |  |

Gas alarm levels such as 20% of the lower explosive limit (LEL) for an alert and 60% for a high alarm with executive action are commonly used [Inference: the values and actions are set by the operator's safety philosophy].

#### Voting logic

Voting logic reduces spurious trips while keeping the ability to trip on a real hazard. In 2oo3 (two out of three), two of three detectors must agree. When a detector is faulted or bypassed, the voting commonly **degrades** (for example 2oo3 becomes 1oo2) to retain protection.

```pascal
FUNCTION_BLOCK FB_Vote2oo3
VAR_INPUT
    xA, xB, xC          : BOOL;             (* TRUE = trip demand from the channel *)
    xFltA, xFltB, xFltC : BOOL;             (* TRUE = channel faulty or bypassed *)
    tDiscDelay          : TIME := T#10s;
END_VAR
VAR_OUTPUT
    xTrip        : BOOL;
    iHealthy     : INT;
    xDiscrepancy : BOOL;
END_VAR
VAR
    iVotes : INT;
    tDisc  : TON;
END_VAR

iHealthy := 3 - BOOL_TO_INT(xFltA) - BOOL_TO_INT(xFltB) - BOOL_TO_INT(xFltC);
iVotes   := BOOL_TO_INT(xA AND (NOT xFltA))
          + BOOL_TO_INT(xB AND (NOT xFltB))
          + BOOL_TO_INT(xC AND (NOT xFltC));

CASE iHealthy OF
    3:    xTrip := (iVotes >= 2);           (* 2oo3 *)
    2, 1: xTrip := (iVotes >= 1);           (* degraded: 1oo2 or 1oo1 *)
ELSE
    xTrip := TRUE;                          (* no healthy channel: fail to trip (policy dependent) *)
END_CASE

(* Healthy channels disagree for too long: flag a discrepancy for maintenance *)
tDisc(IN := (iVotes > 0) AND (iVotes < iHealthy), PT := tDiscDelay);
xDiscrepancy := tDisc.Q;
END_FUNCTION_BLOCK
```

The output of the voting block feeds a **latch** held in the logic solver, with reset only after the cause is cleared and an operator action is taken. The policy for zero healthy channels (trip or alarm and require an inhibit authorization) is a safety philosophy decision.

#### SIL and probability of failure on demand

IEC 61508 defines safety integrity levels by the average probability of failure on demand (PFDavg) for low-demand functions:

| SIL | PFDavg range |
| --- | --- |
| 1 | $10^{-2}$ to $10^{-1}$ |
| 2 | $10^{-3}$ to $10^{-2}$ |
| 3 | $10^{-4}$ to $10^{-3}$ |
| 4 | $10^{-5}$ to $10^{-4}$ |

Simplified formulas (excluding common cause) for a proof-test interval $T_I$ and dangerous undetected failure rate $\lambda_{DU}$:

$$PFD_{1oo1} \approx \frac{\lambda_{DU} T_I}{2} \qquad PFD_{1oo2} \approx \frac{(\lambda_{DU} T_I)^2}{3}$$

The common-cause contribution with factor $\beta$ is approximately $\beta\,\frac{\lambda_{DU} T_I}{2}$.

**Example (illustrative values):** $\lambda_{DU} = 5\times10^{-7}$ per hour, $T_I = 8760$ h, so $\lambda_{DU} T_I = 4.38\times10^{-3}$.

- 1oo1: $PFD \approx 2.19\times10^{-3}$ (SIL 2 range)
- 1oo2 without common cause: $\approx 6.4\times10^{-6}$ (numerically SIL 4)
- 1oo2 with $\beta = 5\%$: $6.4\times10^{-6} + 0.05 \times 2.19\times10^{-3} \approx 1.16\times10^{-4}$ (SIL 3 range)

Redundancy helps, but common cause limits the benefit. PFD alone does not define the achieved SIL, because hardware fault tolerance and safe failure fraction (architectural constraints), systematic capability, and proof-test quality also apply.

#### Related offshore equipment

| Item | Function | Notes |
| --- | --- | --- |
| Emergency shutdown valves (ESDV) | Isolate pipelines and risers | Fail-closed, supervise travel time, periodic partial stroke testing can improve PFD [Inference: credit depends on the design] |
| Wellhead control panel | Hydraulic control of surface and subsurface safety valves | Hydraulic pressure bleed closes valves on shutdown |
| High-integrity pressure protection (HIPPS) | Independent overpressure protection by fast shutoff | Separate certified SIS |
| Blowdown (depressurization) | Safely vent inventory to flare | Initiated by ESD per philosophy |
| Fire pumps and deluge | Fire water delivery | Auto start from F&G, with manual override |
| Hazardous area equipment | Ex-certified or located in safe areas | Zones 0, 1, 2 under IEC 60079 |
| Normally unattended installations | Remote monitoring and control via radio, satellite, or fiber | Defined fallback state on loss of communication |

**Key Points**

- ESD and F&G run on a **dedicated, certified safety logic solver** (SIL-rated), separate from the process control PLC and the power management system. The process control system may read status but cannot override safety functions.
- Inhibits, bypasses, and overrides need a permit-to-work style procedure, visible indication, time limits, and a log.
- No automatic restart after a shutdown. Restart follows a controlled sequence with startup permissives and operator action.

---

### Communication and Integration

| Interface | Typical use | Notes |
| --- | --- | --- |
| Modbus RTU and Modbus TCP | Generator controllers, flow meters, auxiliary packages, vendor skids | Widely supported, keep register maps documented |
| CAN and SAE J1939 | Engine electronic control units | Data gateways translate engine data for the IAS |
| Industrial Ethernet (PROFINET, EtherNet/IP, other) | Controller to remote I/O and drives | Use redundant topologies |
| IEC 61162-1 and -2 (NMEA 0183 family) | Navigation data (position, heading, speed) | Used for example in DP interfaces and oily water logic |
| IEC 61162-3 (NMEA 2000 family) and IEC 61162-450 | Instrument networks and Ethernet-based navigation LAN | Check redundancy and interface approvals |
| OPC UA | Supervision, historian, shore integration | Supports security features, plan certificates and access |
| Bridge alarm interface | Alarms to the bridge alarm system | Follow bridge alarm management rules |
| Voyage data recorder | Selected alarm and system data recording | Required for applicable vessels |

**Key Points**

- Satellite links offer limited bandwidth and variable latency. Use report-by-exception, compression, store-and-forward, and local buffering.
- Synchronize time (NTP or PTP) across controllers and operator stations so that alarm and sequence-of-events records can be correlated.
- Keep control traffic off the shore link. Only filtered, read-only data should leave the control zone unless a supervised remote service session is active.

---

### Cybersecurity

Classed vessels and offshore installations are exposed to cyber risk through remote vendor access, removable media, shared networks, and connected navigation and cargo systems. IMO MSC.428(98) requires cyber risk to be addressed in safety management systems, IACS UR E26 and E27 set technical requirements for new ships, and IEC 62443 provides the broader industrial framework.

| Measure | Practice |
| --- | --- |
| Zones and conduits | Separate the control network, the safety network, the crew or business network, and the shore link, with defined, firewalled conduits |
| Remote access | Time-limited, approved, logged sessions through a secured gateway, with multifactor authentication where possible |
| Removable media | Controlled use, scanning, and disabled ports where not needed |
| Account management | Individual accounts, role-based access, no shared default passwords |
| Patching and updates | Vendor-approved updates through a controlled change process, with rollback plans |
| Backup and recovery | Offline copies of programs, configurations, and parameters, with periodic restore tests |
| Monitoring | Network monitoring and alarm on unexpected devices or traffic |
| Safety systems | Separate network, with one-way or tightly controlled data flow out |

---

### Software Engineering and Class Approval Practices

| Practice | Purpose |
| --- | --- |
| Functional description document | Defines each function, its modes, and its failure behavior |
| Failure mode and effects analysis (FMEA) | Demonstrates that single failures do not cause unacceptable loss of function (commonly requested by class for critical systems) |
| Approved test procedures | Witnessed at FAT, HAT, and sea trials by class surveyors |
| Software version control | Version identifiers visible in the system, with checksums or signatures for released programs |
| Change management | Modifications documented, tested, and reported to class where required |
| Parameter management | Thresholds, delays, and setpoints in a controlled parameter list, with change logging |
| Simulation | Test sequences, blackout recovery, and alarms on a simulator before installation |
| Standard function blocks | Tested library blocks reused across machines, which reduces errors and simplifies approval |

---

### Example

**Scenario:** a lubricating oil system has duty pump A and standby pump B, a low-pressure setpoint of 2.0 bar, and a normal pressure of 4.2 bar. The system is in auto mode with the engine running. Pump A suffers an overload trip. The engineer acknowledges the alarms, clears the cause, resets, and changes the duty selection to B.

**Walk-through**

1. **Normal operation.** Pump A runs as duty with feedback confirmed. Pressure is 4.2 bar and there are no alarms.
2. **Overload trip.** The overload relay of pump A opens and `xAvailA` becomes FALSE while `xRunA` is TRUE. In the same scan `xFailA` latches. The duty pump is no longer available, so `xStandbyReq` latches and `xRunB` turns on while `xRunA` turns off.
3. **Pressure dip and recovery.** Pressure drops to 1.8 bar as pump A stops. The low-pressure timer starts, but pump B reaches speed and pressure returns to 3.9 bar before the 3 s delay expires, so there is no low-pressure alarm.
4. **Alarms.** Two alarms appear: "Pump A fail" and "Standby pump B running". Both flash and sound until acknowledged. If nobody acknowledges them within the UMS timeout, the extension alarm calls the duty engineer.
5. **Acknowledge.** The engineer presses acknowledge. The horn stops and the indications become steady.
6. **Fault clearance.** The engineer inspects pump A, finds a blocked strainer, cleans it, and resets the overload relay locally. `xAvailA` becomes TRUE.
7. **Reset and duty change.** Resetting clears `xFailA`. Because pump B is already holding system pressure, the engineer sets pump B as duty (`iDuty := 2`) instead of letting the system swap back, which avoids an unnecessary pump start-stop transient. Pump A becomes the standby.

**Output (expected signal trace)**

| Time | Event | `xRunA` | `xRunB` | Pressure (bar) | Active alarms |
| --- | --- | --- | --- | --- | --- |
| 0 s | Normal | ON | OFF | 4.2 | None |
| 100 s | Pump A overload trip | OFF | ON | 4.2, then 1.8 | Pump A fail, standby running |
| 102 s | Pressure recovered | OFF | ON | 3.9 | Pump A fail, standby running |
| 150 s | Acknowledged | OFF | ON | 4.0 | Same alarms, steady |
| 400 s | Pump A repaired, reset pressed, duty set to B | OFF (standby) | ON (duty) | 4.0 | None |

---

### Commissioning and Testing

#### Recommended workflow

1. Define requirements and the C&E matrix or functional description before programming.
2. Build and test the logic on a simulator or software PLC with simulated generators, tanks, and sensors.
3. Perform the **Factory Acceptance Test** with the real controllers and as much simulated field I/O as practical.
4. Install and loop-check every signal at the vessel or platform, then run the **Harbour or site acceptance test**.
5. Run **sea trials** (or offshore commissioning), including blackout recovery and redundancy tests, witnessed by class.
6. Record results, update documentation, and secure a verified backup of the final software.

#### Test plan

| Test | Procedure | Expected result |
| --- | --- | --- |
| T1 Alarm function | Simulate each alarm condition | Correct text, priority, group, and bridge or extension behavior |
| T2 Sensor wire break | Open a 4–20 mA loop | Invalid-signal alarm, defined behavior per function, no uncontrolled trip unless designed |
| T3 Standby changeover | Trip the duty pump | Standby starts, pressure recovers, alarms latch until acknowledged |
| T4 Load-dependent start | Ramp load above the start threshold | Next generator starts after the delay |
| T5 Load-dependent stop | Reduce load below the stop threshold | One generator stops after the delay, no hunting |
| T6 Heavy consumer inhibit | Request a thruster start with insufficient reserve | Start denied, generator started, then permitted |
| T7 Preferential trip | Overload the plant | Non-essential groups shed in the correct order and time |
| T8 Blackout recovery | Create a dead bus | Standby connects, essential auxiliaries restart in sequence, times meet requirements |
| T9 Controller failover | Disconnect or power off the primary CPU | Backup takes over, outputs hold, alarm raised |
| T10 Network ring break | Remove one ring link | Communication recovers within the specified time, no loss of control |
| T11 Single power feed loss | Remove feed A | System continues on B, alarm raised |
| T12 UPS autonomy | Remove main power to the control UPS | Control runs for at least the required autonomy |
| T13 Control location transfer | Transfer between local, ECR, and bridge | Only one active location, handshake required |
| T14 Voting logic | Apply one, then two detector trips, then fault one detector | 2oo3 trip, degraded behavior, and discrepancy alarm as designed |
| T15 Cause and effect | Execute each matrix row | All effects occur, valve closure times within limits |
| T16 Software control | Verify version display, checksums, backup and restore | Released version identifiable, restore works |
| T17 Cybersecurity | Test access control, remote access approval, and port blocking | No unauthorized access paths |

**Key Points**

- Use the PLC trace or logging to measure sequence times. Stopwatch timing is not accurate enough for blackout recovery or fast load shedding.
- Perform failover tests with the plant in a safe state first, then under realistic load where the class and owner allow.
- Forcing outputs is acceptable on a simulator. On live plant, force only under a controlled procedure.
- Scan times and network recovery times vary by controller and configuration [Inference], so measure them on the actual hardware.

---

### Common Pitfalls

- **Redundancy that is not independent:** both controllers or both power supplies fed from the same source, or both network paths routed through the same cable tray, defeat the redundancy.
- **Silent loss of redundancy:** a failed standby unit with no alarm leaves a single point of failure that nobody knows about.
- **Start and stop thresholds that overlap:** the stop threshold at or above the start threshold causes generators to hunt.
- **Missing settling time after a generator change:** decisions based on transient load values start and stop machines unnecessarily.
- **Ignoring starting power of large motors:** a thruster started without a heavy-consumer permit can cause a blackout.
- **Relying only on frequency for load shedding:** small isolated grids collapse faster than a frequency threshold can react to, so use breaker and trip status feed-forward.
- **Reading an analog value without its validity flag:** a broken wire silently becomes a plausible number.
- **Alarm floods:** unqualified alarms, no inhibit philosophy, and no priority structure overwhelm the watchkeeper.
- **Using the PLC as the safety system:** overspeed protection, ESD, fire detection, and similar functions require independent, certified systems.
- **Writing outputs from several places:** the last write wins and creates hidden behavior. Assign each output once.
- **Uncontrolled software changes:** modifications without version control, testing, and class notification can invalidate approvals.
- **Hard-coded thresholds and times:** scattered literals make validation and later changes error-prone. Use named parameters in a controlled list.
- **Vibration and moisture ignored in installation:** loose terminals, unsupported cables, and uncoated boards fail at sea even if the logic is perfect.
- **No offline backup or spares:** a failed module or corrupted program far from port may leave the system unrecoverable.

---

### Documentation Deliverables Checklist

- Functional description and operating philosophy (modes, control locations, failure behavior)
- System architecture and network diagrams, including redundancy and power distribution
- I/O list with addresses, signal types, fail-safe states, and cable routes
- Alarm list with priorities, delays, groups, and extension logic
- Power management parameter list (thresholds, delays, group assignments, recovery sequence)
- Cause and effect matrix and safety requirement specification (for safety functions)
- SIL verification calculations and proof-test intervals (where applicable)
- FMEA demonstrating single-failure tolerance
- Type-approval certificates for all equipment
- Software documentation, version records, and verified backups
- Cybersecurity description (zones, conduits, access, update procedure)
- Test procedures and signed results for FAT, HAT, and sea trials
- Spare parts list and maintenance procedures

---

**Conclusion**

Marine and offshore control is the application of ordinary PLC techniques under extraordinary constraints. The plant makes its own power, the controller cannot be quickly replaced, protective functions are separated into independent certified layers, and every design decision is checked against class and regulatory rules. The core building blocks are repeatable: a redundant and monitored architecture, a power management system that matches generation to load and recovers from blackout, duty and standby logic with disciplined alarm handling, sensor-fault-aware signal processing, fail-safe valve and tank logic, and, offshore, voting-based shutdown systems with clearly defined hierarchies. Quantitative checks (availability, load percentages, power reserve, ROCOF, PFD) turn these building blocks into defensible designs. Careful installation, structured testing, software change control, and cybersecurity discipline keep the system dependable over its service life.

**Related Topics**

- Marine power plant fundamentals: generators, switchboards, protection, and shaft generators
- Alarm management standards (ISA-18.2, EEMUA 191) and bridge alarm management (IMO MSC.302(87), IEC 62923)
- Functional safety lifecycle for offshore safety systems (IEC 61508, IEC 61511)
- Fire and gas system design, detector placement, and voting philosophies
- Dynamic positioning system architecture and redundancy concepts
- Hazardous area classification and Ex equipment (IEC 60079, ATEX, IECEx)
- Redundant industrial network protocols (MRP, RSTP, PRP, HSR)
- Maritime and industrial cybersecurity (IEC 62443, IACS UR E26 and E27)
- Subsea production control systems and topside interfaces
- Condition monitoring and predictive maintenance for rotating machinery at sea
- Remote monitoring and data transmission over satellite links
- Digital twins and simulation for blackout recovery and sequence testing