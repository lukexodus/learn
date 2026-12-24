## Single Pair Ethernet Physical Layer


Single Pair Ethernet (SPE) is a family of Ethernet physical layers that carry full-duplex or multidrop data over **one twisted pair** of copper conductors instead of the four pairs used by classic 10/100/1000BASE-T. SPE was first developed for automotive networks and has been extended to industrial automation, process instrumentation, building automation, and rail. It reduces cable weight, diameter, and connector size, extends the Ethernet reach in field environments (up to about 1000 m for 10BASE-T1L), and enables a single cable to carry both data and power (Power over Data Lines, PoDL).

### Terminology

- **PHY:** The physical layer transceiver implementing the PCS, PMA, and PMD sublayers of a given Ethernet standard.
- **PCS (Physical Coding Sublayer):** Encodes data, applies scrambling, and performs framing appropriate to the PHY.
- **PMA (Physical Medium Attachment):** Performs signal generation, clock recovery, and equalization.
- **MDI (Medium Dependent Interface):** The physical connector and electrical interface to the cable.
- **Link segment:** A point-to-point connection between two PHYs, the model for T1L, 100BASE-T1, and 1000BASE-T1.
- **Mixing segment:** A multidrop bus to which several PHYs attach in parallel, the model for 10BASE-T1S multidrop mode.
- **PLCA (Physical Layer Collision Avoidance):** A round-robin transmit-opportunity scheme defined in IEEE 802.3cg Clause 148 that removes CSMA/CD collisions on 10BASE-T1S mixing segments.
- **PAM3 / PAM4 / DME:** Modulation and line-coding types (three-level pulse amplitude modulation, four-level PAM, and differential Manchester encoding).
- **PoDL:** Power over Data Lines, DC power delivered over the same single pair.
- **SQI (Signal Quality Index):** A PHY-reported metric of link quality, used for diagnostics.

### Standards Landscape

| Standard | Designation | Nominal Rate | Topology | Reach (approximate) | Typical Domain |
| --- | --- | --- | --- | --- | --- |
| IEEE 802.3bw | 100BASE-T1 | 100 Mb/s | Point-to-point | 15 m (UTP), up to 40 m (STP) | Automotive |
| IEEE 802.3bp | 1000BASE-T1 | 1 Gb/s | Point-to-point | 15 m (Type A), 40 m (Type B) | Automotive |
| IEEE 802.3ch | 2.5G/5G/10GBASE-T1 | 2.5, 5, 10 Gb/s | Point-to-point | 15 m (up to 40 m for 2.5G/5G) | Automotive |
| IEEE 802.3cg | 10BASE-T1L | 10 Mb/s | Point-to-point | Up to 1000 m | Process and factory automation, building automation |
| IEEE 802.3cg | 10BASE-T1S | 10 Mb/s | Point-to-point or multidrop | 15 m (link segment); 25 m mixing segment, up to 8 nodes at the specified segment limit | Automotive, industrial sensor/actuator buses |
| IEEE 802.3da | 10BASE-T1S multidrop enhancements | 10 Mb/s | Multidrop | Extended mixing segment and node counts | Industrial, automotive |
| IEEE 802.3bu | PoDL | n/a (power) | Point-to-point | Follows the PHY | Power delivery for SPE PHYs |

Reach and node-count values are representative figures from the standards. The exact channel definitions (link segment types, insertion-loss limits, and mixing segment parameters) should be confirmed against the applicable standard edition, and IEEE 802.3da (multidrop enhancements) reflects amendment-level details that may vary by version. [Unverified]

**Key Points**

- Not all SPE PHYs are interoperable. A 10BASE-T1L port cannot link with a 10BASE-T1S or 100BASE-T1 port, because their line codes, signal levels, and channel models differ.
- IEEE 802.3 names the SPE PHY family with the **"-T1"** suffix, meaning one twisted pair. The suffix letters **L** (long reach) and **S** (short reach) distinguish the two 10 Mb/s variants.
- Automotive rates (100BASE-T1 and above) are designed for short in-vehicle links, while T1L is designed for long industrial field runs.

### Layered Architecture

```mermaid
flowchart TD
    MAC[Ethernet MAC] --> MII[MII / RMII / RGMII / SGMII interface]
    MII --> PCS[PCS: encoding, scrambling, framing]
    PCS --> PMA[PMA: line coding, equalization, clock recovery]
    PMA --> PMD[PMD: analog front end]
    PMD --> COUP[Coupling network with optional PoDL inductors]
    COUP --> MDI[MDI: SPE connector]
    MDI --> CAB[Single balanced twisted pair]
```

The MAC-to-PHY interface depends on the device: 10BASE-T1L and T1S PHYs commonly use **MII**, **RMII**, or **SPI (Open Alliance TC6 serial interface)**; 100BASE-T1 uses **MII/RMII/RGMII**; 1000BASE-T1 uses **RGMII/SGMII**. [Inference] Available interfaces vary by vendor device, so datasheets govern.

### Signaling and Line Coding by PHY

#### 100BASE-T1 (IEEE 802.3bw)

- **Line code:** PAM3 at 66.67 Mbaud.
- **Encoding:** 4B3B, then 3B2T, mapping data into ternary symbols with a scrambler.
- **Duplex:** Full duplex on a single pair, using **hybrid echo cancellation** so both ends transmit simultaneously.
- **Master/Slave:** One PHY acts as clock master and the other as clock slave (configured by strap or management), and clock recovery at the slave locks to the master.

The symbol rate relationship is:

$$R_{baud} = \frac{R_{bit}\times \text{coding overhead}}{\text{bits per symbol}}$$

For 100BASE-T1, $R_{bit}=100$ Mb/s and the resulting symbol rate is 66.67 Mbaud. With three-level symbols the raw information capacity is $\log_2 3 \approx 1.585$ bits per symbol.

#### 1000BASE-T1 (IEEE 802.3bp)

- **Line code:** PAM3 at 750 Mbaud.
- **Coding:** Reed-Solomon forward error correction and scrambling, with a low-density parity-related structure at the PCS level. [Inference] Consult the clause text for exact FEC parameters.
- **Duplex:** Full duplex with echo cancellation and advanced digital equalization.
- **Channels:** Defined for two link segment types (Type A and Type B, differing in cable and connector count) with a bandwidth extending to roughly 600 MHz. [Inference] The exact insertion-loss mask should be taken from the standard.

#### 10BASE-T1L (IEEE 802.3cg Clause 146)

- **Line code:** PAM3 at 7.5 Mbaud.
- **Encoding:** 4B3T-like scheme with scrambling, achieving 10 Mb/s.
- **Amplitude:** Two selectable transmit levels, approximately **1.0 Vpp** (for intrinsic-safety-oriented and lower-power operation, as used in Ethernet-APL) and **2.4 Vpp** (for longer reach and higher noise immunity).
- **Duplex:** Full duplex with echo cancellation.
- **Reach:** Up to 1000 m over the specified link segment.
- **Auto-negotiation:** Uses an **Auto-Negotiation** exchange (Clause 98) to select master/slave, transmit amplitude, and optional capabilities. Auto-negotiation is mandatory for 10BASE-T1L in the standard's Auto-Negotiation framework and allows the PHYs to agree on amplitude modes. [Inference] Exact mandatory versus optional status of specific advertised abilities should be confirmed in Clause 146 and Clause 98.

#### 10BASE-T1S (IEEE 802.3cg Clause 147 and Clause 148)

- **Line code:** **Differential Manchester Encoding (DME)** on the wire at 25 Mbaud, carrying 4B5B-encoded data. The 4B5B encoding gives a 12.5 Mb/s coded rate for a 10 Mb/s payload.
- **Duplex:** Half duplex on a mixing segment, full duplex in point-to-point link segment mode.
- **Access:** Multidrop mixing segments use **PLCA** (Clause 148) to arbitrate access, avoiding CSMA/CD collision handling.
- **Amplitude and signaling:** Lower-level signaling suited to short reach and multidrop bus topology.

**Key Points**

- **PAM3** (used in T1L, 100BASE-T1, 1000BASE-T1) provides more information per symbol than binary signaling but requires better SNR, so cable quality matters.
- **DME** in 10BASE-T1S is self-clocking, which simplifies multidrop reception because every node can recover clock from the mixed signal.
- Echo cancellation is essential for full duplex on a single pair. The PHY subtracts a replica of its own transmitted signal, so hybrid balance and impedance matching at the connector and cable directly affect performance.

### Channel Characteristics and Cabling

#### Cable Construction

- **Conductors:** Typically stranded or solid copper, with gauge choice governing loss and DC resistance. Common gauges: **18 AWG** for 1000 m T1L runs, 22 AWG and finer for shorter links.
- **Twisted pair:** A single balanced pair, either **unshielded (UTP)** or **shielded (STP/SPE with overall screen)**. Shielding improves EMC robustness in harsh industrial environments, and shielded variants are commonly specified for T1L in industrial and process plants.
- **Characteristic impedance:** Nominally **100 Ω** differential for the SPE families (with **120 Ω** used in some 10BASE-T1S multidrop contexts). [Inference] The specific nominal impedance and tolerance are defined per PHY type and cable category, so confirm in the standard.
- **Cable categories:** ISO/IEC 11801 and IEC 61156 define SPE cable performance grades characterized by frequency range (for example, up to 20 MHz for T1L-class channels, and up to hundreds of MHz for 1000BASE-T1).

#### Channel Parameters

The PHYs rely on the link segment meeting:

- **Insertion loss** (attenuation vs. frequency)
- **Return loss** (impedance uniformity)
- **Mode conversion** (TCL/LCL: conversion of differential-mode signal into common-mode, a key EMC parameter for one-pair links)
- **Alien crosstalk / noise coupling** in bundles
- **Propagation delay and skew** (less critical, as there is only one pair)

Insertion loss approximately follows a skin-effect and dielectric-loss model:

$$IL(f)\ [\text{dB}] \approx L\left(k_1\sqrt{f} + k_2 f\right)$$

where $L$ is length, $f$ is frequency, and $k_1$ and $k_2$ are cable-specific constants for conductor (skin effect) and dielectric loss, respectively. [Inference] This is a first-order engineering model, and the standards specify limit masks rather than this formula.

#### Connectors

| Connector Family | Reference | Environment | Notes |
| --- | --- | --- | --- |
| IEC 63171-2 | Industrial SPE, 2-pin | IP20 (panel/cabinet) | Compact latching connector |
| IEC 63171-5 | Industrial SPE | IP65/67 | Screwed or push-pull sealed variant for field |
| IEC 63171-6 | Industrial SPE (M8, M12 forms) | IP65/IP67 | Industrial rugged variants; profile numbering per standard [Unverified] |
| IEC 63171-1 | LC-style SPE (rectangular) | IP20 | Sometimes referred to in the context of building automation and IEC 63171-1 (the "Type 1" style) [Unverified] |
| Automotive connectors (for example, HSD, Mini50, MATEnet, H-MTD) | Vendor and standard-based | In-vehicle | Used with 100BASE-T1 and 1000BASE-T1 |
| M8 and M12 SPE variants | Vendor and IEC 63171-x | Field | Screw-locked, IP67 |

**Key Points**

- The IEC 63171-x and the ISO/IEC 11801-3 **Industrial** references define the standardized interfaces so that different vendors' SPE devices interoperate mechanically. Part numbers for each variant and their IP ratings should be verified against the current edition of IEC 63171.
- A single-pair connector must maintain **controlled impedance** through the mated interface, and its shell should preserve **shield continuity** when a shielded cable is used.

### Link Establishment and Operation

#### Master/Slave and Clocking (T1 point-to-point PHYs)

- One PHY is configured as **master** (its local oscillator is the clock reference) and the other as **slave** (recovers the clock from the received signal).
- Configuration is by **hardware strap pins**, **register configuration**, or **auto-negotiation** (in 10BASE-T1L).
- Link training proceeds through phases of training-sequence exchange (for example, SEND_Z, SEND_I, SEND_N, SEND_T states in 100BASE-T1 and 1000BASE-T1 state machines) until the receiver reports adequate SNR and both sides indicate readiness. [Inference] State names and sequencing are standard-specific and should be confirmed in the clause text.

```mermaid
stateDiagram-v2
    [*] --> PowerUp
    PowerUp --> AutoNegOrForce: Config read
    AutoNegOrForce --> MasterSlaveResolved: Roles and amplitude agreed
    MasterSlaveResolved --> Training: Exchange training sequences
    Training --> LinkUp: Receiver SNR sufficient
    Training --> Training: Adapt equalizer and echo canceller
    LinkUp --> LinkDown: Loss of signal or SNR fault
    LinkDown --> Training: Retrain
```

#### PLCA Operation (10BASE-T1S Multidrop)

PLCA divides bus time into cycles. Each cycle:

1. **Node 0 (coordinator)** sends a **BEACON** signal to start the cycle.
2. Each node, in turn, is given a **transmit opportunity (TO)** identified by its **PLCA node ID**.
3. A node with pending data transmits its frame during its own opportunity. Nodes with no data let the opportunity time out (short timeout, the **TO timer**).
4. The cycle ends after the last node ID (up to the configured **max node count**) and a new BEACON begins a new cycle.

This creates **deterministic access latency** bounded by the number of nodes and frame sizes, which makes 10BASE-T1S attractive as a deterministic multidrop sensor/actuator bus.

$$T_{cycle,\max} \approx T_{beacon} + N \times \left(T_{TO} + T_{frame,\max}\right)$$

where $N$ is the configured number of nodes, $T_{TO}$ is the transmit-opportunity timeout, and $T_{frame,\max}$ is the maximum frame duration transmitted by a node in its opportunity. This is an upper-bound estimate assuming every node sends a maximum-length frame each cycle, and actual timing depends on configuration and traffic.

**Example**

A 10BASE-T1S segment with 8 nodes (ID 0 to 7). Assume 64-byte frames with preamble and inter-frame gap totaling roughly 88 byte-times on the wire at 10 Mb/s (8 bits per byte, so 0.8 µs per byte).

- Frame time: $88 \times 0.8\ \mu s \approx 70\ \mu s$
- Assume beacon and TO timer allowances of about 20 µs and 2 µs respectively (illustrative values)

$$T_{cycle,\max} \approx 20 + 8 \times (2 + 70) = 596\ \mu s$$

**Output**

With every node sending a minimum-size frame each cycle, the worst-case cycle is on the order of 0.6 ms. This illustrates why PLCA yields bounded, predictable latency for small cyclic payloads. Real values depend on the configured node count, the actual PLCA timing parameters, and frame sizes. [Inference]

### Power over Data Lines on SPE

Because a single pair carries both data and DC power, SPE PHYs pair with **PoDL** (IEEE 802.3bu, with 802.3cg profiles for 10BASE-T1L).

- **Coupling network:** Inductors isolate the power source and load from the data signal, and DC-blocking capacitors isolate the PHY from the DC bus.
- **Design constraint:** The inductors must present high impedance across the PHY's signal bandwidth and must not saturate at the maximum DC current, or return loss and signal integrity degrade.
- **Classes:** PoDL defines power classes across nominal voltages (for example, 12 V, 24 V, 48 V) and current limits. Class selection depends on the PD power requirement and the cable's DC resistance over the required length.
- **Detection and classification:** PoDL uses its own procedure suited to single-pair operation.
- **Ethernet-APL:** Builds on 10BASE-T1L and adds intrinsic-safety-oriented power limiting so devices in hazardous areas can be powered and networked over one pair. [Inference] The Ethernet-APL port profiles and power classes are defined by the APL project specification, and current values should be confirmed there.

Cable DC loop loss for a given length follows:

$$V_{drop} = I \times R_{loop} = I \times 2 \times \rho_{DC} \times L$$

where $\rho_{DC}$ is the conductor DC resistance per unit length. For long T1L runs, the voltage drop can limit deliverable PD power even when the data link is within its reach limit.

### Comparison of SPE with Multi-Pair Ethernet

| Attribute | 10/100/1000BASE-T (4-pair or 2-pair) | SPE (T1L, T1S, 100/1000BASE-T1) |
| --- | --- | --- |
| Pairs | 2 or 4 | 1 |
| Cable size and weight | Larger | Smaller and lighter |
| Connector | RJ45 or M12 D/X-coded | IEC 63171 family, M8/M12 SPE, automotive |
| Reach | 100 m | Up to 1000 m (T1L); 15 to 40 m (automotive) |
| Multidrop support | No | Yes (10BASE-T1S) |
| Power | PoE on 2 or 4 pairs | PoDL on the same pair |
| Field-level fit | Needs gateway to sensors | Direct Ethernet to sensor/actuator |
| Interoperability with RJ45 gear | Native | Requires media converters or SPE-capable switch ports |

### Industrial Applications

- **Process automation:** 10BASE-T1L with Ethernet-APL replaces 4-20 mA/HART and fieldbus (PROFIBUS PA, FOUNDATION Fieldbus H1) with Ethernet to the instrument, including in hazardous areas.
- **Factory automation:** T1L and T1S sensor/actuator networks and short-run 100BASE-T1 links to compact devices, with connection to Industrial Ethernet protocols (for example, PROFINET, EtherNet/IP, OPC UA) over the SPE segment.
- **Building automation:** 10BASE-T1L for long-run building infrastructure such as sensors, lighting, and HVAC controls.
- **Rail and transportation:** Rolling-stock networks and in-vehicle equipment.
- **Automotive and mobile machinery:** Zonal architectures using 100BASE-T1 and 1000BASE-T1 with 10BASE-T1S for low-cost edge nodes.

### Design and Implementation Considerations

- **EMC and grounding:** The single balanced pair depends on good balance. Use shielded cable and proper shield termination in industrial environments, and observe mode-conversion limits (TCL/LCL) for connectors and cables.
- **Coupling components:** Common-mode chokes, ESD protection, and PoDL inductors must be selected for the PHY's bandwidth and the required test levels (for example, IEC 61000-4-x immunity), and part parasitics can alter return loss.
- **Termination in multidrop (T1S):** Mixing segments require correct end termination (typically 100 Ω at both ends), and stubs should be kept short. Node count and total length trade against each other because of reflections and loading.
- **Clocking and oscillator tolerance:** Crystal frequency tolerance and jitter must satisfy the PHY specification, especially for master nodes.
- **Diagnostics:** Use PHY-level features such as **SQI**, cable diagnostics (time-domain reflectometry, TDR), and link-state counters to detect degraded links before failure. [Inference] Availability and register maps for these features vary by PHY vendor.
- **Bridging to legacy Ethernet:** An SPE-capable switch or a media converter maps SPE to standard 100BASE-TX/1000BASE-T ports. Frame formats above the PHY are unchanged, so higher-layer protocols work transparently.
- **Temperature and vibration:** Industrial SPE cables and connectors should be selected for the operating temperature range, flexing profile, and chemical exposure of the installation.

### Troubleshooting

| Symptom | Possible Cause | Investigation |
| --- | --- | --- |
| No link | Master/slave conflict (both master or both slave), incompatible PHY types | Check strap and register roles, confirm both ends are the same PHY type and amplitude mode |
| Link up but high error rate | Excessive cable attenuation, poor shielding, noise, impedance discontinuities | Read SQI, run TDR, check connector seating and shield termination |
| Link fails at long distance | T1L amplitude mode not matched to length, or cable outside spec | Confirm the 2.4 Vpp mode where supported and the cable class and gauge |
| Multidrop bus unstable | Missing or wrong termination, stub too long, too many nodes | Verify end termination, shorten stubs, check node count against segment limits |
| Uneven latency on T1S | PLCA node ID or max-node misconfiguration | Verify unique node IDs, coordinator at ID 0, and consistent node count |
| Device unpowered on PoDL | Wrong class, voltage drop over long cable, inductor saturation | Measure voltage at PD, compare with class minimum, review coupling components |
| Intermittent link under vibration | Connector fretting or conductor fatigue | Inspect connector, use stranded conductors and positive-locking connectors |

**Recommended practices**

- Select the SPE PHY by required **rate, reach, topology, and power**, then choose the matching cable, connector, and coupling network.
- Use **shielded** SPE cable with continuous shield termination for industrial and process environments.
- Confirm connector IP rating and current rating against the environment and PoDL class.
- Plan diagnostic access (SQI, TDR) into commissioning and maintenance procedures.
- Keep the design consistent with the current editions of IEEE 802.3, IEC 63171, and ISO/IEC 11801-3.

**Conclusion**

The Single Pair Ethernet physical layer collects several IEEE 802.3 "-T1" PHYs that share a one-pair medium but differ in line code, rate, reach, and topology: PAM3-based full-duplex links (10BASE-T1L, 100BASE-T1, 1000BASE-T1) with echo cancellation, and DME-based 10BASE-T1S with PLCA for deterministic multidrop access. Success depends on matching the PHY to the channel: cable gauge and shielding, controlled-impedance connectors, termination, and, where power is shared, a properly designed PoDL coupling network. SPE brings Ethernet to field devices in process, factory, and building automation with lighter cabling and, with Ethernet-APL, intrinsic-safety-oriented operation. Specific performance limits vary by PHY implementation and standard edition, so datasheets and the applicable standards should govern final design.

**Related Topics**

- IEEE 802.3cg 10BASE-T1L and 10BASE-T1S clauses, and IEEE 802.3da multidrop enhancements
- PLCA configuration, node ID assignment, and burst mode
- Ethernet-APL profiles, power classes, and intrinsic safety concepts
- PoDL classes, detection, classification, and coupling network design
- IEC 63171 connector family and ISO/IEC 11801-3 SPE cabling
- Mode conversion (TCL/LCL), EMC, and shield termination for SPE
- Open Alliance TC6 10BASE-T1x serial (SPI) MAC-PHY interface
- 100BASE-T1 and 1000BASE-T1 automotive channel requirements
- PHY diagnostics: SQI, TDR, and cable fault location
- SPE integration with PROFINET, EtherNet/IP, and OPC UA