## Safety Network Verification


### Overview

Safety network verification is the set of analyses, tests, and documented evidence that show a functional-safety communication system detects every communication error that could lead to a dangerous failure, and that the system reaches a safe state within the required time when it does. It covers the safety protocol layer (for example PROFIsafe, CIP Safety, Safety over EtherCAT, openSAFETY), the underlying standard network, and the configuration that ties them together.

Two terms from IEC 61508 are used throughout:

- **Verification:** confirming, by examination and objective evidence, that the output of a lifecycle phase meets the requirements set for that phase (design, configuration, integration).
- **Validation:** demonstrating that the finished safety-related system meets the safety requirements specification in all respects, usually by testing in the real installation.

**Key Points**

- Safety communication is built on the **black channel** principle. The standard network is treated as untrusted, and the safety layer at each end detects every error independently.
- Verification therefore has two halves: proving the safety layer's detection mechanisms work, and proving the black channel stays within the assumptions the safety layer relies on (delay, load, topology).
- The result is evidence against a target: a safety integrity level (SIL), a performance level (PL), a residual error rate budget, and a safety function response time.
- This reference summarizes common practice. The governing standards, protocol specifications, device safety manuals, and the certifying body's requirements take precedence, and details vary by protocol version.

### Standards Landscape

| Standard | Role in safety network verification |
| --- | --- |
| IEC 61508 | Generic functional safety framework, safety lifecycle, SIL definitions, verification and validation requirements |
| IEC 61784-3 | Functional safety fieldbus profiles. Defines the communication error model, defense measures, residual error rate requirements, and per-profile parts (for example -3-2 CIP Safety, -3-3 PROFIsafe, -3-12 FSoE, -3-13 openSAFETY) |
| IEC 61784-3-x profile parts | Protocol-specific safety layer definitions |
| IEC 62061 / ISO 13849-1 | Machinery safety. Systems of safety-related control, SIL and PL targets |
| IEC 61511 | Process industry functional safety |
| IEC 61131-6 | Functional safety for programmable controllers |
| IEC 62443 | Industrial security. Increasingly considered together with safety communication |
| IEC 61850 / IEC 62280 | Domain-specific communication standards, for example in substations and railways |

Typical safety integrity targets expressed as average frequency of dangerous failure per hour (PFH) for high-demand or continuous mode:

| SIL | PFH range (per hour) |
| --- | --- |
| SIL 1 | ≥ $10^{-6}$ to < $10^{-5}$ |
| SIL 2 | ≥ $10^{-7}$ to < $10^{-6}$ |
| SIL 3 | ≥ $10^{-8}$ to < $10^{-7}$ |
| SIL 4 | ≥ $10^{-9}$ to < $10^{-8}$ |

Under ISO 13849-1, PL d broadly corresponds to SIL 2 and PL e to SIL 3.

### The Black Channel Principle

In the black channel approach, safety-relevant data is wrapped in a **safety protocol data unit (PDU)** by a safety communication layer at the sender, and checked by the matching layer at the receiver. Everything between the two endpoints (cabling, switches, routers, standard fieldbus stacks, wireless links) is the black channel, and it is not assumed to be safe.

(svg_diagram) shows the layering.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Black Channel Architecture (svg_diagram)</title>
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Black Channel Architecture (svg_diagram)</text>
<rect x="20" y="50" width="200" height="250" rx="8" fill="#e9f7ec" stroke="#2e7d32" />
<text x="120" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Safety Endpoint A</text>
<rect x="40" y="90" width="160" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="120" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety Function</text>
<rect x="40" y="145" width="160" height="60" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="120" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety Layer</text>
<text x="120" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">CRC, seq. no., timeout, ID</text>
<rect x="40" y="220" width="160" height="40" rx="5" fill="#f0f0f0" stroke="#666666" />
<text x="120" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Standard Stack</text>
<rect x="560" y="50" width="200" height="250" rx="8" fill="#e9f7ec" stroke="#2e7d32" />
<text x="660" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Safety Endpoint B</text>
<rect x="580" y="90" width="160" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="660" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety Function</text>
<rect x="580" y="145" width="160" height="60" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="660" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety Layer</text>
<text x="660" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">CRC, seq. no., timeout, ID</text>
<rect x="580" y="220" width="160" height="40" rx="5" fill="#f0f0f0" stroke="#666666" />
<text x="660" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Standard Stack</text>
<rect x="250" y="130" width="280" height="150" rx="8" fill="#222222" stroke="#000000" />
<text x="390" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Black Channel</text>
<text x="390" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">cables, switches, gateways,</text>
<text x="390" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">fieldbus, wireless, tunnels</text>
<text x="390" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">not assumed safe</text>
<line x1="200" y1="240" x2="250" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="240" x2="580" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M120,205 V320 H660 V205" fill="none" stroke="#2e7d32" stroke-width="2" stroke-dasharray="7,4" marker-end="url(#arr)" />
<text x="390" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">end-to-end safety PDU integrity (checked only at the endpoints)</text>
</svg>

**Consequences for verification**

- Standard network components do not need to be safety certified for the black channel to be used, but the safety layer's assumptions must hold.
- The verifier must show that the black channel does not exceed the conditions the safety layer was analyzed for, such as the maximum delay and the assumed error model.
- Anything that sits inside the safety layer boundary (safety stack, safety CRC code, safety parameters) needs full functional-safety evidence from the device or protocol vendor.

### Communication Error Model and Defense Measures

IEC 61784-3 defines the set of errors a safety communication system must be able to detect. For each error there is one or more defense measure in the safety layer.

| Communication error | Description | Typical defense measures |
| --- | --- | --- |
| Corruption | Bits in the message are altered | CRC (data integrity assurance), redundancy with cross-checking |
| Unintended repetition | An old message is delivered again | Sequence number, time stamp |
| Incorrect sequence | Messages arrive out of order | Sequence number, time stamp |
| Loss | A message is not delivered | Sequence number, time-out, feedback message |
| Unacceptable delay | The message arrives too late | Time-out (watchdog), time expectation |
| Insertion | A message appears that was never sent | Sequence number, connection authentication |
| Masquerade | A non-safety or wrong message appears as a safety message | Connection authentication, CRC covering identity data |
| Addressing | A safety message reaches the wrong receiver | Connection authentication (source and destination identity) |

The exact mapping of defense measures to error types differs by profile, so always confirm it in the profile specification and certification report.

#### How the Defense Measures Work

- **Sequence number (consecutive number):** a counter in each message that the receiver checks for the expected progression. Its width and update rule are profile-specific.
- **Time-out (watchdog):** the receiver expects a valid message within a defined time. If it does not arrive, the receiver treats the connection as failed.
- **Connection authentication:** each safety connection has a unique identity, formed from source address, destination address, and often a network or domain number, and covered by the CRC. Receivers reject messages whose identity does not match.
- **Data integrity assurance:** a safety CRC computed over data and identity fields. It is deliberately independent of the CRC of the standard network frame, because the standard CRC is part of the black channel.
- **Feedback message:** a return message from the receiver confirming receipt, used by some profiles to catch loss and insertion.
- **Redundancy with cross-checking:** two diverse channels or two diverse computations of the same data are compared.

### Residual Error Rate and Safety Integrity Budget

The safety communication layer contributes to the PFH of every safety function that uses it. A common conservative expression for its **residual error rate**, the rate at which an erroneous message could pass all checks undetected, is:

$$\Lambda_{SC} = m \cdot R(P_e) \cdot \nu$$

where:

- $m$ is the number of safety connections (messages in the system that must be considered)
- $R(P_e)$ is the residual error probability per message, derived from the CRC's weight distribution at a bit error probability $P_e$ (IEC 61784-3 uses a conservative value of $P_e = 10^{-2}$ for the black channel)
- $\nu$ is the number of safety messages per hour per connection

For an $n$-bit CRC, a rough estimate of the probability that a random corruption goes undetected is $2^{-n}$. A real analysis uses the polynomial's weight distribution and the message length [Inference: the $2^{-n}$ figure is only an order-of-magnitude approximation].

In IEC 61784-3 practice, the safety communication layer is typically allowed to consume only a small share of the SIL limit. A commonly cited allocation is 1 % of the maximum PFH for the SIL for the whole communication system [verify against the current edition of the standard]:

$$\Lambda_{SC} \le 0.01 \cdot PFH_{max}(SIL)$$

**Example**

Assume a SIL 3 application, where $PFH_{max} = 10^{-7}\,\mathrm{h^{-1}}$, so the budget is $10^{-9}\,\mathrm{h^{-1}}$. Assume 20 safety connections, a 10 ms update interval ($\nu = 3.6 \times 10^{5}$ messages per hour), and an assumed residual error probability per message of $R(P_e) = 2 \times 10^{-18}$ (an illustrative value that would come from the protocol's certified analysis):

$$\Lambda_{SC} = 20 \cdot 2\times10^{-18} \cdot 3.6\times10^{5} \approx 1.44\times10^{-11}\ \mathrm{h^{-1}}$$

This is far below $10^{-9}\,\mathrm{h^{-1}}$, so the budget is met with margin. Real residual error probabilities must come from the vendor's certificate or safety manual, not from this illustration.

A short script to automate this check across configurations:

```python
SIL_PFH_MAX = {1: 1e-5, 2: 1e-6, 3: 1e-7, 4: 1e-8}  # upper limit per hour

def residual_error_rate(m, r_pe, update_interval_s):
    nu = 3600.0 / update_interval_s          # messages per hour per connection
    return m * r_pe * nu

def check_budget(sil, m, r_pe, update_interval_s, share=0.01):
    lam = residual_error_rate(m, r_pe, update_interval_s)
    budget = share * SIL_PFH_MAX[sil]
    return lam, budget, lam <= budget

lam, budget, ok = check_budget(sil=3, m=20, r_pe=2e-18, update_interval_s=0.010)
print(f"Lambda_SC={lam:.3e} /h  budget={budget:.3e} /h  pass={ok}")
```

**Output**



```
Lambda_SC=1.440e-11 /h  budget=1.000e-09 /h  pass=True
```

#### System-Level PFH Allocation

The overall safety function PFH combines every subsystem in the chain:

$$PFH_{SF} \approx PFH_{sensor} + PFH_{comm} + PFH_{logic} + PFH_{actuator}$$

Verification therefore has to confirm that the communication contribution is included, the other subsystems' contributions come from certified data, and the sum meets the target SIL.

### Safety Function Response Time

The **safety function response time (SFRT)** is the maximum time from the event that demands the safety function to the safe state being reached. The communication system contributes up to two traversals (input side to logic, logic to output side).

$$T_{SFRT} = T_{in} + T_{net,in} + T_{logic} + T_{net,out} + T_{out}$$

Each term should use a **worst-case** value, including the full sampling or cycle period of each stage, because an event can occur immediately after a sample. A typical conservative decomposition for each network traversal is:

$$T_{net} = T_{dev,cycle} + T_{net,max} + T_{host,cycle}$$

- $T_{dev,cycle}$ is the update period of the safety device (including internal processing).
- $T_{net,max}$ is the worst-case network transmission delay, which comes from real-time performance testing or network analysis.
- $T_{host,cycle}$ is the safety controller's task cycle.

**Watchdog Sizing**

The safety layer's watchdog (time-out) must be larger than the worst-case legitimate delay, or the system trips spuriously. It must be small enough that the **fault reaction time** meets the SFRT:

$$T_{WD} > T_{net,max} + T_{margin} \qquad\text{and}\qquad T_{fault} = T_{WD} + T_{reaction}$$

A common design rule is to set the watchdog to a small multiple of the expected maximum delay, but the exact factor is application-specific [Inference].

**Example**

An emergency-stop function on a conveyor needs to stop within 100 ms. The worst-case terms are:

| Term | Value |
| --- | --- |
| Input sensing and filter ($T_{in}$) | 10 ms |
| Input device to host network traversal ($T_{net,in}$) | 12 ms |
| Safety logic cycle ($T_{logic}$) | 16 ms |
| Host to output device network traversal ($T_{net,out}$) | 12 ms |
| Output device and contactor ($T_{out}$) | 30 ms |

$$T_{SFRT} = 10 + 12 + 16 + 12 + 30 = 80\ \text{ms}$$

The 80 ms result leaves 20 ms of margin against the 100 ms requirement. If the verified watchdog on the input side is 40 ms and the loss of the input device happens right after a valid message, the fault reaction path is $40 + 16 + 12 + 30 = 98$ ms (watchdog, logic, output traversal, output stage), which is very close to the limit and would need a design review. This kind of calculation identifies which parameter to tighten.

### Verification Activities Across the Lifecycle

```mermaid
flowchart TD
    A[Safety requirements spec: SIL/PL, SFRT, safe states] --> B[Architecture: choose safety profile, topology, devices]
    B --> C[Design verification: certificates, safety manuals, conditions of use]
    C --> D[Configuration verification: addresses, parameters, watchdogs, signatures]
    D --> E[Black channel analysis: delay, load, topology, security]
    E --> F[Functional tests: safe state, reintegration, acknowledge]
    F --> G[Fault injection: corruption, loss, delay, repetition, insertion, masquerade]
    G --> H[Timing verification: measured SFRT and watchdog margin]
    H --> I[Robustness: load, topology change, power cycling]
    I --> J{All criteria met?}
    J -- Yes --> K[Validation report, signed configuration, release]
    J -- No --> L[Corrective action and change impact analysis]
    L --> D
    K --> M[Operation: diagnostics, proof tests, modification control]
```

#### 1. Design and Documentation Verification

- Confirm every safety device and safety controller has a valid certificate for the required SIL or PL, issued by an accredited body, and note the certificate scope: firmware versions, hardware revisions, protocol version.
- Read each device's **safety manual** and record its **conditions of use** (maximum cycle time, permitted topology, environmental limits, required diagnostics). Every condition must be traced to a design or test item.
- Confirm that the chosen protocol profile and version are consistent across the controller and all devices.
- Check the architecture for single points of failure that the safety layer does not cover, such as shared power or a shared clock source.
- Check segregation and protection of the black channel (VLANs, firewalls, zoning) as part of the security and availability argument.

#### 2. Configuration Verification

Configuration errors are a leading cause of safety network faults, so configuration checks are formal verification steps.

- **Address uniqueness:** every safety endpoint has a unique identity within its safety domain. Typical identity elements are the safety source and destination addresses in PROFIsafe, the Safety Network Number plus node address in CIP Safety, the Connection ID and Session ID in FSoE, and the Safety Domain Number plus safety node ID in openSAFETY.
- **Parameter verification:** compare the parameters actually in the device with the engineering project, for instance by checking the parameter CRC or signature the device reports.
- **Watchdog and update-time values:** confirm they match the timing analysis.
- **Ownership and locking:** confirm devices are bound to the intended controller and that configuration is locked against unauthorized changes.
- **Replaced-device procedure:** verify that a replacement device must be explicitly checked before it takes part in safety communication.

| Protocol | Configuration identity or signature elements (typical) |
| --- | --- |
| PROFIsafe | F_Source_Add, F_Dest_Add, F_WD_Time, F-parameter CRC |
| CIP Safety | Safety Network Number (SNN), node address (together forming a Unique Node ID), Safety Configuration ID (a CRC plus a time stamp) |
| FSoE | Connection ID, Session ID, slave address, safe parameter set |
| openSAFETY | Safety Domain Number, safety node ID, unique device identifier |

The elements above are examples, and names and exact fields can differ between protocol versions.

#### 3. Black Channel Analysis

The verifier shows that the standard network operates within the limits the safety layer expects:

- **Delay and jitter:** measured and analyzed worst-case network delay is below the watchdog with margin (real-time performance testing provides the evidence).
- **Bandwidth and load:** safety traffic is not starved. Typical measures are priority queuing, traffic segregation, storm control, and rate limiting.
- **Topology and reconfiguration:** a spanning-tree or ring redundancy reconfiguration must either complete before the watchdog expires or must be recognized as an acceptable cause of a safe-state transition.
- **Gateways and tunnels:** verify that any protocol conversion or tunneling preserves the safety PDU unmodified.
- **Wireless or WAN segments:** verify error rates and delay profile against the safety layer's assumptions, and treat the link as a black channel with higher error probability.
- **Security:** a manipulated safety message is an attack as well as a fault. IEC 62443 measures (zoning, access control, hardening) reduce the exposure of the black channel, but they do not replace the safety layer's own detection.

#### 4. Functional Verification

- Demonstrate each safety function end to end with real sensors and actuators.
- Verify the safe state of every output on communication loss, power loss, and device removal.
- Verify **passivation**, in which the receiver substitutes safe (fail-safe) values for the missing or invalid data, and the **reintegration** behavior, including whether an operator acknowledgment is required before restart.
- Verify diagnostic reporting: the controller and HMI should show a clear safety-communication fault.

#### 5. Fault Injection

Fault injection proves the defense measures work in the installed system, not only in the vendor's lab. Each error type from the error model is injected and the expected response is checked.

| Injected fault | Method | Expected result |
| --- | --- | --- |
| Corruption | Flip bits in safety PDU payload | Receiver detects the error, passivates, reports diagnostics |
| Loss | Drop one or more safety messages | Receiver reaches safe state within watchdog plus reaction time |
| Excessive delay | Delay messages beyond watchdog | Time-out triggers safe state |
| Repetition | Replay an earlier valid message | Receiver rejects duplicate (sequence check) |
| Resequencing | Swap message order | Receiver rejects out-of-order message |
| Insertion | Inject a well-formed frame with a wrong connection identity | Receiver rejects the frame |
| Masquerade | Send standard (non-safety) data formatted like a safety message | Receiver rejects message |
| Link break | Remove cable or power a switch off | Safe state within SFRT, and defined recovery behavior |

A low-cost way to emulate several black channel faults is a Linux bridge with `tc netem`, placed between the safety controller and the device. The result depends on the kernel and NIC, so the effect must be confirmed with a capture.

```bash
# Insert a Linux bridge between controller (eth1) and device (eth2)
ip link add br0 type bridge
ip link set eth1 master br0
ip link set eth2 master br0
ip link set br0 up; ip link set eth1 up; ip link set eth2 up

# Add delay and jitter in the controller-to-device direction
tc qdisc add dev eth2 root netem delay 20ms 5ms

# Then try one fault type at a time (replace the qdisc between tests)
tc qdisc change dev eth2 root netem loss 5%
tc qdisc change dev eth2 root netem duplicate 5%
tc qdisc change dev eth2 root netem delay 10ms reorder 25% 50%
tc qdisc change dev eth2 root netem corrupt 1%
```

`netem` corrupts packets at a random bit, and a corrupted frame is normally discarded by the standard Ethernet frame check sequence before the safety layer sees it. Because netem acts above the NIC's frame check, whether corruption is truly seen by the safety layer depends on the setup [Inference]. For rigorous corruption tests, use a hardware error injector or a tool that recomputes the Ethernet checksum so that only the safety CRC can catch the error.

Important practical rules:

- Inject faults on a test installation or during a controlled maintenance window, never on a live hazardous process.
- Define the expected response, including the diagnostic code, before running each test.
- Record the packet capture, device diagnostics, and observed time to safe state as evidence.
- Include a **negative control**, an injection run with no fault, to confirm the test setup itself does not cause trips.

#### 6. Timing Verification

- Measure the **actual SFRT** by stimulating an input (for example a physical switch or a signal generator) and measuring the output response with an oscilloscope or a logic analyzer across many repetitions.
- Compare the measured maximum to the calculated worst case and to the requirement. The measured maximum should lie below the calculation, and a measurement above it indicates a flaw in the model.
- Measure the real network delay and jitter distribution at the safety traffic's priority, under realistic and worst-case background load.
- Verify the **spurious trip margin**: the ratio between the watchdog and the observed maximum delay, since a trip that occurs only under load is a verification failure.

#### 7. Robustness and Availability Testing

- Network storm and overload tests (broadcast, multicast, unknown unicast).
- Switch and controller restart sequences, including startup order dependencies.
- Topology changes such as ring redundancy switchover.
- Electromagnetic and environmental testing as required by device conditions of use (generally covered in device certification, with installation checks on site).
- Long-duration runs to expose sporadic spurious trips.

#### 8. Validation and Release

- Prove each safety function in the final installation against the safety requirements specification.
- Record the final safety configuration signature or checksum of every device and the controller, together with firmware versions.
- Produce a validation report containing the test plan, results, deviations and their resolution, and sign-off.
- Lock the configuration and place the system under change control.

### Operation Phase

- **Diagnostics monitoring:** track counters such as safety CRC errors, sequence errors, and watchdog events. A rising rate is a warning of cabling, EMC, or load problems before it becomes a safety trip.
- **Proof tests:** periodic tests that verify the safety function, with intervals defined by the safety manuals and the PFH calculation.
- **Modification management:** any change to firmware, hardware, topology, parameters, or traffic must go through impact analysis. Safety signatures changing unexpectedly indicate an unauthorized or unintended modification.
- **Spare and replacement parts:** verify the revision and configuration identity before a replacement takes part in the safety function.

### Certification and Conformance Evidence

| Evidence | Issuer | Typical content |
| --- | --- | --- |
| Functional safety certificate for a device or stack | Accredited bodies such as TÜV, exida, UL (examples) | SIL or PL capability, PFH, hardware fault tolerance, safe failure fraction, firmware scope |
| Protocol conformance test report | Protocol organizations such as PI, ODVA, ETG, and test labs | Conformance of the protocol implementation to the specification |
| Interoperability test report | Test labs and consortia | Operation between devices from different vendors |
| Safety manual | Device vendor | Conditions of use, parameters, diagnostics, proof test intervals |
| Validation report | System integrator or machine builder | Evidence for the installed safety function |

A device conformance or certification result does not, by itself, validate an installed system. The integrator still has to verify the configuration, the black channel, and the system timing.

### Common Pitfalls

- **Duplicate or mis-set safety addresses** after copying a project or replacing a device.
- **Watchdog set too tight** (spurious trips) or **too loose** (SFRT exceeded).
- **Using the standard network's CRC as safety evidence.** Only the safety-layer CRC counts.
- **Ignoring gateways** that re-encode or buffer safety data.
- **Testing only the nominal case.** Faults, load peaks, and restarts are where safety networks fail.
- **Missing conditions of use**, such as a maximum cycle time or a restriction on switch types.
- **Forgetting revalidation after changes**, including seemingly harmless firmware updates.
- **Treating security and safety separately.** An unprotected black channel can undermine availability even when integrity is protected.

### Verification Checklist

1. Safety requirements specification with SIL or PL, SFRT, and safe states defined.
2. All devices certified for the required SIL or PL with firmware and revision scope recorded.
3. Safety manuals reviewed and conditions of use traced to design or test items.
4. Safety addresses and domain identities unique and documented.
5. Watchdog and update-time parameters derived from a timing analysis.
6. Residual error rate calculated and within the allocated budget.
7. Black channel delay, load, topology, and security analysis completed.
8. Functional tests passed for every safety function, including safe state and reintegration.
9. Fault injection tests passed for all error types in the communication error model.
10. SFRT measured and below the requirement with documented margin.
11. Robustness and long-duration tests passed.
12. Final configuration signatures recorded, validation report signed, change control active.

**Conclusion**

Safety network verification combines analysis and testing to show that a safety communication system detects every credible communication error and reaches the safe state in time. The black channel principle shifts the main burden to the safety layer's defense measures and to the integrator's proof that the standard network stays within the layer's assumptions. A defensible verification package ties together certified devices, a checked configuration, a residual error rate within budget, measured response times, fault-injection evidence, and a change-control process for the operating life of the system.

**Related Topics**

- Safety integrity level (SIL) and performance level (PL) determination and PFH calculation
- PROFIsafe, CIP Safety, Safety over EtherCAT, and openSAFETY protocol internals
- CRC polynomial selection and Hamming distance analysis for safety codes
- Fault injection tools and hardware error injectors for industrial networks
- Real-time performance testing and worst-case delay analysis of the black channel
- IEC 62443 security and the interaction of safety and security
- Safety configuration management, signatures, and device replacement procedures
- Proof testing and diagnostics monitoring in operation
- Functional safety assessment and certification processes