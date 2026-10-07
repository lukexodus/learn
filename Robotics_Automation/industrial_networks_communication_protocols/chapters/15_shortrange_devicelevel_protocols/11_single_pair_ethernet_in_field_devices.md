## Single Pair Ethernet in Field Devices


### Overview

Single Pair Ethernet (SPE) carries full Ethernet communication over one twisted copper pair instead of the two or four pairs used by classic 10/100/1000BASE-T. For field devices (sensors, actuators, drives, valve positioners, process instruments, and I/O nodes), SPE brings IP-based, end-to-end connectivity down to the lowest level of the automation hierarchy, while reducing cable weight, connector size, and wiring cost. Optional power delivery over the same pair (Power over Data Line, PoDL) can supply the device without a separate power cable.

SPE is defined by the IEEE 802.3 family of amendments and is complemented by connector and cabling standards from IEC and ISO/IEC, and by application profiles from industry organizations (for example, the SPE System Alliance, PROFINET, ODVA, and the Ethernet-APL project).

**Key Points**

- SPE variants relevant to field devices: **10BASE-T1L** (long reach, up to about 1000 m, point-to-point), **10BASE-T1S** (short reach, about 15 m, multidrop up to about 25 m with mixing segments), **100BASE-T1** and **1000BASE-T1** (automotive-origin, higher speed, short reach).
- **Ethernet-APL** (Advanced Physical Layer) builds on 10BASE-T1L with intrinsically safe power and signaling options for hazardous (explosive) areas in process industries.
- PoDL (IEEE 802.3bu) supplies power over the same pair; power classes depend on the PHY variant and profile.
- SPE enables a flat IP architecture with protocols such as PROFINET, EtherNet/IP, HART-IP, Modbus TCP, OPC UA, and MQTT directly on the field device [Inference: protocol availability depends on the device vendor and firmware].
- Quoted distances, speeds, and power figures are specification-level or typical values; verify against the current IEEE standards and product datasheets.

### SPE Standards Landscape

| Standard | Name / Variant | Speed | Reach (typical spec) | Topology | Power (PoDL) |
| --- | --- | --- | --- | --- | --- |
| IEEE 802.3cg | 10BASE-T1L | 10 Mbit/s full duplex | Up to about 1000 m (1.0 Vpp or 2.4 Vpp operating modes) | Point-to-point | Optional via 802.3bu |
| IEEE 802.3cg | 10BASE-T1S | 10 Mbit/s, half duplex (multidrop) or full duplex (point-to-point) | About 15 m point-to-point; up to about 25 m mixing segment with multiple nodes | Multidrop bus (PLCA) or point-to-point | Optional |
| IEEE 802.3bw | 100BASE-T1 | 100 Mbit/s | About 15 m (automotive-grade UTP) | Point-to-point | Optional |
| IEEE 802.3bp | 1000BASE-T1 | 1 Gbit/s | About 15 m (Type A) up to about 40 m (Type B) | Point-to-point | Optional |
| IEEE 802.3bu | PoDL | n/a | n/a | Power over the data pair | Defined power classes (for example, up to tens of watts) |
| IEEE 802.3da | Multidrop enhancements for 10BASE-T1S | 10 Mbit/s | Longer mixing segments (evolving) | Multidrop | [Unverified: confirm status and scope of the amendment] |

**Connector and cabling standards**

| Standard | Content |
| --- | --- |
| IEC 63171-1 | LC-style (Type 1) two-pole SPE connector, commonly called the "Type 1" or IEC LC-type, for IP20 environments |
| IEC 63171-2 | Two-pole Type 2 (Industrial) [Inference: verify the current numbering and variants] |
| IEC 63171-5 | M8/M12 style industrial SPE connector for IP65/67 field use (commonly IEC 63171-5, with Type 5 designation; confirm the exact part/variant) |
| IEC 63171-6 | Industrial IP20/IP65/67 SPE connector (Type 6) [Inference: verify] |
| ISO/IEC 11801-3 | Generic cabling for industrial premises, including SPE channel classes |
| IEC 61156-13 / -14 | SPE cable specifications (for example, for 10BASE-T1L and 1 Gbit/s variants) |

The connector designations above differ between sources; confirm current IEC 63171 part numbers and mating types in the product documentation before procurement.

### Why SPE for Field Devices

Conventional field-device interfaces have limits that SPE addresses:

| Limitation of legacy interface | SPE improvement |
| --- | --- |
| 4–20 mA / HART: low bandwidth, analog conversion, point-to-point wiring | Digital, 10 Mbit/s, IP-based data, richer diagnostics |
| PROFIBUS PA / FOUNDATION Fieldbus H1: 31.25 kbit/s, bus-specific tools | About 320 times the bit rate of 31.25 kbit/s, standard Ethernet infrastructure |
| IO-Link: point-to-point, gateway required, small payloads | Direct IP connectivity, no master translation layer (IO-Link is still widely used for sensors) |
| Fieldbus gateways and protocol converters | Seamless vertical integration, simplified architectures |
| Four-pair Ethernet in tight spaces | Smaller connectors and thinner cable, lower weight |

$$\frac{10\ \text{Mbit/s}}{31.25\ \text{kbit/s}} = 320$$

### 10BASE-T1L in Detail

**Physical layer**

- Uses PAM-3 (three-level pulse amplitude modulation) signaling at 7.5 MBd with 4B3B line coding, giving a 10 Mbit/s payload rate. [Inference: confirm encoding specifics against IEEE 802.3cg clause 146.]
- Full duplex on a single pair using echo cancellation (hybrid circuits).
- Two transmit amplitude options: about 1.0 Vpp (for intrinsic safety compatible operation, limited reach) and about 2.4 Vpp (longer reach up to about 1000 m).
- Cable: 18 AWG to 22 AWG class single twisted pair, with insertion loss and return loss constraints defined by the channel specification.

**Channel reach**

$$L_{\max} \approx \frac{A_{\text{budget}}}{\alpha(f)}$$

where $A_{\text{budget}}$ is the allowed insertion loss of the link segment and $\alpha(f)$ is the cable attenuation per meter at the relevant frequency. Thicker conductors (lower resistance and loss) support longer reach. The 1000 m figure assumes compliant 18 AWG class cable and the 2.4 Vpp mode [Inference: real installations depend on connector count, cable quality, and noise].

**Use cases**

- Process plants with long distances between field devices and control rooms.
- Building automation trunk lines.
- Retrofit of existing 4–20 mA / PROFIBUS PA cable plant when cable quality permits [Unverified: reusing legacy cable requires verifying the channel meets the 10BASE-T1L specification].

### 10BASE-T1S in Detail

**Physical layer and access method**

- 10 Mbit/s over a single pair, either point-to-point full duplex or **multidrop half-duplex** with several nodes on one shared segment (a "mixing segment").
- Multidrop operation uses **PLCA (Physical Layer Collision Avoidance)** defined in IEEE 802.3cg clause 148: a coordinator node (node ID 0) issues a beacon, and each node transmits in its assigned transmit opportunity (TO), which avoids collisions and gives bounded latency.
- Typical mixing segment limits: up to about 8 nodes and about 25 m (specification-dependent) [Inference: verify node and length limits for your PHY and cabling].

$$T_{\text{PLCA cycle}} \approx T_{\text{beacon}} + \sum_{i=0}^{N-1} T_{\text{TO},i}$$

where $N$ is the number of nodes and $T_{\text{TO},i}$ is the time taken by node $i$'s transmit opportunity (idle or used). The cycle time grows with the number of nodes and with frame lengths, so latency is bounded but not negligible for large frames [Inference: actual timing depends on configuration and traffic].

**Use cases**

- Device-level multidrop clusters (for example, a machine module with several sensors or actuators on a short bus).
- Replacement of CAN, LIN, or RS-485 in short-reach, cost-sensitive applications [Inference: adoption depends on ecosystem maturity].

### Power over Data Line (PoDL)

PoDL (IEEE 802.3bu) injects DC power onto the same pair that carries data, using coupling networks (inductors and capacitors) to separate power from the signal.

| Aspect | Description |
| --- | --- |
| Power classes | Multiple classes defined, with voltage ranges (for example, 12 V, 24 V, or 48 V nominal) and maximum currents [Inference: verify class tables in the standard] |
| Power sourcing equipment (PSE) | Switch or injector port that applies the voltage after detecting a powered device (PD) and its class |
| Powered device (PD) | Field device that draws power from the line |
| Negotiation | Detection and classification phase before enabling the full supply |
| Limits | Cable resistance causes voltage drop; maximum power decreases with length |

$$V_{\text{PD}} = V_{\text{PSE}} - I \cdot R_{\text{loop}}, \qquad R_{\text{loop}} = 2 \cdot r_{\text{cable}} \cdot L$$

where $r_{\text{cable}}$ is the per-conductor resistance per meter. For long runs on 10BASE-T1L, only low-power devices (for example, a few watts or less, depending on class and cable) can be supplied reliably; higher-power devices need local power [Inference: exact numbers depend on the PoDL class and cable gauge].

**Example calculation**

A 24 V PSE supplies a device drawing 100 mA through 500 m of 18 AWG cable with about 21 Ω/km per conductor:

$$R_{\text{loop}} = 2 \cdot 0.021\ \Omega/\text{m} \cdot 500\ \text{m} = 21\ \Omega$$



$$V_{\text{drop}} = 0.1\ \text{A} \cdot 21\ \Omega = 2.1\ \text{V}, \qquad V_{\text{PD}} \approx 24 - 2.1 = 21.9\ \text{V}$$

The remaining 21.9 V must still fall inside the device's allowed input range, taking tolerance and PSE regulation into account.

### Ethernet-APL (Advanced Physical Layer)

Ethernet-APL is a 10BASE-T1L-based physical layer with additional requirements for process automation, developed by a consortium of industry organizations (including FieldComm Group, ODVA, PROFIBUS and PROFINET International, and the OPC Foundation) and supported by standards such as IEC TS 63444 [Inference: confirm the current standard number and status].

**Key features**

- 10 Mbit/s full duplex over a two-wire (single pair) cable, up to 1000 m trunk and up to about 200 m spur segments.
- Power and data on the same pair, with power classes designed for hazardous areas.
- **Intrinsic safety** compatibility through defined port profiles (for example, Ex ia for Zone 0/1 and Ex ic, and non-intrinsically-safe options for safe areas).
- Uses standard Ethernet above the physical layer, so PROFINET, EtherNet/IP, HART-IP, and OPC UA can run directly on the device.

**Port profiles (conceptual)**

| Port profile type | Purpose | Notes |
| --- | --- | --- |
| Trunk (power or non-power) | Backbone to field switches | Longer reach, higher power |
| Spur (power or non-power) | Connection to field devices | Shorter reach, device powering |
| Intrinsically safe variants | Hazardous area operation | Energy limited per Ex protection concept |

Port profile names and their electrical parameters (voltage, current, power) are defined by the Ethernet-APL specification; use the published profile table for design [Unverified: confirm profile designations and parameters].

**Typical architecture**

```mermaid
flowchart TD
    CTRL["Control system / PLC / DCS"] --> CSW["Control-room Ethernet switch"]
    CSW --> TRUNK["Trunk: 10BASE-T1L / APL, up to 1000 m"]
    TRUNK --> FSW["APL field switch (hazardous area or safe area)"]
    FSW --> SP1["Spur: flow transmitter"]
    FSW --> SP2["Spur: pressure transmitter"]
    FSW --> SP3["Spur: valve positioner"]
    FSW --> SP4["Spur: analyzer"]
    CSW --> IT["Plant network / OPC UA / Cloud gateway"]
```

### System Architecture in Factory Automation

```mermaid
flowchart TD
    PLC["PLC / Controller"] --> BB["Industrial Ethernet backbone (100M/1G copper or fiber)"]
    BB --> SW1["SPE-capable switch (10BASE-T1L ports with PoDL)"]
    BB --> SW2["Machine switch (10BASE-T1S multidrop bridge)"]
    SW1 --> D1["Field sensor (10BASE-T1L)"]
    SW1 --> D2["Field actuator (10BASE-T1L)"]
    SW2 --> BUS["10BASE-T1S mixing segment (PLCA)"]
    BUS --> N1["Node 1: sensor"]
    BUS --> N2["Node 2: valve"]
    BUS --> N3["Node 3: I/O module"]
```

**Components**

| Component | Function |
| --- | --- |
| SPE PHY | Integrated circuit implementing 10BASE-T1L, T1S, or 100/1000BASE-T1 |
| MAC / MCU with Ethernet | Microcontroller with Ethernet MAC (MII/RMII/RGMII) or SPI-attached MAC-PHY (for example, OPEN Alliance TC6 10BASE-T1x MAC-PHY serial interface) |
| Magnetics / coupling network | Isolation and, for PoDL, power coupling |
| SPE connector | Industrial connector (IEC 63171 family) |
| SPE switch | Bridges SPE ports to conventional Ethernet, optional PoDL |
| Media converter / gateway | Converts between SPE and 100BASE-TX or fiber |

### Protocol Stack on a Field Device

SPE changes only the physical layer and MAC-PHY attachment; the upper layers are standard Ethernet and IP.

```plaintext
Application:   Device logic, process data, diagnostics
Application protocols:  PROFINET / EtherNet/IP / HART-IP / Modbus TCP / OPC UA / MQTT
Transport:     UDP / TCP
Network:       IPv4 / IPv6
Data link:     Ethernet MAC (IEEE 802.3), VLAN (802.1Q), optional TSN (802.1AS, 802.1Qbv)
Physical:      10BASE-T1L / 10BASE-T1S / 100BASE-T1 / 1000BASE-T1 (+ PoDL)
```

**Resource considerations for low-power devices**

- A compact IP stack (for example, lwIP or vendor stack) and a constrained protocol implementation reduce memory and CPU requirements.
- 10 Mbit/s limits throughput, so payloads and update rates should be designed accordingly.
- Frame overhead is relatively significant for small process-data payloads:

$$\eta = \frac{L_{\text{payload}}}{L_{\text{payload}} + L_{\text{overhead}}}$$

For a minimum-size Ethernet frame (64 bytes on the wire plus 8 bytes preamble/SFD and 12 bytes interframe gap, in total 84 byte-times), a 4-byte application payload inside UDP/IP gives an efficiency well below 10% [Inference: exact value depends on protocol headers]. Design protocol mappings and cycle times with this overhead in mind.

**Frame time at 10 Mbit/s**

$$T_{\text{frame}} = \frac{L_{\text{frame}} \cdot 8}{10 \times 10^{6}\ \text{bit/s}}$$

A minimum frame of 84 byte-times (including preamble and interframe gap) takes about $84 \cdot 8 / 10^7 = 67.2\ \mu s$; a maximum-size frame of 1538 byte-times takes about 1.23 ms. Large frames can delay time-critical traffic on a shared 10 Mbit/s link unless frame preemption or prioritization is used [Inference: TSN mechanisms on 10 Mbit/s links are still maturing].

### Real-Time and Determinism

- **Standard Ethernet with VLAN priority (IEEE 802.1p/Q)** provides prioritization but not hard guarantees.
- **PROFINET RT** and **EtherNet/IP** cyclic I/O work over 10 Mbit/s links for moderate cycle times, but cycle times in the low-millisecond range limit the device count and payload per link [Inference: verify with vendor sizing tools].
- **Time-Sensitive Networking (TSN)** profiles (for example, IEEE 802.1AS time synchronization, 802.1Qbv scheduled traffic, and 802.1Qbu/802.3br preemption) can be applied to improve determinism; support on 10BASE-T1L/T1S devices depends on the silicon and stack [Unverified: check availability per product].
- **10BASE-T1S PLCA** provides bounded access delay within a mixing segment without additional scheduling.

### Integration with Existing Networks

| Scenario | Approach |
| --- | --- |
| Greenfield process plant | Ethernet-APL trunk and spur topology, APL field switches, direct connection to DCS/PLC |
| Brownfield with 4–20 mA/HART | Gradual replacement; HART-IP and APL-capable devices; reuse cable if the channel qualifies |
| Machine with many IO-Link sensors | IO-Link remains cost-effective; SPE for smart devices needing IP connectivity or higher data volume |
| Mixed fieldbus plant | Gateways from SPE to PROFIBUS, Modbus, or IO-Link as a migration path |
| Edge/IoT data collection | SPE devices publishing via MQTT or OPC UA to an edge gateway |

**Migration considerations**

1. Inventory existing cable plant (type, gauge, length, shielding, splices).
2. Verify whether legacy cabling meets the 10BASE-T1L channel parameters through measurement.
3. Plan switch locations and power budgets (PoDL).
4. Choose application protocols and confirm controller and engineering-tool support.
5. Define IP addressing, VLAN, and segmentation policies.

### Example

**Example: Sizing a 10BASE-T1L process instrument network**

Requirements:

```plaintext
- 24 transmitters (pressure, temperature, flow) in a tank farm
- Distance from field switch to device: 40 m to 180 m
- Distance from field switch to control room: 620 m (trunk)
- Each transmitter: 40 mA average draw at 24 V (PoDL / APL spur power)
- Each device publishes 20 bytes process data + status every 100 ms
- Protocol: PROFINET or OPC UA (vendor-dependent)
```

Bandwidth estimate per device, using a UDP/IP frame with about 80 bytes on the wire including overhead:

$$R_{\text{device}} = \frac{(80 + 20)\ \text{byte-times} \cdot 8}{0.1\ \text{s}} = 8\ \text{kbit/s}$$

Total for 24 devices:

$$R_{\text{total}} = 24 \cdot 8\ \text{kbit/s} = 192\ \text{kbit/s} \ll 10\ \text{Mbit/s (trunk)}$$

The trunk load is under 2% of capacity, so bandwidth is not the limiting factor; power and reach budgets are.

Power check for the longest spur (180 m, 18 AWG class at about 21 Ω/km per conductor):

$$R_{\text{loop}} = 2 \cdot 0.021 \cdot 180 = 7.56\ \Omega, \qquad V_{\text{drop}} = 0.04 \cdot 7.56 \approx 0.30\ \text{V}$$

**Output**

```plaintext
Design summary (illustrative)
  Trunk: 620 m, 10BASE-T1L, within 1000 m limit             -> PASS
  Longest spur: 180 m, drop about 0.30 V at 40 mA           -> PASS (check the APL spur profile limits)
  Aggregate traffic: about 192 kbit/s on a 10 Mbit/s trunk  -> PASS (under 2%)
  Headroom: reserve 20% ports and power budget for expansion
```

The power and length limits of the real system come from the selected APL port profile and the device datasheet, not from the simplified resistance calculation alone.

### Device Firmware: Example Initialization (Conceptual)

The following sketch shows how a microcontroller-based device might bring up a 10BASE-T1S MAC-PHY connected over SPI and enable PLCA. Function names are placeholders and differ across vendor SDKs.

```c
// Conceptual example, not vendor-specific code.
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    uint8_t  node_id;        // PLCA node ID (0 = coordinator)
    uint8_t  node_count;     // Number of nodes on the mixing segment
    uint8_t  burst_count;    // Additional frames per transmit opportunity
    uint8_t  burst_timer;    // Bit-times to wait between burst frames
} plca_config_t;

bool t1s_init(const plca_config_t *cfg)
{
    if (!macphy_spi_init()) return false;          // SPI link to MAC-PHY
    if (!macphy_reset())    return false;          // Hardware/software reset
    macphy_set_mac_address(device_mac);            // Unique MAC address
    phy_plca_set_node_id(cfg->node_id);            // PLCA node ID
    phy_plca_set_node_count(cfg->node_count);      // Only used by the coordinator
    phy_plca_set_burst(cfg->burst_count, cfg->burst_timer);
    phy_plca_enable(true);                         // Enable PLCA
    return macphy_link_up_wait(2000);              // Wait for link, 2 s timeout
}
```

**Output**

```plaintext
[T1S] MAC-PHY reset OK
[T1S] PLCA enabled: node_id=3 (follower)
[T1S] Link up
[IP]  DHCP lease: 192.168.10.43
```

Configuration values (node ID, node count, burst parameters) must be identical in concept across all nodes on the segment, and exactly one node acts as coordinator (node ID 0).

### Diagnostics and Commissioning

**Physical-layer diagnostics**

- **Cable diagnostics**: many SPE PHYs provide time-domain reflectometry (TDR) or signal-quality indicators (SQI) to locate opens, shorts, and impedance discontinuities. Availability depends on the PHY [Inference].
- **Signal quality index (SQI)** or similar metrics can be trended to detect degradation from water ingress, corrosion, or EMI.
- **Link status and error counters**: CRC errors, dropped frames, and link flaps exposed via SNMP, LLDP, or device-specific diagnostics.
- **PoDL status**: voltage, current, and class information reported by PSE ports.

**Commissioning steps**

1. Verify cable type, length, and connector assembly against the design.
2. Measure insertion loss and return loss with an SPE-capable cable tester where required.
3. Connect devices and confirm link at the expected speed and duplex.
4. Assign IP addresses (DHCP, static, or protocol-specific naming such as PROFINET device names).
5. Import device descriptions (GSDML, EDS, or OPC UA information models) into the engineering tool.
6. Verify cyclic communication, diagnostics alarms, and power levels.
7. Document topology, addresses, and measured values.

### Cybersecurity

- SPE devices are IP-based, so standard IT threats (scanning, spoofing, unauthorized access) apply all the way to the field level.
- Apply **network segmentation** using VLANs and firewalls, following IEC 62443 zones and conduits.
- Use **secure protocol options** where available (for example, OPC UA security, TLS for MQTT, PROFINET security classes) [Inference: support varies by device].
- Disable unused services, change default credentials, and manage firmware updates with signature verification.
- Physical security of field switches and connectors matters because the flat IP structure exposes each port as a network entry point.
- Intrinsically safe and explosion-protection measures address electrical safety, not cybersecurity; treat them as independent requirements.

### Functional Safety and Hazardous Areas

- SPE itself does not provide functional safety; safety communication uses a safety protocol layer (for example, PROFIsafe or CIP Safety) on top of the black channel principle [Inference: availability on SPE devices depends on the vendor and certification].
- **Explosion protection** requires certified equipment and, for Ethernet-APL, compliance with the APL port profiles and relevant IEC 60079 standards (for example, intrinsic safety Ex i, with the entity or FISCO-like concepts adapted to APL) [Unverified: confirm the applicable ignition protection concept and certification in each project].
- Follow local regulations and certification requirements for hazardous areas.

### Comparison with Other Device-Level Options

| Aspect | SPE (10BASE-T1L / APL) | SPE (10BASE-T1S) | IO-Link | PROFIBUS PA / FF H1 | 4–20 mA / HART |
| --- | --- | --- | --- | --- | --- |
| Bit rate | 10 Mbit/s | 10 Mbit/s (shared) | Up to 230.4 kbit/s | 31.25 kbit/s | Analog, HART 1.2 kbit/s |
| Reach | Up to about 1000 m | About 15 to 25 m | 20 m | About 1900 m (segment) | Long (cable-dependent) |
| Topology | Point-to-point via switches | Multidrop or point-to-point | Point-to-point | Bus / tree | Point-to-point |
| Power over cable | Yes (PoDL / APL) | Optional | Yes (device supply) | Yes | Yes (loop powered) |
| IP to the device | Yes | Yes | No (master gateway) | No | No (HART-IP via gateway) |
| Hazardous area | Yes (APL) | Limited / product-specific | Limited | Yes | Yes |
| Ecosystem maturity | Growing | Early | Mature | Mature | Very mature |

[Inference: ecosystem maturity and device availability reflect the general trend and differ by region and vendor.]

### Design Guidelines

- Choose **10BASE-T1L / Ethernet-APL** for long-distance, process-industry, or hazardous-area applications; choose **10BASE-T1S** for short multidrop machine-level clusters.
- Plan the **power budget** with voltage drop and PoDL class limits before selecting devices and cable.
- Use certified **SPE connectors and cables**, and verify channel performance through measurement.
- Design **payloads and cycle times** for 10 Mbit/s and for frame overhead; avoid unnecessary large frames on shared links.
- Segment networks and apply **security controls** from the start.
- Prefer devices with **electronic device descriptions** and standard profiles to simplify integration.
- Keep a **migration path** with gateways for existing fieldbus or IO-Link installations.
- Reserve **spare capacity** (ports, power, bandwidth) for expansion.
- Validate **EMC, temperature, and ingress protection** requirements in the intended environment.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming legacy cable always qualifies | Link failures or high error rates | Measure the channel; replace cable where needed |
| Ignoring PoDL voltage drop | Device brownouts on long spurs | Calculate loop resistance and use local power if required |
| Mixing incompatible connector types | Mechanical or electrical mismatch | Specify the exact IEC 63171 variant consistently |
| Overloading a 10BASE-T1S mixing segment | Increased latency, failed PLCA timing | Respect node-count and length limits, tune PLCA |
| Treating 10 Mbit/s as unlimited | Congestion with large frames | Budget bandwidth, use VLAN priorities, limit bulk traffic |
| Skipping security design | Exposure of field devices | Apply segmentation, hardening, and update processes |
| Confusing APL port profiles | Non-compliant power/intrinsic safety design | Use the published APL profile table and certified components |

### Limitations and Caveats

- SPE is an evolving area: standards amendments, connector variants, and product availability continue to change, and some figures in this document are specification-level or typical values that require verification.
- Product availability (devices, switches, PHYs) and engineering-tool support differ by vendor and region.
- 10 Mbit/s bandwidth and frame overhead constrain high-rate or large-payload applications; consider 100BASE-T1 or 1000BASE-T1 (shorter reach) where higher speed is needed.
- Determinism features (TSN) on 10 Mbit/s SPE links are still maturing [Unverified].
- Hazardous-area use depends on certified device and switch combinations; do not assume generic 10BASE-T1L equipment is suitable for explosive atmospheres.

**Key Points (Summary)**

- SPE brings IP-based Ethernet to field devices over one twisted pair, with optional power (PoDL).
- 10BASE-T1L targets long reach (up to about 1000 m) and forms the basis of Ethernet-APL for process automation and hazardous areas; 10BASE-T1S targets short multidrop segments using PLCA.
- Design depends on power budget (voltage drop), channel qualification, payload and frame-overhead sizing, and port profile compliance.
- Standard Ethernet upper layers allow PROFINET, EtherNet/IP, HART-IP, OPC UA, and MQTT directly on the device, but security, segmentation, and lifecycle management become field-level responsibilities.
- Migration typically coexists with IO-Link, PROFIBUS PA, and HART via gateways and staged replacement.

**Conclusion**

Single Pair Ethernet consolidates power, data, and IP connectivity on a thin two-wire cable, removing gateways and protocol silos between the field and higher-level systems. Its strongest fit is in process plants (10BASE-T1L with Ethernet-APL) and compact machine-level clusters (10BASE-T1S), provided that channel qualification, power budgets, port profiles, and cybersecurity are engineered deliberately and verified against current standards and product documentation.

**Related Topics**

- Ethernet-APL port profiles and intrinsic safety concepts
- IEEE 802.3cg (10BASE-T1L / 10BASE-T1S) and PLCA in detail
- PoDL (IEEE 802.3bu) power classes and PSE/PD design
- IEC 63171 SPE connector family and ISO/IEC 11801-3 cabling
- Time-Sensitive Networking on low-speed Ethernet links
- OPC UA and MQTT for field-device data publishing
- HART-IP and migration from 4–20 mA / HART
- IO-Link and SPE coexistence in machine architectures