## Emergency Stop Systems


An **emergency stop (E-stop) system** on an Autonomous Mobile Robot (AMR) is a safety-related control function that, on manual actuation (or on an equivalent trigger), brings hazardous motion to a halt as quickly as is safely possible and holds the machine in a stopped state until a deliberate reset is performed. It is a **complementary protective measure**, not a primary means of risk reduction: it exists to let a person (or a supervisory system) intervene when normal control and the primary safeguards (for example, safety-rated scanners) have not prevented a hazardous situation. E-stop functions must operate independently of the navigation and application software, so that a software crash, planner failure, or network loss cannot defeat them.

### 1. Purpose, Scope, and Definitions

**Key Points**

- **Emergency stop function:** A safety function intended to avert arising or reduce existing hazards to persons, damage to machinery, or work in progress, initiated by a single human action (IEC/ISO 13850).
- **Emergency stop vs. protective stop:** A *protective stop* is triggered automatically by a safeguard (scanner intrusion, bumper contact) as part of normal operation; an *emergency stop* is a manual or supervisory command that overrides normal operation. Both can drive the same stopping hardware but have different triggering semantics and reset rules.
- **Emergency stop vs. emergency switching off:** E-stop on machinery stops motion; *emergency switching off* removes electrical energy to eliminate electrical hazards (a different function with different requirements).
- **Not a substitute for safeguarding:** E-stop cannot replace scanners, guards, or speed limits, and the risk assessment must not rely on it as the primary means to protect personnel.
- **Always available:** The function must be operative at all times regardless of operating mode (autonomous, manual, maintenance), except where a specific standard permits limited exceptions.

### 2. Stop Categories

Stop categories are defined in IEC 60204-1 and describe *how* energy is removed. The category chosen for E-stop must be justified by the risk assessment; for AMRs, controlled stops are often preferred when they reduce the risk of load shift or tip-over, provided that power removal is still guaranteed if the controlled stop fails.

| Category | Description | Typical AMR Implementation |
| --- | --- | --- |
| **Stop 0** | Uncontrolled stop: immediate removal of power to the actuators | Direct drive power removal (STO) plus brake application |
| **Stop 1** | Controlled stop with power available to actuators to achieve the stop, then power removed | Ramp-down of velocity under drive control, followed by STO after a monitored time or standstill detection |
| **Stop 2** | Controlled stop with power left available to actuators (holding position) | Generally a *protective/operational* stop, not usually the E-stop category for traction; may apply to non-hazardous auxiliary axes |

The corresponding **functional safety stop functions** for drives, defined in IEC 61800-5-2, map onto these categories:

- **STO (Safe Torque Off):** Removes torque-producing energy from the motor (Stop 0 behavior).
- **SS1 (Safe Stop 1):** Monitored deceleration, then STO (Stop 1 behavior). Variants exist: time-controlled (SS1-t) and ramp-monitored (SS1-r).
- **SS2 (Safe Stop 2):** Monitored deceleration, then safe operating stop (SOS), holding position under power (Stop 2 behavior).
- **SBC (Safe Brake Control):** Safe activation of the holding/service brake.

**Key Points**

- On many AMRs, a **Stop 1** (controlled deceleration followed by STO and brake) yields a shorter, more stable stop than Stop 0 for coasting-prone traction drives, but the STO/brake must engage automatically after a monitored maximum time even if the ramp fails.
- On steep slopes or with heavy loads, the brake system, not the motor, determines whether the AMR holds position once stopped.

### 3. Applicable Standards

Requirements vary by machine type, region, and edition. The list is representative; always verify current editions and legal applicability.

| Standard | Relevance |
| --- | --- |
| **ISO 13850** | Safety of machinery: emergency stop function, design principles (the core requirement document) |
| **IEC 60204-1** | Electrical equipment of machines: stop categories, E-stop device requirements, colors and marking |
| **ISO 13849-1 / -2** | Performance Level (PL) determination and validation for the E-stop safety function |
| **IEC 62061** | SIL-based functional safety for machinery control systems |
| **IEC 60947-5-5** | Low-voltage switchgear: electrical emergency stop devices with mechanical latching function |
| **IEC 60947-5-1** | Control circuit devices and switching elements (positive opening contacts) |
| **ISO 3691-4** | Driverless industrial trucks: requires emergency stop devices and defines related requirements, including on-vehicle and remote/wireless E-stop aspects |
| **ANSI/RIA R15.08** | US industrial mobile robots: E-stop requirements and performance criteria |
| **ANSI/ITSDF B56.5** | US driverless automatic guided industrial vehicles |
| **IEC 61800-5-2** | Safe drive functions (STO, SS1, SS2, SBC) |
| **IEC 61508** | Generic functional safety basis for components |
| **ISO 12100** | Risk assessment and risk reduction principles |
| **ISO 13482** | Personal care/service robots (E-stop and protective stop provisions for that class) |
| **IEC 60073 / IEC 60204-1 colors** | Actuator = red on a yellow background |

**Key Points**

- The typical required PL for the AMR E-stop function in many risk assessments is **PL d (Category 3)**, but the requirement follows from the risk assessment and the governing standard, not from a universal default [Inference: industry practice, verify per application].
- ISO 13850 requires that the E-stop function, once initiated, be **maintained until reset**, and that reset alone must not restart the machine (a separate, deliberate restart command is required).

### 4. Hardware Elements of an E-Stop System

#### 4.1 E-Stop Actuators (Input Devices)

- **Mushroom-head pushbutton:** Red actuator on a yellow background, self-latching (push-to-lock), released by twist, pull, or key. Must use **direct (positive) opening action** contacts per IEC 60947-5-1 (Annex K), so that contact welding cannot prevent opening when the actuator is pressed.
- **Number and placement:** Enough devices so that operators can reach one quickly from any working position. On AMRs, this typically means devices on each side or corner of the vehicle body at accessible height, and often on the rear/load-handling area. The vehicle size, work area, and personnel routes determine the count.
- **Pull-cord or wire E-stops:** Used for long conveyors or lines; less common on AMRs.
- **Wireless/remote E-stop:** A handheld or fleet-operator device providing a stop signal by radio; must use a **safety-rated wireless protocol** with connection monitoring and defined behavior on link loss (see Section 7).
- **Fleet-level or facility E-stop:** Wall-mounted E-stop buttons or facility-wide safety systems that stop all AMRs (or all AMRs in a zone), signaled through safe wireless links or hardwired zone controllers.

#### 4.2 Logic and Monitoring

- **Safety relay:** Dual-channel, force-guided relay module with monitored outputs and manual/monitored reset. Common for simple systems.
- **Safety controller / safety PLC:** Programmable safety logic (certified) that combines multiple safety inputs (E-stop buttons, scanner OSSDs, bumper inputs, door interlocks) into stop commands, supervises the reset, and communicates status to the non-safety system.
- **Safe inputs with test pulses:** Two-channel inputs with cross-monitoring and pulse-test signals to detect wiring shorts (cross-faults) and stuck contacts.

#### 4.3 Actuation Elements

- **Safe Torque Off (STO) inputs on drives:** Two redundant hardware channels that, when de-energized, prevent the drive from generating torque. Certified drives typically provide STO to PL e / SIL 3 for the drive-internal function (per datasheet).
- **Contactors:** Positive-guided (mechanically linked) contactors that disconnect motor power or the battery-to-drive bus, with feedback contacts monitored by the safety logic.
- **Brakes:** Spring-applied, electrically released (fail-safe) brakes are standard: loss of power applies the brake. For higher-rated functions, brake control is monitored (SBC) and periodically tested.
- **DC bus/battery disconnect:** For traction battery systems, an isolation contactor or main disconnect provides the ultimate energy removal, with considerations for regeneration, pre-charge, and arc suppression.

### 5. E-Stop Circuit Architectures

```mermaid
flowchart TD
    subgraph Inputs
        B1[E-Stop Button Left<br/>2 NC positive-opening contacts]
        B2[E-Stop Button Right<br/>2 NC positive-opening contacts]
        W1[Wireless E-Stop Receiver<br/>safe protocol]
        S1[Safety Scanner OSSD<br/>protective stop]
    end
    subgraph Safety_Logic
        SR[Safety Controller / Relay<br/>dual channel, cross-monitoring]
        RST[Reset Input<br/>monitored, outside hazard]
    end
    subgraph Outputs
        STO1[Drive 1 STO<br/>channels A and B]
        STO2[Drive 2 STO<br/>channels A and B]
        BRK[Brake Control<br/>spring-applied]
        CT[Main Contactor<br/>feedback monitored]
    end
    subgraph Non_Safety
        NAV[Navigation and Fleet Software]
        LED[Status Indicators / Diagnostics]
    end
    B1 --> SR
    B2 --> SR
    W1 --> SR
    S1 --> SR
    RST --> SR
    SR --> STO1
    SR --> STO2
    SR --> BRK
    SR --> CT
    SR -->|status only| NAV
    SR --> LED
    NAV -.->|velocity commands| STO1
    NAV -.->|velocity commands| STO2
```

**Key Points**

- Serial (daisy-chained) E-stop contacts are a common, simple topology, but a single wiring fault can mask a stuck-closed contact in another device (fault accumulation); monitored dual-channel wiring with periodic actuation or pulse testing mitigates this.
- **Category 3** architecture (single-fault tolerance with detection where practicable) is typically achieved with two independent channels, each capable of removing power, with cross-monitoring.
- **Category 4** additionally addresses accumulation of undetected faults (higher diagnostic coverage), sometimes required for higher risk.
- The status signal to the navigation stack is **informational only**; the navigation software must not be in the stop path.

### 6. Software and Navigation-Layer Behavior

The E-stop is implemented in hardware and certified safety logic, but the AMR's navigation and fleet stack must respond correctly.

**Key Points**

- **Do not command against the stop:** When the safety controller reports an active E-stop, the navigation stack should zero its velocity commands, suspend planners, and avoid integrator windup (for example, reset the velocity controller integrators so that a large accumulated error does not cause a jump on release).
- **State machine:** Model at least these states: *Running*, *E-Stop Active*, *Awaiting Reset*, *Awaiting Restart Command*, *Recovering*.
- **Localization on restart:** After a stop (particularly if the robot was pushed or moved manually during the stop), verify localization confidence; relocalize or require operator confirmation.
- **Task and fleet coordination:** Notify the fleet manager of the stopped state, mark the AMR as blocking in traffic management (to reroute others), release or hold resource reservations (intersections, elevators) according to policy, and log the event.
- **Payload safety:** For AMRs with tall or unstable loads, consider whether an aggressive stop can cause load shift; the risk assessment may require a controlled deceleration profile within the E-stop stopping distance limits.
- **Diagnostics logging:** Record which device triggered the stop, timestamps, speed at trigger, stopping distance (if measurable), and reset events.

**Example**

A minimal, illustrative ROS 2-style supervisory node that mirrors (but does not implement) the safety state. The safety function itself remains in certified hardware/logic; this node only ensures the navigation stack behaves consistently.

```python
# Illustrative supervisory state machine (non-safety). The real stop path is
# hardware/safety-controller based; this code only aligns software behavior.

from enum import Enum, auto

class EStopState(Enum):
    RUNNING = auto()
    ESTOP_ACTIVE = auto()
    AWAITING_RESET = auto()
    AWAITING_RESTART = auto()

class EStopSupervisor:
    def __init__(self, nav_controller, fleet_client, logger):
        self.state = EStopState.RUNNING
        self.nav = nav_controller
        self.fleet = fleet_client
        self.log = logger

    def on_safety_status(self, estop_active: bool, reset_ready: bool,
                         source: str, speed_at_trigger: float):
        if self.state == EStopState.RUNNING and estop_active:
            self.state = EStopState.ESTOP_ACTIVE
            self.nav.cancel_goal()            # stop issuing motion
            self.nav.zero_velocity_and_reset_integrators()
            self.fleet.report("ESTOP", source=source)
            self.log.event("estop_triggered", source=source,
                           speed=speed_at_trigger)

        elif self.state == EStopState.ESTOP_ACTIVE and not estop_active:
            # Physical devices released; hardware still requires a reset action
            self.state = EStopState.AWAITING_RESET

        elif self.state == EStopState.AWAITING_RESET and reset_ready:
            # Safety controller accepted the manual reset
            self.state = EStopState.AWAITING_RESTART
            self.nav.request_relocalization()

        elif estop_active:
            # Re-triggered during any recovery state
            self.state = EStopState.ESTOP_ACTIVE

    def on_operator_restart_command(self, localization_ok: bool):
        if self.state == EStopState.AWAITING_RESTART and localization_ok:
            self.state = EStopState.RUNNING
            self.fleet.report("RESUMED")
            self.nav.resume_or_replan()
```

**Output**

Trigger: the state moves RUNNING → ESTOP_ACTIVE, goals are cancelled, and the fleet manager is notified. Release of the button moves to AWAITING_RESET (the hardware reset must still be pressed). After a monitored reset and successful relocalization, an explicit operator restart returns the state to RUNNING. Note that the E-stop itself is unaffected by any failure of this software.

### 7. Wireless and Remote E-Stop

Wireless E-stops are widely used on AMRs for fleet operations, but they introduce communication-related failure modes that must be handled by design.

**Key Points**

- **Safety-rated wireless protocols:** Devices use certified safety communication (black-channel principle), with unique addressing, cyclic heartbeat, sequence counters, CRC, and timeouts, to detect corruption, delay, repetition, loss, and insertion. Examples include proprietary certified radio links and standardized safe protocols over industrial wireless where certified.
- **Fail-safe on link loss:** Loss of the radio link within the monitored timeout must result in the E-stop state (stop), not a hold of the last command.
- **Pairing and coding:** Each transmitter is uniquely paired to receivers or zones to avoid unintended stops or, worse, a transmitter falsely appearing to be paired with a non-intended vehicle.
- **Latency budget:** The wireless response time is added to the overall response time when computing stopping distance.
- **Battery and status:** Transmitter battery health and link quality are monitored; low battery must be indicated before loss of function.
- **Wi-Fi is not automatically safe:** General-purpose Wi-Fi/LTE links carrying an E-stop signal are not safety-rated unless the communication uses a certified safety protocol with validated timing and diagnostics. Do not route the only E-stop path through a standard fleet Wi-Fi network without such a protocol [Inference: depends on the specific implementation and certification].
- **Standards guidance:** IEC 60204-1 and ISO 13850 place conditions on wireless or remote E-stop devices (for example, clear indication of when the E-stop is not operative), and ISO 3691-4 addresses wireless/remote E-stop use with driverless trucks. Verify against the current editions.

### 8. Reset and Restart Requirements

- **Latching:** The E-stop actuator locks in the pressed position; the E-stop command persists until it is manually released.
- **Reset ≠ restart:** Releasing the actuator and executing a reset removes the stop *condition* but must not by itself initiate movement. A separate deliberate command (for example, a start button, operator confirmation in the fleet UI) is required.
- **Reset location:** Reset devices should be positioned so the operator has a clear view of the hazard zone or can verify it before resetting; for AMRs, this generally means a reset on the vehicle and/or a reset with visual confirmation of the vehicle surroundings.
- **Monitored reset:** The safety logic should detect that the reset signal transitions correctly (for example, on the falling edge after a pressed state) to guard against a stuck or bridged reset input.
- **Restart interlock during a persisting condition:** Movement must remain inhibited if any E-stop device remains actuated.
- **Multiple E-stops:** All actuated E-stops must be released before a reset is accepted.

### 9. Calculating Stopping Performance

The E-stop total stopping distance depends on the system response time and the braking behavior (compare with the scanner field calculation, which shares the same physical terms):

$$S_{\text{ES}} = v\,T_{\text{resp}} + \frac{v^2}{2\,a_{\text{brake}}} + Z_{\text{tol}}$$

- $v$: speed at the moment of actuation (maximum permissible speed for the worst case)
- $T_{\text{resp}}$: time from actuation to onset of braking (input debounce and evaluation, logic cycle, STO/contactor/brake activation, wireless latency if applicable)
- $a_{\text{brake}}$: worst-case average deceleration achieved by the safe stopping means (loaded, sloped, worst-case friction, worn brakes)
- $Z_{\text{tol}}$: allowance for measurement tolerance, brake wear, and variation

**Example**

An AMR with a 600 kg total mass travels at $v = 1.5\ \text{m/s}$. The worst-case verified deceleration on the brake path (Stop 0 with brake application) is $a_{\text{brake}} = 1.0\ \text{m/s}^2$ (limited by wheel-floor traction assumptions). Total response time is $T_{\text{resp}} = 0.20\ \text{s}$. Allowance $Z_{\text{tol}} = 0.10\ \text{m}$.

$$S_{\text{response}} = 1.5 \times 0.20 = 0.30\ \text{m}$$



$$S_{\text{brake}} = \frac{1.5^2}{2 \times 1.0} = 1.125\ \text{m}$$



$$S_{\text{ES}} = 0.30 + 1.125 + 0.10 \approx 1.53\ \text{m}$$

**Output**

The AMR travels roughly **1.5 m** after an E-stop actuation at 1.5 m/s in this illustrative case. Deceleration is also bounded by traction: the maximum achievable friction-limited deceleration is approximately

$$a_{\max} \approx \mu\, g\, \eta$$

where $\mu$ is the wheel-floor friction coefficient, $g = 9.81\ \text{m/s}^2$, and $\eta$ (0–1) is the fraction of weight on braked wheels. With $\mu = 0.4$ and $\eta = 1$, $a_{\max} \approx 3.9\ \text{m/s}^2$, well above 1.0 m/s², so the assumed value is limited by the brake design and load-stability considerations rather than traction. Actual values must be **measured** on the real vehicle under worst-case conditions; the figures here are illustrative only.

**Key Points**

- Deceleration must also respect **load stability**: excessive deceleration can tip a tall load. The stability limit is roughly $a_{\text{tip}} \approx g\,\frac{d}{h}$ (where $d$ is the horizontal distance from the center of gravity to the tipping edge, and $h$ is the center-of-gravity height); the brake design must remain within both traction and tip limits.
- Stopping distance data should be documented for each payload configuration, slope, floor condition, and speed.

### 10. Safety Integrity and Fault Handling

**Key Points**

- **Fault behavior:** Any detected fault in the E-stop chain (cross-fault, contact welding, relay feedback error, power loss, broken wire) must lead to a safe state (stop) or prevent restart.
- **Fault exclusion:** Some faults (for example, mechanical failure of a properly designed and applied E-stop device) can be excluded under ISO 13849-2 conditions, but exclusion needs justification.
- **Diagnostics:** Test pulses, feedback contacts, relay/contactor monitoring, and periodic proof tests. E-stop pushbuttons are rarely actuated in service, so an undetected latent fault could persist; **periodic function testing** (for example, every shift, daily, or as specified) is a common measure to limit fault accumulation.
- **Common cause failure:** Reduce shared-cause failures via separation of channels, diverse technologies (where used), and protection against overvoltage, EMC, and environment, per the CCF scoring table in ISO 13849-1.
- **PFH$_D$ estimation:** The overall function combines input devices, logic, and outputs:

$$PFH_{D,\text{ES}} \approx PFH_{D,\text{input}} + PFH_{D,\text{logic}} + PFH_{D,\text{output}}$$

Where $PFH_{D,\text{ES}}$ falls into the band for the required PL (for example, PL d: $10^{-7}$ to $<10^{-6}$ per hour).

### 11. Practical Design Guidelines for AMRs

- **Multiple accessible actuators:** Place devices where a bystander or operator can reach them quickly from likely positions; avoid locations that can be accidentally actuated by cargo or environmental contact.
- **Visibility:** Red on yellow, unobstructed, well-lit; add clear labeling and consider illuminated status.
- **Environmental protection:** Ingress protection rating appropriate for the deployment (dust, washdown), and mechanical protection against impacts (guards that do not impede actuation).
- **Cable routing:** Protect wiring against abrasion, use strain relief, and separate safety wiring from power cables to reduce EMC-induced faults.
- **Independent power path:** The E-stop must function through loss of the compute system or software supervisor; verify behavior during a low-voltage brownout and battery disconnect.
- **Energy considerations:** After power removal, stored energy (capacitors, regeneration, suspended loads, lift mechanisms, robotic arms) must be dealt with; for AMRs with lifts or arms, define safe behavior (controlled lowering, brakes holding loads, mechanical locks).
- **Mobile manipulators:** E-stop must cover both the base and the arm/tooling; define whether a single E-stop stops both and how arm motion and base motion are prioritized, per ISO 10218 and related guidance.
- **Battery systems:** Coordinate with battery management: E-stop should not cause destructive transients (regenerative overvoltage on the DC bus); use braking resistors or bus management if needed.
- **Indicators:** Provide clear visual/audible indication of E-stop state, both on the vehicle and in the fleet UI.
- **Human factors:** Train operators on when to use E-stop, the reset/restart procedure, and the fact that E-stop is for emergencies rather than routine stopping (routine stops through normal controls reduce wear and nuisance recovery work).

### 12. Validation and Testing

1. **Documentation review:** Risk assessment, stop category selection, PL$_r$ derivation, circuit diagrams, component data (B10$_d$, MTTF$_d$, DC, CCF).
2. **Functional test of every actuator:** Verify that each E-stop device (local, wireless, remote, fleet-wide) causes the intended stop, in all operating modes, at maximum speed and worst-case payload.
3. **Stopping distance measurement:** Measure repeated stops under worst-case conditions (loaded, slope, floor condition, speed); record maximum, not average.
4. **Reset/restart tests:** Confirm that release alone does not restart, that reset requires the correct sequence, and that multiple E-stops must all be released.
5. **Fault injection:** Cut each channel wire, short channels together, weld or simulate stuck relay/contactor feedback, remove power, drop wireless link, lose communication with navigation; each must result in a safe state.
6. **Wireless verification:** Range, interference, link-loss timeout, pairing exclusivity, latency measurement.
7. **EMC and environmental checks:** As applicable to the deployment.
8. **Periodic proof tests:** Scheduled function checks with logged results; retest after maintenance, modification, or replacement.

### 13. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| E-stop routed through navigation software or a standard network | Loss of function on software fault | Hardware/safety-controller path independent of software |
| Single-channel E-stop wiring | Single fault defeats the function | Dual-channel with cross-monitoring |
| Auto-restart on release | Unexpected motion | Enforce separate reset and restart commands |
| Non-positive-opening contacts | Welded contacts fail to open | Use IEC 60947-5-5 devices with direct opening action |
| Using E-stop as a routine stop | Wear, nuisance recovery, loss of trust | Provide normal stop controls; train operators |
| Ignoring wireless latency and link loss | Longer stop distance or no stop | Include latency in $T_{\text{resp}}$; fail to stop on timeout |
| Ignoring load stability during braking | Tip-over or load loss | Verify $a_{\text{brake}}$ against tip and slide limits |
| No periodic testing | Latent faults accumulate | Scheduled functional checks |
| Not addressing stored energy | Continued motion after power removal | Brakes, mechanical locks, controlled lowering |
| Confusing E-stop with protective stop reset rules | Improper restart behavior | Separate documented logic for each |
| Integrator windup in controllers | Jerk on restart | Reset controller state on stop |

### 14. Design Checklist

1. Identify hazards and derive PL$_r$ for the E-stop function via risk assessment.
2. Choose the stop category (0 or 1) for each hazardous axis; justify against load stability and hazard.
3. Select certified input devices (positive-opening, latching) and quantity/placement based on reachability analysis.
4. Select safety logic (relay or controller) meeting the required category/PL, with monitored reset.
5. Use certified drive STO/SS1 and fail-safe brakes; ensure the power-removal path is independent of software.
6. Design wireless/fleet E-stop with a safety protocol, fail-safe link loss, and paired addressing.
7. Compute stopping distance from measured data; integrate into speed limits and safety field design.
8. Define reset/restart procedures and interlocks; place reset devices for a view of the hazard zone.
9. Implement navigation/fleet supervisory behavior (state machine, integrator reset, relocalization).
10. Verify PFH$_D$/PL for the complete chain; document and validate with fault injection.
11. Establish periodic testing, maintenance, training, and change control.

**Conclusion**

Emergency stop systems provide the last-resort, human-initiated (or supervisory) means to halt AMR motion. Their effectiveness rests on hardware- and safety-logic-based implementation that is independent of the navigation software, dual-channel architecture with monitored faults, correct stop category selection, verified stopping distance under worst-case conditions, and disciplined reset/restart behavior that prevents unintended motion. Wireless and fleet-wide E-stops extend reach but demand safety-rated communication with fail-safe link-loss behavior. Because E-stop is a complementary measure, it must be combined with primary safeguards such as safety-rated scanners, speed limitation, and human-aware navigation. Requirements, achievable ratings, and validation procedures vary by standard edition, product, and jurisdiction; consult the current standards and manufacturer safety manuals for any specific implementation.

**Next Steps**

- Perform a worked ISO 13849-1 PL calculation for a dual-channel E-stop chain (button, safety relay/controller, drive STO, brake)
- Compare Stop 0, Stop 1 (SS1-t and SS1-r) trade-offs for a specific AMR with a tall payload
- Measure and document stopping distance and deceleration across payload, slope, and floor conditions
- Design a wireless E-stop architecture with certified safety protocol, pairing strategy, and link-loss validation plan
- Study ISO 13850, IEC 60204-1, and ISO 3691-4 clauses relating to E-stop and remote/wireless devices
- Define fleet-level E-stop and zone-stop behavior, including traffic management responses
- Build a periodic proof-test schedule and logging template

**Related Topics**

- Safety-rated scanners and protective stop behavior
- Safe Torque Off, Safe Stop 1/2, and Safe Brake Control (IEC 61800-5-2)
- Speed and separation monitoring and safely limited speed
- Bumpers, tactile edges, and contact-force limiting
- Safety controllers, safe fieldbus (PROFIsafe, CIP Safety, FSoE), and black-channel communication
- Functional safety lifecycle (IEC 61508, FMEA, FTA)
- Battery safety, DC bus management, and regenerative energy handling
- Fleet management: traffic control, zone locking, and recovery after safety stops
- Mobile manipulator safety (ISO 10218, ISO/TS 15066)