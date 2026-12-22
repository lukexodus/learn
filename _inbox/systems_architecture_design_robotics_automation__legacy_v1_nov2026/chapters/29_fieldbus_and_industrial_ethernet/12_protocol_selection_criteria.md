## Protocol Selection Criteria


### Overview

Selecting a fieldbus or industrial Ethernet protocol is a system-architecture decision. It fixes the achievable control-loop timing, the device catalog, the safety and security options, the engineering toolchain and the long-term maintenance cost of a robot cell or production line. No single protocol is best everywhere. The right choice comes from structured requirements, hard-constraint filtering, quantitative budgeting and then weighted comparison of the remaining candidates, followed by validation on real hardware.

Two terms are used throughout:

- **Cycle time:** the period at which process data is exchanged between a controller and its devices.
- **Jitter:** the variation in the timing of that exchange.

**Key Points**

- Treat selection as a pipeline. Capture requirements, apply hard gates, budget timing and bandwidth, score the survivors, then pilot.
- Determinism (bounded latency and jitter) matters more than raw bit rate for motion control.
- Ecosystem factors often outweigh technical differences. These include controller and robot vendor support, the device catalog, tooling and regional support.
- Safety, security and lifecycle are first-class criteria and should be screened early.
- Figures in this reference are typical or illustrative. Actual performance depends on implementation, hardware and configuration, so verify against vendor documentation and measurements.

### Selection Process

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Protocol Selection Funnel (svg_diagram)</text>
<polygon points="40,50 720,50 680,115 80,115" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="78" text-anchor="middle" font-weight="bold" fill="#111111">1. Requirements and Hard Gates</text>
<text x="380" y="98" text-anchor="middle" fill="#111111">timing | safety | topology | device availability | environment</text>
<polygon points="80,125 680,125 640,190 120,190" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="380" y="153" text-anchor="middle" font-weight="bold" fill="#111111">2. Quantitative Budgeting</text>
<text x="380" y="173" text-anchor="middle" fill="#111111">bandwidth | latency | node count | topology delay</text>
<polygon points="120,200 640,200 600,265 160,265" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="380" y="228" text-anchor="middle" font-weight="bold" fill="#111111">3. Weighted Scoring and TCO</text>
<text x="380" y="248" text-anchor="middle" fill="#111111">ecosystem | cost | openness | diagnostics | security</text>
<polygon points="160,275 600,275 570,318 190,318" fill="#e9d5ff" stroke="#7e22ce" stroke-width="2" />
<text x="380" y="302" text-anchor="middle" font-weight="bold" fill="#111111">4. Pilot and Validation</text>
</svg>

```mermaid
flowchart TD
    A["Capture requirements"] --> B{"Hard gates passed?"}
    B -- "No" --> X["Eliminate candidate"]
    B -- "Yes" --> C["Budget bandwidth and latency"]
    C --> D{"Timing budget met with margin?"}
    D -- "No" --> X
    D -- "Yes" --> E["Weighted scoring and TCO"]
    E --> F["Rank candidates"]
    F --> G["Pilot on real hardware"]
    G --> H{"Measured results meet requirements?"}
    H -- "No" --> I["Revisit weights or next candidate"]
    I --> E
    H -- "Yes" --> J["Freeze selection and document rationale"]
```

### Requirements Capture

Write each requirement as a measurable statement before looking at protocols.

| Category | Questions to Answer | Example Requirement |
| --- | --- | --- |
| **Timing** | Required cycle time? Maximum latency? Maximum jitter? | Servo loop update at 1 ms, jitter under 10 µs |
| **Synchronization** | Do axes need a shared time base? | Coordinated motion of 6 axes |
| **Scale** | Number of nodes? Process data per node? | 40 devices, 16 bytes in and 16 bytes out each |
| **Topology** | Line, star, ring, tree? Cable lengths? Redundancy? | Line in a robot arm, ring for the cell backbone |
| **Safety** | Is safety communication over the network needed? Which level? | PL d / SIL 2 over the same network |
| **Security** | Which zones and conduits? Authentication needed? | Encrypted link to IT, segmented cell |
| **Device ecosystem** | Do the required drives, I/O, sensors, grippers exist natively? | Specific servo drive family must be supported |
| **Controller** | Which PLC, motion controller or robot controller will be master? | Robot controller supports a defined set of protocols |
| **Environment** | Temperature, vibration, EMC, ingress protection, washdown | IP67 field devices, moving cables |
| **Diagnostics** | What must be visible to maintenance? | Topology view, cable fault location |
| **Lifecycle** | Expected service life? Spare parts? | 15-year availability |
| **Commercial** | Budget, licensing, in-house skills | Existing team trained on one toolchain |

### Hard Gates (Pass/Fail Criteria)

Hard gates remove candidates before any scoring. Scoring a protocol that cannot meet a gate wastes effort and can hide a showstopper behind a good weighted average.

Typical gates:

- Does the protocol support the **required safety protocol** over the same network, or must a separate safety network be added?
- Can it meet the **minimum cycle time** with the planned node count?
- Is there a **native interface** on the chosen controller or robot?
- Is the **required device** (for example a specific drive or gripper) available with that interface?
- Does it support the required **topology and redundancy** (for example ring redundancy)?
- Does it meet the **environmental and certification** requirements (for example hazardous-area approvals)?

### Technical Criteria

#### 1. Determinism and Timing

| Concept | Meaning | Why It Matters |
| --- | --- | --- |
| Cycle time | Period of cyclic data exchange | Sets the control-loop update rate |
| Latency | Delay from producer to consumer | Sets reaction time of interlocks and closed loops |
| Jitter | Variation of cycle or latency | Degrades closed-loop quality, especially in motion |
| Synchronization accuracy | Time offset between devices | Sets coordinated-motion quality |

Common approaches to determinism:

- **Processing on the fly (EtherCAT):** a single frame passes through all devices, and each device reads and writes its data as the frame passes. A hardware-based **distributed clocks** mechanism synchronizes devices.
- **Time-slot scheduling (PROFINET IRT, SERCOS III, POWERLINK):** dedicated time slots separate real-time and non-real-time traffic. Some variants need special hardware support.
- **Prioritized Ethernet (PROFINET RT, EtherNet/IP):** standard Ethernet with priority tagging (VLAN priority, DSCP) and managed switches. Behavior depends on network load and switch design. EtherNet/IP can add IEEE 1588 time synchronization (CIP Sync) for motion.
- **Time-Sensitive Networking (TSN):** IEEE 802.1 standards for scheduled traffic, time synchronization and frame preemption on standard Ethernet. Several industrial protocols are adopting it.

Indicative cycle-time ranges (typical; actual values depend on device hardware, node count and configuration):

| Class | Typical Cycle Time | Typical Use |
| --- | --- | --- |
| Servo and motion control | 31.25 µs to 1 ms | Coordinated axes, CNC, robot joints |
| Discrete and process I/O | 1 ms to 10+ ms | PLC to I/O blocks, valve terminals |
| Parameterization, diagnostics | 10 ms to seconds | Acyclic data, configuration |
| Supervisory and cloud | 100 ms to minutes | SCADA, MES, analytics |

#### 2. Bandwidth and Network Load Budget

Ethernet frames carry fixed overhead. On the wire, each frame has 8 bytes of preamble, a 14-byte header, a 4-byte frame check sequence and a 12-byte inter-frame gap. That is 38 bytes of overhead per frame, and the minimum payload is 46 bytes (padded if smaller), so the smallest frame occupies 84 bytes on the wire.

The wire time of a frame is:

$$t_{frame} = \frac{8 \cdot N_{wire}}{R}$$

where $N_{wire}$ is the number of bytes on the wire and $R$ is the link rate. At 100 Mbit/s, a minimum frame takes $8 \cdot 84 / 10^8 = 6.72$ µs and a maximum-size frame (1538 bytes on the wire) takes about 123 µs.

Link utilization for cyclic traffic is:

$$U = \frac{\sum_i 8 \cdot N_{wire,i} \cdot f_i}{R}$$

where $f_i$ is the frame rate of stream $i$.

**Example**

Compare two exchange styles for 40 devices, each with 16 bytes of inputs and 16 bytes of outputs, on a 100 Mbit/s link with a 1 ms cycle:

*Style A: one frame per device per direction (typical of producer/consumer-style protocols).* This gives $40 \times 2 = 80$ frames per cycle. Assuming each is a minimum-size frame (84 bytes on the wire; UDP/IP-based exchanges add 28 bytes of IP and UDP headers plus protocol overhead, so real frames can be larger):

$$U = \frac{80 \cdot 84 \cdot 8}{10^8 \cdot 10^{-3}} = \frac{53{,}760\ \text{bit}}{100{,}000\ \text{bit}} \approx 53.8\%$$

*Style B: one summation frame for all devices (EtherCAT-style).* The 40 devices contribute $40 \times (16 + 16) = 1280$ bytes of process data to one telegram. On the wire: 14 (header) + 2 (EtherCAT header) + 10 (datagram header) + 1280 (data) + 2 (working counter) + 4 (FCS) + 8 (preamble) + 12 (gap) = 1332 bytes:

$$t_{frame} = \frac{8 \cdot 1332}{10^8} \approx 106.6\ \mu s \quad\Rightarrow\quad U \approx 10.7\%$$

This shows why frame structure matters. A protocol that sends many small frames pays the per-frame overhead repeatedly, while one that aggregates devices into a single frame uses far less bandwidth at the same cycle time. Switch-based protocols also benefit from full-duplex links and per-port isolation, so utilization must be evaluated per link, especially at the controller port where all device traffic converges.

#### 3. Latency Across Topology

For a switched network, a first-order estimate of one-way latency over $h$ hops is:

$$L \approx \sum_{k=1}^{h} \left( t_{frame} + t_{sw,k} + t_{prop,k} \right)$$

where $t_{sw,k}$ is the switch forwarding latency and $t_{prop,k}$ the cable propagation delay (about 5 ns per metre in copper). Store-and-forward switching adds a full frame time per hop. In line topologies where each device forwards frames (as in EtherCAT or in daisy-chained PROFINET devices), per-device forwarding delay accumulates with node count. [Inference] The per-device figure depends on the hardware and PHY, and is typically in the range of hundreds of nanoseconds to a few microseconds. Take it from the device datasheet.

#### 4. Topology and Physical Layer

| Aspect | Considerations |
| --- | --- |
| **Topology** | Line (low cabling, but failure of one node can split the network unless redundancy exists), star (switch-based, easy isolation), ring (media redundancy), tree (hierarchical segmentation) |
| **Redundancy** | Media Redundancy Protocol (MRP) for PROFINET rings, Device Level Ring (DLR) for EtherNet/IP, cable redundancy options for EtherCAT, PRP/HSR for seamless redundancy |
| **Medium** | Copper twisted pair (typically 100 m per segment for 100BASE-TX), fiber for distance and EMC isolation |
| **Connectors** | RJ45 for cabinet use, M12 for field devices with higher ingress protection |
| **Power** | Separate supply, or power delivered with data (EtherCAT P, Power over Ethernet variants) |
| **Single Pair Ethernet** | 10BASE-T1L and the Ethernet-APL profile bring long-reach Ethernet to process-instrument environments |
| **Moving cables** | Robot arms and drag chains need flex-rated cable and connector choices |

#### 5. Synchronization for Motion

Coordinated multi-axis motion requires that all axes act on a common time reference. Mechanisms include:

- **EtherCAT distributed clocks:** hardware time stamping in each device with a common system time. Sub-microsecond synchronization is commonly cited.
- **PROFINET IRT:** a synchronized communication cycle with scheduled slots.
- **IEEE 1588 Precision Time Protocol:** used by CIP Sync and other protocols for distributed time.
- **TSN time synchronization (IEEE 802.1AS):** a profile of PTP for TSN networks.

If axes do not need a common time base (for example, independent conveyors), a prioritized-Ethernet solution is often adequate and cheaper.

#### 6. Functional Safety Integration

| Protocol Family | Safety Protocol |
| --- | --- |
| PROFINET / PROFIBUS | PROFIsafe |
| EtherNet/IP / DeviceNet | CIP Safety |
| EtherCAT | Fail Safe over EtherCAT (FSoE) |
| CC-Link IE | CC-Link IE Safety |
| SERCOS III | CIP Safety on SERCOS |
| POWERLINK | openSAFETY |

These safety protocols use the **black channel** principle: the safety layer provides end-to-end integrity (sequence numbers, CRCs, timeouts), so the underlying network is not part of the safety function. Selection questions include:

- Are certified safety devices (light curtains, safety drives, safety I/O) available for the candidate protocol?
- Is the safety controller from the same vendor family as the standard controller?
- Can safety and standard traffic share the same cable, or is a separate network mandated by the plant policy?

Confirm certification levels (SIL, PL) in the devices' safety manuals.

#### 7. Security

| Layer | Considerations |
| --- | --- |
| Protocol capabilities | Authentication, integrity and encryption options, such as CIP Security, PROFINET security classes and OPC UA security modes. Device support varies. |
| Network design | Segmentation and conduits following IEC 62443 zones and conduits |
| Device hardening | Disabling unused services, firmware signing, credential management |
| Operations | Patch process, logging, remote-access policy |

Many legacy protocols have no authentication, so compensating controls (segmentation, firewalls, one-way gateways) become part of the selection cost.

### Ecosystem and Business Criteria

#### Device Availability and Vendor Support

- Does the controller or robot vendor offer a **native** interface, or is a gateway required? Native support generally means fewer failure points and simpler commissioning.
- Is there a broad catalog of drives, I/O, sensors and tools with that interface?
- Who supports integration problems? A single-vendor stack gives one escalation path, while a multi-vendor stack needs clear responsibility boundaries.

#### Openness and Governance

- **Standardization:** Many industrial protocols appear in IEC 61158 (fieldbus protocol types) and IEC 61784 (communication profiles, including real-time Ethernet profiles in IEC 61784-2).
- **Governing organization:** PROFIBUS & PROFINET International (PI), ODVA (EtherNet/IP, DeviceNet, CIP), EtherCAT Technology Group (ETG), CC-Link Partner Association (CLPA), EPSG (POWERLINK), OPC Foundation (OPC UA), CAN in Automation (CiA, CANopen).
- **Licensing and conformance:** Membership, vendor ID registration, conformance testing and certification requirements differ between organizations. Check current terms with each body when developing your own device.
- **Open implementations:** Open-source or open-specification stacks exist for several protocols and reduce lock-in. Maturity and real-time performance vary.

#### Engineering and Tooling

- Device description files: GSDML (PROFINET), EDS (EtherNet/IP, CANopen), ESI (EtherCAT), IODD (IO-Link).
- Availability of diagnostics tools, configuration software and protocol analyzers.
- Skill base in the team and cost of training.

#### Regional and Industry Patterns

Regional adoption patterns are commonly observed and vary by industry. PROFINET is widely used in Europe, EtherNet/IP in North America, and CC-Link IE in parts of Asia. Automotive, packaging, semiconductor and machine-building sectors each tend to have preferred stacks. Use these patterns as a signal about support availability, not as a technical argument.

#### Lifecycle and Migration

- Long-term availability of devices and silicon
- Backward compatibility and the vendor's announced roadmap
- Migration path from legacy fieldbuses (for example PROFIBUS DP to PROFINET, DeviceNet to EtherNet/IP)
- Convergence initiatives such as TSN and OPC UA field-level extensions

#### Total Cost of Ownership

$$TCO = C_{hw} + C_{lic} + C_{eng} + C_{comm} + C_{train} + \sum_{t=1}^{T} \frac{C_{ops,t} + C_{down,t}}{(1+r)^t}$$

where $C_{hw}$ is hardware (including cabling and switches), $C_{lic}$ licensing and royalties, $C_{eng}$ engineering, $C_{comm}$ commissioning, $C_{train}$ training, $C_{ops,t}$ yearly operations and spares, $C_{down,t}$ expected downtime cost, $r$ a discount rate and $T$ the service life in years. Cheap per-node hardware can be offset by higher engineering or downtime costs.

### Candidate Protocol Comparison

The table is qualitative and based on typical characteristics. Verify details for specific products.

| Protocol | Medium / Layer Basis | Determinism Approach | Typical Strength | Typical Limitation |
| --- | --- | --- | --- | --- |
| **EtherCAT** | Ethernet, processing on the fly | Hardware-based, distributed clocks | Very short cycles, efficient frames, tight synchronization | Line-oriented topologies need care for redundancy, requires an EtherCAT master and specialized slave hardware |
| **PROFINET (RT / IRT)** | Ethernet, switch-based | Prioritized (RT), scheduled slots (IRT) | Large device ecosystem, strong diagnostics, wide controller support | IRT needs supporting hardware, configuration complexity |
| **EtherNet/IP (CIP)** | Ethernet and UDP/TCP/IP | Prioritized, optional CIP Sync | Standard IP stack, large ecosystem, shared CIP object model with DeviceNet | Timing depends on network design and switch quality |
| **POWERLINK** | Ethernet, time-slot scheduling | Managing node polls devices in a cycle | Open, deterministic | Smaller ecosystem than the largest families |
| **SERCOS III** | Ethernet, ring or line | Cyclic telegrams in a fixed schedule | Mature motion-control profile | Narrower device range |
| **CC-Link IE Field / TSN** | Ethernet, gigabit variants | Token-based or TSN scheduling | High bandwidth, TSN-based variant | Ecosystem concentrated in certain regions |
| **Modbus TCP** | Ethernet and TCP/IP | None (best effort) | Simple, ubiquitous, low cost | Not deterministic, no built-in safety, limited services |
| **PROFIBUS DP** | RS-485 serial | Master/slave polling | Large installed base, up to 12 Mbit/s | Legacy, limited node count per segment, small data model |
| **CANopen** | CAN bus (up to 1 Mbit/s) | Priority-based arbitration | Robust, low cost, good for embedded devices and mobile machinery | Limited bandwidth and frame size (CAN FD extends this) |
| **DeviceNet** | CAN bus | Priority-based arbitration | Installed base in North America | Legacy, limited speed |
| **IO-Link** | Point-to-point sensor link | Cyclic process data per port | Smart sensors and actuators, parameterization | Not a network on its own, needs a master connected to a fieldbus |
| **OPC UA** (with PubSub / TSN) | IP-based, information model | Depends on transport (TSN for deterministic) | Rich semantics, vendor-neutral, strong security model | Not a hard-real-time fieldbus by default |
| **MQTT** | TCP, publish/subscribe | None | Efficient for IT/cloud data flow | Not for control loops |

### Weighted Decision Matrix

After gating and budgeting, compare the remaining candidates. Assign each criterion $i$ a weight $w_i$ with $\sum_i w_i = 1$ and score each candidate $j$ on a common scale. The weighted score is:

$$S_j = \sum_i w_i \, s_{ij}$$

**Example**

A hypothetical servo-heavy robot cell compares three candidates. The scores are illustrative placeholders that must be replaced with evidence from your own evaluation. The script applies hard gates first, then scores the survivors, and repeats the calculation with ecosystem-heavy weights as a sensitivity check.

```python
weights = {"determinism": 0.25, "motion_sync": 0.15, "ecosystem": 0.20,
           "diagnostics": 0.10, "cost": 0.10, "openness": 0.10, "security": 0.10}
assert abs(sum(weights.values()) - 1.0) < 1e-9

scores = {   # 1 (poor) .. 5 (excellent), illustrative inputs only
    "EtherCAT":    {"determinism": 5, "motion_sync": 5, "ecosystem": 4, "diagnostics": 4, "cost": 4, "openness": 4, "security": 2},
    "PROFINET":    {"determinism": 4, "motion_sync": 4, "ecosystem": 5, "diagnostics": 5, "cost": 3, "openness": 4, "security": 3},
    "EtherNet/IP": {"determinism": 3, "motion_sync": 3, "ecosystem": 5, "diagnostics": 4, "cost": 3, "openness": 4, "security": 4},
    "Modbus TCP":  {"determinism": 1, "motion_sync": 1, "ecosystem": 4, "diagnostics": 2, "cost": 5, "openness": 5, "security": 1},
}
gates = {   # hard requirements: any False eliminates the candidate
    "EtherCAT":    {"network_safety": True,  "min_cycle_ok": True},
    "PROFINET":    {"network_safety": True,  "min_cycle_ok": True},
    "EtherNet/IP": {"network_safety": True,  "min_cycle_ok": True},
    "Modbus TCP":  {"network_safety": False, "min_cycle_ok": False},
}

def rank(w):
    out = []
    for name, s in scores.items():
        if not all(gates[name].values()):
            continue
        out.append((name, round(sum(w[c] * s[c] for c in w), 2)))
    return sorted(out, key=lambda t: -t[1])

print("Baseline  :", rank(weights))
alt = dict(weights, determinism=0.10, motion_sync=0.05, ecosystem=0.45)
assert abs(sum(alt.values()) - 1.0) < 1e-9
print("Ecosystem-heavy:", rank(alt))
```

**Output**



```
Baseline  : [('EtherCAT', 4.2), ('PROFINET', 4.1), ('EtherNet/IP', 3.7)]
Ecosystem-heavy: [('PROFINET', 4.35), ('EtherNet/IP', 4.2), ('EtherCAT', 3.95)]
```

Modbus TCP is eliminated by the gates before scoring. The ranking of the top two flips when the weights change, which shows that the result is sensitive to priorities. A margin of 0.1 between candidates (4.2 versus 4.1) is not a decisive difference, so the decision should rest on pilot results and non-scored factors such as the controller already in use.

### Robotics-Specific Considerations

| Domain | Selection Notes |
| --- | --- |
| **Robot arm internal bus** | Joint servo drives usually require tight synchronization, so EtherCAT or a vendor-specific bus is common. The robot controller vendor often fixes this choice. |
| **Cell-level PLC to robot** | Exchange of start/stop, mode, program selection and status words. Moderate cycle times (4 to 20 ms) are typical, and the robot's supported field interfaces decide the protocol. |
| **End-of-arm tooling** | IO-Link for grippers and sensors through a master, with attention to tool-changer connectors and the number of pins. |
| **Vision and sensors** | High-bandwidth imaging links (for example GigE Vision) run on separate networks, with only results passed to the control network. |
| **Mobile robots (AMRs/AGVs)** | CAN or CANopen for onboard devices, wireless links to fleet managers, OPC UA or MQTT upstream, and ROS 2 (which uses DDS) onboard. Wired real-time protocols apply only inside the vehicle. |
| **Collaborative robots** | Safety communication, force-limit signals and safety-rated I/O are critical. Check certified safety interface availability. |
| **Multi-vendor cells** | Plan for gateways if the PLC and robot controllers do not share a protocol. This adds latency and a failure point and may reduce diagnostics visibility. |

### Selection Scenarios

| Scenario | Dominant Criteria | Typical Direction |
| --- | --- | --- |
| Multi-axis motion, short cycles | Determinism, synchronization, frame efficiency | A hardware-synchronized real-time Ethernet such as EtherCAT, PROFINET IRT or SERCOS III |
| General discrete manufacturing | Ecosystem, diagnostics, integration with existing PLC | The protocol native to the plant's controller family |
| Retrofit of a legacy line | Compatibility, cost, minimal downtime | Keep the existing fieldbus and add gateways, or migrate in stages |
| Simple monitoring or small machine | Cost, simplicity | Modbus TCP or Modbus RTU |
| Mobile or mobile-machinery equipment | Robustness, cost, power | CAN or CANopen onboard |
| Plant-to-cloud integration | Interoperability, security | OPC UA and MQTT over secured links, not fieldbuses |
| Future convergence | Standards trajectory | TSN-capable hardware and OPC UA-based field-level communication |

### Validation and Pilot

A paper evaluation is not enough. Before freezing a selection:

1. Build a **representative testbed** with the real controller, devices, cabling lengths and switches.
2. Measure **cycle time, latency and jitter** under realistic and worst-case network load (for example with background traffic and all devices active).
3. Test **fault behavior**: cable pulls, device power cycles, controller restart, ring failover time.
4. Verify **safety response times** against the machine's safety calculations.
5. Verify **device replacement** procedures (for example, replacing a failed device without engineering tools).
6. Confirm **diagnostics** visibility and alarm handling.
7. Check **conformance and certification** status of all devices (certificates from the governing body).
8. Record results as evidence for the decision and as a baseline for commissioning.

### Common Pitfalls

- **Choosing by bit rate:** 1 Gbit/s does not mean deterministic. Cycle structure, frame efficiency and synchronization are what matter.
- **Ignoring the ecosystem:** A technically better protocol is a poor choice if a required drive or tool is not available.
- **Underestimating per-frame overhead:** Many small frames can consume far more bandwidth than the payload suggests.
- **Overlooking the controller port:** All device traffic converges there, so utilization must be checked per link.
- **Late safety and security decisions:** Adding a safety network or a segmentation architecture late is expensive.
- **Mixing too many protocols:** Each gateway adds latency, configuration effort and an additional failure mode.
- **Scoring without gates:** A high weighted average can hide a failed hard requirement.
- **Unvalidated vendor figures:** Datasheet cycle times assume specific configurations. Measure in your own setup.
- **Ignoring lifecycle:** Choosing a legacy protocol for a new design creates migration cost later.

### Recent and Emerging Directions

- **TSN-based industrial Ethernet:** Several protocol families are adding TSN transport. [Unverified] Product availability and interoperability maturity vary, so check current vendor and standards-body status.
- **OPC UA at the field level:** The OPC Foundation's OPC UA FX effort targets controller-to-controller and controller-to-device communication on TSN. [Unverified] Current release status and vendor support should be checked against official material.
- **Ethernet-APL and Single Pair Ethernet:** Extend Ethernet to process instrumentation and constrained cabling.
- **Wireless and 5G:** Under evaluation for mobile robots and flexible cells. [Speculation] Suitability for hard real-time control depends on the deployment and on how the latency guarantees are provided.
- **Software-defined and virtualized control:** Moves controllers to edge servers, increasing the importance of deterministic networking between virtual controllers and field devices.

**Conclusion**

Protocol selection is best handled as a gated, quantitative and validated process. Start from measurable requirements, eliminate candidates that fail hard constraints such as safety and minimum cycle time, budget bandwidth and latency from the actual frame structure and topology, then compare survivors with transparent weights and a sensitivity check. Ecosystem, safety, security and lifecycle factors often decide the outcome as much as raw performance does. Finish with a pilot on representative hardware, and document the decision and the evidence behind it.

**Related Topics**

- Real-time Ethernet mechanisms: processing on the fly, time-slot scheduling and prioritized Ethernet
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1Qbu)
- Distributed clocks and IEEE 1588 synchronization
- Media redundancy (MRP, DLR, PRP, HSR)
- Functional safety over industrial networks (PROFIsafe, CIP Safety, FSoE)
- IEC 62443 zones, conduits and secure design
- Device description files (GSDML, EDS, ESI, IODD)
- IO-Link system architecture
- OPC UA information models and PubSub
- Network commissioning, diagnostics and protocol analysis
- Total cost of ownership modeling for automation networks
- Gateway and protocol conversion design