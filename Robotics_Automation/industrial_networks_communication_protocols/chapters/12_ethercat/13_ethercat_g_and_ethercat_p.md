## EtherCAT G and EtherCAT P


EtherCAT G and EtherCAT P are two independent extensions of classic EtherCAT that address different limits. **EtherCAT G** raises the line rate from 100 Mbit/s to **1 Gbit/s (EtherCAT G)** and **10 Gbit/s (EtherCAT G10)** so that data-hungry devices (machine vision, high-end measurement, complex motion) can be integrated. **EtherCAT P** keeps 100 Mbit/s but adds **power over the same four-wire cable**, delivering communication and both supply voltages through a single standard connector. Both are compatible with classic EtherCAT: the frame format, EtherCAT Slave Controller (ESC) processing model, mailbox protocols, Distributed Clocks (DC), and configuration files remain the concepts you already use. Normative content lives in the ETG specifications (ETG.1000 series, ETG.1600 for EtherCAT P physical/installation guidance, and the ETG.9000 series for installation and conformance), and product details in vendor documentation; the figures below should be verified against the current specifications and device data sheets.

### Refresher: Classic EtherCAT Processing

Classic EtherCAT at 100 Mbit/s uses one Ethernet frame that passes through every slave (SubDevice). Each ESC reads and writes its datagram portions "on the fly" and forwards the frame, so the frame visits every device in one logical ring, with a per-device forwarding delay. Because one frame traverses the whole network sequentially, cycle time grows with the number of devices and with frame length. Both extensions below respond to constraints of this model.

### EtherCAT G

#### Motivation and Scope

**Key Points**

- EtherCAT G was introduced by Beckhoff in 2018 as an extension of the EtherCAT standard, and the ETG Technical Committee accepted it into the technology in October 2019, with the ETG working to add it to the corresponding specifications.
- It extends EtherCAT to **1 Gbit/s (G)** and **10 Gbit/s (G10)**.
- Target applications are those with **large process data per device**: machine vision, high-end measurement technology, and complex motion applications beyond classic drive control.
- 100 Mbit/s EtherCAT remains the proven solution for the majority of applications; EtherCAT G is not a replacement but an addition.
- Compatibility is a design goal: devices designed for 100 Mbit/s can be integrated into an EtherCAT G system, and EtherCAT G devices in a 100 Mbit/s system behave like classic EtherCAT devices.

#### Why Speed Alone Is Not the Whole Story

Raising the bit rate reduces the transmission time of a frame, but a serial single-frame ring still accumulates forwarding delay at every device. Two terms dominate the cycle:

$$T_{cycle} \approx T_{frame} + \sum_{i=1}^{N} T_{fwd,i} + T_{cable} + T_{master}$$

With $T_{frame} = \dfrac{L_{bits}}{R}$ where $R$ is the line rate, moving from $R = 100\ \text{Mbit/s}$ to $1\ \text{Gbit/s}$ reduces the frame-time term by a factor of ten and 10 Gbit/s by a factor of one hundred, but the forwarding term $\sum T_{fwd,i}$ depends on the ESC and PHY and does not shrink automatically. This is why EtherCAT G adds a structural element, the **branch controller**.

**Example**

A frame carrying 1500 bytes of Ethernet payload plus overhead (about 1538 bytes on the wire including preamble and inter-frame gap):

$$T_{frame,100M} = \frac{1538 \cdot 8}{100 \times 10^{6}} \approx 123\ \mu s, \qquad T_{frame,1G} \approx 12.3\ \mu s, \qquad T_{frame,10G} \approx 1.23\ \mu s$$

#### The EtherCAT Branch Controller

The central element of EtherCAT G is the **EtherCAT Branch Controller**. It fulfills two main functions:

1. It acts as a **node for integrating segments of 100 Mbit/s devices** into a gigabit backbone.
2. It enables **parallel processing of the connected EtherCAT segments**, which significantly reduces the propagation delay in the system compared with a single serial ring.

Conceptually, the backbone runs at the higher rate, and each branch controller fans the data out to several lower-rate segments that operate concurrently, then collects the results. Because the segments are served in parallel rather than one after another, the effective path delay depends on the **longest branch** rather than on the sum of all branches. [Inference: exact scheduling, internal buffering, and datagram handling in the branch controller are implementation-specific; verify in the ETG specifications and the device documentation.]

$$T_{path} \approx T_{backbone} + \max_{b}\left(T_{branch,b}\right) \quad \text{instead of} \quad T_{backbone} + \sum_{b} T_{branch,b}$$

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<title>EtherCAT G Branch Controller Topology (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">EtherCAT G Backbone with Branch Controller (svg_diagram)</text>
<rect x="20" y="130" width="100" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="70" y="157" text-anchor="middle">Master</text>
<text x="70" y="174" text-anchor="middle">(1 or 10 Gbit/s)</text>
<rect x="200" y="130" width="130" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="265" y="157" text-anchor="middle">Branch</text>
<text x="265" y="174" text-anchor="middle">Controller</text>
<rect x="420" y="50" width="120" height="50" fill="#dcfce7" stroke="#166534" />
<text x="480" y="72" text-anchor="middle">Segment 1</text>
<text x="480" y="88" text-anchor="middle">100 Mbit/s devices</text>
<rect x="420" y="140" width="120" height="50" fill="#dcfce7" stroke="#166534" />
<text x="480" y="162" text-anchor="middle">Segment 2</text>
<text x="480" y="178" text-anchor="middle">100 Mbit/s devices</text>
<rect x="420" y="230" width="120" height="50" fill="#fce7f3" stroke="#9d174d" />
<text x="480" y="252" text-anchor="middle">Gigabit device</text>
<text x="480" y="268" text-anchor="middle">(vision, measurement)</text>
<line x1="120" y1="160" x2="200" y2="160" stroke="#111" stroke-width="4" />
<text x="160" y="150" text-anchor="middle">G / G10</text>
<line x1="330" y1="145" x2="420" y2="75" stroke="#111" stroke-width="2" />
<line x1="330" y1="160" x2="420" y2="165" stroke="#111" stroke-width="2" />
<line x1="330" y1="175" x2="420" y2="255" stroke="#111" stroke-width="3" />
<text x="380" y="305" text-anchor="middle" fill="#444">Segments behind the branch controller are processed in parallel</text>
</svg>

#### Compatibility Model

| Combination | Behavior |
| --- | --- |
| 100 Mbit/s slave in an EtherCAT G system | Integrated through a branch controller segment |
| EtherCAT G slave in a 100 Mbit/s system | Behaves like a classic EtherCAT device |
| Mixed network | Gigabit backbone with 100 Mbit/s segments behind branch controllers |
| Master | Must support the higher rates and the branch controller topology handling |

The unchanged elements include the EtherCAT State Machine, mailbox protocols (CoE, FoE, EoE, SoE, AoE), PDO mapping and SyncManager/FMMU concepts, ESI and ENI configuration, and Distributed Clocks principles. [Inference: any changes to the frame or ESC register layout for G and G10 are defined in the current ETG.1000 revisions; verify before implementation.]

#### Impact on Individual Subsystems

| Subsystem | Consideration for EtherCAT G |
| --- | --- |
| **Process data size** | Larger payloads per device fit within a cycle; the frame-time term shrinks with the line rate |
| **Distributed Clocks** | Propagation delay measurement must account for the branch controller and for parallel segments; delays are written to the usual system time delay and offset registers [Inference: the algorithm details are handled by the master stack] |
| **Cable redundancy and Hot Connect** | Concepts remain, but behavior across branch controller boundaries depends on the master and device implementation [Unverified] |
| **PHY and cabling** | Gigabit copper needs cabling and connectors qualified for gigabit Ethernet (typically Cat 5e or better and 4-pair wiring); 10 Gbit/s typically needs higher-grade copper or fiber [Unverified: verify the media requirements in the ETG installation guidelines] |
| **Diagnostics** | Standard ESC error counters and DL Status remain the primary tools |

#### Design Considerations for EtherCAT G

**Key Points**

- Use EtherCAT G where **per-device data volume** is the bottleneck, not where a large number of small I/O nodes dominates.
- Keep time-critical, low-data devices in **100 Mbit/s segments** behind branch controllers and put the bandwidth-heavy devices on the gigabit path.
- Verify that the **master hardware and driver** support gigabit line rate with the jitter required; software masters may be limited by the NIC and OS rather than the network.
- Check **cabling class** and connector quality for the chosen rate, and re-evaluate cable length limits.
- Re-validate **DC synchronization accuracy** after topology changes, since branch controllers alter propagation paths.
- Availability of devices, branch controller products, and G10 support varies by vendor; consult product documentation.

### EtherCAT P

#### Motivation

**Key Points**

- EtherCAT P (the "P" stands for power) transmits **EtherCAT communication and power over one standard four-wire Ethernet cable**.
- The line rate stays at **100 Mbit/s** and the frame processing model of EtherCAT is unchanged.
- It provides two independently switchable supply voltages on the same cable: the **system and sensor supply $U_S$** and the **peripheral supply $U_P$** for actuators and other loads.
- Typical use cases are small distributed I/O modules, sensors, and actuators mounted on machines where a separate power cable would add cost, weight, and installation effort.
- EtherCAT P is compatible at the communication layer with standard EtherCAT, and it can be mixed with standard EtherCAT segments through converters or hybrid devices.

#### Physical Layer Concept

Standard 100BASE-TX communication uses two twisted pairs (four wires) and transformer coupling. EtherCAT P superimposes DC power on those same two pairs. The data is separated from the DC supply at each device with coupling networks, so that the differential Ethernet signal passes while DC is delivered to the supply rails.

$$\text{Cable: } \underbrace{\text{pair 1}}_{\text{data + } U_S/U_P\ \text{return or feed}}, \quad \underbrace{\text{pair 2}}_{\text{data + supply}}$$

[Inference: the exact assignment of the supply potentials to the two pairs is defined in the EtherCAT P physical layer specification; verify the pin assignment in ETG documentation before wiring.]

| Property | EtherCAT P (typical characteristic) |
| --- | --- |
| Data rate | 100 Mbit/s (100BASE-TX signaling) |
| Cable | Standard four-wire Ethernet cable (two data pairs) |
| Supply voltages | Two: $U_S$ (system and sensor) and $U_P$ (peripheral and actuator) |
| Nominal voltage | 24 V DC class |
| Current per supply | Vendor and specification dependent; limited by the connector and the cable |
| Connector | A dedicated 4-pin, keyed M8 connector for P-coded connections is common in compact devices |
| Topology | Line, tree with junctions, mixed with standard EtherCAT |

[Unverified: current ratings, voltage tolerances, connector types, and the maximum cable length for EtherCAT P are defined in the ETG installation and physical layer documents; confirm exact values in ETG documentation and the device data sheets.]

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12">
<title>EtherCAT P Power and Data on One Cable (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">EtherCAT P Power and Data Coupling (svg_diagram)</text>
<rect x="20" y="80" width="150" height="130" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="105" text-anchor="middle" font-weight="bold">EtherCAT P Device A</text>
<rect x="35" y="120" width="120" height="30" fill="#ffedd5" stroke="#9a3412" />
<text x="95" y="140" text-anchor="middle">Power feed Us / Up</text>
<rect x="35" y="160" width="120" height="30" fill="#dcfce7" stroke="#166534" />
<text x="95" y="180" text-anchor="middle">ESC + PHY (data)</text>
<rect x="300" y="100" width="160" height="90" fill="#f3f4f6" stroke="#374151" />
<text x="380" y="130" text-anchor="middle">Single 4-wire cable</text>
<text x="380" y="150" text-anchor="middle">Data: 100 Mbit/s</text>
<text x="380" y="170" text-anchor="middle">Power: Us + Up (DC)</text>
<rect x="590" y="80" width="150" height="130" fill="#dbeafe" stroke="#1e40af" />
<text x="665" y="105" text-anchor="middle" font-weight="bold">EtherCAT P Device B</text>
<rect x="605" y="120" width="120" height="30" fill="#ffedd5" stroke="#9a3412" />
<text x="665" y="140" text-anchor="middle">Supply extraction</text>
<rect x="605" y="160" width="120" height="30" fill="#dcfce7" stroke="#166534" />
<text x="665" y="180" text-anchor="middle">ESC + PHY (data)</text>
<line x1="170" y1="145" x2="300" y2="145" stroke="#111" stroke-width="3" />
<line x1="460" y1="145" x2="590" y2="145" stroke="#111" stroke-width="3" />
<text x="380" y="245" text-anchor="middle" fill="#444">Data and DC power share the same wires; coupling networks separate them at each device</text>
</svg>

#### The Two Supply Voltages

| Supply | Symbol | Feeds | Switching behavior |
| --- | --- | --- | --- |
| System and sensor supply | $U_S$ | ESC, PHY, controller, sensors | Must remain on for communication to work |
| Peripheral supply | $U_P$ | Actuators, outputs, other loads | Can be switched off independently (for example, on a safety stop) while communication stays alive |

Separating $U_P$ from $U_S$ has a practical safety and availability advantage: the network stays alive (diagnostics and data continue) while actuator power is removed. Note that switching $U_P$ off by itself is **not** a safety function unless implemented and certified as such (for example with a safe output module and FSoE); it is a supply architecture feature.

#### Voltage Drop and Cable Design

Because devices are powered through the same cable that carries data, resistive loss along the line matters. For a daisy-chained line, the supply current accumulates toward the head of the chain:

$$V_{drop} = \sum_{k=1}^{n} I_k^{cum}\cdot R_k, \qquad I_k^{cum} = \sum_{j=k}^{N} I_j$$

where $R_k$ is the loop resistance of cable segment $k$ and $I_j$ is the current drawn by device $j$ downstream. The voltage at the last device must stay above its minimum supply.

**Example**

A line of 4 devices each drawing 0.5 A from $U_P$, with 10 m segments at a loop resistance of 0.2 Ω per segment:

$$I^{cum} = (2.0,\ 1.5,\ 1.0,\ 0.5)\ \text{A}, \qquad V_{drop} = 0.2\cdot(2.0+1.5+1.0+0.5) = 1.0\ \text{V}$$

[Inference: example values are illustrative and not the specified limits of EtherCAT P; use the current ratings and conductor cross sections from the ETG installation guidelines and the device data.]

**Key Points**

- Plan the **power budget** per segment: total current at the head of the line must respect the connector and cable rating.
- Use **power feed-in modules** (power injection) in long or heavily loaded lines to restore the supply level.
- The **cable cross-section** and quality (loop resistance) directly limit length and load.
- Account for the **tolerance** window of $U_S$ and $U_P$ at the last device, including drop and cold-start inrush.

#### Building Blocks

| Element | Function |
| --- | --- |
| **EtherCAT P device** | Slave with an EtherCAT P connector and PHY, receiving data and supply through one port |
| **Power feed-in module** | Injects additional supply current into a line |
| **Converter (EtherCAT to EtherCAT P)** | Converts between standard Ethernet-only EtherCAT segments and EtherCAT P segments, adding power to data |
| **Junction (P)** | Branch device for EtherCAT P with supply pass-through and possible protection |
| **Hybrid device** | A slave offering both standard EtherCAT and EtherCAT P ports |
| **Cables and connectors** | Standard four-wire Ethernet cable with a coded, keyed connector to prevent mating with non-P ports |

#### Mixing EtherCAT P and Standard EtherCAT

A standard EtherCAT port must not be plugged into an EtherCAT P port without a converter or a designed transition, because the DC supply on the data wires could damage a device with a standard transformer-coupled PHY. This is the reason for **mechanical coding** of the connectors and for the recommended device labelling.

| Connection | Allowed | Notes |
| --- | --- | --- |
| EtherCAT P port to EtherCAT P port | Yes | Data plus supply |
| Standard port to standard port | Yes | Data only |
| EtherCAT P port to standard port | Only through a converter or a purpose-designed transition | Blocks or handles the DC supply |
| Standard device in a P line | Through a converter with separate power | Device powered separately |

#### EtherCAT P and Frame Processing

At the communication layer, an EtherCAT P device is an ordinary EtherCAT slave: the ESC operates as usual, frames are processed on the fly, and configuration through ESI and ENI, PDO mapping, the state machine, mailbox protocols, Distributed Clocks, and FSoE all behave as in standard EtherCAT. EtherCAT P mainly changes the **physical layer and installation**, not the protocol.

```mermaid
flowchart LR
    M[Master, standard EtherCAT] --> C[EtherCAT to EtherCAT P converter with power feed]
    C -->|data + Us + Up| D1[P device 1]
    D1 -->|data + Us + Up| D2[P device 2]
    D2 -->|data + Us + Up| D3[P device 3]
    D3 --> END[Line end, loopback]
    PF[Power feed-in module] -.->|extra supply| D2
```

### Comparing EtherCAT G and EtherCAT P

| Aspect | EtherCAT G / G10 | EtherCAT P |
| --- | --- | --- |
| Purpose | More bandwidth per device and lower system path delay | Power and data in one cable |
| Line rate | 1 Gbit/s (G), 10 Gbit/s (G10) | 100 Mbit/s |
| Key element | Branch controller (parallel segment processing) | Coupling of DC supply onto the data pairs |
| Physical layer change | Higher-rate PHYs, possibly new cabling grade | Power superimposed on the data pairs, coded connectors |
| Protocol layer change | Compatible; see ETG specifications for details | None |
| Typical devices | Vision, measurement, complex motion | Compact I/O, sensors, actuators |
| Main design limits | Master and cabling capability, DC recalculation | Power budget, voltage drop, connector current rating |
| Can be combined | Yes, conceptually, in a mixed network through suitable devices | Yes |

The two extensions are orthogonal: one addresses **speed and topology latency**, the other **power distribution**. A system can use a gigabit backbone with branch controllers and 100 Mbit/s EtherCAT P segments for compact field devices, provided suitable converters and devices exist. [Unverified: product availability for such combinations depends on vendors.]

### Configuration Workflow

1. **Select the topology**: Identify which parts of the machine need bandwidth (G) and which are compact field devices that benefit from single-cable power (P).
2. **Choose devices** and check their ESI files for supported rates, ports, and power characteristics.
3. **Plan power for P segments**: Compute the cumulative current per segment, place feed-in modules, and check the minimum voltage at the end of each line.
4. **Plan the data path for G**: Place branch controllers so that bandwidth-heavy devices sit on the fast path and lower-rate segments hang off branches.
5. **Configure the master** with the ENI generated from the ESI files, and verify cycle time, DC mode, and shift settings.
6. **Commission** by bringing the network through Init, Pre-Op, Safe-Op, and Op, then check the working counter, AL Status, ESC error counters, and supply voltages.
7. **Validate** under full load: peak current draw, cycle jitter, and DC synchronization error.

**Master-side note (illustrative)**

Masters that support these extensions expose them through the same cyclic API as classic EtherCAT; the difference is mostly in the network interface (line rate) and in the topology handling.

```c
/* Illustrative SOEM-style flow; API names vary by version.
   Line rate is a property of the NIC/link, not of the EtherCAT API. */
#include "ethercat.h"

int start_network(const char *ifname)
{
    if (ec_init(ifname) <= 0) return -1;              /* NIC may be 100M/1G/10G */
    if (ec_config_init(FALSE) <= 0) return -2;        /* scan slaves */
    ec_configdc();                                    /* delays/offsets incl. branches */
    ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);
    ec_slave[0].state = EC_STATE_OPERATIONAL;
    ec_writestate(0);
    return 0;
}
```

**Output** (illustrative)

```text
ec_init on eth1 succeeded.
24 slaves found and configured.
DC capable: 24
All slaves reached OPERATIONAL, WKC = 61/61
```

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| EtherCAT P device does not power up | Voltage drop too high, wrong connector, supply off | Measure $U_S$ at the device; verify power feed-in placement and cable rating |
| Device communicates but outputs stay off | $U_P$ switched off or too low | Check the $U_P$ supply, its switching state, and overcurrent protection |
| Intermittent resets in a long P line | Voltage dips under load or connector resistance | Log supply voltage during load steps; inspect contacts |
| Link errors on a P segment | Poor coupling, cable quality, or EMI | Read RX error and lost-link counters (around 0x0300 to 0x0310) |
| G backbone slower than expected | Master NIC or driver limit, or 100 Mbit/s bottleneck in the path | Check link speed per port in DL Status and the master's cycle timing |
| DC sync errors after adding a branch controller | Delays not re-measured | Restart configuration and check system time difference (0x092C) |
| Wrong device attached to a P port | Connector coding bypassed or wrong converter | Verify labeling and use the specified converters |
| Working counter mismatch after topology change | Segment missing or not processed | Read AL Status and DL Status on the branch controller and downstream slaves |

### Design Considerations

**Key Points**

- Treat **EtherCAT G** as a **bandwidth and latency tool** and **EtherCAT P** as an **installation and power tool**; do not choose either without a concrete need.
- For EtherCAT P, do the **power budget** calculation early, and re-check it after every device addition.
- Use **coded connectors and labeling** consistently to prevent connecting P and non-P ports incorrectly.
- Keep **$U_P$ switchable** so actuator power can be shut off without dropping communication, and remember this alone does not replace a certified safety function.
- For EtherCAT G, ensure the **master platform** can handle the line rate and cycle jitter, and revalidate **DC synchronization** after topology changes.
- Keep **cable quality** consistent with the chosen rate and length, and follow the ETG installation guidelines.
- Use **cable redundancy and Hot Connect** only after confirming support in the specific branch controller, master, and devices.
- Support, limits, and behavior of these extensions vary by vendor and product generation; consult the ETG specifications and the manufacturer's documentation.

### Common Pitfalls

- **Assuming a faster line rate fixes forwarding delay**: Serial per-device delay remains, which is why branch controllers exist.
- **Plugging a standard EtherCAT port into an EtherCAT P port**: Risks damaging the standard device; use a converter.
- **Ignoring voltage drop at the end of a long P line**: Causes brownouts and intermittent faults under load.
- **Assuming $U_P$ switching is a safety function**: It is not, unless implemented and certified as one.
- **Overloading connectors**: The connector current rating, not just the cable, limits the supply.
- **Using inadequate cabling for gigabit or 10 Gbit/s**: Leads to link errors and retransmission-like symptoms.
- **Forgetting to re-measure Distributed Clock delays** after adding branch controllers or segments.
- **Placing all devices behind one slow segment**: Wastes the parallelism that EtherCAT G provides.
- **Mixing vendor devices without checking ESI and hardware compatibility**: Power, rate, and port capabilities differ.

### Conclusion

EtherCAT G and EtherCAT P extend the same protocol along two independent axes. EtherCAT G lifts the line rate to 1 and 10 Gbit/s and introduces branch controllers that integrate 100 Mbit/s segments and process connected segments in parallel, reducing propagation delay and enabling data-intensive devices while remaining compatible with classic EtherCAT. EtherCAT P keeps the 100 Mbit/s protocol and delivers two separately switchable supply voltages, $U_S$ and $U_P$, together with communication over one four-wire cable, which simplifies installation of compact field devices at the cost of a required power budget and careful connector and cable planning. Sound designs pick each extension for a specific need, validate power and timing under full load, and rely on the current ETG specifications and vendor data for exact electrical and timing limits.

**Related Topics**

- EtherCAT Branch Controller Architecture
- EtherCAT G10 Physical Layer and Media Options
- EtherCAT P Power Budget and Voltage Drop Calculation
- EtherCAT P Connectors, Coding, and Installation Guidelines
- Power Feed-In and Converter Modules
- Distributed Clocks Delay Measurement in Branching Topologies
- ETG.1000 Series and ETG Installation Guidelines
- Safety over EtherCAT with Switchable Actuator Supply
- Master Hardware Selection for Gigabit EtherCAT
- Cable Redundancy and Hot Connect in Mixed-Rate Networks