## Fail-Safe and Fail-Secure Design


Fail-safe and fail-secure describe two distinct, and sometimes conflicting, ways a system can be designed to behave when something goes wrong. A **fail-safe** design defaults to a state that minimizes harm to people, the process, and the environment when a fault, loss of power, loss of signal, or loss of control occurs. A **fail-secure** design (also called fail-closed in the access-control sense) defaults to a state that preserves protection of the asset, information, or perimeter when a fault occurs, denying access or function rather than granting it. In Operational Technology (OT), the two goals frequently point in opposite directions, and reconciling them is a core engineering discipline within Zero Trust, Cyber-Informed Engineering (CIE), and Secure by Design programs.

The classic illustration is an electrically controlled door. A fail-safe lock unlocks on power loss so people can escape a fire; a fail-secure lock stays locked on power loss so an intruder cannot walk in during an outage. Life-safety codes generally require egress on power loss, which favors fail-safe for exit paths, while high-security spaces may prefer fail-secure with a mechanical override. The same tension appears throughout industrial systems: a security control that "fails closed" and blocks a legitimate protective command can be dangerous, while a safety design that "fails open" and disables authentication can be exploitable.

### Terminology and Definitions

Terminology is used inconsistently across disciplines, so precise definitions matter.

| Term | Definition | Primary Domain |
| --- | --- | --- |
| Fail-safe | On failure, the system moves to or remains in a state that prevents or minimizes harm (the "safe state") | Functional safety, process safety |
| Fail-secure | On failure, the system preserves protection of assets and denies unauthorized access or function | Information and physical security |
| Fail-open | On failure, the path or function becomes permitted or available (a bypass state) | Networking, access control; may be safe or unsafe depending on context |
| Fail-closed | On failure, the path or function becomes blocked or unavailable | Networking, access control; may be safe or unsafe depending on context |
| Fail-operational | On failure, the system continues to deliver required function, usually through redundancy | Avionics, high-availability control |
| Fail-soft / graceful degradation | On failure, the system continues with reduced capability | Resilient design |
| Safe state | A defined condition of the equipment under control in which the hazard is not realized | IEC 61508 / IEC 61511 |
| De-energize to trip (DTT) | The protective action occurs when the signal or power is removed | Safety instrumented systems |
| Energize to trip (ETT) | The protective action requires power or signal to be applied | Special cases where loss of power is not the safe direction |

**Key Points**

- "Fail-safe" and "fail-closed" are not synonyms. Closing a valve may be safe in one process and hazardous in another (for example, a cooling-water valve that must stay open).
- "Fail-secure" protects the asset; "fail-safe" protects people and the process. Neither term alone tells you what the physical outcome is.
- The correct failure direction is determined per function through hazard analysis, not by a general rule.

### Determining the Safe State

The safe state is process-specific and must be defined before selecting a failure mode. Common patterns:

| Function | Typical Safe State | Failure Mode Implication |
| --- | --- | --- |
| Fuel or feed isolation valve | Closed | Spring-return closes on loss of air or power |
| Cooling water or quench valve | Open | Spring-return opens on loss of actuation |
| Relief or vent path | Open (relief device passive) | Passive mechanical device, no actuation needed |
| Motor or rotating equipment | De-energized | Contactor drops out on loss of control power |
| Emergency lighting and egress doors | On / unlocked | Fail-safe for life safety |
| Boiler burner management | Fuel shutoff | De-energize to trip |
| Traffic or railway signal | Most restrictive aspect (stop/red) | Loss of control drives to restrictive state |
| Data historian export path | Path may remain open or closed depending on impact | Availability requirement drives choice |
| Remote access to control zone | Blocked | Fail-closed at security boundary |

A defined safe state comes from process hazard analysis (HAZOP, What-If, FMEA) and Layer of Protection Analysis (LOPA), and it is documented in the Safety Requirements Specification (SRS) under IEC 61511. Some processes have no universal safe state (for example, an aircraft in flight or a continuous reaction that cannot simply stop), in which case fail-operational and redundancy strategies replace simple fail-safe shutdown.

### Fail-Safe Design in Industrial Control

#### De-Energize to Trip Principle

Safety instrumented functions are usually designed so that a loss of power, a broken wire, or a failed component drives the system toward the safe state. A normally energized circuit that drops out on any interruption exposes the most common failure modes (wire break, power loss, coil failure) as safe trips rather than silent failures.

```text
De-energize-to-trip loop (conceptual)

  24V+ ──[Sensor contact: closed = normal]──[Safety relay coil]──── 0V
                                                    │
                                                    └─ Contacts hold final element ENERGIZED (valve open / process running)

  Any of: sensor trip | wire break | power loss | relay coil failure
        ==> relay de-energizes ==> spring-return actuator drives to SAFE STATE
```

Trade-offs:

- Advantage: Most single faults (including many cyber-induced disconnections) move the system to the safe state.
- Disadvantage: Spurious trips reduce availability, and frequent nuisance trips may pressure operators to bypass protections.
- Exception: Where the safe action requires energy (for example, activating a fire-suppression system), energize-to-trip is used with supervised circuits (line monitoring) to detect faults and alert operators, since loss of power would otherwise disable protection silently.

#### Fail-Safe Actuators and Final Elements

- **Spring-return actuators** drive a valve or damper to a defined position when air or power is lost.
- **Failure position selection:** Air-to-open versus air-to-close is chosen so that loss of instrument air yields the safe position.
- **Mechanical brakes** that engage on power loss (for example, motor brakes on hoists and cranes).
- **Safe Torque Off (STO)** inputs on drives, removing torque-producing energy when the safety input is de-asserted.
- **Passive mechanical devices** (relief valves, rupture discs) that operate with no digital or electrical dependency.

#### Line Monitoring and Diagnostics

Fail-safe behavior depends on faults being detected. Techniques include:

- End-of-line resistors to supervise open and short circuits on safety inputs.
- Dual-channel inputs with discrepancy monitoring (for example, 1oo2 or 2oo3 voting architectures).
- Watchdog timers that force outputs to the safe state if the logic solver stops executing.
- Diagnostic coverage measured under IEC 61508 to quantify the fraction of dangerous failures detected.

The relationship between undetected dangerous failures and the probability of failure on demand for a simple 1oo1 low-demand architecture is approximated as:

$$\text{PFD}_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_I$ is the proof-test interval. Fail-safe design and diagnostics reduce $\lambda_{DU}$ by converting dangerous failures into detected or safe failures.

### Fail-Secure Design in Security Controls

Fail-secure design applies when protecting confidentiality, integrity, and controlled access takes priority over continuity for a given function.

#### Fail-Secure Examples in OT Security

| Component | Failure Event | Fail-Secure Behavior | Consideration |
| --- | --- | --- | --- |
| Remote access gateway | Policy engine or identity provider unreachable | Deny new sessions | Acceptable for engineering access; does not affect running process |
| Industrial DMZ firewall | Rule engine fault | Block inbound conduits (fail-closed) | Must not sever control-loop communication that the process depends on |
| Controller engineering interface | Authentication service unavailable | Refuse logic download and mode change | Local key-switch remains the physical control |
| Firmware update manager | Signature verification cannot complete | Refuse installation, keep current image | Prevents unauthorized firmware |
| Secure boot | Image fails verification | Halt or boot a verified recovery image | Must define behavior for field-deployed critical devices |
| Certificate-based device authentication | Certificate expired or revocation unreachable | Deny new sessions (policy choice) | Expiry can cause outages; plan renewal and grace policy |
| Data diode / unidirectional gateway | Transmit-side fault | No return path exists | Hardware inherently fail-secure for inbound direction |
| PAM credential vault | Vault unreachable | Deny credential injection | Provide sealed break-glass procedure |

#### Fail-Secure and Availability

A fail-secure control that sits in an operational path converts security faults into availability failures. In OT this is acceptable for management, engineering, and remote-access planes but frequently unacceptable in the real-time control and protection planes. The design task is to place fail-secure mechanisms where their failure does not threaten the process, and to keep them out of the protective action path.

### Reconciling Fail-Safe and Fail-Secure

The two concepts conflict when a single control must serve both goals. A structured way to reason about it is to classify each function by the consequence of the two failure directions.

| Failure Direction | If Wrong for Safety | If Wrong for Security |
| --- | --- | --- |
| Fail-open / permit | May bypass a required protection or allow an unsafe command | Grants unauthorized access |
| Fail-closed / deny | May block a required protective action or operator response | Denies legitimate service (availability loss) |

Decision approach:

1. **Identify the function's plane:** protective action, basic control, supervisory, engineering, remote access, or data export.
2. **Determine the safe state and the consequence of each failure direction** using hazard analysis.
3. **If failing closed could prevent a protective action**, the security control does not belong in that path. Move enforcement to the boundary or management plane, or use a non-blocking design (passive monitoring, hardware isolation).
4. **If failing open would expose a high-consequence function**, add an independent engineered control so that the consequence is bounded even when the security control is bypassed.
5. **Document the decision, the residual risk, and the compensating controls.**

```mermaid
flowchart TD
    A[Function / Control Under Design] --> B{Is it in the protective<br/>action path?}
    B -- Yes --> C[Design fail-safe:<br/>de-energize to trip, hardwired,<br/>independent of security services]
    B -- No --> D{Consequence if it<br/>fails closed?}
    D -- Blocks protective or<br/>emergency operation --> E[Do not fail closed:<br/>provide local/manual override<br/>and passive monitoring]
    D -- Availability loss only,<br/>process stays safe --> F{Consequence if it<br/>fails open?}
    F -- Grants access to a<br/>high-consequence function --> G[Fail-secure plus independent<br/>engineered control<br/>plus break-glass procedure]
    F -- Low consequence --> H[Choose per availability<br/>and monitoring needs;<br/>document decision]
    C --> I[Verify by test:<br/>fault injection, loss of power,<br/>loss of network, loss of IdP]
    E --> I
    G --> I
    H --> I
    I --> J[Record residual risk in<br/>safety and cyber risk register]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Fail-Safe versus Fail-Secure Placement by Plane (svg_diagram)</title>
<rect width="900" height="500" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Fail-Safe versus Fail-Secure Placement by Plane (svg_diagram)</text>
<rect x="20" y="50" width="860" height="90" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="30" y="70" font-weight="bold">Remote Access and Engineering Plane: FAIL-SECURE (deny on fault)</text>
<rect x="50" y="85" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="140" y="110" text-anchor="middle">Gateway / Jump Host</text>
<rect x="260" y="85" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="350" y="110" text-anchor="middle">Identity + PAM</text>
<rect x="470" y="85" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="560" y="110" text-anchor="middle">Update Signature Check</text>
<rect x="680" y="85" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="770" y="110" text-anchor="middle">Secure Boot Verification</text>
<rect x="20" y="160" width="860" height="90" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="30" y="180" font-weight="bold">Supervisory and Data Plane: policy-dependent (availability and integrity drive choice)</text>
<rect x="50" y="195" width="250" height="42" fill="#fff" stroke="#374151" />
<text x="175" y="220" text-anchor="middle">HMI / SCADA (local operation retained)</text>
<rect x="330" y="195" width="250" height="42" fill="#fff" stroke="#374151" />
<text x="455" y="220" text-anchor="middle">Historian Export (diode / one-way)</text>
<rect x="610" y="195" width="250" height="42" fill="#fff" stroke="#374151" />
<text x="735" y="220" text-anchor="middle">Passive Monitoring (never inline)</text>
<rect x="20" y="270" width="860" height="90" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="290" font-weight="bold">Basic Control Plane: FAIL-OPERATIONAL or safe hold (local autonomy, redundancy)</text>
<rect x="50" y="305" width="250" height="42" fill="#fff" stroke="#374151" />
<text x="175" y="330" text-anchor="middle">Redundant Controllers</text>
<rect x="330" y="305" width="250" height="42" fill="#fff" stroke="#374151" />
<text x="455" y="330" text-anchor="middle">Local Loop Control</text>
<rect x="610" y="305" width="250" height="42" fill="#fff" stroke="#374151" />
<text x="735" y="330" text-anchor="middle">Manual Operating Modes</text>
<rect x="20" y="380" width="860" height="105" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="30" y="400" font-weight="bold">Protective Action Plane: FAIL-SAFE (de-energize to trip; no dependency on security services)</text>
<rect x="50" y="415" width="180" height="55" fill="#fff" stroke="#374151" />
<text x="140" y="438" text-anchor="middle">Hardwired Trip</text>
<text x="140" y="456" text-anchor="middle" font-size="11">Loss of signal = trip</text>
<rect x="260" y="415" width="180" height="55" fill="#fff" stroke="#374151" />
<text x="350" y="438" text-anchor="middle">Spring-Return Valve</text>
<text x="350" y="456" text-anchor="middle" font-size="11">Loss of air = safe position</text>
<rect x="470" y="415" width="180" height="55" fill="#fff" stroke="#374151" />
<text x="560" y="438" text-anchor="middle">Mechanical Relief</text>
<text x="560" y="456" text-anchor="middle" font-size="11">Passive, no power needed</text>
<rect x="680" y="415" width="180" height="55" fill="#fff" stroke="#374151" />
<text x="770" y="438" text-anchor="middle">Safe Torque Off</text>
<text x="770" y="456" text-anchor="middle" font-size="11">Energy removed on fault</text>
</svg>

### Applying the Concepts Across OT Layers

#### Physical and Mechanical Layer

- Choose actuator failure positions from the process safe state (air-to-open versus air-to-close).
- Use passive relief and mechanical stops that need no power or logic.
- Ensure brakes, clutches, and isolation devices default to the safe condition.
- For access control to hazardous or critical areas, distinguish life-safety egress (fail-safe, unlock on power loss) from asset protection (fail-secure with mechanical key override) and comply with applicable fire and building codes and local authority requirements, which vary by jurisdiction and occupancy.

#### Controller and Safety Logic Layer

- Configure output behavior on fault (hold last state versus drive to safe value) deliberately per output. Many controllers support configurable fail-state behavior for I/O and communication loss; defaults may not be appropriate.
- Define communication-timeout actions for remote I/O and networked safety messages (for example, safety-layer watchdog timeouts driving outputs to the safe state).
- Use watchdogs and diagnostic self-tests so that a hung or corrupted program drives outputs safe.
- Behavior varies by vendor, model, and firmware; confirm configuration options against product documentation.

Conceptual controller fault-handling configuration:

```yaml
# Conceptual output fail-state configuration (illustrative; syntax varies by vendor)
outputs:
  feed_valve_solenoid:
    on_controller_fault: de_energize        # spring-return closes: safe state
    on_comm_loss_timeout_ms: 500
    on_comm_loss_action: de_energize
  cooling_water_valve:
    on_controller_fault: hold_or_open       # process requires flow; safe state = open
    on_comm_loss_action: drive_to_safe_open
  agitator_motor_contactor:
    on_controller_fault: de_energize
    on_comm_loss_action: de_energize
watchdog:
  timeout_ms: 200
  action: outputs_to_safe_state
```

#### Network and Security Layer

- **Management and remote access planes:** Fail-closed (deny) on policy engine, identity, or vault failure, with a documented, physically controlled break-glass path.
- **Real-time control traffic:** Avoid inline devices that could drop control messages on failure. Prefer passive taps for monitoring and hardware fail-to-wire or bypass mode on any inline device that must exist, understanding that a bypass state temporarily removes enforcement and must be alarmed and compensated.
- **Inline industrial firewalls and IPS:** Decide explicitly between fail-open (bypass) and fail-closed on device failure. Fail-open preserves control communication but drops enforcement; fail-closed preserves enforcement but risks process disruption. The choice depends on the zone's consequence and available redundancy, and high-availability pairs reduce the need to choose.
- **Unidirectional gateways:** Inherently fail-secure for inbound traffic because the return path is physically absent.

#### Identity, Certificates, and Cryptographic Layer

- Plan certificate lifetimes and renewal so that expiry does not cause unplanned process-affecting outages. Expiry handling is a fail-secure versus fail-operational decision that must be explicit.
- For disconnected environments, revocation checking (OCSP/CRL) may be unreachable; define behavior (soft-fail versus hard-fail) per function, recognizing that hard-fail can cause outages and soft-fail weakens assurance.
- Store keys in protected hardware, and design secure boot to fail secure while providing a verified recovery path to avoid bricking field devices.

#### Human and Procedural Layer

- Provide documented emergency procedures for operating without networked systems.
- Control bypasses: every bypass or override is a deliberate, logged, time-limited departure from fail-safe design, authorized by a second person.
- Train operators to recognize fail-safe trips as protective actions and to investigate rather than reflexively reset or bypass.

### Worked Example: Remote Dosing Skid

**Scenario:** A water treatment dosing skid uses a PLC-controlled chemical pump, with remote monitoring and vendor maintenance access. Analyze the failure behavior across planes.

| Event | Design Response | Type |
| --- | --- | --- |
| Loss of plant power | Pump contactor de-energizes; spring-return isolation valve on the chemical line closes | Fail-safe |
| PLC crash or watchdog timeout | Outputs drive to de-energized state; hardwired flow interlock independent of PLC also stops pump | Fail-safe |
| Loss of process water flow | Hardwired flow switch drops out pump control circuit (dosing without dilution is hazardous) | Fail-safe (DTT) |
| Loss of communications to SCADA | PLC continues local loop at last valid, bounded setpoint, alarms locally | Fail-operational / safe hold |
| Identity provider or PAM outage | Remote vendor sessions denied; plant continues local operation | Fail-secure (remote plane only) |
| Firmware image fails signature check | Update refused; current verified image retained | Fail-secure |
| Boundary firewall failure | HA pair takes over; if both fail, remote and enterprise conduits are blocked; local control unaffected | Fail-closed at boundary, control unaffected |
| Certificate expiry on telemetry link | Telemetry stops; local control and safety unaffected; alert raised for renewal | Fail-secure with monitored impact |

**Analysis (conceptual):** The protective actions rely on hardwired, de-energize-to-trip behavior with no dependency on identity, network, or certificates. The security services fail closed only on the remote, management, and telemetry planes, where denial does not create a hazard. This separation is what reconciles the two failure philosophies.

### Testing and Verification

Failure behavior must be demonstrated, not assumed.

| Test Type | Purpose | Example |
| --- | --- | --- |
| Fault injection | Confirm safe response to component and signal faults | Open a sensor loop, short a line, remove control power, drop air supply |
| Power-loss testing | Verify outputs and actuators reach the safe state | Interrupt controller and field power in controlled tests |
| Communication-loss testing | Verify timeouts and fail-state actions | Disconnect network, silence remote I/O, kill safety-layer messages |
| Security-service outage testing | Verify that IdP, PAM, certificate, and policy failures do not affect protective functions | Take identity provider and firewall management offline during a simulated demand |
| Boot and recovery testing | Verify secure boot fail behavior and recovery path | Load an invalid image; confirm the device retains a known-good image or enters a defined recovery state |
| Proof testing | Detect dangerous undetected failures over time | Periodic full-function tests of trips, relief devices, and final elements |
| Bypass and override audit | Verify bypasses are logged, time-limited, and reviewed | Review bypass records and alarm behavior |
| Tabletop and operational exercises | Validate human procedures for degraded and manual operation | Run a manual-operation drill with networked systems unavailable |

Testing should be performed in test or simulation environments or during controlled outages under management of change, since injecting faults on a live process can itself be hazardous.

### Monitoring and Detection Considerations

Fail-safe and fail-secure events are also security signals:

- **Unexpected safe-state trips** may indicate a fault, a spurious condition, or an attack (for example, an adversary attempting to cause denial of service through repeated trips).
- **Bypass activation** and **key-switch mode changes** should generate alarms and audit records.
- **Fail-open or bypass state on inline security devices** should raise high-priority alerts.
- **Watchdog resets and controller faults** warrant investigation and correlation with network and identity events.

Example detection logic (conceptual):

```text
RULE repeated_safety_trip
  WHEN  count(sis_trip_event, same_function) >= 3 WITHIN 24h
  THEN  ALERT severity=high  NOTIFY=[operations, safety_engineer, ot_security]
        NOTE "Assess process cause and possible cyber-induced nuisance trips"

RULE safety_bypass_active
  WHEN  bypass_state = ACTIVE AND duration > approved_window
  THEN  ALERT severity=critical

RULE inline_security_device_bypass
  WHEN  device.mode IN (fail_open, bypass)
  THEN  ALERT severity=critical  ACTION=compensating_monitoring_enabled
```

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Corrective Practice |
| --- | --- | --- |
| Assuming "closed" is always safe | Blocks cooling or relief flow; causes hazard | Determine the safe state per function from hazard analysis |
| Placing a fail-closed security device in the protective path | Security fault blocks a required trip or command | Keep enforcement at boundaries; use passive monitoring; independent protective path |
| Failing open by default on security infrastructure to "keep the plant running" | Silent loss of enforcement | Use HA pairs, alarmed bypass, and compensating controls |
| Undefined behavior on communication or controller loss | Outputs hold dangerous values | Configure explicit fail-states and watchdogs per output |
| Energize-to-trip without line supervision | Silent failure of protection | Supervised circuits or de-energize-to-trip design |
| Confusing life-safety egress with asset security | Locked exits during emergencies or unlocked secure areas | Apply code-compliant fail-safe egress with alternative security measures |
| Certificate or license expiry causing outages | Unplanned loss of function | Lifecycle management, renewal alerts, defined expiry behavior |
| Nuisance trips driving operators to bypass | Loss of protection | Root-cause analysis, tuning, formal bypass control |
| Secure boot with no recovery path | Bricked field devices | Verified recovery image and documented restoration procedure |
| No break-glass procedure | Operations blocked during security-service outage, or informal workarounds | Documented, audited emergency access with physical control |
| Never testing failure modes | Untested assumptions fail at the worst time | Scheduled fault-injection and proof tests |
| Treating fail-secure as the goal in safety loops | Delays or blocks protective action | Prioritize safety and independence for the trip path |

### Standards and Framework Alignment

- **IEC 61508 and IEC 61511:** Functional safety lifecycle, safe state definition, de-energize-to-trip guidance, diagnostic coverage, and proof testing for safety instrumented systems.
- **IEC 62061 and ISO 13849:** Machinery safety functions, including safe torque off and fail-safe behavior for safety-related control systems.
- **ISA/IEC 62443 series:** Foundational requirement FR 7 (resource availability) and FR 3 (system integrity) underpin fail-secure and resilience design; the standard also requires defined behavior under fault conditions for components (for example, failing to a defined state).
- **ISA-TR84.00.09:** Cybersecurity considerations across the safety lifecycle, including how security failure modes interact with safety functions.
- **NIST SP 800-82 Rev. 3:** OT security guidance discussing availability priorities, fail-safe considerations, and security control placement.
- **NIST SP 800-160 Vol. 2 and Cyber-Informed Engineering (INL/DOE):** Cyber-resilient system design and engineered controls that hold when digital layers fail.
- **NFPA 101 (Life Safety Code), NFPA 72, and local building and fire codes:** Egress and door-locking requirements relevant to fail-safe versus fail-secure physical access design; applicability varies by jurisdiction.
- **NERC CIP (where applicable):** Requirements affecting security control availability and failure handling for bulk electric system assets.

Specific clause numbers, requirement text, and applicability differ across revisions and jurisdictions; consult current official editions for design, compliance, and certification work.

### Implementation Checklist

1. Inventory functions and classify each by plane: protective action, basic control, supervisory, engineering, remote access, or data export.
2. Define the safe state for each function using hazard analysis (HAZOP, LOPA) and document it in the safety requirements specification.
3. Select actuator failure positions and de-energize-to-trip architectures so loss of power, signal, or air yields the safe state; use supervised circuits where energize-to-trip is unavoidable.
4. Keep security enforcement out of the protective action path; place it at conduits and management planes, and use passive monitoring for timing-critical traffic.
5. For each security control, decide and document fail-open versus fail-closed behavior based on the consequence of each direction, with high-availability designs to avoid forced trade-offs.
6. Configure explicit fail-state, timeout, and watchdog behavior for controllers, remote I/O, and networked safety messages.
7. Design secure boot, signed updates, and certificate handling to fail secure while preserving recovery paths and planned renewal to avoid unplanned outages.
8. Provide independent engineered protection (mechanical relief, hardwired trips) for high-consequence scenarios so consequences are bounded even if a fail-open security failure occurs.
9. Establish break-glass procedures with physical controls, offline credentials, and mandatory post-use review.
10. Implement bypass and override management: formal authorization, time limits, alarms, and logging.
11. Reconcile physical access design with life-safety codes (fail-safe egress) and asset protection needs (fail-secure with mechanical override).
12. Verify through fault injection, power and communication loss tests, security-service outage tests, and periodic proof tests; record results.
13. Instrument monitoring for trips, bypasses, watchdog resets, and inline-device bypass states; integrate with incident response.
14. Route changes through management of change with joint safety and cybersecurity review; document residual risk and revisit after incidents and modifications.

### Conclusion

Fail-safe and fail-secure express two legitimate but sometimes opposing responses to failure: protect people and the process, or protect the asset and the perimeter. In industrial systems the right answer is not a global preference but a function-by-function decision grounded in a defined safe state and an analysis of what happens when each failure direction is wrong. The practical resolution is architectural separation: implement fail-safe, de-energize-to-trip, hardwired and passive engineered protection in the protective action path with no dependence on security infrastructure, while applying fail-secure, deny-on-fault behavior to remote access, engineering, update, and management planes where denial does not create a hazard. Supporting practices (explicit fail-state configuration, high-availability design, break-glass procedures, bypass control, planned certificate and key lifecycles, and rigorous fault-injection and proof testing) ensure the intended failure behavior is demonstrated rather than assumed, keeping safety and security mutually reinforcing.

**Related Topics**

- Safe state definition, HAZOP, and Layer of Protection Analysis (LOPA)
- De-energize-to-trip and energize-to-trip design in safety instrumented systems
- Safety Integrity Level (SIL) verification, diagnostic coverage, and proof testing
- High-availability and redundancy architectures (1oo2, 2oo3, fail-operational designs)
- Break-glass and emergency access procedures for OT
- Bypass, override, and forced-value management
- Secure boot, signed updates, and recovery mechanisms for embedded devices
- Certificate lifecycle management and revocation strategies in disconnected OT environments
- Inline security device bypass modes (fail-to-wire) and placement decisions
- Physical access control design: life-safety egress versus asset protection