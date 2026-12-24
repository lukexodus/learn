## Single Pair Ethernet and Ethernet APL


### Overview

**Single Pair Ethernet (SPE)** is a family of IEEE 802.3 physical layers (PHYs) that carry full Ethernet frames over **one twisted pair** of copper conductors instead of the two or four pairs used by classic 10/100/1000BASE-T. **Ethernet-APL (Advanced Physical Layer)** is an industrial profile built on the long-reach SPE variant (10BASE-T1L). It adds two-wire power delivery and intrinsic-safety (Ex) protection so that Ethernet can reach field instruments in hazardous process areas.

The motivation is the "last meter" problem in process automation. Field devices have historically used:

- **4–20 mA / HART**: an analog current loop with a digital overlay (HART, a frequency-shift-keyed signal at 1.2 kb/s superimposed on the loop current).
- **PROFIBUS PA / FOUNDATION Fieldbus H1**: a bus-powered, two-wire fieldbus per IEC 61158-2 (Manchester Bus Powered, MBP) at 31.25 kb/s.

Both are slow and need gateways or linking devices to reach an IP network. SPE and Ethernet-APL remove protocol translation and run native Ethernet and IP (PROFINET, EtherNet/IP, HART-IP, OPC UA, Modbus TCP) from the controller down to the sensor, over the same two-wire cabling used for decades in process plants.

**Key Points**

- SPE = Ethernet over one twisted pair, with speeds from 10 Mb/s to 10 Gb/s depending on the PHY variant.
- Power over Data Lines (PoDL, IEEE 802.3bu) lets the same pair carry DC power.
- Ethernet-APL = 10BASE-T1L (IEEE 802.3cg) + power + intrinsic safety (IEC 60079-47, "2-WISE") + defined port profiles + trunk-and-spur topology.
- Ethernet-APL reaches up to 1000 m on trunks and up to 200 m on spurs over existing Type A fieldbus cable.
- It is a physical layer technology, not a new protocol. Application protocols run unchanged above it.

---

### The SPE Standards Family

| Standard | PHY | Data rate | Typical reach | Line coding | Typical domain |
| --- | --- | --- | --- | --- | --- |
| IEEE 802.3bw-2015 | 100BASE-T1 | 100 Mb/s | 15 m (UTP) | PAM3, 66.67 MBd | Automotive |
| IEEE 802.3bp-2016 | 1000BASE-T1 | 1 Gb/s | 15 m (UTP), up to 40 m (STP) | PAM3, 750 MBd | Automotive, machine vision |
| IEEE 802.3ch-2020 | 2.5G/5G/10GBASE-T1 | 2.5–10 Gb/s | about 15 m | PAM4 | Automotive backbones |
| IEEE 802.3cg-2019 | **10BASE-T1L** | 10 Mb/s | **up to 1000 m**, point-to-point, full duplex | PAM3 (4B3T), 7.5 MBd | Process automation, building automation |
| IEEE 802.3cg-2019 | **10BASE-T1S** | 10 Mb/s | 15 m point-to-point, 25 m multidrop | 4B5B + differential Manchester | Sensor/actuator multidrop, zonal vehicle networks |
| IEEE 802.3bu-2016 | **PoDL** | n/a | n/a | n/a | DC power over the data pair |

IEEE work on further variants (for example 100 Mb/s long-reach and multidrop enhancements) was in progress at the time of writing. [Unverified] Check the IEEE 802.3 working group pages for current publication status.

### 10BASE-T1L in Detail

10BASE-T1L is defined in IEEE 802.3cg (Clause 146 for the PCS/PMA). It is the foundation of Ethernet-APL.

- **Full duplex on one pair.** The PHY uses a hybrid circuit with echo cancellation so both directions share the same two conductors simultaneously.
- **Line coding.** 4 data bits are mapped to 3 ternary (PAM3) symbols, so the symbol rate is:

$$f_{sym} = R_b \times \frac{3}{4} = 10\ \text{Mb/s} \times \frac{3}{4} = 7.5\ \text{MBd}$$

- **Two transmit amplitudes.** A 2.4 V peak-to-peak mode gives the full 1000 m reach. A 1.0 V peak-to-peak mode (lower energy, suitable for intrinsically safe operation) gives a shorter reach. In the 1.0 Vpp mode, reach on the order of 200 m is typical. [Unverified] Check the exact link segment limits against the standard.
- **Auto-negotiation** (Clause 98) is available for advertising capabilities such as amplitude. The PHY also provides diagnostics such as signal quality indication and, on many devices, time-domain reflectometry (TDR) for locating cable faults.
- **Link segment.** Roughly 18 AWG twisted pair, up to 1000 m with a limited number of inline connectors (the standard defines the permitted count).

### 10BASE-T1S in Detail

10BASE-T1S targets short-reach, low-cost sensor/actuator networks.

- Point-to-point full duplex at up to 15 m, or **multidrop half-duplex bus** up to 25 m with multiple nodes.
- **PLCA (Physical Layer Collision Avoidance, Clause 148)** replaces CSMA/CD arbitration with a deterministic, token-like schedule. Node 0 acts as coordinator and sends a BEACON. Each node, in order of its node ID, then receives one **transmit opportunity (TO)**. This bounds worst-case access latency without a MAC-layer change.
- It is attractive for replacing legacy low-speed buses (for example CAN, IO-Link-class links) with native Ethernet.

### Power over Data Lines (PoDL)

PoDL (IEEE 802.3bu, Clause 104) delivers DC power on the same conductors as data. Inductive/capacitive coupling separates the DC supply from the high-frequency data signal.

- A **PSE** (Power Sourcing Equipment) supplies power and a **PD** (Powered Device) consumes it.
- Detection and classification determine whether a PD is present and how much power it needs. Optional classification uses SCCP (Serial Communication Classification Protocol).
- IEEE 802.3cg added extra PoDL classes (classes 10–15) for 10BASE-T1L. [Unverified] Consult the standard for the exact voltage and power values per class.

**Key Points**

- PoDL is general-purpose and has no inherent explosion protection. Ethernet-APL adds the hazardous-area power concepts on top.
- Voltage drop along 1000 m of 18 AWG cable is significant. Power budgeting is a first-class design task.

---

### Ethernet-APL

#### Origins and Governance

Ethernet-APL was developed by an industry project that includes the FieldComm Group, ODVA, and PI (PROFIBUS & PROFINET International). The OPC Foundation and standards bodies (IEC, IEEE, ISA) are involved in the surrounding ecosystem. The core ingredients are:

| Layer / aspect | Specification |
| --- | --- |
| PHY | IEEE 802.3cg 10BASE-T1L |
| Port behavior and profiles | Ethernet-APL Port Profile Specification (published as IEC TS 63444) |
| Intrinsic safety | IEC 60079-47 (2-WISE: Two-Wire Intrinsically Safe Ethernet) |
| Cable | Type A fieldbus cable (IEC 61158-2), shielded twisted pair, 18 AWG |
| Connectors | IEC 63171 family (SPE), M8/M12 variants; ISO/IEC 11801-3 for industrial premises cabling |

#### Core Capabilities

1. **10 Mb/s full-duplex Ethernet** to the field instrument, roughly 320× the 31.25 kb/s of a PROFIBUS PA / FOUNDATION Fieldbus H1 segment ($10{,}000{,}000 / 31{,}250 = 320$).
2. **Two-wire power and data** from a single cable, preserving the loop-powered philosophy of 4–20 mA.
3. **Hazardous-area suitability**: Zone 0/1/2 (gas), Zone 20/21/22 (dust) and Class/Division areas, via intrinsic safety and other protection concepts.
4. **Reuse of installed Type A cabling** in brownfield plants, which reduces retrofit cost.
5. **Trunk-and-spur topology** with APL power switches and APL field switches.

#### Network Architecture

Components:

- **APL power switch**: located in the safe area (control room or marshalling room). It connects to the plant Ethernet network (standard Ethernet uplinks) and sources power and data onto the trunk.
- **APL field switch**: located in the field, often in or near the hazardous area. It receives the trunk and powers and connects multiple spurs.
- **APL field device**: a transmitter, flowmeter, analyzer, valve positioner, and so on, with an APL port.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, sans-serif" font-size="12">
<text x="400" y="22" text-anchor="middle" font-weight="bold" font-size="14">Ethernet-APL Trunk-and-Spur Topology (svg_diagram)</text>
<rect x="10" y="40" width="220" height="280" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="120" y="58" text-anchor="middle" font-weight="bold" fill="#2e7d32">Safe area</text>
<rect x="250" y="40" width="540" height="280" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="520" y="58" text-anchor="middle" font-weight="bold" fill="#e65100">Hazardous area (Zone 0/1/2, Div 1/2)</text>
<rect x="30" y="80" width="180" height="40" rx="4" fill="#ffffff" stroke="#333" />
<text x="120" y="105" text-anchor="middle">Control system / PLC</text>
<rect x="30" y="150" width="180" height="40" rx="4" fill="#ffffff" stroke="#333" />
<text x="120" y="175" text-anchor="middle">Standard Ethernet switch</text>
<rect x="30" y="220" width="180" height="50" rx="4" fill="#bbdefb" stroke="#0d47a1" />
<text x="120" y="241" text-anchor="middle" font-weight="bold">APL power switch</text>
<text x="120" y="258" text-anchor="middle">(10BASE-T1L + power)</text>
<line x1="120" y1="120" x2="120" y2="150" stroke="#333" stroke-width="2" />
<line x1="120" y1="190" x2="120" y2="220" stroke="#333" stroke-width="2" />
<line x1="210" y1="245" x2="400" y2="245" stroke="#0d47a1" stroke-width="4" />
<text x="305" y="236" text-anchor="middle" fill="#0d47a1">Trunk ≤ 1000 m</text>
<rect x="400" y="215" width="140" height="60" rx="4" fill="#c8e6c9" stroke="#1b5e20" />
<text x="470" y="240" text-anchor="middle" font-weight="bold">APL field switch</text>
<text x="470" y="258" text-anchor="middle">(powers spurs)</text>
<line x1="540" y1="245" x2="620" y2="100" stroke="#555" stroke-width="2" />
<line x1="540" y1="245" x2="620" y2="180" stroke="#555" stroke-width="2" />
<line x1="540" y1="245" x2="620" y2="270" stroke="#555" stroke-width="2" />
<text x="560" y="140" fill="#555">Spur ≤ 200 m</text>
<rect x="620" y="80" width="150" height="40" rx="4" fill="#ffffff" stroke="#333" />
<text x="695" y="105" text-anchor="middle">Radar level transmitter</text>
<rect x="620" y="160" width="150" height="40" rx="4" fill="#ffffff" stroke="#333" />
<text x="695" y="185" text-anchor="middle">Coriolis flowmeter</text>
<rect x="620" y="250" width="150" height="40" rx="4" fill="#ffffff" stroke="#333" />
<text x="695" y="275" text-anchor="middle">Valve positioner</text>
</svg>

```mermaid
flowchart LR
    DCS["Control System / PLC / OPC UA Client"] --> SW["Standard Ethernet Switch"]
    SW --> PS["APL Power Switch (safe area)"]
    PS -- "Trunk up to 1000 m: data + power" --> FS["APL Field Switch (field / hazardous area)"]
    FS -- "Spur up to 200 m" --> D1["APL Field Device 1"]
    FS -- "Spur up to 200 m" --> D2["APL Field Device 2"]
    FS -- "Spur up to 200 m" --> D3["APL Field Device 3"]
```

#### Port Profiles and Power Classes

Ethernet-APL defines **port profiles** that fix, for each kind of port (power-sourcing or power-consuming, trunk or spur):

- The transmit amplitude and supported speed/mode (10 Mb/s full duplex).
- The voltage and power capability, expressed as power classes.
- The hazardous-area protection concept the port is rated for.

Illustrative relationship between protection concept and available field power (order of magnitude only):

| Protection concept | Typical application | Power order of magnitude at the device |
| --- | --- | --- |
| Intrinsic safety Ex ia (gas group IIC) | Zone 0 | Sub-watt, around 0.5 W |
| Intrinsic safety Ex ib / ic | Zone 1 / Zone 2 | Around 1 W |
| Non-intrinsically-safe (Ex e, Ex nA/ec, safe area) | Zone 2, Div 2, safe area | Substantially higher, up to tens of watts |

[Unverified] These values are indicative. The authoritative voltage, current, power, and cable-parameter limits are in the Ethernet-APL Port Profile Specification (IEC TS 63444) and IEC 60079-47.

#### Intrinsic Safety and 2-WISE

**Intrinsic safety (IS)** prevents ignition of an explosive atmosphere by limiting the electrical and thermal energy available in a circuit below the ignition threshold. Classical IS evaluation compares entity parameters (maximum output voltage, current, power, plus allowed capacitance and inductance) between source, cable, and device. **2-WISE** (IEC 60079-47) standardizes an IS concept for Ethernet-APL so that compliant ports and specified Type A cable can be combined without a per-segment entity-parameter calculation, in the same spirit as FISCO for classic fieldbus. [Unverified] Confirm the exact scope and the allowed protection levels in the standard text.

Practical consequences:

- Field switches in the hazardous area typically provide IS-protected spur ports.
- The IS approach constrains available power per spur, which in turn limits the number of devices and their consumption.
- Certification and documentation (certificates, control drawings) remain the responsibility of the plant owner and device vendors. Apply the relevant local regulations.

---

### Comparison With Legacy Process Field Connectivity

| Attribute | 4–20 mA + HART | PROFIBUS PA / FOUNDATION Fieldbus H1 | Ethernet-APL |
| --- | --- | --- | --- |
| Physical layer | Analog loop + FSK | IEC 61158-2 MBP | IEEE 802.3cg 10BASE-T1L |
| Data rate | 1.2 kb/s (digital) | 31.25 kb/s | 10 Mb/s |
| Topology | Point-to-point | Bus / tree (segment coupler) | Trunk-and-spur (switched) |
| Max segment length | Cable dependent | About 1900 m per segment without repeaters | 1000 m trunk + 200 m spurs |
| Addressing and protocols | HART tag/polling address | Fieldbus-specific | Ethernet / IP |
| Gateway to IP network | Required | Required (linking device / coupler) | Not required |
| Power on the same pair | Yes | Yes | Yes (PoDL-style, with IS variants) |
| Cable | Instrument cable | Type A | Type A (reuse) |

---

### Protocols and Integration Above the PHY

Ethernet-APL only defines the physical layer and port behavior. Standard stacks run on top:

- **PROFINET**: PROFINET devices with an APL port (PROFINET RT; the PA Profile for process devices).
- **EtherNet/IP** (ODVA): CIP over Ethernet-APL for process instruments.
- **HART-IP**: lets existing HART device descriptions and asset-management tools run over IP.
- **OPC UA**: device information models and secure client/server or pub/sub access. OPC UA FX (Field eXchange) targets controller-to-device communication.
- **Modbus TCP** and others for simple integration.

Engineering and lifecycle layers commonly combined with Ethernet-APL:

- **FDI (Field Device Integration, IEC 62769)** for device description and integration.
- **NAMUR Open Architecture (NOA)** for monitoring and optimization data paths that bypass the core control loop.
- **NAMUR NE 107** for device diagnostics status classification.

---

### Timing and Throughput

At 10 Mb/s, the time to transmit a frame is:

$$t_{frame} = \frac{N_{bits}}{R_b}$$

**Example**

Minimum-size Ethernet frame: 64 bytes of frame + 8 bytes preamble/SFD + 12 bytes inter-frame gap = 84 bytes = 672 bits.

$$t_{min} = \frac{672}{10 \times 10^{6}} = 67.2\ \mu s$$

Maximum-size frame: 1518 + 8 + 12 = 1538 bytes = 12304 bits.

$$t_{max} = \frac{12304}{10 \times 10^{6}} \approx 1.23\ ms$$

**Output**

- Roughly 14–15 minimum-size frames per millisecond per direction on one link (full duplex).
- Propagation delay on Type A cable is on the order of 5 ns/m, so a 1000 m trunk adds roughly 5 µs. [Inference] Based on a typical velocity factor of about 0.66. Consult the cable datasheet.
- A trunk shared by many devices behind one field switch is limited by the aggregate bandwidth on the trunk. A single 10 Mb/s trunk carries the combined traffic of all spurs.

**Conclusion**

10 Mb/s is far above what process instruments need (cyclic values, diagnostics, parameters). However, it is low compared with standard 100 Mb/s industrial Ethernet. Payload size, cycle times, and the number of devices per trunk should be budgeted explicitly, and large transfers (firmware updates, bulk diagnostics) should be scheduled outside critical cyclic windows.

---

### Power Budget Calculation

Voltage drop on a copper pair is determined by the loop resistance. IEC 61158-2 Type A cable has a nominal DC loop resistance of about 44 Ω/km.

$$R_{loop} = r \cdot L, \qquad V_{drop} = I \cdot R_{loop}, \qquad P_{loss} = I^{2} R_{loop}$$

**Example**

The following script uses a deliberately simplified DC model: constant-current loads, no switch conversion losses, no modeling of IS limits. It is for exploring cable effects, not for certified design. Behavior of real equipment will differ.

```python
R_PER_M = 0.044  # ohm per meter, loop resistance, Type A nominal (about 44 ohm/km)

def drop(i_amp: float, length_m: float) -> float:
    return i_amp * R_PER_M * length_m

v_src = 24.0       # V at the power switch output (illustrative)
trunk_len = 500    # m
spur_len = 150     # m
n_spurs = 4
i_dev = 0.025      # A per device (illustrative)

i_trunk = n_spurs * i_dev
v_switch = v_src - drop(i_trunk, trunk_len)
v_device = v_switch - drop(i_dev, spur_len)
p_trunk = i_trunk**2 * R_PER_M * trunk_len
p_spur = i_dev**2 * R_PER_M * spur_len

print(f"Voltage at field switch : {v_switch:.3f} V")
print(f"Voltage at device       : {v_device:.3f} V")
print(f"Power at device         : {v_device * i_dev:.3f} W")
print(f"Trunk cable loss        : {p_trunk:.3f} W")
print(f"Spur cable loss (each)  : {p_spur:.4f} W")
```

**Output**



```
Voltage at field switch : 21.800 V
Voltage at device       : 21.635 V
Power at device         : 0.541 W
Trunk cable loss        : 0.220 W
Spur cable loss (each)  : 0.0041 W
```

**Key Points**

- The trunk carries the aggregate current of all spurs, so trunk losses dominate.
- Longer cables and more devices reduce the voltage available at the farthest device. Compare against the minimum PD input voltage defined by the port profile.
- Real designs must follow the Ethernet-APL Engineering Rules and the IS documentation for the chosen port profiles.

---

### Planning and Installation Guidelines

1. **Classify the area.** Determine the zone/division and gas group for every device location, then select compatible port profiles.
2. **Select topology.** Place field switches close to device clusters to keep spurs short (maximum 200 m) and to minimize the number of long runs.
3. **Choose cable.** Use shielded twisted pair meeting Type A characteristics. Respect shield-grounding practice per plant standards (for example, single-point or capacitive grounding in hazardous areas).
4. **Connectors.** Select IEC 63171-family or M8/M12 SPE-capable connectors with the required IP rating. Count inline connectors against the PHY link-segment limit.
5. **Power budget.** Calculate voltage at the farthest device and total power at each field switch and power switch.
6. **Network design.** Separate APL segments into appropriate VLANs/subnets, plan IP addressing, and decide where redundancy is required.
7. **Documentation.** Maintain IS documentation (certificates, loop diagrams) and labeling.

### Host-Side Integration Example (Linux)

On a Linux edge gateway with a 10BASE-T1L PHY or MAC-PHY (for example, an ADIN1100- or DP83TD510E-class device), the link appears as a normal network interface. Driver and kernel support are version-dependent.

```bash
# Inspect link capabilities and state (output varies with driver and kernel version)
ethtool eth1

# Typical lines of interest:
#   Supported link modes:   10baseT1L/Full
#   Link detected: yes

# For a 10BASE-T1S node, configure PLCA (requires kernel and ethtool support for PLCA)
ethtool --set-plca-cfg eth1 enable on node-id 0 node-cnt 8
ethtool --get-plca-cfg eth1
```

Reading a process value from a device exposing an OPC UA server (node identifiers and namespaces are vendor-specific, and the endpoint is illustrative):

```python
import asyncio
from asyncua import Client

async def main():
    url = "opc.tcp://192.168.10.21:4840"
    async with Client(url) as client:
        node = client.get_node("ns=2;s=MassFlow")  # vendor-specific NodeId
        value = await node.read_value()
        print(f"Mass flow: {value}")

asyncio.run(main())
```

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Approach |
| --- | --- | --- |
| No link | Polarity not an issue for most T1L PHYs, but wiring breaks, shield/terminal errors, or no power | Check supply at the port, TDR for opens/shorts, verify port profile compatibility |
| Link flaps | Marginal cable, excess connectors, noise, insufficient voltage | Check signal quality indicator, loop resistance, shield bonding |
| Device resets under load | Voltage drop below PD minimum | Recalculate power budget, shorten spur, relocate field switch |
| High packet loss | EMI, poor termination, ground loops | Inspect shielding and grounding, review cable routing near drives and power cables |
| Slow cyclic updates | Trunk bandwidth saturation | Reduce cyclic payload or device count per trunk, review traffic types |

Useful tools: PHY TDR and SQI registers (via MDIO or driver diagnostics), switch port counters (SNMP, LLDP), OPC UA diagnostic nodes, and the NE 107 status signals from the device.

### Security Considerations

- Ethernet-APL provides no security by itself. Apply the IEC 62443 zones-and-conduits model: segment APL networks, restrict traffic at the power switch uplink, and disable unused services.
- Prefer secure protocol modes (OPC UA security policies, PROFINET security classes where available).
- Treat the physical infrastructure (field switches in junction boxes) as an attack surface: lock enclosures, disable unused ports, and use port-based access control (for example, IEEE 802.1X) where supported by the switch.

### Common Pitfalls

- Treating Ethernet-APL as simply "Ethernet over long cable" and ignoring the port profile and IS constraints.
- Underestimating power budget, especially with long trunks and many spurs.
- Exceeding connector count or spur length limits.
- Mixing non-APL 10BASE-T1L equipment into hazardous-area segments without checking certification.
- Ignoring aggregate traffic on the 10 Mb/s trunk.

### Migration Strategy From Legacy Fieldbus

1. **Survey existing cabling.** Confirm it is Type A (or equivalent) and in good condition. Measure loop resistance and insulation.
2. **Replace couplers with field switches.** The segment coupler or junction box position often becomes the APL field switch location.
3. **Phase devices.** Run mixed installations (legacy PA segments alongside APL segments) via the controller's I/O architecture.
4. **Align engineering tools.** Move device integration to FDI-based tooling and ensure the asset-management system supports the chosen protocol (HART-IP, PROFINET, EtherNet/IP, OPC UA).
5. **Validate.** Commission with link and power diagnostics before connecting production loops.

**Conclusion**

Single Pair Ethernet reduces Ethernet cabling to one twisted pair across a range of speeds and reaches. 10BASE-T1L extends this to 1000 m, and Ethernet-APL adds power, intrinsic safety, port profiles, and a trunk-and-spur architecture on top of it. Together they let Ethernet and IP reach process field instruments over legacy Type A cable, removing protocol gateways and enabling richer diagnostics and data access. Design rigor still matters: area classification, port profile selection, power budgeting, and network security determine whether an installation is robust and compliant.

**Related Topics**

- IEEE 802.3cg clauses: 10BASE-T1L PCS/PMA, 10BASE-T1S, PLCA
- IEEE 802.3bu PoDL: classification (SCCP), power classes
- IEC 60079-47 (2-WISE) and general intrinsic safety concepts (entity, FISCO)
- IEC TS 63444 Ethernet-APL Port Profile Specification and engineering rules
- IEC 63171 SPE connector family and ISO/IEC 11801-3 industrial cabling
- PROFINET over Ethernet-APL, EtherNet/IP over Ethernet-APL, HART-IP
- OPC UA information models and OPC UA FX
- FDI (IEC 62769) and NAMUR Open Architecture (NOA)
- Time-Sensitive Networking (TSN) applicability to low-speed SPE links
- IEC 62443 security zones and conduits for process field networks
- Zonal architectures and 10BASE-T1S multidrop for machine-level sensor networks