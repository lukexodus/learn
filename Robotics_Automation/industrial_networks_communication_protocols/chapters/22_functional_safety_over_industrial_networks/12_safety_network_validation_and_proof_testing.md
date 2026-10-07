## Safety Network Validation and Proof Testing


### Overview

A safety function that runs over an industrial network is only as trustworthy as the evidence behind it. Two related activities provide that evidence over the life of the machine or plant:

- **Validation** confirms, before the system is released for use, that the implemented safety functions actually deliver what the safety requirements specification demands. This covers the right behavior, the right timing, the right fault reactions, and the right configuration.
- **Proof testing** (periodic functional testing) is repeated throughout the operating life. It reveals dangerous failures that internal diagnostics cannot detect, and so restores the system to its "as good as new" integrity as closely as possible.

In a networked system, both activities include the **black channel**, the communication path that is treated as untrusted. The safety layers in the endpoints (safety controller, remote safety I/O, safe drives) detect corruption, loss, repetition, insertion, delay, and masquerade. Validation must show that this layer is correctly configured and reacts as intended. Proof testing must cover the parts of the chain that the cyclic communication supervision never exercises.

**Key Points**

- Validation answers "did we build the right system?" and is performed by test and by analysis against the safety requirements. Verification answers "did we build the system right?" at each design step.
- Network-specific validation covers device identity and addressing, configuration signatures, watchdog and timing behavior, fault injection (cable break, node power cycle, delayed frames), restart behavior, and the effect of standard traffic and topology changes.
- Measurement supports, but never replaces, the analytical worst-case timing bound.
- Proof testing targets **dangerous undetected failures** (DU failures). It is defined by a procedure, an interval, a test coverage figure, and a plan for protecting people while the test runs.
- Any change to the validated configuration (firmware, parameters, cycle time, topology, device replacement) requires an impact analysis and a re-validation scope proportional to the change.
- Functional safety validation does not address cybersecurity. Security is a separate discipline (for example IEC 62443), although uncontrolled network changes affect both.

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Black channel | A communication approach in which cables, switches, standard controllers, and gateways are assumed to have no safety properties. All safety checks run in the safety layer inside each endpoint. |
| Safe state | A state in which no hazard arises, normally outputs de-energized or torque removed. Safety devices fall back to it on a demand or on any detected fault. |
| Watchdog | A timer that forces the safe state if a valid safety message does not arrive within the configured time. It bounds the detection time for lost or delayed messages. |
| Safety function response time (SFRT) | The worst-case time from a demand (for example a beam interruption) to the safe state at the final element, including the effect of communication faults. |
| Dangerous undetected failure | A failure that prevents the safety function from acting and is not found by online diagnostics. Its rate is $\lambda_{DU}$. |
| Diagnostic coverage (DC) | The fraction of dangerous failures that internal diagnostics detect. |
| PFD / PFH | Probability of dangerous failure on demand (low-demand mode), and per hour (high-demand or continuous mode). |
| Systematic failure | A failure caused by a flaw in specification, design, configuration, or procedure. It is addressed by process and validation, not by statistics. |
| Random hardware failure | A failure caused by physical degradation. It is addressed by architecture, diagnostics, and proof testing. |
| Safety project signature | A checksum or identifier of the verified safety program and parameters, used to confirm that the running configuration is the validated one. |

### Standards and Reference Documents

| Document | Relevance |
| --- | --- |
| IEC 61508 (parts 1–3, 6) | Overall safety lifecycle, verification and validation requirements, proof test requirements, and PFD/PFH calculation models |
| ISO 13849-2 | Validation of machinery safety control systems: analysis, testing, fault lists, fault exclusions |
| IEC 62061 | Machinery functional safety, with verification and validation planning requirements |
| IEC 61784-3 and profile parts | Safety communication profiles, communication error model, and conditions for use |
| IEC 61511 | Process-sector safety instrumented systems, including proof test and functional safety assessment requirements |
| ISO 13849-1 | Categories, diagnostic coverage, mission time, and test rate requirements for machinery |
| IEC 61800-5-2 | Safety functions of adjustable-speed drives, relevant to testing STO, SS1, and similar functions |
| ISO 13855 | Safety distance, which depends on the validated response time |
| IEC 62443 | Industrial cybersecurity, a separate discipline from functional safety |

Clause numbers, wording, and constants vary by edition. Verify them against the editions in force for the project.

### Validation, Verification, and Proof Testing Compared

| Aspect | Verification | Validation | Proof testing |
| --- | --- | --- | --- |
| Question | Does each step meet its own specification? | Does the finished system meet the safety requirements? | Is the system still capable of performing the safety function? |
| When | During design and implementation | Before release, and after relevant changes | Periodically during operation |
| Targets | Documents, code, parameters, design reviews | Safety functions, in the real or representative system | Failure modes not revealed by online diagnostics |
| Main methods | Reviews, static analysis, simulation, unit tests | Functional tests, fault injection, timing measurement, analysis | Scripted functional tests, inspection, parameter and signature checks |
| Principal failure type addressed | Systematic | Systematic, and some random | Random (undetected dangerous) |

### Validation Lifecycle

```mermaid
flowchart TD
    A["Safety requirements specification: functions, SIL or PL, safe states, response times"] --> B["System architecture and device selection"]
    B --> C["Detailed design: addresses, parameters, logic, network plan"]
    C --> D["Implementation: configuration, programming, wiring"]
    D --> E["Verification: review, signature check, simulation"]
    E --> F["Factory acceptance test"]
    F --> G["Site acceptance and commissioning tests"]
    G --> H["Validation report and release"]
    H --> I["Operation with proof tests and change control"]
    I --> J{"Change or failure?"}
    J -- "Yes" --> K["Impact analysis and re-validation"]
    K --> I
    J -- "No" --> I
    A -. "Validation compares results with" .-> H
```

Validation closes the loop with the safety requirements specification. Every validation result must trace back to a specified safety function.

### Validation Planning

A validation plan is written before testing begins. It prevents ad hoc testing and makes the result auditable.

**Plan Contents**

| Element | Description |
| --- | --- |
| Scope | Safety functions, devices, networks, firmware versions, and project signatures under validation |
| Requirements baseline | Document and version of the safety requirements specification |
| Test strategy | Which requirements are validated by test, and which by analysis, inspection, or review |
| Test cases | Preconditions, steps, expected results, acceptance criteria, and fault injection method |
| Environment | Real machine, test bench, or simulation. State the limits of each. |
| Roles and independence | Who designs, who tests, and who approves. The level of independence required increases with the required integrity. |
| Tools | Instruments, network analyzers, fault injectors, and their calibration status |
| Pass/fail and deviation handling | How failures are recorded, corrected, and re-tested |

**Traceability Matrix (Example)**

| Requirement | Description | Validation method | Test case | Result |
| --- | --- | --- | --- | --- |
| SF-01 | Emergency stop removes drive torque within the response time limit | Test and measurement | TC-01, TC-20 | Pass |
| SF-02 | Opening the guard door with the axis moving triggers a safe stop | Test | TC-02 | Pass |
| SF-03 | Loss of any safety connection forces the associated outputs to the safe state | Fault injection | TC-10 to TC-14 | Pass |
| SF-04 | Restart after a demand requires deliberate acknowledgment | Test | TC-30 | Pass |
| SF-05 | Replacement of a safe I/O module requires identity verification and re-validation of affected functions | Procedure review and test | TC-40 | Pass |

### Network-Specific Validation Activities

#### 1. Static Verification of Identity and Configuration

Before functional tests, confirm that what is installed is what was designed.

| Check | What is confirmed |
| --- | --- |
| Device inventory | Each safety device is present, with the documented type, hardware revision, and firmware version, covered by its certificate's conditions of use |
| Addresses | Each device's locally configured safety address matches the project, and all addresses are unique across every device that could share the network |
| Connection identifiers | Each safety connection has the documented identifier and, where the protocol uses one, the documented domain or connection number |
| Parameter sets | Safe input modes (equivalent, antivalent), discrepancy times, filter times, test pulse settings, output group behavior, and fault reaction scope match the design |
| Project signature | The checksum or signature of the safety program and parameters equals the value recorded at release |
| Network plan | Topology, switch configuration, and traffic priorities match the documented design |
| Wiring and labeling | Field wiring and device labels match the documentation |

#### 2. Functional Tests of Every Safety Function

Each safety function is exercised end to end from the real sensor to the real final element.

- Trigger each sensor in its real way (open each guard, press each emergency stop, interrupt each beam with a test object).
- Confirm that the expected outputs reach the safe state and that no unrelated output changes.
- Confirm the correct stop behavior (for example STO versus a controlled stop followed by STO) and the associated hazard removal.
- Test **all channels** of dual-channel inputs separately where the design allows it, so that a channel miswire is found.
- Confirm that the status and diagnostic information reaches the standard control system or HMI.

#### 3. Fault Injection

Fault injection shows that the safety layer behaves as claimed when the black channel misbehaves. The goal is to confirm the safe-state reaction, the diagnostic indication, and the restart behavior.

| Injected fault | Typical method | Expected behavior |
| --- | --- | --- |
| Cable break or connector removed | Unplug a network cable between controller and remote node | The connection watchdog expires. Outputs of the affected node go to the safe state and its inputs present the safe value to the logic. |
| Remote node power loss | Switch off the node's supply | Same as above. After power returns, the node starts in a safe state and must complete connection setup. |
| Controller stop or mode change | Put the controller into stop or program mode | Remote safety outputs go to the safe state. |
| Delayed or blocked frames | Insert a delaying element, or block traffic with a network test device in a lab or controlled setup | The watchdog expires and the safe state is reached within the bound. |
| Corrupted frames | Inject bit errors with a network impairment tool in a controlled setup [feasible only where the test equipment allows it] | Frames are rejected, and the connection resets if invalid data persists. |
| Duplicate or wrong address | Configure two identical devices with the same safety address, or attach a device with a different address | The connection is refused or reset, and a diagnostic code indicates an address or identity error. |
| Wrong project or parameters | Load a different parameter set or an unverified project | The device does not enter the data exchange state, or the validation check fails. |
| Stuck sensor channel | Short a channel to supply or ground, or bridge the two channels | The input module detects the fault (cross-circuit, discrepancy), and the input is presented as safe. |
| Stuck output or welded contactor | Simulate a feedback loop fault | The module detects the missing or inconsistent feedback and goes to the safe state. |
| Standard network overload | Generate maximum non-safety traffic | No safety connection is lost unintentionally, or the watchdog still reacts safely if it is. |

Faults that could damage equipment or hurt people must be injected with appropriate precautions, using a safe test setup.

#### 4. Timing Validation

Timing validation confirms two statements: the **analytical** worst-case bound meets the requirement, and the **measured** values are consistent with that bound. The method is described in the next section.

#### 5. Restart and Acknowledgment Behavior

Confirm that:

- After a protective demand has been cleared, the machine does not restart automatically.
- A restart or reset requires a deliberate action at a location with a view of the hazard zone.
- A stuck or bridged reset input does not enable the function.
- After a detected module fault has been repaired, the module is returned to service only after the required acknowledgment.
- A controlled power-up in any order of devices does not enable outputs before all required safety connections are valid.

#### 6. Redundancy, Gateways, and Cross-Network Paths

- If the network uses ring or media redundancy, test the switchover and confirm that safety connections either survive within their watchdog or fail safe.
- For safe gateways or routers, confirm the end-to-end function across both networks. Where the safety layer is terminated and regenerated in the gateway, that gateway is part of the safety function and is tested as such.
- For links between two safety controllers, test the loss of the link and confirm that the receiving side takes its safe values.

#### 7. Diagnostics and Alarm Handling

Confirm that operators and maintenance staff receive a clear, actionable indication for each category of detected fault (connection lost, address mismatch, parameter error, input discrepancy, output feedback error). A fault that is detected but not reported leaves the machine stopped without an explanation and tempts workarounds.

### Timing Validation in Detail

The response time of a networked safety function is a worst-case sum. In its common form:

$$T_{SFRT} = t_{S} + t_{IN} + t_{C,in} + t_{L} + t_{C,out} + t_{OUT}$$

where $t_S$ is the sensor response, $t_{IN}$ the input module delay, $t_{C,in}$ and $t_{C,out}$ the communication terms (bounded by the watchdog in the fault case), $t_L$ the safety logic term (commonly bounded by two safety task cycles), and $t_{OUT}$ the output stage and final element delay. The hazard's mechanical stopping time $t_{stop}$ is added when a safety distance is calculated:

$$T_{total} = T_{SFRT} + t_{stop}$$

**Measurement Procedure**

1. Connect an oscilloscope or logic analyzer to the sensor's output and to the final element's input (or the drive's STO feedback).
2. Trigger the demand repeatedly, at many different phases relative to the network and task cycles.
3. Record the time from the demand to the safe state for each trial.
4. Compare the maximum with the analytical bound and the requirement.
5. Repeat the test under maximum standard network load and in the fault case (for example with a cable removed at the moment of the demand).

A finite number of measurements cannot prove the worst case, because the worst alignment may not occur during the test. Acceptance therefore requires that the analytical bound meets the requirement and that the measured maximum does not exceed the analytical bound. If a measurement exceeds the bound, the analytical model is wrong and must be corrected.

**Example**

The following Python sketch (Python 3.8 or later) evaluates a set of measured response times against an analytical bound and a requirement.

```python
measured_ms = [31.2, 33.8, 30.5, 36.1, 34.4, 32.9, 38.0, 35.2, 31.7, 37.4]
analytical_bound_ms = 45.0   # fault-case SFRT from the time budget
requirement_ms = 60.0        # from the safety requirements specification

n = len(measured_ms)
mean = sum(measured_ms) / n
worst = max(measured_ms)

consistent = worst <= analytical_bound_ms
meets_req = analytical_bound_ms <= requirement_ms
margin_pct = (requirement_ms - analytical_bound_ms) / requirement_ms * 100.0

print(f"n={n}, mean={mean:.2f} ms, max={worst:.2f} ms")
print(f"Analytical bound {analytical_bound_ms:.1f} ms, requirement {requirement_ms:.1f} ms")
print(f"Measured max <= analytical bound: {'PASS' if consistent else 'FAIL'}")
print(f"Analytical bound <= requirement: {'PASS' if meets_req else 'FAIL'}")
print(f"Margin to requirement: {margin_pct:.1f} %")
```

**Output**

```plaintext
n=10, mean=34.12 ms, max=38.00 ms
Analytical bound 45.0 ms, requirement 60.0 ms
Measured max <= analytical bound: PASS
Analytical bound <= requirement: PASS
Margin to requirement: 25.0 %
```

### Validation by Analysis

Not every property can be shown by test. Analysis complements testing for:

- **Architectural claims:** category, diagnostic coverage, MTTF$_d$, and common cause failure measures (for ISO 13849-1), or hardware fault tolerance and safe failure fraction (for IEC 61508 and IEC 62061), taken from certificates and safety manuals.
- **Fault exclusions:** an assumption that a fault cannot occur (for example mechanical failure of a properly designed and mounted component) must be justified and documented. The conditions that make the exclusion valid must be maintained during operation.
- **Residual error probability of the communication:** taken from the protocol certification and the number of safety connections, within the protocol's conditions of use.
- **Software:** review of the safety logic against the specification, using certified function blocks, and checking that the safe and standard data domains are properly separated.

Fault lists in ISO 13849-2 guide which faults of which components must be considered and which can be excluded. Verify the list against the edition in force.

### Documentation of the Validation

A validation report should contain:

- The identity and versions of everything validated: devices, firmware, safety project signature, network configuration, and documents.
- The validation plan, the test cases, and the as-run results (including raw measurements and instrument identification).
- Deviations, their corrections, and the re-tests.
- The conclusion for each safety function, with the approvals and dates.
- The proof test plan handed to operations, and the list of conditions that, if changed, trigger re-validation.

**Example: Configuration Baseline Table**

| Item | Recorded value |
| --- | --- |
| Safety controller firmware | Version recorded from the device |
| Safety project signature | Value displayed after compilation and confirmed after download |
| Remote node firmware | One entry per node |
| Safety connection watchdog times | One entry per connection |
| Network cycle time | As configured |
| Date and signatories | Validation lead and independent reviewer |

### Change Management and Re-validation

The validation holds only for the validated configuration. Every change needs an **impact analysis** that identifies which safety functions are affected, followed by a re-validation scope that matches.

| Change | Typical re-validation scope |
| --- | --- |
| Edit to safety logic | Re-verify the changed logic, regression-test all functions that share the logic or its signals, confirm the new project signature |
| Parameter change on a safe input or output | Re-test the affected function and its fault reactions |
| Watchdog or cycle time change | Recalculate the response time budget, re-measure the affected functions, and re-test the fault reaction |
| Device replacement | Verify identity, address, firmware, and parameters. Re-test the functions that use the device. |
| Firmware update on a safety device | Check the certificate's conditions of use for the new version, re-validate as recommended by the manufacturer and the impact analysis |
| Network topology change (added switch, new segment, gateway) | Re-evaluate the timing budget, re-measure timing, and test the fault reactions that depend on the path |
| Added standard devices or traffic | Check the network load and jitter assumptions behind the watchdog sizing |
| Change in the hazard or the machine's stopping behavior | Recalculate the response time and safety distance, and re-test |

Changes made in the standard control system can affect safety functions indirectly (for example by changing network load or cycle time), so the impact analysis must include them.

### Proof Testing

#### Why Proof Testing Is Needed

Online diagnostics and the cyclic safety communication detect many failures quickly. The communication layer itself is continuously exercised: each valid message confirms the path, and a lost or corrupted message triggers the safe state. Some failures remain hidden because the affected function is rarely or never used in normal operation:

- A contactor or relay contact that welds closed, but is never commanded to open until a demand occurs.
- An emergency stop button whose contacts have degraded or whose mechanical link has failed.
- A door switch or guard locking device that is not triggered between demands.
- A drive's STO channel path that is used only on a demand.
- A sensor whose detection capability has degraded (for example a contaminated or misaligned optical sensor).
- Output diagnostics with limited coverage for certain failure modes of the load or the wiring.

Without a periodic functional test these **dangerous undetected failures** accumulate, and the system's real integrity falls below the figure assumed in the design.

#### What a Proof Test Covers

The manufacturer's safety manual defines the proof test procedure, the interval, and the failure modes covered. The integrator adds the test of the complete function in the application.

| Element | Typical proof test content |
| --- | --- |
| Emergency stop devices | Operate each device and verify the safe state. Check mechanical condition. |
| Guard door switches and locking devices | Open each guard and check detection. Check that locking cannot be defeated by misalignment or a bypass. |
| Light curtains and scanners | Check detection capability with the test object at defined positions, and confirm outputs respond |
| Safe input modules | Trigger each channel, and verify discrepancy detection where the manual describes a test method |
| Safe output modules and contactors | Command the output off, confirm the load stops, and verify that feedback contacts show the correct state |
| Safe drives | Test STO, and the other used safe functions, from the network command through to the absence of torque |
| Safety connections | Remove a cable or power down a node, confirm the safe-state reaction, and the diagnostic message |
| Configuration | Compare the running project signature, firmware versions, and parameters with the validated baseline |
| Wiring and mechanics | Inspect connectors, cables, shields, mounting, and signs of damage, wear, or tampering |
| Response time | Spot-check the response time of selected functions against the recorded values |
| Stopping time | Re-measure where wear affects it (for example brakes) |

#### Proof Test Interval and Integrity

For low-demand mode, with a single channel and a perfect proof test, the average probability of failure on demand is approximated by:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_1}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_1$ the proof test interval.

Real proof tests do not detect every failure. With a proof test coverage $PTC$ (the fraction of dangerous undetected failures that the test reveals) and a lifetime or mission time $LT$ after which the device is replaced or fully tested, a common simplified model is:

$$PFD_{avg} \approx \lambda_{DU}\left[PTC\cdot\frac{T_1}{2} + (1-PTC)\cdot\frac{LT}{2}\right]$$

For a simple redundant 1oo2 arrangement, a simplified approximation including a common cause fraction $\beta$ is:

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU} T_1)^2}{3} + \beta\,\lambda_{DU}\frac{T_1}{2}$$

These are simplified models that ignore detected failures, repair times, and other effects. IEC 61508-6 gives the full models, and manufacturers provide figures for their products.

In high-demand and continuous mode, which is typical of machinery, integrity is expressed as PFH, and for a single-channel function PFH is dominated by $\lambda_{DU}$. In ISO 13849-1, integrity calculations assume a mission time (commonly 20 years), after which components are replaced, and Category 2 architectures require a test rate much higher than the demand rate (commonly stated as at least 100 times). Periodic testing of machinery safety functions is also driven by the manufacturers' instructions and by the safety requirements, so the interval should always be taken from those documents [verify per product and per standard edition].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="sans-serif" font-size="13">
<title>PFD Growth Between Proof Tests (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-weight="bold" font-size="15">PFD Growth Between Proof Tests (svg_diagram)</text>
<line x1="60" y1="260" x2="770" y2="260" stroke="#333" stroke-width="2" />
<line x1="60" y1="50" x2="60" y2="260" stroke="#333" stroke-width="2" />
<text x="20" y="160" text-anchor="middle" transform="rotate(-90 20 160)">PFD (instantaneous)</text>
<text x="770" y="282" text-anchor="end">time</text>
<line x1="235" y1="255" x2="235" y2="265" stroke="#333" stroke-width="2" />
<line x1="410" y1="255" x2="410" y2="265" stroke="#333" stroke-width="2" />
<line x1="585" y1="255" x2="585" y2="265" stroke="#333" stroke-width="2" />
<text x="235" y="282" text-anchor="middle">proof test</text>
<text x="410" y="282" text-anchor="middle">proof test</text>
<text x="585" y="282" text-anchor="middle">proof test</text>
<polyline points="60,260 235,120 235,260 410,120 410,260 585,120 585,260 760,120" fill="none" stroke="#2e7d32" stroke-width="2.5" stroke-dasharray="6,4" />
<polyline points="60,260 235,120 235,245 410,105 410,230 585,90 585,215 760,75" fill="none" stroke="#b71c1c" stroke-width="2.5" />
<line x1="60" y1="190" x2="760" y2="190" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="765" y="194" text-anchor="end" fill="#1565c0" font-size="12">PFD avg (perfect test)</text>
<rect x="80" y="55" width="12" height="12" fill="#2e7d32" />
<text x="98" y="66">Perfect proof test (full reset to zero)</text>
<rect x="80" y="75" width="12" height="12" fill="#b71c1c" />
<text x="98" y="86">Imperfect proof test (residual undetected failures accumulate)</text>
<text x="400" y="315" text-anchor="middle" font-size="12">Undetected failures not found by the test remain, so the floor rises until replacement or a full test</text>
</svg>

**Example**

Assume a single-channel subsystem with $\lambda_{DU} = 2 \times 10^{-7}\,h^{-1}$ operated in low-demand mode.

| Case | Parameters | $PFD_{avg}$ | SIL band (low demand) |
| --- | --- | --- | --- |
| Annual perfect proof test | $T_1 = 8760\,h$ | $8.76 \times 10^{-4}$ | SIL 3 |
| Biennial perfect proof test | $T_1 = 17520\,h$ | $1.752 \times 10^{-3}$ | SIL 2 |
| Annual test with $PTC = 0.9$, $LT = 131400\,h$ (15 years) | Imperfect coverage | $2.102 \times 10^{-3}$ | SIL 2 |

The same hardware falls one band when the test interval doubles, and a test that misses 10 % of failures can cost a full band over a long lifetime.

```python
LAMBDA_DU = 2e-7  # dangerous undetected failure rate, 1/h

BANDS = [("SIL 4", 1e-5, 1e-4), ("SIL 3", 1e-4, 1e-3),
         ("SIL 2", 1e-3, 1e-2), ("SIL 1", 1e-2, 1e-1)]


def band(pfd):
    return next((n for n, lo, hi in BANDS if lo <= pfd < hi), "outside SIL 1-4")


def pfd_perfect(lam, t1):
    return lam * t1 / 2.0


def pfd_imperfect(lam, t1, ptc, lifetime):
    return lam * (ptc * t1 / 2.0 + (1.0 - ptc) * lifetime / 2.0)


cases = [
    ("Annual perfect test", pfd_perfect(LAMBDA_DU, 8760.0)),
    ("Biennial perfect test", pfd_perfect(LAMBDA_DU, 17520.0)),
    ("Annual, PTC 0.9, 15 y", pfd_imperfect(LAMBDA_DU, 8760.0, 0.9, 131400.0)),
]
for name, pfd in cases:
    print(f"{name:<24} PFDavg = {pfd:.3e}  ->  {band(pfd)}")
```

**Output**

```plaintext
Annual perfect test      PFDavg = 8.760e-04  ->  SIL 3
Biennial perfect test    PFDavg = 1.752e-03  ->  SIL 2
Annual, PTC 0.9, 15 y    PFDavg = 2.102e-03  ->  SIL 2
```

#### Proof Test Procedure

```mermaid
flowchart TD
    A["Plan the test: scope, interval, procedure, personnel, tools"] --> B["Protect people during the test: lock out the hazard or apply compensating measures"]
    B --> C["Check configuration: firmware, parameters, project signature versus baseline"]
    C --> D["Inspect wiring, mechanics, connectors, and signs of tampering"]
    D --> E["Functional test of each sensor and each final element"]
    E --> F["Fault reaction tests: connection loss, node power cycle"]
    F --> G["Spot-check response and stopping time"]
    G --> H{"All results within acceptance criteria?"}
    H -- "No" --> I["Keep function out of service, repair, and re-test"]
    I --> E
    H -- "Yes" --> J["Restore normal operation and remove any bypass or compensating measure"]
    J --> K["Record results, date, personnel, and next due date"]
```

**Procedure Practices**

- Write each test step so that a competent person who did not design the system can perform it and judge the result without guessing.
- State the **expected result and acceptance criterion** for every step (for example, "contactor feedback shows open within the documented time").
- Use the real function path, from the sensor to the final element, where practical, rather than testing parts in isolation.
- Where a function cannot be tested end to end, split it into overlapping partial tests so that no part of the chain is left untested.
- Record **as-found** results (the state before any repair) as well as as-left results. A failure found by a proof test is evidence about the real failure rate and may require investigation of the interval.

#### Protecting the Operation During the Test

A proof test temporarily reduces or removes the safety function. The procedure must specify how people remain protected: hold the hazard in a safe state, apply an alternative protective measure, or restrict access. The most important step is the last: **restoring** the system to normal. A common failure is leaving a bypass, forced signal, or disabled output in place after the test, which is a systematic fault created by the test itself. Use a checklist with a confirmation that all bypasses are removed, and a final check of the project signature.

#### Proof Test Schedule (Illustrative)

| Element | Test | Example interval | Source of interval |
| --- | --- | --- | --- |
| Emergency stop devices | Operate and verify the stop | Per the risk assessment and the manufacturer's instructions | Manufacturer, operator |
| Guard door switches and locks | Open and verify detection and locking | Per the risk assessment and the manufacturer's instructions | Manufacturer, operator |
| Light curtains | Test object check and response check | Per the manufacturer's instructions | Manufacturer |
| Contactors with feedback | Command off and check feedback | Per the manufacturer's instructions | Manufacturer |
| Safe drive STO | Test STO from the network command | Per the manufacturer's instructions | Manufacturer |
| Safety connections | Cable removal and node power cycle | Per the validation plan | Operator |
| Configuration baseline | Compare signature, firmware, parameters | Each proof test and after every change | Operator |

The intervals in a real system are fixed by the safety manuals, the integrity calculation, and the operator's risk assessment. They must not be extended without re-evaluating the calculation.

### Periodic Network Health Review

Between proof tests, the safety layer produces diagnostic information that is an early warning of degradation. Review it routinely.

| Indicator | What it can reveal |
| --- | --- |
| Counts of safety connection resets or watchdog events | Marginal cabling, connectors, EMC problems, or jitter close to the watchdog |
| CRC error or lost-frame counters in the network devices | Degrading physical links |
| Input discrepancy and cross-circuit diagnostics | Sensor wear, wiring faults, or contact degradation |
| Output feedback errors | Contactor or valve wear |
| Network load and jitter trends | Additional traffic that erodes the watchdog margin |
| Unauthorized topology or configuration changes | Uncontrolled modifications that invalidate the validation |

Treat a rising trend as a reason to investigate, even when no safe-state trip has occurred yet. Nuisance trips that are repeatedly cleared without a root-cause analysis lead to workarounds, which are one of the leading causes of safety function defeat.

### Worked Example: Packaging Line Safety Network

**Scenario:** A packaging line has an emergency stop chain, three guard doors with locking, a light curtain at the infeed, and two safe servo drives. A safety controller communicates with remote safe I/O blocks and the drives over a machine network.

**Validation Test Set (excerpt)**

| ID | Test | Expected result |
| --- | --- | --- |
| V-01 | Press each emergency stop | Both drives reach STO, the main contactors drop, the response time is within the recorded bound |
| V-02 | Open each guard door during motion | The axis stops under the configured stop function, and the door lock remains locked until standstill is confirmed |
| V-03 | Interrupt the light curtain at three positions | The infeed axis stops, no other function is affected |
| V-04 | Unplug the network cable of each remote I/O block during operation | The block's outputs go to the safe state, the controller sees its inputs as safe, and a diagnostic message identifies the node |
| V-05 | Power-cycle each remote node | The node reconnects after power-up only through the normal connection sequence and does not enable outputs until acknowledged |
| V-06 | Attach a spare module with a duplicate address | Connection refused, a diagnostic indicates the address error |
| V-07 | Run maximum standard traffic for 30 minutes | No unintended safety connection loss |
| V-08 | Load a modified, unverified parameter set to one input module | The function is not released, and the validation check fails |
| V-09 | Press and hold the reset button during a standing demand | No restart. A restart requires a fresh press and release after the demand has cleared. |

**Proof Test Set (excerpt, annual)**

| ID | Test | Acceptance |
| --- | --- | --- |
| P-01 | Compare the safety project signature and firmware versions with the baseline | Identical to the baseline |
| P-02 | Operate each emergency stop and door switch | Safe state reached, locks release only after standstill |
| P-03 | Command the main contactor off with the load running, and read the feedback | Load stops, feedback shows the open state |
| P-04 | Command STO on each drive from the network | No torque. Drive confirms the safe state. |
| P-05 | Remove one network cable at each node | Safe-state reaction and diagnostic message as validated |
| P-06 | Measure the response time of the emergency stop function | Not above the recorded validated value plus the accepted tolerance |
| P-07 | Inspect connectors, cables, labels, and enclosures | No damage, loose parts, or unauthorized changes |

**Observations**

- The validation tests the failure behavior of the **connections**, which a purely functional test of sensors and outputs would miss.
- The proof test repeats the tests that exercise rarely used elements (contactor release, STO, door locking) and checks the configuration baseline, which guards against silent, uncontrolled change.
- The response time recorded in validation becomes the reference for the later spot checks.

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Treating validation as a one-time event and not planning for change | The validated state silently drifts from the real system |
| Testing only the normal behavior and not the fault reactions | A fault reaction that was never exercised may not work |
| Relying on measurements alone for response time | A short test series can miss the worst case |
| Not recording firmware versions and project signatures | The validated state cannot be proven or restored |
| Leaving forced signals or bypasses in place after commissioning or a proof test | A disabled safety function with no visible symptom |
| Setting proof test intervals by convenience instead of the integrity calculation and the safety manual | Real integrity lower than the claimed integrity |
| Assuming the proof test is perfect ($PTC = 1$) | Overestimated integrity over the lifetime |
| Proof testing only the components, never the complete function | Missed wiring, mapping, and logic errors |
| Not repeating validation after a device replacement or parameter restore from backup | Wrong address, parameter, or firmware in service |
| Letting the standard network change without assessing the effect on timing and watchdogs | Nuisance trips, or an exceeded response time |
| Clearing recurring safety trips without a root-cause analysis | Normalization of warnings and eventual workarounds |
| Validation performed by the same person who designed the system, with no independent review | Systematic errors that the designer cannot see |

### Design Best Practices

- Write the validation plan and the proof test procedure during design, so the system is built to be testable (accessible test points, a way to force safe states, readable diagnostics).
- Derive every test from a specified safety function, and keep a traceability matrix.
- Combine analysis and test. Use analysis for the worst case and test to confirm the model and find mistakes.
- Include fault injection for every kind of connection and device in the system.
- Keep a **configuration baseline** (firmware versions, project signatures, parameters, addresses) under change control, and compare against it at every proof test.
- Calculate the proof test interval and the coverage assumption from the manufacturer's data, and review them with the operating experience.
- Train the people who run proof tests, and make restoring normal operation an explicit, checked step.
- Review diagnostic trends between proof tests, and investigate rising error counts.
- Scale the independence of the validation to the required integrity.
- Keep functional safety and cybersecurity change control aligned, so that a network change is assessed for both.

### Limitations and Assumptions

- The formulas for proof testing are simplified approximations. IEC 61508-6 and the manufacturer's data govern real calculations.
- Test coverage and proof test intervals are product-specific. Use the safety manual of each device.
- The fault injection methods listed depend on the available equipment and the safety of the test setup. Some injections are feasible only on a test bench.
- Requirements for independence, documentation, and the exact scope of validation differ by standard, edition, and the required integrity level. Verify them for the project.
- Validation shows that the system met the requirements when it was tested. It does not guarantee later behavior. Proof testing, change control, and diagnostics review maintain the evidence.
- Functional safety validation does not cover cybersecurity.

**Conclusion**

Safety network validation and proof testing keep the safety argument true from first release to end of life. Validation demonstrates, by test and analysis against a written safety requirements specification, that the configured devices, connections, timing, and fault reactions work as claimed, including when the black channel misbehaves. Proof testing periodically finds the dangerous failures that diagnostics cannot, using a procedure, an interval, and a coverage assumption that are consistent with the integrity calculation. Controlled change management and routine diagnostic review keep the validated configuration intact in between.

**Related Topics**

- Safety function response time calculation and safety distance
- Residual error rate and probabilistic evaluation of safety communication per IEC 61784-3
- Diagnostic coverage, safe failure fraction, and hardware fault tolerance calculation
- ISO 13849-2 fault lists, fault exclusions, and validation by analysis
- IEC 61508-6 PFD and PFH calculation models, including proof test coverage and common cause failures
- Functional safety management, independence of assessment, and functional safety audits
- Safety configuration management, project signatures, and device replacement procedures
- Safe motion function testing on drives: STO, SS1, SLS, and brake tests
- Industrial network diagnostics and monitoring for safety-related connections
- Industrial cybersecurity (IEC 62443) alongside functional safety