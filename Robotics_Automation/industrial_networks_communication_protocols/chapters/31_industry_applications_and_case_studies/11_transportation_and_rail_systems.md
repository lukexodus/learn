## Transportation and Rail Systems


### Overview and Scope

Rail and transportation networks are among the most demanding industrial communication environments. They combine safety-critical control (train protection, interlocking), real-time control (traction, braking, doors), mission-critical voice and data (driver-dispatcher communication), and high-volume passenger services (information, video, Wi-Fi). They run over mobile platforms that move at up to 350 km/h through tunnels, cuttings, and electrified corridors with severe electromagnetic interference.

This reference covers the full communication stack of a rail system:

- **Onboard networks:** the Train Control and Management System (TCMS), also called the Train Communication Network (TCN).
- **Train-to-ground radio:** GSM-R, FRMCS, CBTC radio, and 220 MHz PTC radio.
- **Signalling and train control:** ETCS, CBTC, and PTC.
- **Safety-related communication:** the EN 50159 framework.
- **Trackside and backbone networks.**
- **Cybersecurity and lifecycle practice.**

It closes with a brief look at adjacent transportation domains (road ITS, automotive, maritime, and aviation).

**Key terms used throughout (each defined at first use):**

| Term | Meaning |
| --- | --- |
| TCMS | Train Control and Management System: the onboard distributed control and diagnostics system |
| ETB | Ethernet Train Backbone: the inter-vehicle (inter-consist) Ethernet network, IEC 61375-2-5 |
| ECN | Ethernet Consist Network: the intra-consist Ethernet network, IEC 61375-3-4 |
| TRDP | Train Real-time Data Protocol: the UDP/TCP-based application protocol of IEC 61375-2-3 |
| ETCS | European Train Control System: the signalling and train-protection component of ERTMS |
| CBTC | Communications-Based Train Control: moving-block signalling for metros (IEEE 1474) |
| PTC | Positive Train Control: the US collision- and overspeed-prevention overlay system |
| RBC | Radio Block Centre: the trackside ETCS Level 2/3 server that issues movement authorities |
| EVC | European Vital Computer: the onboard ETCS safety computer |

### Domain Characteristics and Requirements

| Domain | Typical timing | Safety level | Environment | Representative technologies |
| --- | --- | --- | --- | --- |
| Traction/brake/door control (TCMS) | 16–100 ms cycles | SIL 0–2 (some functions SIL 2–4) | Vibration, shock, wide temperature, EN 50155 | MVB, WTB, ETB/ECN with TRDP, CANopen |
| Train protection (ETCS, CBTC, PTC) | 100 ms – seconds | SIL 4 | Mobile, radio-dependent | Euroradio over GSM-R, Wi-Fi/LTE, 220 MHz |
| Interlocking and trackside | 10–500 ms | SIL 4 | Outdoor, lightning, EMC | RaSTA, EULYNX SCI interfaces, fibre rings |
| Traction power SCADA | 10 ms – 1 s | Mostly non-safety | Substations, high EMI | IEC 61850, IEC 60870-5-104, DNP3 |
| Operational voice | Setup under ~10 s | Mission-critical | Mobile | GSM-R ASCI, FRMCS MCPTT |
| Passenger services | Best effort | None | Mobile | IP multicast, Wi-Fi, 4G/5G, CCTV |

Three constraints distinguish rail networks from factory networks.

1. **Dynamic topology:** vehicles are coupled and uncoupled, so the train network must re-discover its own topology (train inauguration).
2. **Moving radio endpoints:** handovers, tunnels, and Doppler shift shape the link design.
3. **Long lifecycles and formal certification:** rolling stock lives 30–40 years and signalling systems 25–40 years. Both are certified against EN 50126/50128/50129.

### Layered Communication Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="900" height="500" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Rail Communication Architecture (svg_diagram)</text>
<rect x="250" y="45" width="400" height="50" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="450" y="67" text-anchor="middle" font-weight="bold" fill="#111111">Operations Control Centre</text>
<text x="450" y="85" text-anchor="middle" fill="#111111">ATS · Traffic management · SCADA</text>
<line x1="450" y1="95" x2="450" y2="125" stroke="#555555" stroke-width="2" />
<rect x="60" y="125" width="780" height="50" rx="8" fill="#fff4e5" stroke="#e8590c" />
<text x="450" y="147" text-anchor="middle" font-weight="bold" fill="#111111">Fixed telecom backbone: fibre rings (MPLS-TP / Carrier Ethernet / SDH)</text>
<text x="450" y="165" text-anchor="middle" fill="#111111">ERPS / RSTP · PRP/HSR · QoS · time synchronisation</text>
<line x1="170" y1="175" x2="170" y2="215" stroke="#555555" stroke-width="2" />
<line x1="450" y1="175" x2="450" y2="215" stroke="#555555" stroke-width="2" />
<line x1="730" y1="175" x2="730" y2="215" stroke="#555555" stroke-width="2" />
<rect x="60" y="215" width="220" height="70" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="170" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Signalling core</text>
<text x="170" y="256" text-anchor="middle" fill="#111111">Interlocking · RBC · LEU</text>
<text x="170" y="274" text-anchor="middle" fill="#111111">RaSTA / EULYNX (EN 50159)</text>
<rect x="340" y="215" width="220" height="70" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="450" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Radio core</text>
<text x="450" y="256" text-anchor="middle" fill="#111111">GSM-R / FRMCS core</text>
<text x="450" y="274" text-anchor="middle" fill="#111111">Voice, ETCS data, CBTC DCS</text>
<rect x="620" y="215" width="220" height="70" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="730" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Traction power</text>
<text x="730" y="256" text-anchor="middle" fill="#111111">IEC 61850 · IEC 60870-5-104</text>
<text x="730" y="274" text-anchor="middle" fill="#111111">Substation automation</text>
<line x1="170" y1="285" x2="170" y2="325" stroke="#555555" stroke-width="2" />
<line x1="450" y1="285" x2="450" y2="325" stroke="#555555" stroke-width="2" />
<rect x="60" y="325" width="220" height="50" rx="8" fill="#f1f3f5" stroke="#495057" />
<text x="170" y="347" text-anchor="middle" font-weight="bold" fill="#111111">Field elements</text>
<text x="170" y="365" text-anchor="middle" fill="#111111">Balises · axle counters · points · signals</text>
<rect x="340" y="325" width="220" height="50" rx="8" fill="#f1f3f5" stroke="#495057" />
<text x="450" y="347" text-anchor="middle" font-weight="bold" fill="#111111">Trackside radio</text>
<text x="450" y="365" text-anchor="middle" fill="#111111">Base stations · leaky cable · Wi-Fi/LTE</text>
<line x1="170" y1="375" x2="170" y2="395" stroke="#c92a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="180" y="390" fill="#111111" font-size="11">balise (inductive)</text>
<line x1="450" y1="375" x2="450" y2="395" stroke="#c92a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="460" y="390" fill="#111111" font-size="11">radio link</text>
<rect x="60" y="395" width="780" height="95" rx="12" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="450" y="413" text-anchor="middle" font-weight="bold" fill="#111111">Train: onboard networks</text>
<rect x="80" y="424" width="230" height="54" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="195" y="446" text-anchor="middle" font-weight="bold" fill="#111111">TCMS</text>
<text x="195" y="464" text-anchor="middle" fill="#111111">ETB / ECN · TRDP · MVB / WTB</text>
<rect x="335" y="424" width="230" height="54" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="450" y="446" text-anchor="middle" font-weight="bold" fill="#111111">Train protection</text>
<text x="450" y="464" text-anchor="middle" fill="#111111">ETCS EVC / CBTC onboard / PTC</text>
<rect x="590" y="424" width="230" height="54" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="705" y="446" text-anchor="middle" font-weight="bold" fill="#111111">Passenger services</text>
<text x="705" y="464" text-anchor="middle" fill="#111111">PIS · CCTV · Wi-Fi · ticketing</text>
</svg>

### Onboard Networks: The Train Communication Network

#### Hierarchy

The IEC 61375 *Train Communication Network* standard family defines a two-level hierarchy:

- **Train backbone** connects consists (a consist is a semi-permanently coupled group of vehicles). The classic backbone is the Wire Train Bus (WTB). The modern backbone is the Ethernet Train Backbone (ETB).
- **Consist network** connects the devices within a consist. Classic options are the Multifunction Vehicle Bus (MVB) and CANopen. The modern option is the Ethernet Consist Network (ECN).

#### Legacy fieldbuses: WTB and MVB

| Property | WTB (IEC 61375-2-1) | MVB (IEC 61375-3-1) |
| --- | --- | --- |
| Role | Inter-consist backbone | Intra-consist device bus |
| Data rate | 1 Mbit/s | 1.5 Mbit/s |
| Medium | Shielded twisted pair, redundant lines | EMD (RS-485-like, ~200 m), ESD (~20 m), OGF (optical fibre, ~2000 m) |
| Access method | Master/slave, with the master elected at inauguration | Central bus master (bus administrator) polling |
| Traffic classes | Process data, message data | Process data (cyclic), message data (sporadic), supervisory data |
| Cyclic periods | Basic period with power-of-two multiples | 1, 2, 4, … 1024 ms |

MVB's deterministic polling gives hard latency bounds but limited bandwidth. WTB is limited to roughly 22 vehicles and 860 m. [Unverified: the exact node and length limits depend on the edition and configuration.] Both are being displaced by Ethernet in new rolling stock, but they remain widespread in fleets still in service.

#### Ethernet-based TCN: ETB, ECN, and TRDP

The modern profile (IEC 61375-2-3 for the communication profile, -2-5 for the ETB, -3-4 for the ECN) layers standard Ethernet, IP, and UDP/TCP under a railway-specific real-time application protocol.

- **ETB** runs 100 Mbit/s Ethernet between consists through *ETB nodes* (ETBNs). Redundant lines (commonly called line A and line B) improve availability.
- **ECN** is switched Ethernet inside the consist. It supports linear, ring, and ladder topologies and is typically managed by *consist network nodes* with redundancy protocols.
- **TRDP** has two services:
  - **Process Data (PD)** is cyclic, connectionless, UDP-based, and usually multicast. It uses UDP port 17224.
  - **Message Data (MD)** is event-driven request/reply on UDP or TCP port 17225. Its message types are notification, request, reply, reply-with-confirm, confirm, and error.

TRDP PD telegrams carry a topology counter. After the train is reconfigured, a telegram with a stale counter is rejected, which prevents data from a previous train composition from being consumed.

#### Train inauguration

*Train inauguration* is the procedure by which ETBNs discover their neighbours after coupling or uncoupling, determine orientation, and build the train directory (the topology database). It also assigns a new ETB topology counter.

```mermaid
flowchart TD
    A[Vehicles coupled or uncoupled] --> B[ETB nodes detect link change]
    B --> C[Exchange neighbour and consist information]
    C --> D[Determine train orientation and ETB direction]
    D --> E[Build train directory with consist order]
    E --> F[Compute new ETB topology counter]
    F --> G[Distribute directory to consist networks]
    G --> H[Applications resume PD exchange using new counter]
    H --> I{Counter mismatch in received PD?}
    I -- Yes --> J[Discard telegram and flag fault]
    I -- No --> K[Accept data]
```

#### Example: TRDP process data bandwidth budget

A TRDP PD frame on 100 Mbit/s Ethernet carries these overheads:

- TRDP PD header: 40 bytes (36 bytes of fields plus a 4-byte frame check sequence)
- UDP header: 8 bytes
- IPv4 header: 20 bytes
- Ethernet header and FCS: 18 bytes
- Preamble, start delimiter, and inter-frame gap: 20 bytes

Total overhead is $40 + 8 + 20 + 18 + 20 = 106$ bytes. The maximum PD payload is $1500 - 20 - 8 - 40 = 1432$ bytes.

For a 256-byte payload the wire size is $106 + 256 = 362$ bytes, or $2896$ bits. The serialisation time is:

$$t_{frame} = \frac{2896\ \text{bit}}{100 \times 10^{6}\ \text{bit/s}} \approx 28.96\ \mu s$$

If a consist network carries $N = 200$ such telegrams every $T = 16$ ms, the link utilisation is:

$$U = \frac{N \cdot t_{frame}}{T} = \frac{200 \times 28.96\ \mu s}{16\ ms} \approx 36\%$$

Utilisation of 30–40% leaves headroom for message data, diagnostics, and burst absorption. A common engineering practice is to keep cyclic traffic well below saturation. [Inference: the 30–40% rule of thumb is a common design margin, not a standard requirement.]

#### Example: illustrative TRDP configuration skeleton

The TRDP reference stack (the open-source TCNOpen project) is typically configured through XML. The element and attribute names below are an illustrative skeleton. They vary between releases, so validate against the schema shipped with the stack version in use.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<device host-name="CCU1" leader-name="CCU1">
  <device-configuration memory-size="524288">
    <pd-com-parameter port="17224" timeout-value="3000000" validity-behavior="zero"/>
    <md-com-parameter udp-port="17225" tcp-port="17225"/>
  </device-configuration>
  <com-parameter-list>
    <com-parameter id="1" qos="5" ttl="64"/>
  </com-parameter-list>
  <bus-interface-list>
    <bus-interface network-id="1" name="ecn0" host-ip="10.0.1.100">
      <telegram name="TractionStatus" com-id="1001" data-set-id="2001" com-parameter-id="1">
        <pd-parameter cycle="16000" type="source"/>
        <destination id="1" uri="239.192.0.10"/>
      </telegram>
    </bus-interface>
  </bus-interface-list>
</device>
```

#### Example: building a TRDP PD header in Python

This is a simplified teaching sketch. The frame check sequence byte order and dataset padding rules must be verified against IEC 61375-2-3 and the reference stack before interoperating with real equipment.

```python
import struct
import zlib

PD_MSG_TYPE = 0x5064   # ASCII 'Pd' = process data telegram
PROTOCOL_VERSION = 0x0100

def build_trdp_pd(seq, com_id, etb_topo_cnt, op_topo_cnt, payload,
                  reply_com_id=0, reply_ip=0):
    # 36 bytes of header fields, big-endian (network byte order)
    header = struct.pack(
        "!IHHIIIIIII",
        seq,
        PROTOCOL_VERSION,
        PD_MSG_TYPE,
        com_id,
        etb_topo_cnt,
        op_topo_cnt,
        len(payload),
        0,               # reserved
        reply_com_id,
        reply_ip,
    )
    fcs = zlib.crc32(header) & 0xFFFFFFFF
    # Byte order of the FCS: verify against the standard / reference stack
    return header + struct.pack("<I", fcs) + payload

frame = build_trdp_pd(seq=1, com_id=1001, etb_topo_cnt=0x1A2B3C4D,
                      op_topo_cnt=0, payload=b"\x00" * 16)
print(len(frame), "bytes of TRDP PD (before UDP/IP/Ethernet)")
```

**Output**

```plaintext
56 bytes of TRDP PD (before UDP/IP/Ethernet)
```

#### Other onboard buses

- **CANopen consist networks** (IEC 61375-3-3) are common for door controllers, HVAC, and other low-bandwidth subsystems.
- **LonWorks (IEEE 1473-L)** appears in North American transit vehicles. [Unverified: prevalence varies by fleet and operator.]
- **UIC 556** defines the train-bus information exchange used with legacy UIC-coupled vehicles.

#### Onboard physical and environmental requirements

- **EN 50155** covers electronic equipment on rolling stock (temperature classes, vibration, supply voltage variation, and transients).
- **EN 50121** covers railway EMC.
- **EN 45545** covers fire behaviour of materials, including cables.
- **EN 50125-1** covers environmental conditions for rolling stock equipment.
- **M12 connectors** are common for Ethernet on rolling stock: D-coded for 100 Mbit/s and X-coded for 1 Gbit/s.

Inter-vehicle ETB cabling uses jumper cables and couplers that are repeatedly connected and disconnected. Contact reliability and shielding continuity at the coupler are therefore among the most common field failure points.

### Train-to-Ground Radio

#### GSM-R

GSM-R is the GSM-based railway radio standard defined by the EIRENE specifications (EIRENE is the European Integrated Railway Radio Enhanced Network).

- **Frequencies (Europe):** about 876–880 MHz uplink and 921–925 MHz downlink, with an extended band below that. [Unverified: exact allocations vary by country.]
- **Railway-specific services (ASCI):** voice group call (VGCS), voice broadcast (VBS), enhanced multi-level precedence and pre-emption (eMLPP), functional addressing (call by train number or role), and location-dependent addressing.
- **ETCS data bearer:** circuit-switched data (CSD), and increasingly GPRS.

ETCS Level 2/3 depends on GSM-R QoS targets. Values commonly cited for the ERTMS/GSM-R QoS requirements are listed below. [Unverified: verify against the current ERTMS/GSM-R QoS specification and the baseline in use.]

| QoS parameter | Typical target |
| --- | --- |
| Connection establishment delay | ≤ 8.5 s (95%), ≤ 10 s (100%) |
| Connection establishment error ratio | ≤ $10^{-2}$ |
| Connection loss rate | ≤ $10^{-2}$ per hour |
| Transfer delay (short packets) | ≤ 0.5 s (99%) |
| Transmission interference period | ≤ 0.8 s (95%) |

Radio coverage planning typically targets a minimum signal level with high location probability along the track. The level depends on line speed and application, and values on the order of −92 to −98 dBm are commonly quoted. [Unverified]

**Tunnels and cuttings:** coverage is provided by *leaky coaxial cable* (radiating cable), distributed antenna systems, or repeaters. Base stations are often laid out with overlapping coverage and redundant coverage on ETCS lines so that a single base station failure does not drop the radio connection.

#### FRMCS

The Future Railway Mobile Communication System (FRMCS) is the successor to GSM-R. It is specified by UIC and built on 3GPP mission-critical services (MCPTT, MCData, MCVideo) over LTE and 5G. Key properties:

- IP-based, with bearer-independent applications and multi-bearer operation.
- Candidate spectrum in Europe around 1900–1910 MHz, plus continued 900 MHz use during coexistence. [Unverified]
- Defined application categories (critical, performance, and business) with different QoS profiles.
- A long transition with GSM-R and FRMCS coexisting, probably with dual-mode onboard radios. [Inference: precise migration dates remain uncertain and country-dependent.]

#### Metro and CBTC radio

CBTC traditionally used IEEE 802.11 (Wi-Fi) radio in 2.4 GHz or 5.8 GHz bands, with trackside access points every few hundred metres. Competing use of the 2.4 GHz ISM band by passenger devices is a recognised interference source and one reason operators moved to 5.8 GHz or licensed LTE bands. LTE-based CBTC (sometimes called LTE-M or LTE-R in the metro context) is deployed in several systems, notably in China. [Unverified: band and deployment details vary.]

#### North American PTC radio

US PTC systems commonly use a 220 MHz data radio network (ITC messaging). The Rail Safety Improvement Act of 2008 mandated PTC deployment on specified main lines. Interoperability across railroads is a central design concern.

### Signalling and Train Control Communication

#### ETCS levels

| Level | Track-to-train channel | Train detection | Typical use |
| --- | --- | --- | --- |
| 0 | None (unfitted line) | Trackside | Unequipped sections |
| NTC | National system through a Specific Transmission Module | National | Legacy line crossing |
| 1 | Eurobalise (plus optional Euroloop or radio infill) | Trackside | Fixed block, lineside signals may remain |
| 2 | GSM-R radio to the RBC; balises as position markers | Trackside | Cab signalling, high capacity |
| 3 | GSM-R radio to the RBC; train integrity from onboard | Onboard (train reports its own integrity) | Moving block |

**Eurobalise:** a passive transponder powered through an inductive air gap at about 27 MHz telepowering, replying at about 4.2 MHz. It transmits 1023-bit (long) or 341-bit (short) telegrams. Balises are grouped, and a *linking* mechanism lets the train verify expected balise groups to detect a missed balise.

#### Euroradio safety protocol

*Euroradio* is the ETCS safety layer between the onboard EVC and the RBC. It sits above the radio bearer and follows EN 50159 for open transmission systems. It provides mutual authentication when establishing a safe connection, and a message authentication code (MAC) on each safety PDU. The MAC is 8 bytes in the commonly described profile. Key management for the MAC keys is handled according to the ERTMS key management specification.

#### Example: ETCS Level 2 start of mission

```mermaid
sequenceDiagram
    participant D as Driver (DMI)
    participant E as Onboard EVC
    participant G as GSM-R Network
    participant R as RBC
    D->>E: Enter train data and start of mission
    E->>G: Register and set up data connection to RBC
    G->>R: Route call to RBC
    E->>R: Euroradio safe connection setup (mutual authentication)
    R->>E: Initiation of communication session
    E->>R: Validated train data
    E->>R: Position report (from balise group and odometry)
    R->>E: Movement authority and track description
    E->>D: Display permitted speed and target distance
    loop Every reporting cycle
        E->>R: Position report
        R->>E: Updated movement authority
    end
```

Message names above correspond to the ETCS application messages (initiation of communication session, validated train data, position report, movement authority). Numeric message identifiers and exact content depend on the ETCS baseline (SUBSET-026 version) in use, so verify against that baseline.

#### Interlocking communication

Modern electronic interlockings communicate with object controllers (points, signals, axle counters, level crossings) over IP networks instead of dedicated copper.

- **EULYNX** standardises the interfaces between interlockings and field elements (the SCI family, such as the point, light signal, level crossing, and train detection interfaces), so equipment from different vendors can interoperate.
- **RaSTA** (Rail Safe Transport Application, DIN VDE V 0831-200) is a safety protocol over UDP/IP. It consists of a *safety and retransmission layer* (sequence numbers, timestamps, a MAC, and retransmission) and a *redundancy layer* that sends the same message over two independent network channels.
- Both are designed to the EN 50159 model for open networks, treating the IP network as a non-trusted "black channel".

#### CBTC and grades of automation

CBTC (IEEE 1474.1 for performance and functional requirements) computes train positions continuously and supports moving-block operation. Its subsystems are:

- **ATP** (automatic train protection)
- **ATO** (automatic train operation)
- **ATS** (automatic train supervision)
- **CI** (computer interlocking)
- **DCS** (the data communication system, i.e. the radio and wired network)

IEC 62290-1 defines grades of automation:

| Grade | Name | Description |
| --- | --- | --- |
| GoA 0 | On-sight | No automatic protection |
| GoA 1 | Manual with ATP | Driver in cab, automatic protection |
| GoA 2 | Semi-automated (STO) | Automatic driving, staff in cab |
| GoA 3 | Driverless (DTO) | Staff onboard but not in the cab |
| GoA 4 | Unattended (UTO) | No staff onboard |

Higher grades raise availability and latency requirements on the DCS, because loss of the radio link can force an emergency brake application and a stalled line.

#### US Positive Train Control

PTC systems (for example I-ETMS, ACSES, and CBTC-based variants) combine onboard computers, wayside interface units, back-office servers, and a data radio network. Their functions are preventing train-to-train collisions, overspeed derailments, incursion into work zones, and movement through misaligned switches.

### Safety-Related Communication (EN 50159)

EN 50159 (also published as IEC 62280) defines how safety-related messages are protected when carried over a transmission system that is not itself safe. It treats the transmission system as a *black channel*, meaning no safety is assumed from the channel and all required safety is added by the end points.

#### Threats and defences

| Threat | Description | Typical defence |
| --- | --- | --- |
| Corruption | Message content altered | Safety code (CRC or MAC) |
| Repetition | Old message delivered again | Sequence number, timestamp |
| Deletion | Message lost | Sequence number, time-out |
| Insertion | Foreign message inserted | Source and destination identifiers, sequence number |
| Resequencing | Order changed | Sequence number, timestamp |
| Delay | Message arrives too late | Timestamp, time-out |
| Masquerade | Message pretends to be authentic | Cryptographic MAC, source identifiers |

EN 50159 distinguishes transmission system categories:

- **Category 1:** closed transmission system (fixed, known participants).
- **Category 2:** open transmission system with known participants, where unauthorised access must be considered.
- **Category 3:** open transmission system with unknown participants and unpredictable access.

Categories 2 and 3 require countering unauthorised access, usually with cryptography.

#### Example: residual error contribution of a safety code

A SIL 4 function requires a tolerable hazard rate of:

$$10^{-9}\ \text{h}^{-1} \le \text{THR} < 10^{-8}\ \text{h}^{-1}$$

For a 32-bit CRC, the probability that a random corruption passes undetected is approximately:

$$P_{undetected} \approx 2^{-32} \approx 2.3 \times 10^{-10}$$

If the channel delivers corrupted messages at a rate of $\lambda_{corrupt} = 1\ \text{h}^{-1}$, the residual undetected error rate is approximately:

$$\lambda_{residual} = \lambda_{corrupt} \cdot P_{undetected} \approx 2.3 \times 10^{-10}\ \text{h}^{-1}$$

That is a significant fraction of the SIL 4 budget. This is why safety designs assume a worst-case corruption rate for the channel and apply wider codes, cryptographic MACs, or both. [Inference: the random-error model is a simplification, since real channel errors are bursty and a CRC's burst detection differs from its random-error bound.]

#### Related safety standards

| Standard | Scope |
| --- | --- |
| EN 50126 | RAMS lifecycle (reliability, availability, maintainability, safety) |
| EN 50128 | Software for railway control and protection systems |
| EN 50129 | Safety-related electronic systems for signalling |
| EN 50159 / IEC 62280 | Safety-related communication in transmission systems |
| EN 50657 | Software on board rolling stock |
| IEC 62290 | Urban guided transport management and command/control systems |
| IEEE 1474 | CBTC performance and functional requirements |
| IEC 61375 | Train Communication Network |

### Trackside and Backbone Networks

#### Fixed telecom backbone

Railway backbones run along the corridor on fibre, usually in rings to survive a single cut. Technology choices include:

- **SDH/SONET:** legacy, with deterministic latency and 50 ms protection switching.
- **MPLS-TP and IP/MPLS:** packet transport with traffic engineering and OAM.
- **Carrier Ethernet with ERPS (ITU-T G.8032):** ring protection, typically with sub-50 ms recovery in well-tuned networks. [Unverified: actual recovery depends on ring size and configuration.]
- **RSTP:** simpler, with slower and less predictable convergence.
- **PRP and HSR (IEC 62439-3):** zero-recovery-time redundancy, widely used in traction substation automation and sometimes in signalling networks.

#### Example: availability of a redundant link

If each of two independent channels has an availability of $a = 0.999$, the availability of the redundant pair is:

$$A = 1 - (1 - a)^2 = 1 - (0.001)^2 = 0.999999$$

This corresponds to about 31.5 seconds of downtime per year, compared with about 8.8 hours per year for a single channel. The calculation assumes failures are independent. Common-cause failures such as a shared duct, power supply, or software bug reduce the real figure.

#### Traction power and wayside SCADA

- **Substation automation:** IEC 61850 (MMS, GOOSE, sampled values) inside substations.
- **Remote control:** IEC 60870-5-104, DNP3, or Modbus TCP to the control centre.
- **Time synchronisation:** GNSS-based NTP or PTP (IEEE 1588) where sub-millisecond accuracy is needed for event sequencing.

#### Level crossings and wayside detection

Level crossing controllers are safety-critical and communicate with the interlocking over safe protocols. Hot axle box detectors, weather stations, and other wayside monitoring systems usually use non-safety Ethernet or serial links back to the maintenance centre.

### Passenger-Facing Systems

- **Passenger information systems (PIS):** announcements and displays, typically IP multicast over the ECN, fed by operations data through the radio link.
- **CCTV:** H.264/H.265 streams, often ONVIF-compatible, with onboard recording and selective upload.
- **Passenger Wi-Fi and backhaul:** multi-bearer routers aggregating 4G/5G and sometimes satellite, with strict separation from safety networks.
- **Ticketing and validation:** station and onboard systems with payment-card security requirements.

Passenger services must be separated from train control by firewalls, VLANs, or physically separate networks, and bandwidth shaped so that video and Wi-Fi traffic cannot starve control traffic.

### Cybersecurity

Rail networks historically relied on isolation. Increasing IP connectivity, remote maintenance, and cloud-connected analytics removed that assumption. Applicable frameworks:

- **CLC/TS 50701:** railway cybersecurity, which applies IEC 62443 concepts to rolling stock and signalling.
- **IEC 62443:** zones and conduits, security levels, and secure development lifecycle.
- **NIS2 (EU):** obligations on transport operators as essential entities. [Unverified: transposition and applicability vary by member state.]

Key design practices:

1. **Segment** by zones (safety, control, passenger, maintenance) with controlled conduits between them.
2. **Authenticate** maintenance access, and log and review it.
3. **Protect safety protocols cryptographically** where EN 50159 Category 2 or 3 applies.
4. **Manage keys across the lifecycle**, including rolling stock that is out of service for long periods.
5. **Plan for patching** in an environment where changes require re-certification and possession of track time.

### Adjacent Transportation Domains

| Domain | Representative networks and protocols |
| --- | --- |
| Road vehicles | CAN (ISO 11898), SAE J1939 for heavy vehicles, UDS diagnostics (ISO 14229), automotive Ethernet 100BASE-T1 and 1000BASE-T1, SOME/IP |
| Road infrastructure (ITS) | NTCIP over SNMP, DATEX II for traffic information, roadside units for V2X |
| Vehicle-to-everything | IEEE 802.11p (ITS-G5, DSRC), 3GPP C-V2X (PC5 sidelink) |
| Aviation | ARINC 429, AFDX (ARINC 664 Part 7) |
| Maritime | NMEA 0183, NMEA 2000, AIS |

Road vehicle cybersecurity is governed by UNECE R155 and ISO/SAE 21434. These play a role analogous to CLC/TS 50701 in rail.

### Case Studies

**Mainline high-speed line with ETCS Level 2.** A fibre backbone ring connects RBCs and interlockings using RaSTA. GSM-R base stations with overlapping coverage and leaky cable in tunnels carry the Euroradio sessions. Balise groups provide position references. Typical engineering concerns are radio handover between RBCs, GSM-R capacity at busy stations, and interference from public networks in adjacent bands.

**Driverless metro with CBTC.** A dual-redundant radio DCS (Wi-Fi or LTE) links onboard controllers to trackside zone controllers. Moving-block operation yields short headways (commonly 90–120 s on mature lines). [Unverified: headway claims vary by project.] The main risks are RF interference, handover delay, and zone controller failover.

**Modern EMU with Ethernet TCMS.** An ETB with two redundant lines joins the consists. Each consist has an ECN ring with managed switches. TRDP PD at 16–64 ms cycles carries traction and brake status. MD handles diagnostics and configuration, and separate VLANs carry PIS and CCTV traffic. Train inauguration after each coupling event must complete quickly enough for the train to resume service without driver intervention.

**US commuter or freight PTC.** Onboard computers read wayside interface units and balise-like transponders, and exchange messages with back-office servers over 220 MHz radio, with cellular or Wi-Fi as supplementary links. Interoperability between hosting and tenant railroads is the main design challenge.

### Testing, Commissioning, and Lifecycle

1. **Factory acceptance:** interface conformance (TRDP, SCI, Euroradio), protocol analysers, and fault-injection for safety protocols.
2. **Radio surveys:** drive tests measuring signal level, quality, handover timing, and interference.
3. **Train network testing:** inauguration tests across all coupling combinations, topology change stress tests, and redundancy switchover timing.
4. **Integration testing:** end-to-end simulation of movement authority flows, including degraded modes such as radio loss and RBC failure.
5. **Safety assessment:** independent assessment against EN 50126/50128/50129, with a safety case covering communication hazards.
6. **In-service monitoring:** logging of retransmissions, radio QoS statistics, and network health, to detect degradation before it becomes a service failure.

### Common Pitfalls

- **Underestimating handover and coverage gaps** in tunnels, cuttings, and station throats.
- **Mixing safety and non-safety traffic** on a shared network without strict segregation and traffic policing.
- **Topology counter mismatches** after partial inauguration, causing silent data rejection.
- **Multicast flooding:** unmanaged multicast from PIS or CCTV traffic overwhelming consist switches (use IGMP snooping and VLAN design).
- **Connector wear** at coupler interfaces, producing intermittent faults that are hard to reproduce.
- **Assuming independence of redundant channels** that share a cable duct, power supply, or software component.
- **Neglecting key management** for cryptographic safety protocols over a multi-decade lifecycle.
- **Version drift** between ETCS baselines, TRDP editions, and GSM-R/FRMCS profiles across suppliers.

**Key Points**

- Rail communication spans four layers: onboard TCMS, train-to-ground radio, signalling and train control, and the fixed backbone. Each has distinct latency, safety, and environmental requirements.
- IEC 61375 defines the TCN. Legacy WTB/MVB are being replaced by ETB/ECN carrying TRDP, which provides cyclic process data (UDP port 17224) and message data (port 17225).
- Train inauguration and topology counters keep the train network consistent after the composition changes.
- ETCS Level 2/3 relies on Euroradio over GSM-R, and FRMCS is the planned 3GPP-based successor. CBTC and PTC use their own radio technologies.
- EN 50159 treats the network as an untrusted black channel and adds sequence numbers, timestamps, identifiers, and codes or MACs at the end points. RaSTA and Euroradio implement this model.
- Redundancy gains depend on true independence of failure modes, and the same applies to network availability calculations.
- Cybersecurity (CLC/TS 50701, IEC 62443) must be designed in from the start, because rail networks are no longer isolated.

**Conclusion**

Transportation and rail communication is a systems-engineering discipline where protocol choice, radio planning, safety certification, and lifecycle management are tightly coupled. Success depends on understanding the standard stack at every layer, quantifying budgets (bandwidth, latency, availability, residual error), and designing for degraded modes. As the industry moves from GSM-R to FRMCS and from fieldbus to Ethernet-based train networks, interoperability across vendors and decades of installed equipment becomes the central challenge.

**Related Topics**

- IEC 61375 TCN in depth: ETB inauguration protocol, TRDP marshalling, and TRDP redundancy
- Ethernet redundancy protocols: ERPS, RSTP, PRP, and HSR
- GSM-R radio planning, handover optimisation, and the migration to FRMCS
- ETCS baselines, Euroradio key management, and RBC handover
- RaSTA and EULYNX interface specifications
- EN 50159 safety case development and black channel analysis
- CBTC radio design and interference management
- Time-Sensitive Networking (TSN) for rolling stock
- Railway cybersecurity with CLC/TS 50701 and IEC 62443
- Automotive Ethernet, V2X, and intelligent transportation system communications