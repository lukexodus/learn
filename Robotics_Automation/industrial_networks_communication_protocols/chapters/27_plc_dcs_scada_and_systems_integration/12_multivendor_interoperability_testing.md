## Multi-Vendor Interoperability Testing


### Overview

**Multi-vendor interoperability testing** is the structured verification that devices, software, and networks from different manufacturers exchange data and behave correctly together in a defined industrial use case. The use case might be a PLC from one vendor controlling a drive from a second through a remote I/O station from a third, with a SCADA server from a fourth supervising everything.

Standards compliance is necessary but not sufficient for this. Two products that each pass certification can still fail to work together because of optional features, different defaults, ambiguous specification text, timing differences, or configuration errors. Interoperability testing closes that gap before commissioning, where failures cost far more.

**Note on accuracy:** Certification programs, tool names, protocol versions, and device behavior change over time and differ between vendors and firmware releases. Statements about specific programs or tools are based on commonly documented behavior. Verify them against the current documentation of the governing organization and the vendor.

---

### Foundations (Prerequisites)

We need these concepts first because interoperability failures are almost always diagnosed by locating which layer or concept two products disagree on. Without the vocabulary, a failure is just "it doesn't work."

| Prerequisite | One-to-two-sentence refresher | Why it is needed here |
| --- | --- | --- |
| Layered communication model (OSI / TCP-IP) | Communication is split into layers (physical, link, network, transport, application). Each layer has its own failure modes. | Lets you localize a fault (for example, a duplex mismatch vs. a wrong register address). |
| Client/server model | A client sends requests and a server answers (Modbus TCP, OPC UA Client/Server). | Role assignment determines which product must support which service. |
| Producer/consumer (provider/consumer) model | A device cyclically produces data that one or more consumers receive without per-message requests (EtherNet/IP implicit I/O, PROFINET IO). | Timing and connection-supervision behavior must match on both sides. |
| Publish/subscribe model | Publishers send to a broker or network topic and subscribers receive (MQTT, OPC UA PubSub). | Topic naming, state messages, and session handling must agree. |
| Cyclic vs. acyclic communication | Cyclic traffic repeats at a fixed period (process data). Acyclic traffic is on demand (parameters, diagnostics, alarms). | Each is tested differently: cyclic for timing, acyclic for correctness and robustness. |
| Device description files | Machine-readable files that describe a device to an engineering tool: GSDML (PROFINET), GSD (PROFIBUS), EDS (EtherNet/IP), ESI (EtherCAT), IODD (IO-Link), CSP+ (CC-Link), FDI packages (process instrumentation), OPC UA NodeSet XML (information models). | A wrong or mismatched file is a top cause of integration failures. |
| Data representation | Endianness (byte order), word order, data types, scaling, and quality/timestamp conventions. | Two devices can both be "correct" and still disagree on how a 32-bit float is laid out. |
| Determinism metrics | Cycle (update) time, jitter (variation of that period), and watchdog (timeout after missed data). | Interoperability includes behaving correctly in time, not only in content. |

**Checkpoint (answers at the end):**

1. In a producer/consumer exchange, what happens when the consumer stops receiving data for longer than its watchdog time?
2. Why can two compliant devices still disagree about a 32-bit float value in two Modbus registers?

---

### Concrete Scenario First

Consider a small bottling-line cell. The abstract principles in later sections all extract from this case.

- **Vendor A PLC:** PROFINET IO controller and OPC UA server.
- **Vendor B remote I/O:** PROFINET IO device (digital inputs, analog level sensor).
- **Vendor C drive:** PROFINET IO device with acyclic parameter access.
- **Vendor D SCADA:** OPC UA client with a historian.
- **Vendor E power meter:** Modbus TCP server polled by the PLC.

**Example failures found during integration testing:**

1. The drive's GSDML (device description) was imported at a schema version the engineering tool accepted, but the drive firmware exposed a different module list. The controller raised a module-difference alarm at startup.
2. The power meter sent 32-bit floats in CDAB word order. The PLC assumed ABCD and displayed values near $10^{25}$.
3. The SCADA client connected over OPC UA with `SignAndEncrypt`, but the PLC rejected the client certificate because its `ApplicationUri` did not match the URI in the certificate's Subject Alternative Name.
4. After a network interruption, the drive recovered but the remote I/O stayed in fault until power-cycled because it needed a controller reconnect sequence the PLC did not issue.

Each failure sits at a different level of interoperability, which is the basis of the layered model below.

---

### Core Definitions

| Term | Definition | Subject under test | Reference | Typical performer |
| --- | --- | --- | --- | --- |
| **Conformance testing** | Verifies that one implementation meets a specification. | One device (DUT) | Test tool or reference implementation | Vendor or accredited lab |
| **Interoperability testing** | Verifies that two or more implementations achieve a defined function together. | A set of devices | Defined use cases and expected behavior | Vendors jointly, labs, system integrators |
| **Interchangeability** | One vendor's device can replace another's without changing the rest of the system. | A device in a running system | Existing system behavior | Integrators, end users |
| **System integration testing (FAT/SAT)** | Verifies the specific assembled system and its application logic. | The whole system | Functional design specification | Integrator and customer |

These form a ladder of increasing strength: conformance, then interoperability, then interchangeability.

**Key Points**

- Conformance is necessary-but-not-sufficient evidence of interoperability.
- Conformance tests usually pair one device with a test tool. Interoperability tests pair real products and real configurations.
- A conformance certificate typically says nothing about your particular configuration, your cycle times, or your combination of optional features.

---

### Why Conformant Products Still Fail Together

| Root cause | Description | Example |
| --- | --- | --- |
| Optional features | The specification allows features to be omitted. | One device lacks a service the other requires. |
| Profile/version mismatch | Different specification revisions or profiles are implemented. | Deprecated OPC UA security policy offered by only one side. |
| Ambiguous specification text | Two valid readings exist. | Interpretation of an edge-case timeout. |
| Data encoding differences | Byte order, word order, string encoding, bit numbering, scaling. | Float word-swap; 0-based vs. 1-based register addresses. |
| Device description errors | File does not match firmware. | GSDML module list differs from device reality. |
| Timing differences | Update time, scan time, task jitter, watchdog factor. | Watchdog too tight for the controller's jitter. |
| Defaults differ | Each vendor ships different defaults. | Keying mode, security mode, multicast TTL. |
| State-machine differences | Startup, recovery, and mode-change sequences differ. | Device does not rejoin after link loss. |
| Network infrastructure | VLAN, IGMP snooping, QoS, MTU, duplex. | Multicast I/O stops at a router with TTL 1. |
| Security configuration | Certificates, trust lists, roles, time validity. | Certificate rejected as not yet valid due to clock error. |
| Vendor extensions | Proprietary behavior outside the standard. | Controller relies on a vendor-specific attribute. |

[Inference] Based on commonly reported integration experience, configuration and data-mapping errors occur more often in practice than outright protocol-stack defects. I cannot verify this with a quantitative source.

---

### Levels of Interoperability

Interoperability is layered. Testing each level separately speeds up fault isolation.

| Level | What must agree | Typical failure symptom | Primary detection method |
| --- | --- | --- | --- |
| 1. Physical / link | Media, speed, duplex, autonegotiation, connectors, link-layer features | CRC errors, link flapping, duplex mismatch | Switch port counters, cable test |
| 2. Network / transport | IP addressing, VLANs, QoS, multicast, MTU, TCP behavior | No connection, intermittent multicast loss | Packet capture, switch diagnostics |
| 3. Protocol / profile | Services, function codes, versions, conformance classes, timeouts | Service rejected, connection refused | Protocol dissector, conformance tool |
| 4. Data / semantic | Types, units, scaling, ranges, quality codes, information models | Plausible-looking wrong values | Tag-by-tag verification |
| 5. Behavioral / application | State machines, startup order, handshakes, interlocks, recovery | Faults after restart or failover | Scenario tests, sequence capture |
| 6. Security / operational | Certificates, authentication, roles, time sync, patching, logging | Secure sessions fail; audit gaps | Security tests, log review |

A duplex mismatch is a concrete level-1 example. If one port is forced to 100 Mbit/s full duplex and the other side autonegotiates, the autonegotiating side commonly falls back to half duplex. The result is late collisions and CRC errors that appear as intermittent higher-layer timeouts.

---

### Standards and Certification Ecosystem

Test artefacts exist for most industrial protocols. Use them as input evidence, not as a replacement for system-level interoperability tests.

| Protocol / domain | Governing body | Typical test or certification artefacts |
| --- | --- | --- |
| OPC UA | OPC Foundation | Profiles and facets, Compliance Test Tool (CTT, primarily server-oriented; client coverage varies by profile [Unverified]), certification labs, interoperability workshops, companion specifications |
| PROFINET / PROFIBUS | PROFIBUS & PROFINET International (PI) | PI test labs and certificates, GSD/GSDML files, conformance classes A/B/C, netload classes |
| EtherNet/IP (CIP) | ODVA | Conformance test software, ODVA-authorized test labs, plugfests, EDS files |
| EtherCAT | EtherCAT Technology Group (ETG) | EtherCAT Conformance Test Tool, plugfests, ESI files |
| IO-Link | IO-Link Community | IODD files, device and master test specifications |
| CC-Link IE | CC-Link Partner Association | Conformance testing, CSP+ profile |
| HART / FOUNDATION Fieldbus / FDI | FieldComm Group | Registration and conformance testing, FDI packages (IEC 62769), EDDL (IEC 61804) |
| Modbus | Modbus Organization | Published conformance test specification. Availability of formal certification varies [Unverified]. |
| DNP3 | DNP Users Group | IEEE 1815 conformance test procedures, subset levels |
| IEC 61850 | IEC TC 57, UCA International Users Group | IEC 61850-10 conformance testing, UCAIug certificates |
| MQTT Sparkplug | Eclipse Sparkplug Working Group | Sparkplug TCK (Technology Compatibility Kit) |
| Industrial cybersecurity | IEC 62443 / ISASecure | Component and system certifications |
| Time synchronization | IEEE / IEC | IEEE 1588 PTP, IEEE 802.1AS, IEC/IEEE 60802 TSN profile (publication status: verify current) |

The generic principle comes from the ISO/IEC 9646 conformance-testing methodology. It separates a statement of what an implementation supports from the tests that verify it. In practice that statement is a **capability sheet** (PICS-style document), and the same idea applies to every protocol in the table.

---

### Test Planning Process

```mermaid
flowchart TD
    A["Define use cases and interoperability requirements"] --> B["Inventory DUTs: model, HW rev, firmware, description files"]
    B --> C["Collect evidence: certificates, capability sheets, profiles"]
    C --> D["Gap analysis: optional features, versions, defaults"]
    D --> E["Design test matrix: pairs and configurations"]
    E --> F["Prepare isolated test bench and tooling"]
    F --> G["Execute test cases and capture evidence"]
    G --> H{"All verdicts pass?"}
    H -- "No" --> I["Triage defect: layer, owner, reproduction"]
    I --> J["Fix, configure, or document workaround"]
    J --> G
    H -- "Yes" --> K["Baseline interoperability matrix and sign-off"]
    K --> L["Regression on firmware or configuration change"]
    L --> E
```

#### Step Details

1. **Define use cases.** Write each required interaction as a testable statement. For example: "SCADA reads tank level every 500 ms with quality; PLC raises alarm within 2 s of limit violation."
2. **Inventory DUTs.** Record vendor, model, hardware revision, firmware version, description-file version, and configuration file hash for every device. Interoperability results are valid only for the exact versions tested.
3. **Collect evidence.** Gather certificates, declarations of conformity, and capability sheets. Note what each does not cover.
4. **Gap analysis.** Compare capability sheets pairwise. Flag unsupported optional features, mismatched profile versions, and differing defaults before testing.
5. **Design the test matrix.** See the combinatorial section below.
6. **Prepare the bench.** See the architecture section below.
7. **Execute and capture.** Record packet captures, logs, screenshots, and verdicts for every test case.
8. **Triage.** Assign each failure to a layer and an owner.
9. **Baseline.** Freeze the tested combination of versions into an interoperability matrix.
10. **Regression.** Re-run affected tests when any firmware, description file, or configuration changes.

#### Capability Sheet Template

| Item | Device A | Device B | Compatible? |
| --- | --- | --- | --- |
| Protocol and version |  |  |  |
| Role (client/server, controller/device) |  |  |  |
| Optional services supported |  |  |  |
| Security policies/modes |  |  |  |
| Min/max cycle or update time |  |  |  |
| Max connections/sessions |  |  |  |
| Data types and byte/word order |  |  |  |
| Device description file version |  |  |  |
| Redundancy features |  |  |  |

#### Test Case Template

| Field | Content |
| --- | --- |
| ID | TC-DATA-007 |
| Objective | Verify 32-bit float exchange between Vendor E meter and Vendor A PLC |
| Preconditions | Firmware versions recorded; register map approved; bench isolated |
| Steps | Set meter simulated value to 123.456; read registers 100-101; decode with declared word order |
| Expected result | PLC tag equals 123.456 within float32 tolerance; quality Good |
| Pass/fail criteria | Absolute error below 0.001 for 10 consecutive samples |
| Evidence | Packet capture file name and SHA-256 hash; PLC tag screenshot |
| Verdict / defects | Pass / Fail with defect reference |

---

### Test Environment Architecture

A dedicated, isolated bench is preferred over testing on a live network. It allows fault injection and passive capture without disturbing production.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="100%" role="img" aria-label="Multi-Vendor Interoperability Test Bench (svg_diagram)">
<title>Multi-Vendor Interoperability Test Bench (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Multi-Vendor Interoperability Test Bench (svg_diagram)</text>
<g stroke="#888888" stroke-width="2" fill="none">
<line x1="120" y1="102" x2="310" y2="188" />
<line x1="380" y1="102" x2="380" y2="188" />
<line x1="640" y1="102" x2="450" y2="188" />
<line x1="215" y1="216" x2="285" y2="216" />
<line x1="545" y1="216" x2="475" y2="216" />
<line x1="120" y1="330" x2="310" y2="244" />
<line x1="380" y1="330" x2="380" y2="244" />
<line x1="640" y1="330" x2="450" y2="244" stroke-dasharray="6 4" />
</g>
<g font-family="sans-serif" text-anchor="middle" fill="#111827">
<rect x="25" y="46" width="190" height="56" rx="6" fill="#dbeafe" stroke="#374151" />
<text x="120" y="68" font-size="13" font-weight="bold">Vendor A PLC</text>
<text x="120" y="88" font-size="12">IO controller, OPC UA server</text>
<rect x="285" y="46" width="190" height="56" rx="6" fill="#dcfce7" stroke="#374151" />
<text x="380" y="68" font-size="13" font-weight="bold">Vendor D SCADA</text>
<text x="380" y="88" font-size="12">OPC UA client, historian</text>
<rect x="545" y="46" width="190" height="56" rx="6" fill="#fef9c3" stroke="#374151" />
<text x="640" y="68" font-size="13" font-weight="bold">Reference Simulator</text>
<text x="640" y="88" font-size="12">CTT or open-source stack</text>
<rect x="25" y="188" width="190" height="56" rx="6" fill="#f3e8ff" stroke="#374151" />
<text x="120" y="210" font-size="13" font-weight="bold">Time Source</text>
<text x="120" y="230" font-size="12">NTP / PTP grandmaster</text>
<rect x="285" y="188" width="190" height="56" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="210" font-size="13" font-weight="bold">Managed Switch</text>
<text x="380" y="230" font-size="12">VLAN, IGMP, port mirror</text>
<rect x="545" y="188" width="190" height="56" rx="6" fill="#fee2e2" stroke="#374151" />
<text x="640" y="210" font-size="13" font-weight="bold">Fault Injector</text>
<text x="640" y="230" font-size="12">delay, loss, link cut</text>
<rect x="25" y="330" width="190" height="56" rx="6" fill="#ffedd5" stroke="#374151" />
<text x="120" y="352" font-size="13" font-weight="bold">Vendor B Remote I/O</text>
<text x="120" y="372" font-size="12">IO device, GSDML or EDS</text>
<rect x="285" y="330" width="190" height="56" rx="6" fill="#fce7f3" stroke="#374151" />
<text x="380" y="352" font-size="13" font-weight="bold">Vendor C Drive</text>
<text x="380" y="372" font-size="12">cyclic I/O + parameters</text>
<rect x="545" y="330" width="190" height="56" rx="6" fill="#cffafe" stroke="#374151" />
<text x="640" y="352" font-size="13" font-weight="bold">Protocol Analyzer</text>
<text x="640" y="372" font-size="12">Wireshark via TAP or mirror</text>
</g>
<text x="380" y="402" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Dashed line = passive capture path</text>
</svg>

#### Bench Components

| Component | Purpose | Notes |
| --- | --- | --- |
| Managed switch with port mirroring | Connects DUTs and copies traffic to the analyzer | A passive network TAP is preferable when timing must not be disturbed. Mirroring can drop frames under load. |
| Protocol analyzer | Capture and decode traffic | Wireshark ships dissectors for many industrial protocols. Useful display filters include `mbtcp`, `opcua`, `enip`, `cip`, `pn_rt`, and `pn_dcp`. |
| Reference implementation / simulator | Provides a known baseline peer | Options include the OPC Foundation CTT and open-source stacks such as open62541, Eclipse Milo, OpENer (EtherNet/IP), p-net (PROFINET), and SOEM (EtherCAT master). A lenient reference can hide defects. |
| Time source | Common clock for event correlation | NTP for coarse timestamps. PTP (IEEE 1588) where sub-millisecond agreement matters. |
| Fault injector | Inject delay, loss, reordering, link cuts | Linux `tc netem` suits IP-level impairment. For example, `tc qdisc add dev eth1 root netem delay 5ms 2ms loss 0.1%`. [Inference] A general-purpose OS is likely unsuitable for microsecond-accurate Layer-2 impairment of real-time traffic. |
| Process simulator / I/O simulator | Drives inputs and observes outputs | Disconnect real actuators and use simulated or safe loads. |
| Asset and version register | Traceability | Record firmware, hardware revision, and config hashes for every device. |

**Safety note:** Interoperability tests can drive outputs to unexpected states. Run bench tests with actuators disconnected or in a safe configuration. Run active scans and robustness tests only on the bench, because fragile embedded stacks can crash or lock up.

---

### Test Categories

#### 1. Discovery and Connectivity

- Link establishment at all supported speeds and duplex settings. Check port error counters after 10 minutes.
- Address assignment through each supported method (DHCP, DCP, BOOTP, static) and behavior when the address changes.
- Name resolution and naming-rule compliance (for example, PROFINET device-name character rules).
- Connection establishment from each role in each direction where applicable.
- Maximum simultaneous connections and behavior at the limit.

#### 2. Engineering Interoperability

- Import every description file (GSDML, EDS, ESI, IODD, NodeSet) into every target engineering tool and record warnings.
- Download configuration and verify the device reports the intended configuration.
- Upload or read back configuration and verify a lossless round trip.
- Check the module or slot list expected by the controller against what the device reports.
- Test engineering-tool version differences if the project uses more than one.

#### 3. Data Exchange Correctness

- Boundary values (minimum, maximum, zero, negative, NaN/infinity where permitted).
- Every data type used: Int16/UInt16, Int32, Float32, Float64, Boolean, strings, arrays, structures.
- Byte order and word order for multi-register values.
- Bit numbering inside words and bit-packed status fields.
- Scaling and engineering units, including offset and gain.
- String length, padding, and character encoding.
- Quality and timestamp propagation (Good/Uncertain/Bad; source vs. server timestamp).
- Writes: confirmation, rejection of out-of-range values, and read-back.

#### 4. Timing and Performance

- Measure actual cycle period and jitter at the configured update time.
- End-to-end latency from physical input to physical output through the whole chain.
- Behavior at the minimum and maximum supported update rates.
- Network load: background traffic, broadcast storms, and large acyclic transfers during cyclic operation.
- Watchdog tolerance: inject controlled frame loss and verify fault entry and recovery thresholds.

#### 5. State and Behavioral Tests

- Startup order permutations (controller first, devices first, simultaneous).
- Controller STOP/RUN transitions and the resulting device output states (hold last, fail-safe values).
- Link loss and recovery for each device, including ring or redundant paths.
- Power cycling each device while others stay up.
- Hot-swap or device replacement without engineering-tool intervention where claimed.
- Redundant controller or server switchover transparency.

#### 6. Diagnostics, Alarms, and Events

- Each device's diagnostic and alarm types reach the controller and SCADA with correct severity and text.
- Alarm acknowledgement and clearing behavior.
- Event ordering and timestamp consistency (sequence-of-events).
- Behavior when alarm queues overflow.

#### 7. Security

- Certificate handling: valid, expired, not-yet-valid, wrong name or URI, revoked or untrusted.
- Each supported security policy and mode, and rejection of disabled ones.
- Role and permission mapping: read-only users cannot write.
- Default credential and open-port review.
- Log content: failed logins and configuration changes are recorded.

#### 8. Time Synchronization

- Offset between devices after convergence: $\epsilon = t_A - t_B$.
- Behavior on grandmaster loss and failover.
- Timestamp consistency of the same physical event recorded by two devices.

#### 9. Robustness (Negative) Testing

- Malformed, truncated, and oversize frames.
- Unexpected function codes, services, or node identifiers.
- Rapid connect/disconnect cycles.
- Slow or stalled peers.
- Resource exhaustion (many sessions, subscriptions, or monitored items).

#### 10. Soak and Reliability

- Long-duration operation at representative load. See sample-size sizing below.
- Memory growth, connection leaks, and counter wraparound (for example, 16-bit sequence counters).

#### 11. Lifecycle and Regression

- Firmware upgrade and downgrade of each device while others are unchanged.
- Description-file revision changes.
- Replace-with-equivalent-product tests for interchangeability claims.

---

### Test Matrix Design and Coverage Math

#### Pair Counting

For $n$ implementations, the number of unordered device pairs is:

$$N_{pairs} = \binom{n}{2} = \frac{n(n-1)}{2}$$

If each pair must be tested with both role assignments (A as client and B as server, then reversed), the count is:

$$N_{directed} = n(n-1)$$

**Example:** With $n = 8$ implementations, $N_{pairs} = 28$ and $N_{directed} = 56$. Multiplying by firmware versions and configurations grows the matrix quickly. Prioritize pairs that actually connect in the target architecture rather than testing all pairs.

#### Configuration Space

If a scenario has $k$ parameters with $v$ values each, exhaustive coverage needs:

$$N_{exhaustive} = v^k$$

For $k = 4$ and $v = 3$, that is $3^4 = 81$ runs.

**Pairwise (all-pairs) testing** guarantees that every combination of values for every pair of parameters appears at least once. It typically needs far fewer runs. An orthogonal array of strength 2 known as L9 covers four 3-valued parameters in 9 runs.

**Example:** OPC UA client/server interoperability with four parameters:

| Parameter | Value 1 | Value 2 | Value 3 |
| --- | --- | --- | --- |
| A: Message security mode | None | Sign | SignAndEncrypt |
| B: Publishing interval | 100 ms | 500 ms | 1000 ms |
| C: Monitored node data type | Int32 | Double | String |
| D: Monitored items | 10 | 100 | 1000 |

| Run | A | B | C | D |
| --- | --- | --- | --- | --- |
| 1 | 1 | 1 | 1 | 1 |
| 2 | 1 | 2 | 2 | 2 |
| 3 | 1 | 3 | 3 | 3 |
| 4 | 2 | 1 | 2 | 3 |
| 5 | 2 | 2 | 3 | 1 |
| 6 | 2 | 3 | 1 | 2 |
| 7 | 3 | 1 | 3 | 2 |
| 8 | 3 | 2 | 1 | 3 |
| 9 | 3 | 3 | 2 | 1 |

Each column pair contains all nine value combinations exactly once. For example, run 4 means mode Sign, 100 ms publishing interval, Double node, 1000 monitored items.

**Limitation:** Pairwise coverage detects faults triggered by one or two parameters interacting. Faults requiring three or more specific values together can remain undetected. Add targeted tests for known high-risk combinations, such as the maximum item count with the fastest interval and full encryption.

---

### Timing Metrics and Statistical Confidence

#### Jitter

Measure the interval between consecutive cyclic frames, $\Delta t_i = t_{i+1} - t_i$. Common metrics:

$$J_{pp} = \max_i(\Delta t_i) - \min_i(\Delta t_i)$$

Also record the standard deviation and high percentiles (for example, the 99.9th). A pass criterion should be derived from the application requirement and the device watchdog, not from a generic number.

#### Update Time and Watchdog Examples

**PROFINET RT:** update time is the send clock multiplied by the reduction ratio. With a base send-clock unit of $31.25\ \mu s$, a send-clock factor of 32 gives a 1 ms send clock. A reduction ratio of 4 then gives:

$$T_{update} = 31.25\ \mu s \times 32 \times 4 = 4\ ms$$

The device declares a communication fault after the data hold factor times the update time without valid cyclic data. With a data hold factor of 3, that is 12 ms.

**EtherNet/IP:** the connection timeout derives from the Requested Packet Interval (RPI) and the timeout multiplier, which in the CIP encoding runs from 4x up to 512x. With RPI = 10 ms and a 4x multiplier, the timeout is 40 ms.

#### End-to-End Latency Budget

A simplified worst-case model sums each stage:

$$L_{total} = L_{input} + L_{net,in} + L_{ctrl} + L_{net,out} + L_{output}$$

**Example:** input filter 1 ms, network update 4 ms, controller worst case of two 10 ms scans (a change arriving just after a scan starts waits for the next scan, then executes), network update 4 ms, output delay 1 ms:

$$L_{total} = 1 + 4 + 20 + 4 + 1 = 30\ ms$$

This is a simplified model. Actual behavior depends on vendor task scheduling and I/O update mechanisms, so verify by measurement.

#### Sizing a Soak Test (Rule of Three)

If $n$ independent trials show zero failures, an approximate 95% upper confidence bound on the failure probability is:

$$p_{upper} \approx \frac{3}{n}$$

To demonstrate $p < 10^{-6}$ per cycle with zero observed failures requires about $n = 3 \times 10^6$ cycles. At a 1 ms cycle, that is 3000 s (50 minutes) of error-free operation. The calculation assumes independent trials. Real faults are often correlated (a burst of loss from one cause), so treat the result as a lower bound on required test duration. Longer soaks also catch slow leaks and counter wraparound.

---

### Protocol-Specific Test Procedures

**Note:** Details below reflect commonly documented behavior. Specific devices and firmware revisions may deviate.

#### Modbus TCP

**Prerequisite refresher:** Modbus TCP is a client/server protocol over TCP port 502. Each request carries an MBAP header (transaction ID, protocol ID, length, unit ID) followed by a function code and data. Registers are 16-bit.

**Test points:**

- Function code coverage: 01, 02, 03, 04, 05, 06, 15, 16 as claimed by the capability sheet.
- Exception responses: illegal function (01), illegal data address (02), illegal data value (03), server device failure (04).
- Address base: 0-based protocol addresses vs. 1-based documentation conventions (for example, 40001 notation).
- Quantity limits from the specification: read up to 125 holding registers, write up to 123 registers, read up to 2000 coils, write up to 1968 coils. Maximum TCP frame is 260 bytes.
- Unit ID handling: direct devices vs. gateways routing to serial slaves.
- Simultaneous client connections and idle-connection timeout.
- Word order and byte order for 32-bit and 64-bit values.

**Example:** Raw request and word-order decoding in Python.

```python
import socket
import struct


def _recv_exact(sock, n):
    data = b""
    while len(data) < n:
        chunk = sock.recv(n - len(data))
        if not chunk:
            raise ConnectionError("Connection closed by peer")
        data += chunk
    return data


def modbus_read_holding(host, unit, start, qty, port=502, timeout=2.0, tid=1):
    """Read holding registers (function code 0x03) using a raw MBAP frame."""
    pdu = struct.pack(">BHH", 0x03, start, qty)
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.sendall(mbap + pdu)
        r_tid, r_proto, r_len, r_unit = struct.unpack(">HHHB", _recv_exact(s, 7))
        body = _recv_exact(s, r_len - 1)
    if r_tid != tid or r_proto != 0:
        raise RuntimeError("Unexpected MBAP header in response")
    if body[0] & 0x80:
        raise RuntimeError(f"Modbus exception code {body[1]:#04x}")
    byte_count = body[1]
    return list(struct.unpack(f">{byte_count // 2}H", body[2:2 + byte_count]))


def decode_float32(regs):
    """Return the float32 value under each common register/byte ordering."""
    a, b, c, d = struct.pack(">HH", regs[0], regs[1])
    orders = {
        "ABCD (big-endian)": bytes([a, b, c, d]),
        "CDAB (word-swapped)": bytes([c, d, a, b]),
        "BADC (byte-swapped)": bytes([b, a, d, c]),
        "DCBA (little-endian)": bytes([d, c, b, a]),
    }
    return {name: struct.unpack(">f", raw)[0] for name, raw in orders.items()}


if __name__ == "__main__":
    # Registers as a word-swapped (CDAB) device would send 123.456
    for name, value in decode_float32([0xE979, 0x42F6]).items():
        print(f"{name:24s} {value:.6g}")
```

**Output** (the single-precision encoding of 123.456 is `0x42F6E979`; a CDAB device sends `0xE979` then `0x42F6`):

```text
ABCD (big-endian)        -1.88e+25
CDAB (word-swapped)      123.456
BADC (byte-swapped)      <implausible magnitude>
DCBA (little-endian)     <implausible magnitude>
```

Only one ordering yields a value inside the sensor's engineering range. The test verdict compares the decoded value with the injected simulator value, and the capability sheet must declare the order.

**Capture filter:** `tshark -i eth0 -f "tcp port 502" -Y "mbtcp"`

#### OPC UA

**Prerequisite refresher:** OPC UA is a client/server (and PubSub) framework with an information model. Sessions run over a secure channel using a security policy and message security mode. Servers expose nodes identified by namespace and identifier.

```mermaid
sequenceDiagram
    participant C as OPC UA Client (Vendor D)
    participant S as OPC UA Server (Vendor A PLC)
    C->>S: GetEndpoints over a discovery channel
    S-->>C: Endpoints with security policies and user token types
    C->>S: OpenSecureChannel with chosen policy and mode
    S-->>C: Channel established or certificate rejection
    C->>S: CreateSession then ActivateSession
    S-->>C: Session active after user token validation
    C->>S: CreateSubscription and CreateMonitoredItems
    S-->>C: Publish responses carrying data changes
```

**Test points:**

- Endpoint discovery returns the expected policies, modes, and user token types (anonymous, username, certificate, issued token).
- Security policies: current policies work. Deprecated ones (for example Basic128Rsa15 and Basic256) are disabled or deliberately allowed per project policy.
- Application instance certificate: `ApplicationUri` must match the URI entry in the certificate's Subject Alternative Name, and hostname/IP entries must match how clients connect. A mismatch commonly yields `BadCertificateUriInvalid`. Validity-period problems yield `BadCertificateTimeInvalid`.
- Trust-list management: manual trust, rejected-certificate store, and certificate renewal.
- Namespace handling: clients should resolve nodes by namespace URI, because namespace indexes can differ between servers and across restarts.
- Subscriptions: publishing interval, sampling interval, queue size, keep-alive, lifetime count, and revised values returned by the server.
- Limits: maximum sessions, subscriptions, monitored items, and continuation points.
- Information model: companion-specification NodeSet versions, mandatory vs. optional nodes, and engineering-unit/range properties.
- Reconnection and session recovery after link loss.

**Example:** Reading a value with namespace-URI resolution (the `asyncua` Python library; API details can differ between library versions).

```python
import asyncio
from asyncua import Client


async def main():
    url = "opc.tcp://192.168.10.20:4840"
    async with Client(url=url) as client:
        ns_idx = await client.get_namespace_index("urn:vendorA:plc:app")
        node = client.get_node(f"ns={ns_idx};s=Line1.Tank1.Level")
        data_value = await node.read_data_value()
        print(data_value)  # value, status code, and timestamps


asyncio.run(main())
```

Check the returned status code and timestamps, not only the value. A value with a Bad or Uncertain status must not be treated as good process data.

#### PROFINET IO

**Prerequisite refresher:** PROFINET IO uses an IO controller (usually the PLC), IO devices, and optionally an IO supervisor (engineering tool). Devices are identified by a station name assigned through DCP (Discovery and Configuration Protocol, a Layer-2 multicast protocol that is not routable). Description is in a GSDML file.

**Test points:**

- Name and IP assignment by DCP and persistence after power cycle.
- GSDML import in the engineering tool, then module and submodule plug comparison. Expected-vs-actual mismatches should produce the module-difference alarm, not a silent error.
- Conformance class capabilities: Class A (basic real-time), Class B (adds network diagnosis, such as SNMP and LLDP topology), Class C (adds isochronous real-time). Verify the project uses only claimed features.
- Update time range supported by each device, reduction ratio choices, and data hold factor tolerance.
- Acyclic record read/write (parameters, diagnostics) while cyclic traffic runs.
- Alarm types: diagnosis, process, pull/plug, return-of-submodule.
- LLDP topology agreement with the engineering plan (neighbor detection).
- Media Redundancy Protocol (MRP, IEC 62439-2) ring: verify recovery time against the configured recovery profile (commonly 500, 200, 30, or 10 ms) and device fault behavior during reconfiguration.
- Replace a device with the same type and verify automatic name/parameter assignment if the system relies on it.

**Capture filters:** `pn_rt`, `pn_dcp`, `pn_io`, `lldp`.

#### EtherNet/IP (CIP)

**Prerequisite refresher:** EtherNet/IP carries the Common Industrial Protocol over Ethernet. Explicit messaging uses TCP port 44818, and implicit I/O data uses UDP port 2222. An I/O connection is opened with a Forward_Open request and exchanges assembly data cyclically at a Requested Packet Interval (RPI).

**Test points:**

- EDS import and assembly instance selection (input, output, configuration).
- Connection types: exclusive owner, input only, listen only. Verify ownership conflicts and behavior when the owner disconnects.
- RPI limits, connection timeout multiplier, and fault behavior on timeout.
- Electronic keying (exact match, compatible, disabled). Test with a different firmware revision and a different vendor ID to confirm the expected acceptance or rejection.
- Multicast vs. unicast produced data, IGMP snooping behavior, and multicast TTL when traffic crosses a router (a TTL of 1 stops multicast at the first router).
- Explicit messaging for configuration and diagnostics during I/O operation.
- Ring or DLR (Device Level Ring) recovery behavior if used.

**Capture filters:** `enip`, `cip`.

#### MQTT with Sparkplug

**Prerequisite refresher:** MQTT is a broker-based publish/subscribe transport. Sparkplug defines a topic namespace, payload encoding, and state-management messages on top of MQTT.

**Test points:**

- Topic namespace (`spBv1.0/<group>/<message type>/<edge node>/[<device>]`) and message types: NBIRTH, NDEATH, DBIRTH, DDEATH, NDATA, DDATA, NCMD, DCMD, STATE.
- Birth/death: NDEATH delivered as the MQTT Last Will when the connection drops ungracefully.
- Sequence handling: message sequence numbers (0 to 255 wraparound) and birth/death sequence numbers.
- Rebirth request handling when a host application joins late or detects a gap.
- Payload metric data types, aliases, and timestamps.
- Broker-specific behavior: session expiry, retained messages, and quality-of-service levels.
- Run the Eclipse Sparkplug TCK as conformance evidence, then test the actual edge-node and host-application pair.

#### SCADA Telemetry Protocols (DNP3 and IEC 61850, Summary)

- **DNP3:** subset/level of implementation, class 0/1/2/3 polling, event buffer sizes and overflow behavior, unsolicited response enablement, time synchronization procedure, and secure authentication where claimed.
- **IEC 61850:** MMS client/server data models, GOOSE publishing/subscribing and timing, reporting control blocks (buffered vs. unbuffered), SCL configuration file import (ICD/CID), and time synchronization quality.

---

### PLC, DCS, and SCADA Integration Tests

System-level tests verify the whole data path, not only the protocol.

| Interface | Typical protocols | Key interoperability checks |
| --- | --- | --- |
| PLC to SCADA | OPC UA, Modbus TCP, DNP3 | Tag-by-tag mapping, quality, update rate, write-back confirmation |
| DCS to package-unit PLC | Modbus, PROFIBUS/PROFINET gateways, OPC UA | Handshake signals, interlocks, fail-safe values on communication loss |
| DCS/SCADA to historian | OPC UA, vendor interfaces | Timestamps, store-and-forward after outage, historical backfill without duplicates |
| Alarm system integration | OPC UA Alarms & Conditions, vendor interfaces | Priority and severity mapping, acknowledge and shelve behavior (alarm management per ISA-18.2 / IEC 62682) |
| Time synchronization | NTP, PTP | Sequence-of-events ordering across controllers |
| Legacy OPC Classic | OPC DA/HDA over COM/DCOM | DCOM security and authentication settings. Windows DCOM hardening updates have affected OPC Classic deployments, so verify current vendor guidance. |

#### Tag-to-Tag Verification Example

| Tag | Source device and address | Destination tag | Type / unit / range | Test value | Expected | Quality | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| TK1_LEVEL | Vendor B AI ch.0 | SCADA `Line1.Tank1.Level` | Float / % / 0-100 | 62.5 | 62.5 ± 0.1 | Good | Pass |
| TK1_HI_ALM | PLC `DB10.DBX0.1` | SCADA alarm `Tank1.High` | Bool / - | 1 | Alarm active, priority High | Good | Pass |
| P1_CMD_START | SCADA write | Vendor C drive control word bit 0 | Bool | 1 | Drive starts; status bit 3 reads back | Good | Fail |

Verify each tag in both signal directions where applicable, and test the loss case: when communication is cut, SCADA tags should become Bad or stale within the specified time rather than freezing at the last value.

---

### Defect Triage

```mermaid
flowchart TD
    S["A-B interaction fails"] --> L["Localize layer using packet capture"]
    L --> C{"Configuration matches both description files?"}
    C -- "No" --> C1["Correct configuration and retest"]
    C -- "Yes" --> R{"Does A work with reference implementation?"}
    R -- "No" --> RA["Likely defect or limitation in A"]
    R -- "Yes" --> RB{"Does B work with reference implementation?"}
    RB -- "No" --> RB1["Likely defect or limitation in B"]
    RB -- "Yes" --> AMB["Spec ambiguity, optional feature mismatch, or untested combination"]
    AMB --> ESC["Joint vendor session, standards body clarification, documented workaround"]
```

This flow is a heuristic, not proof. A lenient reference implementation can accept behavior that is technically non-compliant, and a strict one can reject behavior that real products legitimately use. Treat reference results as one input among several.

| Observation pattern | Likely cause |
| --- | --- |
| Works at low load, fails at high load | Resource limit, jitter, or watchdog threshold |
| Works after power cycle, fails after link recovery | State-machine recovery gap |
| Values plausible but wrong | Byte/word order, scaling, or address offset |
| Fails only with security enabled | Certificate, clock, or policy mismatch |
| Fails only across a router | Multicast TTL, Layer-2-only protocol, or firewall rule |
| Fails after one device's firmware update | Behavior change or default change in that release |

---

### Evidence, Reporting, and Traceability

Each result should be reproducible by a third party. Keep:

- Packet captures per test case, with SHA-256 hashes recorded in the report (for example, `sha256sum capture_TC-DATA-007.pcapng`).
- The exact firmware, hardware revision, description-file version, and configuration hash of every DUT.
- Tool versions (engineering tool, analyzer, test tool, scripts).
- Pass/fail verdicts against stated criteria, plus defect references and workarounds.

#### Interoperability Matrix (Sample)

| Pair (Controller - Device) | Versions tested | Cyclic I/O | Acyclic params | Alarms | Recovery | Security | Verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Vendor A PLC - Vendor B I/O | FW 4.2 / FW 1.8 | Pass | Pass | Pass | Pass | n/a | Pass |
| Vendor A PLC - Vendor C drive | FW 4.2 / FW 3.0 | Pass | Pass | Pass | Fail | n/a | Conditional (workaround WA-03) |
| Vendor D SCADA - Vendor A PLC | v9.1 / FW 4.2 | Pass | n/a | Pass | Pass | Pass | Pass |

A **Conditional** verdict must name the workaround and the version range for which it is valid.

---

### Automation and Regression

Repeatable tests are cheap to re-run on every firmware or configuration change. Typical automation components:

- A scripted harness (for example, Python with `pytest`) that drives simulators and queries devices.
- Hardware-in-the-loop markers so tests that need the physical bench are separate from pure logic tests.
- Stored baseline results to detect behavior changes between firmware releases.

```python
import pytest
from modbus_probe import modbus_read_holding, decode_float32

DECLARED_ORDER = "CDAB (word-swapped)"  # from the approved capability sheet


@pytest.mark.hil
def test_meter_float_in_engineering_range():
    regs = modbus_read_holding("192.168.10.21", unit=1, start=100, qty=2)
    value = decode_float32(regs)[DECLARED_ORDER]
    assert 0.0 <= value <= 100.0
```

Run the regression subset triggered by the changed element: a drive firmware change reruns every test involving that drive, while a certificate renewal reruns the security tests.

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Treating certificates as proof of system-level interoperability.
- Testing only the happy path and skipping startup order, recovery, and negative cases.
- Testing with unrecorded or mismatched firmware and description-file versions.
- Relying on a single reference implementation as the source of truth.
- Using production networks for fault injection.
- Ignoring quality and timestamp semantics because the values look correct.
- Letting the bench drift from the as-built network (VLANs, switch settings, QoS).

**Best practices**

- Require capability sheets from every vendor before testing and perform a gap analysis first.
- Test each interoperability level separately to isolate faults.
- Keep a versioned interoperability matrix and re-baseline on every change.
- Include vendors in joint sessions for defects that fall between products.
- Test failure and recovery as thoroughly as normal operation.
- Define acceptance criteria numerically from application requirements.
- Archive captures and configuration hashes for traceability.

---

### Checkpoint Answers

1. The consumer declares a communication fault and typically moves its outputs to configured fail-safe or hold values. The producer-side and consumer-side watchdog settings must be compatible for recovery to work.
2. The standard defines 16-bit registers but not how a 32-bit value is split across two registers. Vendors may order the words and bytes differently (ABCD, CDAB, BADC, DCBA), so both devices can follow the specification and still disagree.
3. *(Self-check)* Why does pairwise testing not guarantee detection of every fault? Because faults that need three or more specific parameter values together may never appear in a pairwise set.
4. *(Self-check)* Why use the rule of three for soak tests? It gives an approximate upper bound on failure probability from a zero-failure run, which sets a minimum duration for a stated reliability claim.

---

### Key Points

- Conformance proves one device meets a specification. Interoperability proves specific products work together in a specific configuration.
- Organize testing by level (link, network, protocol, data, behavior, security) to localize failures quickly.
- Use an isolated bench with passive capture, a reference implementation, a time source, and fault injection.
- Combine pairwise configuration coverage with targeted tests for high-risk combinations.
- Test timing, failure, and recovery, not only data correctness.
- Record exact versions and keep evidence. Results apply only to the versions tested.
- Rerun affected tests whenever firmware, description files, or configuration change.

### Conclusion

Multi-vendor interoperability testing turns "each product is certified" into "this assembled system works." It does so by planning from use cases, comparing capabilities up front, exercising each interoperability level on an instrumented bench, and keeping traceable evidence tied to exact versions. The investment pays off at commissioning, where integration defects are otherwise found under schedule pressure and on live equipment.

### Related Topics

**Next Steps**

- Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) procedures
- OPC UA security configuration and certificate lifecycle management
- PROFINET and EtherNet/IP commissioning and diagnostics
- Network redundancy testing (MRP, DLR, PRP/HSR)
- Time synchronization design with PTP and TSN profiles
- IEC 62443 security requirements and certification
- Alarm management (ISA-18.2) and SCADA alarm integration testing
- Device description file authoring and validation (GSDML, EDS, ESI, NodeSet)
- Hardware-in-the-loop and digital-twin test automation
- Industrial network monitoring and anomaly detection