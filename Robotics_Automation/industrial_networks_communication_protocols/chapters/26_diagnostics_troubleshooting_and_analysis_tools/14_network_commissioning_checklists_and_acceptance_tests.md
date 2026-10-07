## Network Commissioning Checklists and Acceptance Tests


### Overview

Network commissioning is the structured process of proving that an installed industrial network is built as designed, configured as approved, and capable of carrying the application's traffic reliably. Acceptance testing is the formal part of that process. Predefined tests are run against predefined criteria, the evidence is recorded, and the owner signs off.

Without a disciplined commissioning process, latent faults are handed to operations. A cable with marginal crosstalk, a missing IGMP querier, a ring with no manager, or an untested failover path may work on the day of start-up and fail months later, when diagnosis is harder and downtime is expensive.

Commissioning and acceptance serve four purposes:

1. **Verification:** the installation matches the design (cabling, topology, addressing, configuration).
2. **Validation:** the network supports the application's timing, availability, and security requirements.
3. **Baselining:** a record of "normal" (counters, traffic, timing, configuration) is captured for future troubleshooting.
4. **Handover:** documentation, backups, and evidence transfer to the owner in a usable form.

This reference covers the lifecycle and governance, acceptance criteria, quantitative foundations, phase-by-phase checklists (copper, fiber, serial, switch configuration, addressing, protocols, redundancy, time, performance, security, soak, backup, handover), test templates, scripts, defect handling, and worked examples.

Standards, default values, and vendor procedures vary. Treat numeric limits in this reference as typical examples, and replace them with the values in the project specification, the applicable standard, and the vendor documentation.

### Terminology

| Term | Meaning |
| --- | --- |
| FAT (Factory Acceptance Test) | Tests at the integrator or vendor facility before shipment, usually on a staged copy of the system |
| SAT (Site Acceptance Test) | Tests on the installed system at the final location |
| SIT (Site Integration Test) | Tests of interaction between separately delivered systems or subsystems |
| Commissioning | All activities that bring the installed system into verified operation, including pre-checks, tuning, and functional tests |
| Acceptance criteria | Measurable pass/fail conditions agreed before testing |
| Test plan / specification / procedure / record | The strategy, the list of tests, the step-by-step instructions, and the signed evidence of results |
| Punch list | The tracked list of deficiencies found during testing |
| Waiver / deviation | A written, approved acceptance of a known non-conformance |
| As-built | Documentation updated to match what was actually installed |
| Baseline | A snapshot of healthy-state configuration, counters, traffic, and timing |
| Hold point / witness point | A step that cannot proceed without sign-off, or that the customer may observe |
| Soak (endurance) test | A prolonged run under realistic conditions to expose intermittent faults |
| Traceability matrix | A table linking each requirement to the test that proves it and the evidence |
| Permanent link / channel | A copper test configuration: the fixed cabling only (permanent link), or the whole path including patch cords (channel) |
| OLTS / OTDR | Optical loss test set (light source plus power meter) and optical time-domain reflectometer |
| RPI | Requested Packet Interval, the cyclic update period of an EtherNet/IP I/O connection |
| Watchdog / data hold time | The time without a valid cyclic frame after which a consumer declares a connection failed |
| IGMP snooping / querier | A switch feature limiting multicast to subscribed ports, and the device that periodically polls for group members |
| MRP / DLR / RSTP | Media Redundancy Protocol, Device Level Ring, and Rapid Spanning Tree Protocol, which are ring and loop-free redundancy mechanisms |
| PRP / HSR | Parallel Redundancy Protocol and High-availability Seamless Redundancy, which provide zero-recovery-time redundancy over two paths |

### Standards and Guidelines

The documents below are commonly referenced. Confirm the edition required by the project.

| Area | Typical references |
| --- | --- |
| Industrial premises cabling and installation | IEC 61918 (installation of communication networks in industrial premises), IEC 61784-5 series (installation profiles), ISO/IEC 11801-3 (industrial premises cabling) |
| Copper certification | TIA-568 and ISO/IEC 11801 performance classes (Category 5e, 6, 6A and Class D, E, EA), IEC 61935-1 (testing of balanced cabling), field certifier test limits |
| Fiber testing | TIA-568.3, ISO/IEC 14763-3, IEC 61280 series (including encircled flux launch conditions for multimode), IEC 61300-3-35 (end-face inspection) |
| Protocol installation and commissioning guidance | PI (PROFIBUS and PROFINET International) installation and commissioning guidelines, ODVA EtherNet/IP media planning and installation guidance, EtherCAT Technology Group installation guidelines |
| Ethernet performance testing | RFC 2544 (throughput, latency, frame loss), RFC 6349 (TCP throughput), ITU-T Y.1564 (service activation) |
| Redundancy | IEC 62439 series (MRP, PRP, HSR) |
| Cybersecurity | IEC 62443 series (zones, conduits, security levels, secure product development and system requirements) |
| Substation networks | IEC 61850 series including conformance testing guidance (IEC 61850-10) |
| Functional safety | IEC 61508, IEC 61511, ISO 13849, IEC 62061, applied through the project's safety plan |

### Commissioning Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 250" width="800" height="250" font-family="sans-serif" font-size="11" fill="currentColor">
<text x="400" y="22" text-anchor="middle" font-weight="bold" font-size="14">Commissioning Phases and Gate Deliverables (svg_diagram)</text>
<rect x="12" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="61" y="68" text-anchor="middle" font-weight="bold">1. Plan</text>
<text x="61" y="84" text-anchor="middle">and document</text>
<line x1="110" y1="72" x2="121" y2="72" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="122" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="171" y="68" text-anchor="middle" font-weight="bold">2. FAT</text>
<text x="171" y="84" text-anchor="middle">factory test</text>
<line x1="220" y1="72" x2="231" y2="72" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="232" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="281" y="68" text-anchor="middle" font-weight="bold">3. Install</text>
<text x="281" y="84" text-anchor="middle">and pre-checks</text>
<line x1="330" y1="72" x2="341" y2="72" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="342" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="391" y="68" text-anchor="middle" font-weight="bold">4. Physical</text>
<text x="391" y="84" text-anchor="middle">and infra tests</text>
<line x1="440" y1="72" x2="451" y2="72" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="452" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="501" y="68" text-anchor="middle" font-weight="bold">5. Function</text>
<text x="501" y="84" text-anchor="middle">tests (SAT)</text>
<line x1="550" y1="72" x2="561" y2="72" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="562" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="611" y="68" text-anchor="middle" font-weight="bold">6. Performance,</text>
<text x="611" y="84" text-anchor="middle">failover, soak</text>
<line x1="660" y1="72" x2="671" y2="72" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="672" y="44" width="98" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="721" y="68" text-anchor="middle" font-weight="bold">7. Handover</text>
<text x="721" y="84" text-anchor="middle">and sign-off</text>
<line x1="61" y1="100" x2="61" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<line x1="171" y1="100" x2="171" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<line x1="281" y1="100" x2="281" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<line x1="391" y1="100" x2="391" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<line x1="501" y1="100" x2="501" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<line x1="611" y1="100" x2="611" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<line x1="721" y1="100" x2="721" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#cl-arrow)" />
<rect x="12" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="61" y="149" text-anchor="middle" font-size="10">Test plan,</text>
<text x="61" y="164" text-anchor="middle" font-size="10">criteria</text>
<rect x="122" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="171" y="149" text-anchor="middle" font-size="10">FAT report,</text>
<text x="171" y="164" text-anchor="middle" font-size="10">punch list</text>
<rect x="232" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="281" y="149" text-anchor="middle" font-size="10">Installation</text>
<text x="281" y="164" text-anchor="middle" font-size="10">checklist</text>
<rect x="342" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="391" y="149" text-anchor="middle" font-size="10">Cable and</text>
<text x="391" y="164" text-anchor="middle" font-size="10">config records</text>
<rect x="452" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="501" y="149" text-anchor="middle" font-size="10">Signed test</text>
<text x="501" y="164" text-anchor="middle" font-size="10">records</text>
<rect x="562" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="611" y="149" text-anchor="middle" font-size="10">Baseline</text>
<text x="611" y="164" text-anchor="middle" font-size="10">captures</text>
<rect x="672" y="130" width="98" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="721" y="149" text-anchor="middle" font-size="10">As-built docs,</text>
<text x="721" y="164" text-anchor="middle" font-size="10">certificate</text>

<text x="400" y="208" text-anchor="middle">Gate rule: every phase ends with signed test records; open punch-list items are classified and retested before the next phase starts.</text>

<text x="400" y="226" text-anchor="middle">Deviations need written approval; evidence is retained with the as-built record.</text>

</svg>

```mermaid
flowchart TD
    A["Acceptance criteria and test plan approved"] --> B["FAT at integrator facility"]
    B --> C{"FAT gate passed?"}
    C -->|"No"| B1["Fix, retest, update punch list"] --> B
    C -->|"Yes"| D["Site installation and pre-power checks"]
    D --> E["Physical layer certification"]
    E --> F["Infrastructure configuration verification"]
    F --> G["Device integration and protocol tests"]
    G --> H["Redundancy, security, and time tests"]
    H --> I["Performance and load tests"]
    I --> J["Soak test with baseline capture"]
    J --> K{"All criteria met?"}
    K -->|"No"| L["Classify defects, fix, regression retest"] --> G
    K -->|"Yes, or waivers approved"| M["Handover package and signed acceptance"]
```

#### FAT, SIT, and SAT Scope

| Aspect | FAT | SAT |
| --- | --- | --- |
| Location | Integrator or vendor facility | Final site |
| Network | Staged copy: representative switches, controllers, a subset of devices, simulated field devices | Real cabling, real devices, real environment |
| Best for | Configuration correctness, protocol behavior, redundancy logic, VLAN, QoS, and security policy, and finding defects cheaply | Physical installation quality, EMC, grounding, real-world traffic, final integration, operator workflows |
| Cannot prove | Cabling quality, environmental effects, true loads | Anything not feasible to stress on live equipment |
| Output | FAT report, deviation list, approved configuration set | SAT report, as-built, acceptance certificate |

Anything provable in the factory should be proven there. A configuration error found at FAT costs minutes, and the same error found during plant start-up can cost a production shift.

**Key Points**

- Define acceptance criteria before testing starts, and agree them with the owner.
- Gate each phase. Physical faults must be cleared before higher-layer tests, or every upper-layer result becomes ambiguous.
- Reuse FAT configurations on site and verify by configuration comparison that nothing drifted.

### Governance, Roles, and Documentation

#### Roles

| Role | Typical responsibility |
| --- | --- |
| Owner or operator | Approves criteria, witnesses key tests, accepts the system, receives the handover package |
| Integrator or main contractor | Prepares test plan and procedures, executes tests, manages punch list |
| Installation contractor | Cabling, termination, labeling, certification records |
| Network or IT/OT engineer | Switch, VLAN, redundancy, firewall, and time configuration |
| Automation engineer | Controllers, device configuration, I/O and application checks |
| Cybersecurity lead | Security configuration verification and approval |
| Safety engineer | Validation of safety communication parameters within the safety lifecycle |
| Operations and maintenance | Permits, process coordination, training, spares |

#### Document Hierarchy

1. **Test plan:** scope, strategy, phases, roles, environment, entry and exit criteria, and schedule.
2. **Test specification:** the list of tests with objectives and acceptance criteria, mapped to requirements.
3. **Test procedures:** step-by-step instructions with preconditions and expected results.
4. **Test records:** executed procedures with actual results, evidence, signatures, and dates.
5. **Punch list and deviation log.**
6. **Final report and acceptance certificate.**

#### Traceability Matrix (illustrative)

| Req ID | Requirement | Test ID | Evidence | Status |
| --- | --- | --- | --- | --- |
| NET-001 | Ring recovers from any single link failure within the application watchdog margin | NET-RED-004 | Probe log, switch log | Passed |
| NET-014 | All cabling certified to specified class | NET-CAB-001 | Certifier reports, 100 % links | Passed |
| NET-022 | Cyclic traffic unaffected by background load | NET-PERF-003 | Capture statistics | Open |
| SEC-005 | No default credentials on network devices | NET-SEC-002 | Device audit sheet | Passed |
| TIM-002 | Clock offset within budget on all controllers | NET-TIM-001 | Offset log, 24 h | Passed |

### Acceptance Criteria and Pass/Fail Rules

Good criteria are measurable, unambiguous, tied to a requirement, and independent of the tester's opinion. Example criteria (replace with project values):

| Area | Example criterion | Evidence |
| --- | --- | --- |
| Copper cabling | 100 % of links pass the specified test limit, with headroom reported | Native-format certifier reports |
| Fiber cabling | Measured loss at or below the calculated budget; end-faces inspected and clean | OLTS report, inspection images |
| Switch configuration | Zero unapproved differences against the signed baseline | Configuration diff report |
| Addressing | Zero duplicate IP or MAC addresses; every device reachable; station names match the engineering database | Script output, controller diagnostics |
| Protocol connections | 100 % of connections established and free of diagnostic alarms throughout the soak | Controller diagnostic export |
| Link health | FCS, alignment, and discard counter deltas equal zero on all ports during the soak | Counter snapshots |
| Redundancy | Measured outage for every single-fault case is no greater than the shortest application watchdog divided by an agreed margin; an alarm is raised | Probe logs, switch logs |
| Time | Offset within the application budget over 24 hours | Offset logs |
| Performance | Peak utilization within the agreed limit on every link; cyclic inter-arrival within tolerance; no drops in the cyclic queue | Capture and counter statistics |
| Security | Every denied flow is blocked, every permitted flow works, defaults removed, unused services off | Test log, device audit |
| Recovery | Configuration restored onto a spare and a replaced device brought into service as documented | Test record |
| Documentation | As-built set complete and verified against the installation | Review checklist |

Rules for pass/fail:

- A test passes only if *every* step meets its expected result, and the evidence is attached.
- A test with an unresolved deviation is "failed" or "passed with waiver", never silently "passed".
- Retests must be recorded as new executions, and earlier failures remain in the history.
- Whoever executes a test is recorded, and for hold points the witness signs.

### Quantitative Foundations

#### Fiber Loss Budget

For a link of length $d$ with attenuation coefficient $\alpha$ (dB/km), $N_c$ mated connector pairs of loss $\alpha_c$ each, and $N_s$ splices of loss $\alpha_s$ each:

$$L_{max} = \alpha \cdot d + N_c \cdot \alpha_c + N_s \cdot \alpha_s \qquad M = L_{max} - L_{measured}$$

A link passes if $M \ge 0$. Allowances such as 3.5 dB/km at 850 nm and 1.5 dB/km at 1300 nm for multimode, 0.75 dB per connector pair and 0.3 dB per splice are commonly cited in cabling standards, but the project specification governs.

**Example**

A 300 m multimode link at 1300 nm with two connector pairs and no splices:

$$L_{max} = 1.5 \times 0.3 + 2 \times 0.75 = 0.45 + 1.50 = 1.95\ \text{dB}$$

A measured loss of 1.40 dB passes with $M = 0.55\ \text{dB}$. A measured 2.3 dB fails and indicates a dirty or damaged connector, a bad splice, or a bend.

#### Line Rate and Frame Rate

An Ethernet frame of $S$ bytes (including the 4-byte FCS) occupies $S + 20$ bytes on the wire, because of the 8-byte preamble and start-of-frame delimiter and the 12-byte interframe gap. The maximum frame rate at line rate $R$ (bit/s) is

$$FPS_{max} = \frac{R}{8\,(S + 20)}$$

| Frame size | 100 Mbit/s | 1 Gbit/s |
| --- | --- | --- |
| 64 bytes | 148,810 fps | 1,488,095 fps |
| 1518 bytes | 8,127 fps | 81,274 fps |

Link utilization measured from a capture over time $T$ is

$$U = \frac{8\sum_i (S_i + 20)}{R \cdot T}$$

Captures normally omit the 4-byte FCS, so use the captured frame length plus 24 when the FCS is not present.

#### Serialization and Queuing Delay

The time to place a frame on the wire is $t_s = 8(S+20)/R$. A full 1518-byte frame takes about 123 µs at 100 Mbit/s and 12.3 µs at 1 Gbit/s. A cyclic frame queued behind $n$ such frames waits about $n \cdot t_s$ at an egress port. This is the reason load tests with QoS verification matter.

#### Demonstrating a Bit Error Rate

With zero observed errors over $N$ bits, one can claim $BER \le BER_0$ with confidence $C$ when

$$N \ge \frac{-\ln(1 - C)}{BER_0}$$

For $C = 95\ \%$ this is about $3/BER_0$ bits.

**Example**

To show $BER \le 10^{-12}$ at 95 % confidence requires about $3 \times 10^{12}$ bits. At line rate on a 100 Mbit/s link this takes about 8.3 hours. At a realistic 5 Mbit/s production load, it would take about 6.9 days. This is why acceptance of cabling relies on certification measurements plus a zero-error counter criterion during a soak, instead of formal BER proof from production traffic.

#### What a Soak Test Can Demonstrate

If a fault must not occur more often than once per $MTBF_0$, then a failure-free test of duration $T$ gives confidence $C$ when

$$T \ge -\ln(1 - C)\cdot MTBF_0$$

so about $3 \times MTBF_0$ at 95 % confidence (assuming a Poisson-like failure process). A 72-hour clean soak therefore supports a claim of at least 24 hours of mean time between events, but it cannot prove reliability on the order of years. Reliability targets must come from design analysis and component data. The soak catches infant mortality and systematic faults.

#### Failover Measurement Resolution

If a probe stream is sent at $f$ packets per second and $n$ consecutive packets are lost during a fault, the outage estimate is

$$t_{outage} \approx \frac{n}{f} \qquad \text{(uncertainty about } \pm \frac{1}{f}\text{)}$$

A 1 kHz probe resolves the outage to about 1 ms. The pass condition against the shortest watchdog among the application's cyclic connections, $T_{wd,min}$, with agreed margin factor $k$, is

$$t_{outage} \le \frac{T_{wd,min}}{k}$$

#### Watchdog Relationship

A cyclic connection with update period $T_{upd}$ and a tolerance of $m$ missed updates times out after $T_{wd} = m \cdot T_{upd}$. For example, PROFINET uses a data hold factor and EtherNet/IP uses a timeout multiplier applied to the RPI. A network that recovers more slowly than the watchdog turns a redundancy event into an application fault.

#### Sampling Where Full Testing Is Impractical

Cabling must be tested 100 %. For repetitive checks where sampling is allowed by the contract, a zero-defect plan that shows a defect rate below $p$ with confidence $C$ needs

$$n \ge \frac{\ln(1 - C)}{\ln(1 - p)}$$

samples. At 95 % confidence this is about 59 samples for $p = 5\ \%$, and about 299 for $p = 1\ \%$. For small populations, test everything.

### Test Equipment and Calibration

| Equipment | Purpose | Notes |
| --- | --- | --- |
| Copper cable certifier with correct adapters | Certification to the specified class | Matching permanent link and channel adapters; M12 adapters for industrial cabling; calibrated; firmware current |
| OLTS with reference cords | Tier 1 fiber loss | Correct reference method; encircled-flux compliant source for multimode |
| OTDR with launch and tail cords | Tier 2 fiber events and length | Needed for event location; short links need launch cords |
| Fiber inspection scope | End-face inspection | Inspect and clean before every connection |
| Multimeter, milliohm meter, supply logger or scope | Power and bonding | Verify supply tolerance and ripple at the device |
| Network tap or mirror port with hardware timestamping | Capture | Document capture point |
| Traffic generator or analyzer | RFC 2544 style tests, stress tests | Never aim at live controllers during production |
| Test laptop with managed OS image | Scripts, discovery, captures | Fixed tool versions, antivirus and policy approved by the owner |
| Reference clock (GNSS-disciplined) and 1PPS measurement | Time verification | When timing budgets are tight |
| Serial bus analyzer, termination tester | PROFIBUS, Modbus RTU, CAN | Signal quality and telegram statistics |

Record equipment identity and calibration expiry in every report. The measurement uncertainty should be small compared with the criterion being tested (a ratio of about 4:1 is a common guideline).

### Commissioning Safety and Coordination

Many tests disturb the network. Before any redundancy, failover, load, or power test:

- Obtain a written permit to work and agree the scope with operations.
- Put outputs, drives, and the process in a safe state, or perform the tests while the process is stopped.
- Follow lockout and tagout procedures for electrical work.
- Never run scans, floods, or generators against live controllers or fragile legacy devices.
- Agree a rollback plan, and keep a known-good configuration backup of every device before changing anything.

### Checklists by Phase

Each item should be ticked only with evidence (a record, a screenshot, a report). Remove items that do not apply, and add project-specific ones.

#### A. Documentation and Readiness

- [ ] Approved requirements and acceptance criteria available
- [ ] Network architecture, topology, and zone/conduit drawings approved
- [ ] IP address plan, VLAN plan, device name list, and port assignment table approved
- [ ] Cable schedule with unique cable and port labels
- [ ] Switch and device configuration set, version-controlled and approved
- [ ] Firmware compatibility matrix reviewed (controller, devices, switches, engineering tools)
- [ ] Device description files (GSDML, EDS, ESI, GSD, IODD) archived at the exact versions used
- [ ] Test plan, procedures, and record forms approved
- [ ] Test equipment calibrated and listed
- [ ] FAT report with all deviations closed or waived
- [ ] Permits, access, and operations coordination in place
- [ ] Spare parts list defined

#### B. Installation and Environment (before power)

- [ ] Installation matches the approved drawings; deviations documented
- [ ] Cabinets clean, sealed, and rated for the environment; filters fitted
- [ ] Network cables segregated from power and drive cables per the installation guideline
- [ ] Bend radius and pull tension respected; no sharp edges; strain relief fitted
- [ ] Flex-rated cable used where there is motion or drag chain
- [ ] Connectors fully seated and locked (RJ45 latch, M12 coupling nut torqued per datasheet)
- [ ] Unused ports protected with dust caps; unused fiber ports capped
- [ ] All cables, ports, and devices labeled consistently with the documentation
- [ ] Cabinet temperature and ventilation within device specifications
- [ ] Fiber slack managed and bend radius respected in trays

#### C. Power and Grounding

- [ ] Supply voltage at each network device within its specified range under load (commonly about 19.2 to 28.8 V for a nominal 24 V DC supply; confirm in the datasheet)
- [ ] Supply ripple and noise acceptable; no sag at start-up of large loads
- [ ] Redundant power supplies fed from independent sources where specified
- [ ] Equipotential bonding and shield termination per the installation guideline; bonding resistance measured and recorded
- [ ] Shield continuity verified on shielded cables, and terminated as specified (never left floating by accident)
- [ ] Surge protection and power-over-Ethernet budgets verified where used
- [ ] Each redundant supply tested by removing it in turn and confirming no loss of function

#### D. Copper Cabling

- [ ] Correct test standard and limit selected (category or class, permanent link or channel, 2-pair or 4-pair as used)
- [ ] Correct test adapters and reference cords used; certifier reference set before testing
- [ ] 100 % of links tested; wire map, length, insertion loss, NEXT, return loss, propagation delay, and delay skew pass (parameter set depends on the selected limit)
- [ ] Headroom (margin) recorded, and links with marginal results investigated
- [ ] Length within limits (a typical channel limit is 100 m, subject to the protocol's installation guide)
- [ ] Results stored in native certifier format plus a PDF summary
- [ ] Patch cords certified or from approved supplier, and labeled
- [ ] Connector termination checked (strain relief, shield contact)

#### E. Fiber Cabling

- [ ] End-faces inspected and cleaned before each test and connection
- [ ] Reference set with the specified method (one-, two-, or three-jumper)
- [ ] Insertion loss measured in both directions and at both wavelengths where specified
- [ ] Measured loss at or below the calculated budget; margin recorded
- [ ] Polarity verified (transmit connects to receive)
- [ ] OTDR trace taken where specified; events (connectors, splices, bends) explained
- [ ] SFP types, wavelengths, and fiber types match (multimode versus single-mode); transceiver power and sensitivity suitable for the link budget
- [ ] Optical receive power recorded for every link after commissioning (baseline)
- [ ] Mixed or unsupported transceiver combinations rejected

#### F. Serial Fieldbus Segments (PROFIBUS, Modbus RTU, CAN and similar)

- [ ] Cable type, segment length, and stub lengths within limits for the baud rate
- [ ] Termination enabled at exactly the two ends, powered by a reliable source
- [ ] Bias or fail-safe resistors present once on RS-485 segments where required
- [ ] Unique addresses on every node; no overlaps
- [ ] Baud rate, parity, and stop bits identical on all nodes
- [ ] Bus analyzer: signal amplitude, reflections, and telegram statistics acceptable; no retries or repeated telegrams
- [ ] Live list matches the configuration
- [ ] Shield and ground per guideline

#### G. Switch and Infrastructure Configuration

- [ ] Firmware versions match the approved matrix
- [ ] Running configuration equals the approved baseline (diff report, zero unapproved differences)
- [ ] Configuration saved to non-volatile storage; a reload test confirms persistence
- [ ] Port speed and duplex: auto on both ends or identical fixed settings; negotiated results as expected
- [ ] VLAN membership, trunk allowed lists, and native VLANs as designed
- [ ] Spanning tree or ring protocol: explicit root priority, edge-port protection, BPDU protection, correct ring roles
- [ ] Exactly one ring manager or supervisor per ring; ring state reports closed and healthy
- [ ] IGMP snooping enabled with exactly one querier per VLAN where multicast I/O is used
- [ ] Storm control thresholds set above legitimate multicast and broadcast load and below harmful levels
- [ ] QoS: classification and priority mapping for cyclic and time-critical traffic; queue counters verified
- [ ] LLDP enabled where topology discovery is needed
- [ ] Unused ports disabled or placed in an unused VLAN
- [ ] MAC and port security configured as designed, and a device replacement procedure verified
- [ ] SNMPv3, syslog, and NTP (or PTP) configured; time zone and clock verified
- [ ] Management access restricted; insecure services disabled; default credentials changed

#### H. Addressing and Naming

- [ ] Every device reachable at its documented IP address
- [ ] No duplicate IP addresses (address conflict check) and no duplicate MAC addresses in switch tables
- [ ] Subnet masks and gateways correct; routing verified in both directions where routed
- [ ] DHCP reservations or static assignments match the address plan; DHCP scope has no overlaps
- [ ] PROFINET station names match the engineering database (valid naming)
- [ ] DNS and host name resolution verified where used
- [ ] MAC-to-port table matches the documented connections

#### I. Device Integration and I/O

- [ ] Device identity (vendor, product code, revision, firmware) matches the configuration (electronic keying)
- [ ] Device parameters match the approved parameter sheets
- [ ] Every device reports healthy status with no diagnostic alarms
- [ ] I/O loop checks completed from field element through network to controller and HMI, recording signal range and scaling
- [ ] Alarm and diagnostic propagation verified (a removed device or wire break raises the correct alarm in the HMI)
- [ ] Fail-safe and substitute values behave as specified when a device or connection is lost
- [ ] Safety communication parameters (safety addresses, safety watchdog times) match the safety plan; the safety engineer validates safety functions under the project's safety lifecycle

#### J. Protocol-Specific Checks

**PROFINET**

- [ ] All Application Relationships established with no diagnosis entries
- [ ] Update times and data hold factors as configured; resulting watchdogs recorded
- [ ] LLDP-derived topology equals the engineered topology
- [ ] Device replacement by neighborhood-based name assignment (if used) tested
- [ ] Isochronous or IRT synchronization status healthy (if used)
- [ ] MRP: one manager, all clients correct, recovery profile compatible with the shortest watchdog

**EtherNet/IP**

- [ ] All I/O connections running with no fault status codes
- [ ] RPI and timeout multiplier verified; connection counts within device limits
- [ ] Multicast delivery verified (group tables populated, querier present, TTL adequate for the topology)
- [ ] Electronic keying set deliberately (exact match or compatible) for each module
- [ ] DLR: one active supervisor, ring state normal, beacon frames present (if used)

**EtherCAT**

- [ ] All slaves reach Operational; working counter equals the expected value
- [ ] Per-port error counters and lost-link counters zero
- [ ] Distributed clocks synchronized, with a small and stable time difference
- [ ] Cable redundancy and hot-connect groups tested where designed

**Modbus TCP and RTU**

- [ ] Register map verified point by point: address base, data type, word order, scaling, units
- [ ] Exception responses and timeout behavior tested
- [ ] Gateways: unit ID mapping, serial queue loading, and polling intervals verified

**OPC UA**

- [ ] Certificates trusted in both directions; expiry dates recorded and renewal assigned
- [ ] Security policy and mode as specified; endpoint URL matches how clients connect
- [ ] Subscriptions survive server and client restart; reconnection behavior verified

**IEC 61850 and substation networks (where applicable)**

- [ ] Sampled value and GOOSE streams present with correct VLAN priority and expected rates
- [ ] Time synchronization quality indicators healthy

#### K. Redundancy and Failure Behavior

For each redundant mechanism, test every single-fault case, measure the effect, and confirm the alarm.

- [ ] Remove each ring or redundant link in turn; measure outage with a probe; compare against the watchdog criterion
- [ ] Power off each switch in turn (or each redundant supply); verify behavior and alarms
- [ ] Break each uplink; verify path change
- [ ] Redundant controller or gateway failover tested where specified
- [ ] PRP or HSR: remove one LAN or ring direction; confirm zero loss and a supervision alarm
- [ ] Restore each fault; verify controlled return with no loop, no storm, and no unexpected topology change
- [ ] Confirm that loss of the *second* path is also detected and alarmed
- [ ] Common-cause dependencies reviewed (shared power, conduit, patch panel, firmware)

#### L. Time Synchronization

- [ ] Time sources, redundancy, and priorities as designed; one grandmaster or primary source per domain
- [ ] Every device reports a synchronized status
- [ ] Measured offset within the application budget over at least 24 hours, including under load
- [ ] Grandmaster failover and holdover behavior tested where specified
- [ ] Time zone, daylight saving, and UTC offset settings correct
- [ ] Event timestamps compared across devices for a known simultaneous event

#### M. Performance, Load, and Timing

- [ ] Baseline capture at the controller and key uplinks during normal operation
- [ ] Peak and average utilization per link calculated and within the agreed limit (a conservative design target of well below saturation is commonly used; follow the vendor and project rules)
- [ ] Broadcast and multicast rates recorded and plausible
- [ ] Cyclic inter-arrival statistics within tolerance for critical connections
- [ ] Background load test (bulk traffic through shared uplinks) shows no disturbance of cyclic traffic
- [ ] No output drops in priority queues; counters recorded before and after
- [ ] MTU and VLAN-tag behavior verified with do-not-fragment tests
- [ ] Controller CPU load and cycle time recorded with the network at peak activity
- [ ] Latency and frame loss for the network path measured where the contract requires (for example RFC 2544 style tests on an isolated segment)

#### N. Cybersecurity

- [ ] Zones and conduits implemented as designed
- [ ] Every permitted flow works and every denied flow is blocked (positive and negative tests recorded)
- [ ] Default and shared credentials removed; individual accounts and roles configured
- [ ] Unused services disabled (Telnet, HTTP, SNMPv1 and v2c, unused discovery protocols)
- [ ] Management traffic confined to a management network; remote access via approved, logged path
- [ ] Unused switch ports shut down; port security or authentication configured where designed
- [ ] Patch and firmware levels reviewed against vendor advisories
- [ ] Logging and monitoring in place and tested (a test event appears in the central log)
- [ ] Backup and restore of firewall, switch, and controller configuration verified
- [ ] Remote engineering access and vendor support access reviewed with the owner

#### O. Soak (Endurance) Test

- [ ] Counters cleared or snapshotted at the start, with the start time recorded
- [ ] Production-like traffic and operating modes for the agreed duration (commonly 24 to 72 hours; follow the contract)
- [ ] Ring-buffer packet capture running at the controller or key uplink
- [ ] Controller, switch, and device event logs collected at the end
- [ ] Zero connection losses, zero unexplained alarms, and zero error counter increments, or each explained and accepted
- [ ] Final counter snapshot and capture archived as the baseline

#### P. Backup, Restore, and Replacement

- [ ] Verified backups of controllers, switches, firewalls, gateways, and device parameters, with checksums
- [ ] Restore of a switch configuration onto a spare unit tested
- [ ] Replacement of a representative device tested end to end: name and IP assignment, parameter download, keying, and return to operation
- [ ] Spare modules hold the same firmware and revision as installed units
- [ ] Recovery procedure documented and tested by someone other than the author

#### Q. Handover

- [ ] As-built drawings, IP and name lists, port maps, and cable schedule updated to the final installation
- [ ] All certification, test, and acceptance records delivered
- [ ] Final configuration files, firmware images, and description files archived with versions
- [ ] Baseline captures, counter snapshots, and performance data delivered
- [ ] Punch list closed or each open item assigned, dated, and agreed
- [ ] Waivers signed
- [ ] Credentials, certificates, and licenses transferred through an agreed secure process
- [ ] Training and maintenance procedures delivered
- [ ] Monitoring alarm thresholds configured and acknowledged by operations
- [ ] Warranty and support terms recorded
- [ ] Acceptance certificate signed by the owner and contractor

### Test Procedure Templates

#### Test Case Template

```markdown
# Test Case: NET-RED-004 Ring single-link failure recovery

| Field | Value |
|---|---|
| Objective | Prove that a single link failure in Ring 1 recovers within the criterion |
| Requirement | NET-001 |
| Criterion | Outage at most 16 ms (shortest watchdog 24 ms divided by margin 1.5) |
| Preconditions | Ring closed; ring manager active; process in safe state; permit signed; backups taken |
| Equipment | Two test laptops with UDP probe tool (1 kHz); switch CLI access; calibrated clock |
| Procedure | 1. Start probe stream across the ring path. 2. Disconnect the link between Switch 3 and Switch 4. 3. Wait 30 s. 4. Stop probe, record lost packets and ring state. 5. Reconnect link, wait for ring closed. 6. Repeat for each ring link. |
| Expected | Lost packets per link at most 16; alarm raised on HMI within the specified time; ring returns to closed without loops |
| Evidence | Probe logs, switch logs, HMI alarm screenshot |
| Result | Pass / Fail / Pass with waiver |
| Executed by / witness / date | |
```

#### Test Result Record (table form)

| Link removed | Lost packets | Outage (ms) | Alarm raised | Ring closed after restore | Result |
| --- | --- | --- | --- | --- | --- |
| SW1 to SW2 | 9 | 9 | Yes | Yes | Pass |
| SW2 to SW3 | 11 | 11 | Yes | Yes | Pass |
| SW3 to SW4 | 14 | 14 | Yes | Yes | Pass |

#### Acceptance Certificate Skeleton

```markdown
# Network Acceptance Certificate

System: <name>        Location: <site>        Date: <date>
Scope: <networks and devices covered>
Test records: <list of IDs and locations>
Open items and waivers: <list with IDs, owners, dates>
Statement: The undersigned confirm that the tests listed above were executed
per the approved plan and that the results meet the acceptance criteria,
except for the waivers listed.

| Role | Name | Signature | Date |
|---|---|---|---|
| Contractor | | | |
| Integrator | | | |
| Owner | | | |
| Witness | | | |
```

### Scripts and Commands

All tools below read or probe the network. Use them only on systems you are authorized to test, and avoid aggressive scanning of live controllers.

#### Inventory and Reachability Verification

This script compares the approved inventory with reality: it checks that every device answers and, when a MAC address is listed and the device is on the same Layer 2 segment, that the MAC matches.

```python
#!/usr/bin/env python3
"""Verify device reachability and (optionally) MAC addresses against the approved inventory.
CSV columns: name,ip,mac   (mac may be empty). Linux only; MAC checks need the same Layer 2 segment.
Devices that do not answer ICMP will report FAIL; confirm those by other means.
Use only on networks you are authorized to test."""
import csv
import re
import subprocess
import sys


def ping(ip):
    r = subprocess.run(["ping", "-c", "3", "-W", "1", ip],
                       capture_output=True, text=True)
    return r.returncode == 0


def arp_mac(ip):
    r = subprocess.run(["ip", "neigh", "show", ip], capture_output=True, text=True)
    m = re.search(r"lladdr\s+([0-9a-f:]{17})", r.stdout, re.I)
    return m.group(1).lower() if m else None


def main(path):
    failures = 0
    with open(path, newline="", encoding="utf-8") as fh:
        for row in csv.DictReader(fh):
            name, ip = row["name"], row["ip"]
            expected = (row.get("mac") or "").strip().lower().replace("-", ":")
            if not ping(ip):
                print(f"FAIL  {name:20} {ip:15} no reply")
                failures += 1
                continue
            got = arp_mac(ip)
            if expected and got != expected:
                print(f"FAIL  {name:20} {ip:15} MAC expected {expected} got {got}")
                failures += 1
            else:
                print(f"PASS  {name:20} {ip:15} {got or ''}")
    print(f"{failures} failure(s)")
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: inventory_check.py inventory.csv")
    main(sys.argv[1])
```

**Output** (illustrative)

```text
PASS  PLC-01               192.168.10.10   00:1b:1b:aa:bb:01
PASS  DRIVE-04             192.168.10.24   00:0e:8c:12:34:56
FAIL  RIO-07               192.168.10.37   MAC expected 00:1c:06:aa:00:07 got 00:1c:06:aa:00:09
1 failure(s)
```

The failed row suggests a swapped or replaced device, or a wrongly documented address.

#### Duplicate Address and Path MTU Checks

```bash
# Address conflict check: any reply means another host already owns the address
sudo arping -D -I eth0 -c 3 192.168.10.50

# Path MTU check with do-not-fragment (1472 payload + 28 header bytes = 1500)
ping -M do -s 1472 192.168.10.20

# Link speed and duplex negotiated by the test laptop
ethtool eth0 | grep -E 'Speed|Duplex|Auto-negotiation'
```

#### Configuration Baseline Comparison

```bash
#!/usr/bin/env bash
# Usage: cfgdiff.sh approved.cfg running.cfg
# Ignores comments and volatile banner lines; exits 1 when differences remain.
set -euo pipefail
base=$1
run=$2
norm() {
  grep -vE '^[[:space:]]*(!|#|;)' "$1" \
| grep -vE '(Last configuration change|NVRAM config last updated|Building configuration|Current configuration)' \
| sed 's/[[:space:]]\+$//'
}
if diff -u <(norm "$base") <(norm "$run"); then
  echo "PASS: no differences"
else
  echo "FAIL: differences found"
  exit 1
fi
```

Volatile lines differ between vendors, so adjust the filter and review the first run manually.

#### UDP Probe for Failover and Outage Measurement

The sender emits sequence-numbered packets at a fixed interval. The receiver measures lost packets and the largest gap, which approximates the outage during a failover test.

```python
#!/usr/bin/env python3
"""UDP heartbeat probe for outage and failover measurement.
  probe.py send <dest_ip> <port> <interval_ms> <duration_s>
  probe.py recv <port> <duration_s> [expected_interval_ms]
Run the sender and receiver on different hosts so the packets cross the network under test.
General-purpose OS timing adds jitter of up to a few milliseconds; use a hardware
timestamping tap or analyzer for sub-millisecond conclusions."""
import socket
import struct
import sys
import time


def send(dest, port, interval_ms, duration_s):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    interval = interval_ms / 1000.0
    end = time.monotonic() + duration_s
    next_t = time.monotonic()
    seq = 0
    while time.monotonic() < end:
        s.sendto(struct.pack("!Id", seq, time.time()), (dest, port))
        seq += 1
        next_t += interval
        delay = next_t - time.monotonic()
        if delay > 0:
            time.sleep(delay)
    print(f"sent {seq} packets")


def recv(port, duration_s, expected_ms=None):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("", port))
    s.settimeout(0.5)
    end = time.monotonic() + duration_s
    arrivals = []  # (arrival time, sequence number)
    while time.monotonic() < end:
        try:
            data, _addr = s.recvfrom(64)
        except socket.timeout:
            continue
        if len(data) >= 12:
            seq, _sent = struct.unpack("!Id", data[:12])
            arrivals.append((time.monotonic(), seq))
    if len(arrivals) < 2:
        sys.exit("not enough packets received")

    seqs = [q for _, q in arrivals]
    unique = set(seqs)
    expected = max(unique) - min(unique) + 1
    lost = expected - len(unique)
    duplicates = len(seqs) - len(unique)
    reordered = sum(1 for a, b in zip(seqs, seqs[1:]) if b < a)

    gaps = [(arrivals[i + 1][0] - arrivals[i][0], arrivals[i][1])
            for i in range(len(arrivals) - 1)]
    typical = sorted(g for g, _ in gaps)[len(gaps) // 2]
    base = expected_ms / 1000.0 if expected_ms else typical
    worst_gap, worst_seq = max(gaps)

    print(f"received={len(unique)} lost={lost} duplicates={duplicates} reordered={reordered}")
    print(f"typical interval={typical * 1000:.2f} ms, worst gap={worst_gap * 1000:.2f} ms "
          f"after seq {worst_seq}")
    print(f"estimated worst outage ~ {max(0.0, worst_gap - base) * 1000:.1f} ms")
    for gap, seq in gaps:
        if gap > 3 * base:
            print(f"  gap of {gap * 1000:.1f} ms after seq {seq}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    if sys.argv[1] == "send":
        send(sys.argv[2], int(sys.argv[3]), float(sys.argv[4]), float(sys.argv[5]))
    elif sys.argv[1] == "recv":
        exp = float(sys.argv[4]) if len(sys.argv) > 4 else None
        recv(int(sys.argv[2]), float(sys.argv[3]), exp)
    else:
        sys.exit(__doc__)
```

**Example**

```bash
# Host B (receiver), 60 s window, 1 ms probe interval
./probe.py recv 5005 60 1

# Host A (sender), 1 ms interval, 55 s
./probe.py send 192.168.20.2 5005 1 55
# ...disconnect and later reconnect a ring link during the run
```

**Output** (illustrative)

```text
received=54984 lost=14 duplicates=0 reordered=0
typical interval=1.00 ms, worst gap=15.02 ms after seq 23871
estimated worst outage ~ 14.0 ms
  gap of 15.0 ms after seq 23871
```

#### Cyclic Traffic Timing Statistics

```bash
# Extract capture timestamps of one producer's cyclic frames
tshark -r cyc.pcapng -Y "pn_rt && eth.src == 00:0e:8c:12:34:56" -T fields -e frame.time_epoch > t.txt
# EtherNet/IP alternative:
# tshark -r cyc.pcapng -Y "udp.port == 2222 && ip.src == 192.168.10.24" -T fields -e frame.time_epoch > t.txt
```

```python
#!/usr/bin/env python3
"""Inter-arrival statistics for cyclic frames.
Usage: cyc_stats.py t.txt <nominal_ms> [tolerance_percent]
Accuracy is limited by the capture device timestamps; use a hardware timestamping tap
for sub-millisecond conclusions."""
import statistics
import sys


def main(path, nominal_ms, tol_pct=50.0):
    t = [float(x) for x in open(path).read().split()]
    if len(t) < 10:
        sys.exit("too few frames")
    d = [(b - a) * 1000.0 for a, b in zip(t, t[1:])]
    s = sorted(d)
    p99 = s[int(0.99 * (len(s) - 1))]
    out = sum(1 for x in d if abs(x - nominal_ms) > nominal_ms * tol_pct / 100.0)
    print(f"frames={len(t)} mean={statistics.fmean(d):.3f} ms stdev={statistics.pstdev(d):.3f} ms")
    print(f"min={s[0]:.3f} p99={p99:.3f} max={s[-1]:.3f} ms")
    print(f"outside +/-{tol_pct:.0f}% of {nominal_ms} ms: {out} ({100.0 * out / len(d):.3f}%)")
    print(f"worst gap = {s[-1] / nominal_ms:.1f} update periods (compare with the data hold factor or timeout multiplier)")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    main(sys.argv[1], float(sys.argv[2]), float(sys.argv[3]) if len(sys.argv) > 3 else 50.0)
```

**Output** (illustrative, 4 ms nominal)

```text
frames=89995 mean=4.000 ms stdev=0.041 ms
min=3.912 p99=4.071 max=4.188 ms
outside +/-50% of 4.0 ms: 0 (0.000%)
worst gap = 1.0 update periods (compare with the data hold factor or timeout multiplier)
```

#### Network Condition Checks with tshark

```bash
# Confirm exactly one IGMP querier is active (general queries have type 0x11)
tshark -i eth1 -Y "igmp.type == 0x11" -c 5 -T fields -e ip.src

# Confirm one spanning tree root and watch for topology changes
tshark -i eth1 -Y "stp" -c 20

# LLDP neighbor announcements (compare with the engineered topology)
tshark -i eth1 -Y "lldp" -c 20

# Broadcast frame rate per second from a capture
tshark -r plant.pcapng -q -z io,stat,1,"eth.dst==ff:ff:ff:ff:ff:ff"

# Ring-buffer capture for the soak (50 files of about 200 MB)
sudo dumpcap -i eth1 -B 64 -b filesize:200000 -b files:50 -w /var/captures/soak.pcapng
```

Confirm display filter field names for your Wireshark version.

#### Controlled Background Load Test

Run on a test path between two test laptops, never to a PLC or field device. The goal is to prove that bulk traffic does not disturb the cyclic traffic that shares an uplink.

```bash
# Server on test laptop B
iperf3 -s

# Client on test laptop A: 60 s of UDP at 60 Mbit/s with 1400-byte datagrams
iperf3 -c 192.168.20.2 -u -b 60M -l 1400 -t 60
```

While the load runs, record cyclic inter-arrival statistics, controller diagnostics, and queue drop counters, and compare them with the idle baseline.

#### Firewall and Segmentation Negative Tests

Run from a test laptop placed in each source zone in turn:

```bash
# Expected allowed: should succeed
nc -z -w 2 192.168.30.10 4840 && echo "OPEN 4840 (expected)"

# Expected denied: should fail or time out
nc -z -w 2 192.168.30.10 502 && echo "UNEXPECTED: 502 open" || echo "blocked 502 (expected)"
```

Typical service ports to include in the flow matrix:

| Service | Port |
| --- | --- |
| EtherNet/IP explicit messaging | TCP and UDP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 |
| Modbus TCP | TCP 502 |
| OPC UA (default) | TCP 4840 |
| S7comm | TCP 102 |
| PROFINET acyclic RPC | UDP 34964 (cyclic and discovery use Layer 2, EtherType 0x8892) |
| TwinCAT ADS | TCP 48898, UDP 48899 for route discovery |
| PTP | UDP 319 and 320 (or Layer 2) |
| NTP | UDP 123 |
| SNMP | UDP 161 and 162 |
| SSH and HTTPS | TCP 22 and 443 |
| MQTT | TCP 1883, or 8883 with TLS |

Layer 2 protocols (PROFINET RT, EtherCAT, LLDP, MRP) are not routable and cannot be filtered by IP firewall rules. Verify instead that they stay inside their intended broadcast domains.

### Defects, Deviations, and Retest

```mermaid
flowchart LR
    A["Test fails"] --> B["Record evidence: logs, captures, screenshots"]
    B --> C["Classify severity A, B, or C"]
    C --> D["Assign owner and target date"]
    D --> E["Fix and document change"]
    E --> F["Retest failed case plus regression scope"]
    F --> G{"Pass?"}
    G -->|"No"| C
    G -->|"Yes"| H["Close item with signed record"]
    C -->|"Waiver requested"| I["Owner approves deviation in writing"]
    I --> H
```

| Severity | Meaning | Rule |
| --- | --- | --- |
| A (critical) | Safety impact, loss of a control function, a required redundancy that does not work, or a failure of a hold point | Must be fixed and retested before acceptance |
| B (major) | Degraded function, a workaround exists, or a non-critical requirement is unmet | Fix by an agreed date; may allow acceptance with a signed waiver |
| C (minor) | Labeling, documentation, or cosmetic issue | Track and close within the warranty or handover period |

Retest rules:

- Retest the failed case in full.
- Retest all cases that share the changed component, configuration, or path (regression scope).
- After any change to switch or controller configuration, re-run the configuration diff, then the affected functional tests.
- If a firmware version changes, re-run protocol, redundancy, and security tests for the affected device class.

### Worked Examples

#### Example 1: Ring Recovery Against Application Watchdogs

**Situation:** An MRP ring of eight switches serves drives with a 4 ms update time and a data hold factor of 6, so the shortest watchdog is $T_{wd,min} = 6 \times 4 = 24\ \text{ms}$. The agreed margin is $k = 1.5$, so the criterion is

$$t_{outage} \le \frac{24}{1.5} = 16\ \text{ms}$$

**Test:** A 1 kHz UDP probe runs across the ring while each link is disconnected in turn.

| Link removed | Lost packets | Outage (ms) | Result |
| --- | --- | --- | --- |
| SW1 to SW2 | 9 | 9 | Pass |
| SW4 to SW5 | 14 | 14 | Pass |
| SW8 to SW1 | 41 | 41 | Fail |

**Analysis:** Two links pass. The third link shows 41 ms, which exceeds the 24 ms watchdog, so a real drive would fault. Because the failure appears only on one link, the discriminating check is the configuration of the switches adjacent to it. The review finds that the switch on that link is a ring client set to a slower recovery profile than the rest. **Fix:** align the ring profile on all members, re-run the diff, and retest the entire ring (every link), since the profile affects all failure cases. A ring recovery profile that is acceptable for one set of devices may be too slow for tighter watchdogs, so the criterion must come from the shortest watchdog in the system.

#### Example 2: Cable Certification Surfaces a Marginal Link

**Situation:** 112 copper permanent links are certified to the specified class. Results:

| Result | Count |
| --- | --- |
| Pass with headroom above 3 dB | 109 |
| Pass with headroom below 1 dB | 2 |
| Fail (NEXT at one end) | 1 |

The failing link is reterminated, retested, and passes. The two marginal links are inspected, and one shows a connector with untwisted pairs too close to the termination. Reterminating restores a comfortable margin. Without headroom reporting, the marginal links would have passed and later failed under EMC stress, which is the same fault pattern that causes intermittent frame loss. Acceptance criteria should therefore include a minimum margin, not only pass/fail.

#### Example 3: Soak Test Finds a Latent Multicast Problem

**Situation:** The functional tests all pass, but the 72-hour soak shows EtherNet/IP I/O connection timeouts of the same duration at intervals near 260 to 270 seconds on one VLAN.

**Evidence:** The switch's multicast group table shows entries aging out and reappearing. A capture shows no IGMP general queries on that VLAN. The cause is a missing querier after a core switch replacement that restored configuration without the querier setting. **Fix:** configure exactly one querier per VLAN and add the querier to the switch replacement checklist. **Verification:** group entries remain stable across several multiples of 260 seconds, and queries appear in the capture. The functional tests were too short to see the 260-second period, which is why the soak is part of acceptance.

#### Example 4: Baseline Snapshot at Acceptance

At the end of a clean soak, the team records, per port: link speed, FCS and discard counters, optical receive power, broadcast and multicast rates, peak and mean utilization, and per-device cyclic inter-arrival statistics. When a drive intermittently drops six months later, comparing current counters with the baseline immediately shows one port with rising FCS errors and 2 dB less receive power than at commissioning. The baseline turns a lengthy investigation into a targeted cable and connector inspection.

### Common Pitfalls

- Starting higher-layer tests before the physical layer is certified, so results cannot be attributed.
- Writing acceptance criteria after seeing the results, or using subjective criteria ("works well").
- Testing only at idle, or only for minutes, so periodic and load-related faults remain hidden.
- Accepting "pass" for cabling without recording headroom or retaining native test files.
- Not testing every redundancy case, or not restoring after each fault and checking for loops and unexpected topology changes.
- Not comparing the redundancy outage against the shortest application watchdog.
- Forgetting negative security tests, so only permitted flows are verified.
- Running scans or load generators against live controllers.
- Failing to take configuration backups before testing or to compare running configuration with the approved baseline.
- Clearing counters without recording the starting values and time, then losing evidence.
- Treating the as-built documentation as optional, or handing over unverified drawings.
- Leaving temporary test settings in place (mirror ports, open firewall rules, test accounts, enabled debug services).
- Retesting only the failed item after a change, ignoring the regression scope.
- Skipping the replacement-device and restore tests, which are exactly the procedures used in the first real failure.
- Unrecorded waivers, where known defects are verbally accepted and later forgotten.

Behavior of commands, defaults, timers, and tools varies by product, firmware, and software version. Validate each value and procedure against the project specification and current vendor documentation before relying on it.

**Key Points**

- Define measurable acceptance criteria and a traceability matrix before testing, and gate each phase on signed evidence.
- Test from the bottom up: power and grounding, cabling, switch configuration, addressing, devices and protocols, redundancy, time, performance, security, and then a soak.
- Redundancy criteria must be derived from the shortest application watchdog, and every single-fault case must be tested, restored, and alarmed.
- A soak test finds periodic, load-related, and intermittent faults, but it cannot prove long-term reliability, so reliability targets come from design analysis.
- Record headroom and baselines, not only pass/fail, because baselines make future troubleshooting fast.
- Verify configuration against an approved baseline, and prove backup, restore, and device replacement before handover.
- Manage defects with severity classes, regression retests, and written waivers.

**Conclusion**

Commissioning checklists and acceptance tests convert a network design into demonstrated, documented performance. Structured phases, measurable criteria, calibrated tools, and signed evidence expose installation, configuration, and design faults while they are cheap to fix. They also leave the owner with baselines and procedures that shorten later diagnosis. The most valuable tests are often the least glamorous: certifying every cable with headroom, comparing configurations to a baseline, failing every redundant element on purpose, and running long enough to see the periodic faults.

**Related Topics**

- Factory acceptance test environment design and network emulation
- Cable certification parameters, test limits, and measurement uncertainty
- Fiber inspection, cleaning, and optical link budget analysis
- Redundancy protocol design and failover time analysis (MRP, DLR, RSTP, PRP, HSR)
- Baseline capture and continuous network monitoring
- Time synchronization verification
- Configuration management, backup, and change control
- IEC 62443 security verification and industrial network segmentation testing
- Functional safety communication validation within the safety lifecycle
- Failure patterns and root cause analysis for post-acceptance incidents