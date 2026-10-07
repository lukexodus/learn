## Ethernet-APL for Process Automation


### Overview

Ethernet-APL (Advanced Physical Layer) brings full-speed, standard Ethernet down to process field instruments such as transmitters, analyzers, flow meters, and valve positioners. These instruments are traditionally wired with 4–20 mA/HART, FOUNDATION Fieldbus H1, or PROFIBUS PA. Ethernet-APL is a single-pair Ethernet specification based on 10BASE-T1L as defined in IEEE 802.3cg. It adds the features process plants need on top of that PHY:

- Long cable reach (up to 1000 m).
- Two-wire power delivery on the same pair that carries data.
- Optional intrinsic safety for hazardous areas.
- A trunk-and-spur topology familiar from fieldbus installations.

**Key Points**

- **Physical layer:** 10 Mbit/s full-duplex over one shielded twisted pair, 10BASE-T1L (IEEE 802.3-2022, Clause 146).
- **Segments:** trunk lines reach up to 1,000 m, and spur lines reach up to 200 m with optional intrinsic safety.
- **Power:** defined power classes, A, B, C for IS spurs and 3, 4 for trunks.
- **Hazardous areas:** the 2-WISE concept (IEC TS 60079-47) and port-class matching replace per-installation entity calculations.
- **Application layer:** none of its own. It carries PROFINET, EtherNet/IP, HART-IP, OPC UA, and Modbus TCP over plain Ethernet/IP.
- **Governance:** the port profile is standardized as IEC TS 63444. The second edition, covering Ethernet-APL and Ethernet-SPE profiles, was released on 2026-06-04.

### Evolution of Process Field Communication

| Technology | Signal/Data Rate | Typical Medium | Power on Signal Pair | IP-native | Typical Limit |
| --- | --- | --- | --- | --- | --- |
| 4–20 mA + HART | Analog + 1.2 kbit/s FSK | Twisted pair | Yes (loop-powered) | No | One variable analog, digital in parallel |
| FOUNDATION Fieldbus H1 | 31.25 kbit/s | Type A twisted pair | Yes | No | Few devices per segment, slow scheduling |
| PROFIBUS PA | 31.25 kbit/s | Type A twisted pair | Yes | No | Gateway/coupler to PROFIBUS DP |
| Ethernet-APL | 10 Mbit/s full duplex | Single shielded twisted pair | Yes (SPoE-style) | Yes | Trunk 1000 m, spur 200 m |

The speed ratio against a 31.25 kbit/s fieldbus is:

$$\frac{10\,000\,000}{31\,250} = 320$$

APL therefore carries roughly 320 times the raw bit rate of H1 or PA. The practical gain is larger still because there is no protocol gateway between the instrument and the plant network. Asset-management data, diagnostics, and process values can all flow natively over IP.

### Standards Architecture

Ethernet-APL is a stack of cooperating specifications:

| Layer / Concern | Document | Role |
| --- | --- | --- |
| PHY | IEEE 802.3-2022 Clause 146 (10BASE-T1L, originally IEEE 802.3cg-2019) | Signaling, line coding, reach |
| Port profile | IEC TS 63444 (FCG TS10186, PI "Ethernet-APL / Ethernet-SPE Profile Specification") | Segment types, power classes, cable categories, connectors, shield options |
| Intrinsic safety | IEC TS 60079-47 (2-WISE) | Two-wire intrinsically safe Ethernet |
| Cable | IEC 61158-2 Type A style fieldbus cable | Reference cable for reach calculations |
| Conformance | FCG TT10188 (data), FCG TT10189 (power) | Test specs for port interoperability |
| Application | HART-IP, PROFINET, EtherNet/IP, OPC UA, Modbus TCP | Process data, configuration, diagnostics |

The APL Project is a joint effort of the FieldComm Group, ODVA, PI (PROFIBUS & PROFINET International), and the OPC Foundation. It works together with IEC and IEEE bodies. Conformance is covered by a port profile specification (FCG TS10186), a data test specification (TT10188), and a power test specification (TT10189).

**Edition note:** IEC TS 63444 Edition 1.0 was published in November 2023, and its withdrawal took effect on 4 June 2026. Edition 2.0 replaces it. It also covers non-intrinsically-safe Ethernet-SPE ports using PoDL-compliant PHYs. Use Edition 2.0 for new work.

### Physical Layer: 10BASE-T1L

10BASE-T1L (IEEE 802.3-2022, Clause 146) is a single-pair PHY designed for long reach. Its main parameters are:

- **Data rate:** 10 Mbit/s, full duplex, on one balanced pair.
- **Line coding:** PAM3 at 7.5 MBd (4B3T mapping, 4 data bits into 3 ternary symbols).
- **Reach:** up to 1000 m on suitable cable.
- **Polarity:** the PHY is polarity-agnostic, which simplifies field wiring.
- **Transmit amplitude modes:** a 2.4 Vpp mode is used on APL trunk segments, and a 1.0 Vpp mode is used on spur segments.

The symbol rate follows from the coding:

$$f_{\text{sym}} = 10\ \text{Mbit/s} \times \frac{3}{4} = 7.5\ \text{MBd}$$

**Frame timing on the wire.** These figures assume store-and-forward switching and ignore switch queuing:

| Frame | Wire size incl. preamble + IFG | Serialization at 10 Mbit/s |
| --- | --- | --- |
| Minimum Ethernet (64 B) | 84 B = 672 bit | 67.2 µs |
| Maximum standard (1518 B) | 1538 B = 12 304 bit | about 1.23 ms |

Propagation over 1000 m of cable is about 5 µs, assuming a velocity factor near 0.66. At 10 Mbit/s the serialization delay dominates. Cyclic or time-critical traffic therefore needs frame-size discipline, VLAN/QoS prioritization, and sensible update rates. This is typical for process automation, whose control loops run in the 100 ms to seconds range rather than the sub-millisecond range of motion control.

### Topology and Segment Types

APL defines two segment types, both implemented as point-to-point 10BASE-T1L links between two APL ports:

- **Trunk (T):** the backbone, from an APL power switch to one or more field switches. It runs in non-hazardous or Zone 2/Div 2 areas and is not intrinsically safe. The trunk is classified non-incendive (NI), and the field switches and field devices on it are powered via the trunk.
- **Spur (S):** a short branch from a field switch to a single field device, optionally intrinsically safe. Only one APL field device may connect to each spur.

Port names combine the segment letter with the port role. The conformance test specs use names like "SL" for a spur load port. Role letters are P (powered, power source) and L (load). A field device exposes a spur load port, a field switch exposes a trunk load port (upstream) and spur source ports (downstream), and a power switch exposes trunk source ports.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 400" width="940" height="400" font-family="Arial, sans-serif" font-size="13">
<title>Ethernet-APL Trunk and Spur Topology (svg_diagram)</title>
<rect width="940" height="400" fill="#ffffff" />
<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Ethernet-APL Trunk and Spur Topology (svg_diagram)</text>
<rect x="10" y="50" width="345" height="300" rx="8" fill="#f1f8f1" stroke="#2e7d32" stroke-width="2" stroke-dasharray="8 5" />
<text x="182" y="70" text-anchor="middle" font-weight="bold" fill="#1b5e20">Safe area / control room</text>
<rect x="525" y="50" width="405" height="300" rx="8" fill="#fff8f0" stroke="#e65100" stroke-width="2" stroke-dasharray="8 5" />
<text x="727" y="68" text-anchor="middle" font-weight="bold" fill="#bf360c">Field: Zone 2 / Div 2 switch, Zone 0/1 devices</text>
<rect x="20" y="150" width="110" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="75" y="182" text-anchor="middle" fill="#0d2a4d">DCS / PLC</text>
<text x="75" y="200" text-anchor="middle" fill="#0d2a4d">Asset Mgmt</text>
<line x1="130" y1="185" x2="200" y2="185" stroke="#455a64" stroke-width="3" />
<text x="165" y="175" text-anchor="middle" font-size="11" fill="#263238">Ethernet</text>
<rect x="200" y="150" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="270" y="182" text-anchor="middle" fill="#0d2a4d">APL Power Switch</text>
<text x="270" y="200" text-anchor="middle" font-size="11" fill="#0d2a4d">trunk source ports</text>
<line x1="340" y1="185" x2="540" y2="185" stroke="#e65100" stroke-width="5" />
<text x="440" y="160" text-anchor="middle" fill="#bf360c" font-weight="bold">Trunk ≤ 1000 m</text>
<text x="440" y="208" text-anchor="middle" font-size="12" fill="#263238">46–50 V, 2.4 Vpp</text>
<text x="440" y="225" text-anchor="middle" font-size="12" fill="#263238">Class 3 / 4, non-incendive</text>
<rect x="540" y="150" width="140" height="70" rx="6" fill="#ede7f6" stroke="#4527a0" stroke-width="2" />
<text x="610" y="182" text-anchor="middle" fill="#1a0f4d">APL Field Switch</text>
<text x="610" y="200" text-anchor="middle" font-size="11" fill="#1a0f4d">spur source ports</text>
<line x1="680" y1="185" x2="790" y2="110" stroke="#6a1b9a" stroke-width="3" />
<line x1="680" y1="185" x2="790" y2="185" stroke="#6a1b9a" stroke-width="3" />
<line x1="680" y1="185" x2="790" y2="260" stroke="#6a1b9a" stroke-width="3" />
<rect x="790" y="85" width="130" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="855" y="115" text-anchor="middle" fill="#4a2500">Pressure Tx</text>
<rect x="790" y="160" width="130" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="855" y="190" text-anchor="middle" fill="#4a2500">Flow meter</text>
<rect x="790" y="235" width="130" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="855" y="265" text-anchor="middle" fill="#4a2500">Valve positioner</text>
<text x="727" y="322" text-anchor="middle" font-size="12" fill="#263238">Spur ≤ 200 m, 1.0 Vpp, 15 V max</text>
<text x="727" y="339" text-anchor="middle" font-size="12" fill="#263238">Class A / B / C, one device per spur</text>
<text x="470" y="380" text-anchor="middle" font-size="12" fill="#37474f">Power and data share one shielded twisted pair on every segment.</text>
</svg>

**Cable categories.** Spur and trunk lengths are linked by cable quality. The port profile defines cable categories with spur/trunk length limits of 50/250 m, 100/500 m, 150/750 m, and 200/1,000 m, and manufacturers must classify their cable accordingly. A cable that supports only the 100 m category cannot carry a 200 m spur, even though 10BASE-T1L itself could reach farther.

### Power Delivery and Power Classes

Each APL port carries a power class that fixes its voltage window and available power. Planning reduces to matching the class on the source port with the class on the load port. The four classes in the Ethernet-APL Engineering Guide are A and C (15 VDC maximum, 0.54 W and 1.1 W minimum output power, spur only) and 3 and 4 (50 VDC maximum, 57.5 W and 92 W minimum output power, trunk only).

| Class | Segment | Max source voltage | Min source output power | Typical use |
| --- | --- | --- | --- | --- |
| A | Spur | 15 V | 0.54 W | Ex ia low-power field devices |
| B | Spur | 15 V | 1.17 W | Ex ia devices needing more power |
| C | Spur | 15 V | 1.1 W | Higher-power spur devices |
| 3 | Trunk | 50 V | 57.5 W (46 V × 1.25 A) | Standard trunk |
| 4 | Trunk | 50 V | 92 W (46 V × 2 A) | High-power trunk |

Class B figures come from a Single Pair Ethernet application note, and some engineering-guide versions list only A and C as spur classes. Verify class B against the current IEC TS 63444 edition and your vendors' datasheets before specifying it.

**Spur power at the device.** Part of the source power is lost in the 200 m spur cable. Spur classes A and C deliver only about 0.5 W or 1 W at the field device because of intrinsic safety limits. The loop-resistance model (10.6 Ω for 200 m of AWG 18 at 70 °C) reproduces this:

| Spur class | Min source voltage | Max current | Min load voltage | Max load power |
| --- | --- | --- | --- | --- |
| A | 9.6 V | 55.56 mA | 9.0 V | about 0.50 W |
| C | 11.61 V | 95 mA | 10.6 V | about 1.01 W |

Low-power device design is therefore a first-order constraint. The whole instrument, including its PHY, microcontroller, and sensing front end, must fit in about 0.5 W for class A.

**Trunk power budget.** Treat the trunk as a source $V_S$ feeding a constant-power load $P_L$ through a loop resistance $R = 2rL$, where $r$ is the per-conductor resistance per unit length and $L$ the length. With $V_L = V_S - IR$ and $P_L = V_L I$, the current is:

$$I = \frac{V_S - \sqrt{V_S^2 - 4RP_L}}{2R}$$

The theoretical maximum power transferable to the load is:

$$P_{\max} = \frac{V_S^2}{4R}$$

At that maximum, half the source power is dissipated in the cable. This is why a "57.5 W" class 3 trunk does not deliver 57.5 W to a field switch at 1000 m.

**Example: trunk budget calculation**

The script below assumes 22 Ω/km per conductor (Type A-style AWG 18 at 20 °C) and a 50 V source.

```python
import math

R_PER_KM = 22.0  # ohm per conductor per km (assumed AWG18, 20 degC)

def loop_r(length_m):
    return 2 * R_PER_KM * length_m / 1000.0

def trunk_budget(v_src, p_load, length_m):
    r = loop_r(length_m)
    disc = v_src**2 - 4 * r * p_load
    if disc < 0:
        return None  # load cannot be supplied at this length
    i = (v_src - math.sqrt(disc)) / (2 * r)
    return dict(r=r, i=i, v_load=v_src - i * r,
                p_loss=i * i * r, p_src=v_src * i,
                eff=p_load / (v_src * i))

for length in (250, 500, 750, 1000):
    res = trunk_budget(50.0, 20.0, length)
    if res is None:
        print(f"{length} m: infeasible, max deliverable "
              f"{50**2 / (4 * loop_r(length)):.1f} W")
    else:
        print(f"{length} m: R={res['r']:.1f} I={res['i']:.3f} A "
              f"Vload={res['v_load']:.1f} V loss={res['p_loss']:.2f} W "
              f"Psrc={res['p_src']:.2f} W eff={res['eff']*100:.0f}%")
```

**Output**

```text
250 m: R=11.0 I=0.443 A Vload=45.1 V loss=2.16 W Psrc=22.16 W eff=90%
500 m: R=22.0 I=0.518 A Vload=38.6 V loss=5.91 W Psrc=25.91 W eff=77%
750 m: infeasible, max deliverable 18.9 W
1000 m: infeasible, max deliverable 14.2 W
```

| Length | Max load power at 50 V, 20 °C (computed) | Max load power at 50 V, about 70 °C (hand-calculated) |
| --- | --- | --- |
| 250 m | 56.8 W | about 47.5 W |
| 500 m | 28.4 W | about 23.7 W |
| 750 m | 18.9 W | about 15.8 W |
| 1000 m | 14.2 W | about 11.9 W |

The 70 °C column scales copper resistance by roughly 1.2 (temperature coefficient about 0.393 %/K). These are theoretical ceilings under stated assumptions, not guaranteed values. Real designs also need margin for the field switch's minimum input voltage, which is vendor-specific and not set by the port profile.

**Design takeaways:**

- Power budgeting, not data capacity, usually limits trunk length and field-switch size.
- A 14 W load at 1000 m draws about 0.5 A, sees about 28 V at the load, and costs about 25 W at the source (hand-calculated, 56 % efficiency).
- Fewer, shorter trunks with well-sized field switches beat one long trunk with many loads.

### Intrinsic Safety and Hazardous Areas

Traditional IS design for fieldbus used the entity concept or FISCO, with per-installation checks of voltage, current, capacitance, and inductance. APL replaces much of that with 2-WISE (two-wire intrinsically safe Ethernet): the electrical parameters an APL device must meet for IS ignition protection are defined in IEC TS 60079-47. The port profile then predefines these entity parameters per power class and cable category. The predefined IS profiles make it simpler to check the interconnection of different Ethernet-APL ports.

In practice:

- **Spur ports (IS-capable):** classes A and B suit Ex ia applications such as zones 0 and 1, class C supports Ex ic applications, and classes 3 and 4 serve high-power trunks.
- **Trunk:** installed in non-hazardous areas or as non-incendive (Class I Div 2 / Zone 2), with the power switch outside the hazardous area or in Zone 2/Div 2.
- **Matching rule:** the source class must be compatible with the load class. Device and switch certificates plus the port profile statement replace the manual entity check. The device must still carry its own IS certification for the zone.
- **Galvanic isolation:** APL switches separate segments, so a fault on one spur does not propagate to its neighbors.

**Example: spur compatibility check**

```python
# Source class -> load classes it may feed (per Engineering Guideline tables;
# verify against the current IEC TS 63444 edition and vendor datasheets).
COMPAT = {
    "A": {"A"},
    "C": {"A", "C"},     # some guideline editions also list B
    "3": {"3"},
    "4": {"3", "4"},
}

def can_connect(source_class: str, load_class: str) -> bool:
    return load_class in COMPAT.get(source_class, set())

assert can_connect("C", "A")
assert not can_connect("A", "C")   # class C device on a class A port
```

Behavior varies between guideline editions (class B is listed as a permitted load for class C in some versions), so keep this table under configuration control against the spec you are certifying to.

### Cabling, Shielding, and Connectors

- **Cable:** a shielded twisted pair in the style of IEC 61158-2 Type A fieldbus cable is the reference. Existing fieldbus cable may be reusable, but only after confirming it meets one of the APL cable categories for the planned length.
- **Resistance:** loop resistance drives the power budget, so cable temperature and conductor gauge matter as much as signal attenuation.
- **Shield connection:** the port profile defines shield connection options, so grounding stays consistent across vendors.
- **Connectors and pinout:** the specification covers pin assignments and industrial-rated connectors for terminals and field devices. Follow the profile for connector type and keying, and avoid mixing connector families without adapters that preserve shield and pin mapping.
- **Polarity:** because the PHY is polarity-agnostic, swapped conductors do not cause link failure. Keep consistent wire colors anyway for documentation.
- **EMC:** shield continuity, bonding, and routing away from power cables remain essential. 10 Mbit/s PAM3 signaling is more sensitive to noise than 31.25 kbit/s Manchester.

### Protocols over Ethernet-APL

Ethernet-APL is a PHY and port profile, so it carries whatever runs on Ethernet. Each organization maps its protocol onto APL:

| Protocol | Owner | Typical APL role |
| --- | --- | --- |
| PROFINET (with PA profile) | PI | Cyclic I/O and diagnostics to DCS/PLC |
| EtherNet/IP | ODVA | Cyclic I/O in Rockwell-style control systems |
| HART-IP | FieldComm Group | Device configuration, process variables, diagnostics (continuity with HART device descriptions) |
| OPC UA (including Field Level Communications initiative) | OPC Foundation | Vendor-neutral information model, plus controller-to-controller and cloud/edge access |
| Modbus TCP | Modbus Org. | Simple register access |

Related engineering infrastructure includes FDI device packages for configuration, and NAMUR Open Architecture (NOA) for sending monitoring and diagnostic data to analytics without touching the control loop. Which protocols a particular device supports is a vendor decision. Always check the device's supported-protocol list, since a given APL device may implement only one or two of these.

### Network Architecture and Design

```mermaid
flowchart LR
    S1["Field devices (Ex ia / ic)"] -->|"Spur, 10BASE-T1L, 1.0 Vpp"| FS["APL Field Switch"]
    FS -->|"Trunk, 2.4 Vpp, power + data"| PS["APL Power Switch"]
    PS -->|"Uplink Ethernet / fiber"| CN["Plant Ethernet (VLANs, RSTP/MRP)"]
    CN --> CTRL["DCS / PLC (PROFINET, EtherNet/IP, HART-IP)"]
    CN --> AM["Asset Management (FDI, HART-IP)"]
    CN --> OPC["OPC UA / NOA gateway"]
    OPC --> CLOUD["Analytics / Cloud"]
```

Design considerations:

- **Segmentation:** each trunk and spur is an isolated link, so one cable fault affects one segment. The managed APL switches handle forwarding, VLANs, and QoS.
- **Redundancy:** APL segments themselves are point-to-point and not redundant. Redundancy is added at the uplink and plant-network layer (for example RSTP, MRP, or PRP/HSR where the plant network supports them) and by dual trunks where the topology allows. A spur still has a single path to its device.
- **Addressing:** use a plant-wide IP plan, with VLANs per area or function. Use DHCP or the protocol's own naming/discovery (for example PROFINET names) consistently, and document every device in an asset register.
- **Bandwidth:** the 10 Mbit/s trunk is shared by every device on that trunk's field switches. Estimate cyclic traffic as the sum of (frame size × update rate) per device, and keep sustained utilization well under capacity so that queuing delay stays bounded.
- **Uplinks:** field and power switches usually offer 100/1000 Mbit/s copper or fiber uplinks to the control network. Because a single trunk can aggregate dozens of devices, size uplinks for the aggregate.
- **Time sync:** where timestamps matter, distribute time via a plant-level mechanism such as NTP or PTP. Deterministic scheduling (TSN) over APL is still evolving [Speculation], and applying it to 10 Mbit/s field links should be validated for each product.

### Device Design Notes

For instrument manufacturers:

- **PHY and MAC:** several vendors offer 10BASE-T1L PHYs and dual-port switch ICs (for example the Analog Devices ADIN1100/ADIN2111 and the Texas Instruments DP83TD510E families; part availability and features vary by vendor and version).
- **Power:** class A leaves about 0.5 W at the device. The PHY, MCU, sensor front end, and optional wireless or display functions all draw from that single budget. Choose an MCU and PHY with deep sleep or low-power modes and a well-designed DC/DC converter.
- **Isolation and protection:** the front end needs the surge protection and isolation specified by the port profile, plus IS-compliant energy-storage limits (capacitance and inductance) for Ex ia devices.
- **Certification:** devices undergo port-profile conformance testing against the FCG power and data test specs, plus the relevant hazardous-area certification. Without both, interoperability with APL field switches is not guaranteed.
- **Diagnostics:** PHY-level features such as signal quality indication and cable test (TDR) are common but implementation-dependent. Expose them through the application protocol so maintenance can see link health, not only process values.

### Engineering, Commissioning, and Diagnostics

A typical workflow for a new APL segment:

1. **Define segment classes** in the instrument specification: segment type, port power class, hazardous-area rating, and allowed cable category per device.
2. **Select the cable** category that supports the longest spur and trunk, then check loop resistance at the worst-case temperature.
3. **Calculate the power budget** per trunk, including field-switch consumption and startup inrush. Compare it against the power switch class 3/4 capability and the voltage drop.
4. **Verify class matching** between each source port and its load ports, and confirm device and switch certificates for the zone.
5. **Install and verify:** check shield continuity, cable length against category, and termination quality. Inspect link status LEDs and PHY diagnostics.
6. **Commission:** assign IP/names, load the device description (FDI/GSD/EDDL equivalents), run loop checks, and record baselines (link quality, supply voltage at the field switch).
7. **Document** the as-built power budget and network plan for maintenance.

Common pitfalls:

- Selecting a trunk length without recomputing power at elevated cable temperature.
- Assuming all vendors' class C or class B devices interoperate without checking the current spec edition.
- Overloading a trunk by adding field switches without redoing the budget.
- Using cable that meets the 200 m spur category on paper but has degraded shielding or damaged conductors.
- Treating a "link up" LED as proof of adequate signal margin. Check signal-quality indicators where available.

### Migration from 4–20 mA/HART and Fieldbus

- **Brownfield approach:** add APL field switches near existing marshalling points. Replace instruments as they reach end of life, and reuse suitable existing cable where its category and condition allow.
- **Coexistence:** run APL alongside legacy I/O until a unit's instruments are fully migrated, using HART-IP and gateways to keep asset-management and configuration data flowing.
- **Greenfield approach:** define primary trunks in safe corridors, put power switches in marshalling or control-room cabinets, and calculate worst-case power budgets for simultaneous startup. Procure devices that state their port profile and carry zone certificates.
- **Benefits that justify migration:** direct access to rich diagnostics, fewer protocol conversions, simpler cabling than multi-core analog, and a common infrastructure across vendors. Savings depend on the plant, so validate against a site-specific business case.

### Security

APL devices are IP-reachable, so they inherit IP-network threats that 4–20 mA loops never had. Apply the IEC 62443 zones-and-conduits model:

- Segment APL field networks from enterprise networks behind firewalls or controlled gateways.
- Use authenticated, encrypted protocols where devices support them (OPC UA security, secured HART-IP where available). Many field devices have limited CPU and memory, so check what each device implements.
- Disable unused services, change default credentials, and manage firmware updates.
- Restrict physical access to switches and junction boxes. An attacker with access to a spur can generate traffic into a field switch.

### Future Directions

- **Ethernet-SPE convergence:** IEC TS 63444 Edition 2 extends the profile to non-IS single-pair installations. PI-related material describes SPoE device classes at 24 V and 55 V nominal, with device power values of 1.23, 3.2, and 8.3 W at 24 V and 7.7, 20, and 52 W at 55 V. These are presented in a draft-stage presentation, so confirm against the published edition.
- **Higher speeds:** a 100BASE-T1L extension is being discussed in the IEEE 802.3dg and APL/SPE working-group context. Its status and parameters should be checked against current publications [Unverified].
- **OPC UA over APL and field-level convergence:** vendor-neutral information models and controller-to-controller exchange are expected to grow, with deployment depth varying by vendor [Inference].
- **NOA and analytics:** APL's bandwidth makes secondary data paths (diagnostics, condition monitoring) practical without disturbing control loops.

**Conclusion**

Ethernet-APL gives process plants a standards-based way to run IP all the way to the instrument. It rests on the IEEE 10BASE-T1L PHY and is specified for plant use by the IEC TS 63444 port profile and 2-WISE intrinsic safety. Its main design constraints are power (spur classes A/B/C near 0.5–1 W at the device, trunk classes 3/4 limited by cable loop resistance) and cable category. Data capacity and protocol support are rarely limiting. Success depends on disciplined segment-class matching, realistic power budgets, certified devices and cable, and treating the field network as part of the plant's IP and cybersecurity architecture.

**Sources**

- [PDCC AdHoc Ethernet-APL Power Classes, Graber (Pepperl+Fuchs)](https://www.ieee802.org/3/ad_hoc/PDCC/public/2023/graber_PDCC_01_03292023.pdf)
- [Ensuring (power) safety with Ethernet-APL, Control Global](https://www.controlglobal.com/network/industrial-networks/article/55290947/ethernet-apl-safe-and-efficient-communication-for-hazardous-areas)
- [Ethernet-APL ready for prime time, Control Global](https://www.controlglobal.com/network/industrial-networks/article/11291149/ethernet-apl-ready-for-prime-time)
- [Ethernet-APL Engineering Guideline v1.1.1](https://www.ethernet-apl.org/wp-content/uploads/2022/08/APLEngineeringGuidelineV111_1.11.pdf)
- [Ethernet-APL Engineering Guideline v1.0 (FieldComm Group)](https://www.fieldcommgroup.org/sites/default/files/imce_files/technology/documents/Ethernet_APL_Engineering_Guideline_v1.0.pdf)
- [Ethernet-APL: Ethernet to the Field (APL Project white paper)](https://www.ethernet-apl.org/wp-content/uploads/2022/08/Ethernet-APL_Ethernet-To-The-Field_EN_FINAL_June-2021.pdf)
- [Ethernet-APL conformance testing whitepaper (singlepairethernet.com)](https://singlepairethernet.com/wp-content/uploads/2025/06/whitepaper-apl-end-devices.pdf)
- [Power supply for Single Pair Ethernet devices (application note)](https://single-pair-ethernet.com/sites/default/files/2021-10/2021-10_spe_applikationnote_power-en-v10.pdf)
- [Advanced Physical Layer (Wikipedia)](https://en.wikipedia.org/wiki/Advanced_Physical_Layer)
- [Phoenix Contact Ethernet-APL switches](https://www.phoenixcontact.com/en-pc/products/industrial-communication/industrial-ethernet-switches/ethernet-apl-switch)
- [IEC TS 63444:2023 ED1 (genorma)](https://genorma.com/en/standards/iec-ts-63444-2023-ed1)
- [IEC TS 63444:2026 Edition 2](https://www.en-standard.eu/iec-ts-63444-2026-industrial-networks-ethernet-apl-port-profile-ethernet-spe-profile-specification/)
- [IEC TS 63444 Edition 2.0 sample (iTeh)](https://cdn.standards.iteh.ai/samples/iec/iec-ts-63444-2026/0b24d36d2aa14c40bb3825edbb25e1cd/iec-ts-63444-2026.pdf)
- [IEC TS 63444 Edition 1.0 sample (iTeh)](https://cdn.standards.iteh.ai/samples/108752/568a564d499f458aaedc287d0b2b6f1e/IEC-TS-63444-2023.pdf)
- [IEEE 802.3dg PoDL presentation (Müller)](https://www.ieee802.org/3/dg/public/May_2024/mueller_802.3dg_01_2024-09-13.pdf)

**Related Topics**

- 10BASE-T1L PHY internals (PAM3, 4B3T coding, auto-negotiation, SQI, and TDR diagnostics)
- 2-WISE and IEC TS 60079-47 intrinsic safety evaluation
- Single Pair Power over Ethernet (SPoE/PoDL) classes and SCCP classification
- HART-IP and FDI device integration on Ethernet-APL
- PROFINET and EtherNet/IP profiles for process instruments
- OPC UA Field Level Communications and OPC UA FX
- NAMUR Open Architecture (NOA) and secondary data paths
- IEC 62443 zone-and-conduit design for field networks
- Ethernet-APL conformance testing and device certification
- Migration planning from 4–20 mA/HART, FOUNDATION Fieldbus, and PROFIBUS PA
- 100BASE-T1L and future single-pair speeds