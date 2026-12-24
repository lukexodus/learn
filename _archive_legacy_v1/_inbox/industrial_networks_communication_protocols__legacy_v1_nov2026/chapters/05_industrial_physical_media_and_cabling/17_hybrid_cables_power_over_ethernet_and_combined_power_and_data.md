## Hybrid Cables, Power over Ethernet, and Combined Power and Data


### Prerequisites

These ideas come first, because every design decision in this item is a power-delivery calculation.

| Concept | Concise refresher |
| --- | --- |
| **Voltage, current, power** | Power is $P = V \cdot I$. For a fixed power, a higher voltage means a lower current. |
| **Ohm's law and cable loss** | A conductor with resistance $R$ drops $\Delta V = I \cdot R$ and wastes $P_{loss} = I^2 R$ as heat. Doubling the current quadruples the heat. |
| **Loop resistance** | Current flows out on one conductor and back on another, so the resistance that matters is the *round-trip* (loop) resistance, roughly twice the one-way value. |
| **SELV / PELV** | Safety extra-low-voltage circuits (typically up to 60 V DC) designed to limit shock hazard. Most PoE and 24 V field circuits are designed to sit within this regime. |
| **Twisted pair and magnetics** | Ethernet data travels differentially on twisted pairs. A transformer (the "magnetics") isolates each port and passes the data. Its center tap provides a place to inject DC power without disturbing the data. |
| **PSE and PD** | The **Power Sourcing Equipment** (PSE, e.g., a switch) supplies power. The **Powered Device** (PD, e.g., a camera) consumes it. |
| **Single-pair Ethernet (SPE)** | Ethernet physical layers that use one twisted pair (for example 10BASE-T1L), in contrast to the two or four pairs of classic twisted-pair Ethernet. |

**Concrete motivating scenario.** An IP camera must be mounted on a gantry 80 m from the nearest control cabinet. Option A: run an Ethernet cable plus a separate 24 V power cable, and size both. Option B: send power through the same Ethernet cable (PoE). Option C: use a hybrid cable whose jacket contains the data pairs and heavier power conductors. This item explains when each option is right, and how to calculate whether it will work.

**Checkpoint 1.** A cable carries 2 A through a 3 Ω loop. How much heat does it dissipate, and what happens to that heat if the current rises to 4 A? *(Answer: $2^2 \times 3 = 12$ W. At 4 A it is $4^2 \times 3 = 48$ W, four times as much.)*

---

### Approaches at a Glance

| Approach | Defining standard / specification | Data | Power delivered | Typical reach | Typical use |
| --- | --- | --- | --- | --- | --- |
| **PoE (2- and 4-pair)** | IEEE 802.3af / at / bt | 10 Mb/s to 10 Gb/s | 15.4 to 90 W at PSE | 100 m channel | Cameras, access points, HMIs, readers |
| **PoDL / SPoE** | IEEE 802.3bu, 802.3cg | 10/100/1000 Mb/s single pair | About 0.5 to 52 W at PD | 10BASE-T1L: 1000 m | Field sensors, building automation |
| **Ethernet-APL** | 10BASE-T1L + 2-WISE (IEC TS 60079-47) | 10 Mb/s | Class-dependent, intrinsically safe | Up to 1000 m | Process instruments in hazardous areas |
| **EtherCAT P** | EtherCAT Technology Group spec | 100 Mb/s | 2 × 24 V, up to 3 A each | Current-dependent | Machine I/O |
| **Hybrid cable** (Ethernet + power conductors in one jacket) | Connector and cable specs (for example M12/M8 hybrid, ECP/ENP) | Ethernet, fieldbus, or fiber | From a few amps to tens of amps | Voltage-drop-dependent | Drives, remote I/O, tool-change systems |
| **Bus-powered fieldbus** | IEC 61131-9 (IO-Link), AS-Interface, IEC 61158-2 (PROFIBUS PA / FF H1), DeviceNet | Low-rate serial | Small (sensor-level) | Tens to hundreds of metres | Sensors, actuators, process instruments |

**Key Points**

- All of these put power and data on shared copper. They differ in whether the power rides *on the data conductors* (PoE, PoDL, EtherCAT P, APL, bus-powered fieldbus) or on *separate conductors in the same jacket* (hybrid cables).
- The deciding quantities are power demand, distance, conductor cross-section, environment (MICE), and whether the area is hazardous.

---

### Hybrid Cables

#### Definition and Construction

A **hybrid cable** combines more than one conductor type under one jacket. In industrial networks, common combinations are:

- **Data + power copper**: shielded data pairs (Ethernet or fieldbus) plus heavier power conductors, often with a protective earth (PE) conductor.
- **Optical fibre + copper**: fibres for long-reach or high-bandwidth data plus copper pairs for DC power (typical for remote cameras and outdoor radios).
- **Motor power + feedback (one-cable drive technology)**: servo-motor power conductors and encoder data in one cable. [Unverified] Vendor implementations differ and are not interoperable by default.

Typical construction elements: stranded conductors for flexing, individual pair screens plus an overall braid for the data section, and a jacket suited to the environment (oil-resistant, UV-resistant, halogen-free, drag-chain rated).

#### Why Combine?

Fewer cables to route and label, fewer connectors, a smaller drag-chain footprint, and faster commissioning. The trade-offs are heavier, stiffer cable, a single point of failure for both power and data, and tighter EMC discipline, because switching power conductors sit near sensitive data pairs.

#### Industrial Hybrid Connectors

For 100BASE-T1 or 1000BASE-T1 links, application guidance describes M8 hybrid connectors with two extra contacts, or M12 hybrid connectors with two to five extra contacts, for the power supply. [die-etagen](https://spe.dev.die-etagen.de/sites/default/files/2021-10/2021-10_spe_applikationnote_power-en-v10.pdf)

Beckhoff's ECP and ENP connector families combine an EtherCAT or EtherCAT P communication element with additional power conductors, in performance classes ranging from 3 A to 64 A. [controleng](https://www.controleng.com/?p=109566)

| Connector family | Role | Reference |
| --- | --- | --- |
| M12 D-coded (4-pin) | 2-pair 100 Mb/s data | IEC 61076-2-101 |
| M12 X-coded (8-pin) | 4-pair data up to 10 Gb/s | IEC 61076-2-109 |
| M8 P-coded | EtherCAT P (data + 24 V) | IEC 61076-2-114 |
| IP65/67 SPE connector | Single-pair data and PoDL | IEC 63171-6 |
| M12 hybrid / vendor hybrid | Data + power in one connector | Vendor or detail specifications [Unverified: exact IEC part numbers vary by coding] [beckhoff](https://www.beckhoff.com/fr-be/products/i-o/ethercat-p/) |

#### Voltage-Drop Design

For a DC supply carried on two conductors of length $L$ (one way) and cross-section $A$:

$$\Delta V = I \cdot R_{loop} = I \cdot \frac{2\rho L}{A}$$

where $\rho \approx 0.0172\ \Omega\cdot\text{mm}^2/\text{m}$ for copper at 20 °C. Copper resistance rises about 0.393 % per °C, so at 60 °C it is roughly 15.7 % higher.

**Example.** A 24 V load draws 2 A at 50 m. The supply tolerance is −15 %, so the load needs at least 20.4 V.

| Conductor | $R_{loop}$ | $\Delta V$ | Voltage at load | Verdict |
| --- | --- | --- | --- | --- |
| 0.5 mm² | $\frac{2 \times 0.0172 \times 50}{0.5} = 3.44\ \Omega$ | $6.88$ V | $17.1$ V | Fails (below 20.4 V) |
| 1.5 mm² | $\frac{2 \times 0.0172 \times 50}{1.5} \approx 1.15\ \Omega$ | $2.29$ V | $21.7$ V | Passes at 20 °C |

**Output:** the same 50 m run fails with 0.5 mm² and passes with 1.5 mm². The 1.5 mm² case should still be re-checked at the worst-case conductor temperature.

#### Hybrid Cable Design Checklist

1. Calculate voltage drop at maximum load *and* maximum temperature.
2. Check conductor ampacity and temperature rise for the installed bundle and ambient.
3. Confirm the data section's screening is adequate next to the power conductors, and that shield termination follows the installation standard.
4. Match jacket and connector ratings to the MICE class of the area (see Environmental Considerations below).
5. Plan for the worst-case failure: loss of one cable takes down both power and data to that node.

---

### Power over Ethernet (IEEE 802.3)

#### Evolution

The original PoE standard, IEEE 802.3af-2003, now called Type 1, provides up to 15.4 W at the port, with only about 12.95 W guaranteed at the device because some power is dissipated in the cable. IEEE 802.3bt, introduced in 2018, raised the PSE limit to 90 W and the PD limit to 71.3 W. [riteme](https://wiki.riteme.site/wiki/Power_over_ethernet)[avnetwork](https://www.avnetwork.com/blogs/everything-you-need-to-know-about-ieee-poe-8023bt)

| Type | Standard | Common name | PSE power | PD power | Pairs powered | PSE voltage | Max current per pair |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 802.3af | PoE | 15.4 W | 12.95 W | 2 | 44–57 V | 350 mA |
| 2 | 802.3at | PoE+ | 30 W | 25.5 W | 2 | 50–57 V | 600 mA |
| 3 | 802.3bt | 4PPoE / PoE++ | 60 W | 51 W | 2 or 4 (class-dependent) | 50–57 V | 600 mA |
| 4 | 802.3bt | 4PPoE / PoE++ | 90 W | 71.3 W | 4 | 52–57 V | 960 mA |

#### Classes (Power Levels)

| Class | Type | PSE power (W) | PD power (W) |
| --- | --- | --- | --- |
| 0 | 1 | 15.4 | 13.0 |
| 1 | 1 | 4 | 3.84 |
| 2 | 1 | 7 | 6.49 |
| 3 | 1 | 15.4 | 13.0 |
| 4 | 2 | 30 | 25.5 |
| 5 | 3 | 45 | 40 |
| 6 | 3 | 60 | 51 |
| 7 | 4 | 75 | 62 |
| 8 | 4 | 90 | 71.3 |

**Naming trap.** A PoE *Type* (1–4) is not the same thing as a PoE *Class* (0–8), so "Type 3" and "Class 3" are unrelated labels. [techoverflow](https://techoverflow.net/2021/09/30/is-your-pd-device-802-3bt-poe-type-3-or-type-4/)

#### Architecture

- **Endspan PSE:** power is injected by the switch itself. **Midspan PSE:** an inline injector sits between a non-PoE switch and the PD.
- **Two-pair modes:** *Mode A* places power on the data pairs (pins 1-2 and 3-6) through transformer center taps. *Mode B* places power on the spare pairs (pins 4-5 and 7-8).
- **Four-pair power (Types 3 and 4):** two powering loops run in parallel, one per mode.
- **Isolation:** the PD must remain galvanically isolated from the cable shield and the network, so a fault on a remote device does not propagate into the switch.

#### Operating Sequence

```mermaid
sequenceDiagram
    participant PSE as PSE switch port
    participant PD as PD powered device
    PSE->>PD: Detection - probe voltage 2.7 to 10.1 V
    PD-->>PSE: Signature resistance about 25 kOhm
    PSE->>PD: Classification - 14.5 to 20.5 V
    PD-->>PSE: Class current encodes requested power class
    PSE->>PD: Power-on - full port voltage applied
    Note over PSE,PD: Optional LLDP negotiation refines allocated power
    PD-->>PSE: Maintain power signature - minimum current draw
    PSE->>PD: Removes power if signature is absent
```

Detection protects non-PoE devices: a PSE applies full voltage only after seeing a valid signature. Because a PD that draws less than the minimum maintain-power current can be switched off, very-low-power sleep modes in PDs must be designed around this behavior.

#### Cabling Implications: Loop Resistance and Efficiency

The standards assume a worst-case channel loop resistance. The Type 4 figures assume a 6.25 Ω four-pair loop, at least 52 V at the PSE, and at least 41.2 V at the PD. For two-pair powering the budget is 12.5 Ω. Using four pairs in parallel halves the loop resistance. The resulting power loss along a Category 5 cable is about halved. [ti](https://ti.com/document-viewer/ja-jp/TPS2373/datasheet/30-JAJSDX9C)[cablinginstall](https://cablinginstall.com/cable/article/16466581/the-ieee-8023bt-standards-impact-on-the-expanding-poe-marketplace)

#### Worked Example 1: Type 4, Class 8

Given $P_{PSE} = 90$ W, $V_{PSE} = 52$ V, $R_{loop} = 6.25\ \Omega$.

$$I = \frac{P_{PSE}}{V_{PSE}} = \frac{90}{52} \approx 1.73\ \text{A}$$



$$P_{loss} = I^2 R = 1.73^2 \times 6.25 \approx 18.7\ \text{W}$$



$$P_{PD} = P_{PSE} - P_{loss} \approx 71.3\ \text{W}$$

**Output:** about 71.3 W reaches the PD, which matches the Class 8 PD limit. The 90 W figure is a *PSE* number, not a *PD* number.

#### Worked Example 2: Type 2, Class 4

Given $P_{PSE} = 30$ W, $V_{PSE} = 50$ V, $R_{loop} = 12.5\ \Omega$.

$I = 30/50 = 0.6$ A. $P_{loss} = 0.6^2 \times 12.5 = 4.5$ W. $P_{PD} = 25.5$ W, and $V_{PD} = 50 - 0.6 \times 12.5 = 42.5$ V, which matches the 42.5 V PD minimum.

**Output:** 25.5 W at the PD, with a 7.5 V drop in the cable.

#### Worked Example 3: Switch Power Budget

A 24-port switch has a 480 W PoE budget. A PSE allocates according to each device's *class*, not its momentary draw (unless the device negotiates a lower value through the data link layer).

| Devices | Class | Allocation each | Count | Total |
| --- | --- | --- | --- | --- |
| Fixed IP cameras | 4 | 30 W | 8 | 240 W |
| Wireless access points | 6 | 60 W | 4 | 240 W |
| **Sum** |  |  | **12** | **480 W** |

**Output:** 480 W of budget is fully allocated using only 12 of 24 ports. Further PoE devices would be refused until budget is freed.

#### Thermal and Code Considerations

Higher PoE currents warm cables, particularly in tightly packed bundles. TIA TSB-184-A supports up to 1000 mA on all four pairs while recommending that bundle temperature rise be limited to under 15 °C. In the United States, the 2017 National Electrical Code added ampacity tables for bundles when power exceeds 60 W, with a limited-power (LP) listed cable as an alternative. When LP-rated cable is used, bundle size is not restricted; without it, Type 4 cables must be bundled according to the ampacity table. [Unverified] Later NEC editions and local amendments may have changed the details, so confirm the edition adopted in the jurisdiction. [bicsi field report 2016 winter conference +2](https://www.ecmweb.com/low-voltagecommunications/bicsi-field-report-2016-winter-conference)

[Inference] Cables in warm cabinets or sun-exposed trays start from a higher ambient temperature, which reduces the permissible bundle size or current; this is a physical consequence of the heating relationship rather than a quoted rule.

#### Industrial PoE Practicalities

- **Connector coding matters.** An M12 D-coded connector has four contacts, so it can only carry Mode A power on the data pairs. Four-pair powering needs an 8-pin connector such as M12 X-coded or a sealed RJ45 variant.
- **Mating under load.** Un-mating a connector while current flows causes arcing and contact wear. Specify connectors rated for the PoE current and avoid hot-plugging high-power ports. [Unverified] Exact test requirements differ between connector standards.
- **Fibre breaks PoE.** Power cannot pass over optical fibre. A PoE-capable media converter or a local supply is needed at the fibre endpoint.
- **Passive PoE hazard.** Non-standard "passive PoE" (fixed 24 V or 48 V with no detection) can damage devices that are not designed for it. Standard IEEE PoE detects before powering.
- **Hazardous areas.** PoE is not an intrinsically safe technique. Hazardous-area instruments use Ethernet-APL or intrinsically safe fieldbus instead.

**Checkpoint 2.** Why can a Class 8 PD never receive the full 90 W? *(Answer: the cable's loop resistance dissipates part of the power as heat, leaving about 71.3 W at the PD.)*

---

### Single-Pair Power (PoDL)

#### Concept

**Power over Data Lines (PoDL)**, also called **SPoE**, sends DC power on the *same single twisted pair* as the data. Because a single pair has no spare conductors and no center-tapped transformer, a **coupling/decoupling network** is used instead. Inductors let DC through but block the high-frequency data, and capacitors keep the DC out of the PHY.

```mermaid
flowchart LR
    A["PSE controller"] --> B["PSE coupling network: inductors"]
    C["PHY at switch"] --> D["Data coupling: DC blocking capacitors"]
    B --> E["Single twisted pair: data plus DC power"]
    D --> E
    E --> F["PD coupling network: inductors"]
    E --> G["PD data coupling: DC blocking capacitors"]
    F --> H["PD power converter"]
    G --> I["PHY at device"]
```

#### Standards

- IEEE 802.3bu defines ten PoDL power classes ranging from 0.5 W to 50 W at the PD. [tdk](https://www.tdk-electronics.tdk.com/en/3098022/products/product-catalog/inductors-coils/smt-power-inductors/chokes-for-industrial-single-pair-ethernet)
- IEEE 802.3cg was released on 7 November 2019 and includes PoDL as the single-pair alternative to PoE. It extends the PoDL portion of 802.3bu with longer cable reach and additional power classes. [ti](https://ti.com/lit/SNVAA25)[ti](https://ti.com/document-viewer/ja-jp/lit/html/SNVAA25)
- The highest 802.3cg class (Class 15) delivers up to 52 W to the load. [ti](https://ti.com/document-viewer/lit/html/SNLA360/GUID-341D236C-EB75-4DC9-80B6-C0C7D67AEC2D)

| 802.3cg class | PSE max voltage | Max current at PI | Max PD power |
| --- | --- | --- | --- |
| 10 | 30 V | 92 mA | 1.23 W |
| 11 | 30 V | 240 mA | 3.2 W |
| 12 | 30 V | 632 mA | 8.3 W |
| 13 | 58 V | 231 mA | 7.7 W |
| 14 | 58 V | 600 mA | 20 W |
| 15 | 58 V | 1579 mA | 52 W |

(Values compiled from published application notes; confirm against the standard before design.)

#### Physical Layers and Reach

| PHY | Standard | Rate | Reach | Notes |
| --- | --- | --- | --- | --- |
| 10BASE-T1L | 802.3cg | 10 Mb/s full duplex | Up to 1000 m | Point-to-point, long reach |
| 10BASE-T1S | 802.3cg | 10 Mb/s | At least 15 m on 24–26 AWG, multidrop | Short reach, shared segment |
| 100BASE-T1 | 802.3bw | 100 Mb/s | [Unverified] shorter reach, application-dependent | Automotive-derived |
| 1000BASE-T1 | 802.3bp | 1 Gb/s | [Unverified] shorter reach, application-dependent | Automotive-derived [ti](https://ti.com/document-viewer/ja-jp/lit/html/SNVAA25)[ti](https://ti.com/document-viewer/ja-jp/lit/html/SNLA360) |

Application guidance lists a minimum of 1000 m for 10BASE-T1L PoDL and 40 m for 100/1000BASE-T1, using IP65/67 single-pair connectors specified in IEC 63171-6. [die-etagen](https://spe.dev.die-etagen.de/sites/default/files/2021-10/2021-10_spe_applikationnote_power-en-v10.pdf)

#### Ethernet-APL

Ethernet-APL (Advanced Physical Layer) brings Ethernet to field level in hazardous process-industry areas. It follows the 2-WISE (two-wire intrinsically safe Ethernet) concept of IEC TS 60079-47, uses PoDL according to IEEE 802.3bu, and targets distances up to 1000 m using cable per IEC 61156-13. Power in an APL segment is limited by the intrinsic-safety class chosen for the zone, so APL power classes are deliberately lower than general-purpose PoDL. [Unverified] Consult the Ethernet-APL port profile specifications for exact power classes. [lappgroup](https://lappkorea.lappgroup.com/product-introduction/online-catalogue/data-communication-systems-for-ethernet-technology/industrial-ethernet/industrial-ethernet-for-special-applications/etherline-t1l-flex.html)

---

### Combined Power and Data at the Field Level

#### EtherCAT P

EtherCAT P carries EtherCAT communication and two electrically isolated 24 V supplies on a standard four-wire Ethernet cable: US for system and sensor supply and UP for actuators, each up to 3 A. The connector is an M8 P-coded type per IEC 61076-2-114, and the same source notes industrial Cat 5 cables in AWG 22 and AWG 24, with lengths up to 75 m possible. Because supply and data share four wires, the available current falls as the run gets longer and the conductor thinner (voltage drop). When more power is needed, hybrid ECP/ENP connectors add dedicated power conductors. [beckhoff](https://www.beckhoff.com/fr-be/products/i-o/ethercat-p/)[controleng](https://www.controleng.com/?p=109566)

**Design note.** Two conductors carry each supply. An EtherCAT P segment powers every downstream device through the same four wires, so one segment's current must cover *all* downstream devices.

#### Bus-Powered Fieldbuses (Representative)

| Technology | Wiring concept | Notes |
| --- | --- | --- |
| **IO-Link** (IEC 61131-9) | 3-wire (Class A) or 5-wire (Class B) point-to-point; 24 V and data on the same cable | Typically up to 20 m, unshielded cable permitted |
| **AS-Interface** | Two-wire flat cable carries data and power together | Auxiliary power for actuators on a separate cable; typical 100 m segment |
| **PROFIBUS PA / FOUNDATION Fieldbus H1** (IEC 61158-2) | Two-wire Manchester Bus Powered (MBP) at 31.25 kb/s | Used in process plants with intrinsic-safety variants; reach of the order of 1900 m [Unverified] depending on cable and topology |
| **DeviceNet** | Five-wire cable: two power plus two CAN data plus shield | Thick/thin trunk cable with different current limits [Unverified] |

---

### Selection Workflow

```mermaid
flowchart TD
    A["Field device needs power and data"] --> B{"Hazardous area requiring intrinsic safety?"}
    B -->|"Yes"| C["Ethernet-APL or intrinsically safe fieldbus"]
    B -->|"No"| D{"Power demand?"}
    D -->|"Above about 100 W or motor power"| E["Hybrid cable or separate power cable sized for current"]
    D -->|"Up to about 90 W with standard Ethernet"| F{"Reach within 100 m?"}
    F -->|"Yes"| G["PoE: choose Type and Class, check budget"]
    F -->|"No"| H["Fibre with local power, or PoE extender"]
    D -->|"Up to about 50 W, long reach, single pair"| I["PoDL with 10BASE-T1L"]
    D -->|"24 V machine I/O up to 3 A"| J["EtherCAT P or hybrid 24 V connector"]
    G --> K["Classify area with MICE, select connectors and cable"]
    I --> K
    J --> K
    E --> K
    K --> L["Verify voltage drop, temperature rise, EMC, then test"]
```

---

### Power Path Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" aria-labelledby="poetitle">
<title id="poetitle">Four-pair PoE power path and loss budget (svg_diagram)</title>
<rect width="900" height="380" fill="#ffffff" />
<text x="450" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Four-Pair PoE Power Path and Loss Budget (svg_diagram)</text>
<rect x="40" y="70" width="160" height="190" rx="8" fill="#dbeafe" stroke="#1e3a8a" />
<text x="120" y="100" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">PSE (switch)</text>
<text x="120" y="130" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Type 4, Class 8</text>
<text x="120" y="152" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">90 W at 52 V</text>
<text x="120" y="174" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">I = 90 / 52 = 1.73 A</text>
<rect x="700" y="70" width="160" height="190" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="780" y="100" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">PD (device)</text>
<text x="780" y="130" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Receives about</text>
<text x="780" y="152" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">71.3 W</text>
<text x="780" y="174" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">at 41.2 V or more</text>
<line x1="200" y1="110" x2="700" y2="110" stroke="#111111" stroke-width="2" />
<line x1="200" y1="150" x2="700" y2="150" stroke="#111111" stroke-width="2" />
<rect x="380" y="98" width="140" height="64" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="450" y="124" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Loop A: 12.5 ohm</text>
<text x="450" y="146" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">pins 1,2 out / 3,6 back</text>
<line x1="200" y1="190" x2="700" y2="190" stroke="#111111" stroke-width="2" />
<line x1="200" y1="230" x2="700" y2="230" stroke="#111111" stroke-width="2" />
<rect x="380" y="178" width="140" height="64" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="450" y="204" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Loop B: 12.5 ohm</text>
<text x="450" y="226" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">pins 4,5 out / 7,8 back</text>
<rect x="140" y="285" width="620" height="70" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="450" y="310" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Two loops in parallel: 12.5 / 2 = 6.25 ohm total</text>
<text x="450" y="332" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Cable loss = 1.73 squared x 6.25 = 18.7 W, so PD power = 90 - 18.7 = 71.3 W</text>
</svg>

---

### Safety, Regulation, and Environment

- **Voltage class.** PoE (up to 57 V) and 24 V field supplies are designed to stay inside extra-low-voltage regimes. A hybrid cable that adds mains-level or high-DC-voltage power conductors changes the installation rules (insulation, segregation, protective earth), so treat it as a power cable for code purposes. [Unverified] Specific segregation distances depend on the installation standard and national code.
- **Overcurrent protection.** Fuse or electronically limit every 24 V branch so that a short circuit cannot overheat a data-grade conductor.
- **Surge and ESD.** Long outdoor runs need surge protection on both power and data. PoE magnetics and PoDL coupling networks add isolation but do not replace lightning protection.
- **MICE classification.** Select cable jackets, connectors, and enclosures to match Mechanical, Ingress, Climatic/chemical, and Electromagnetic severity of the area. Power on the cable raises the heating baseline in hot enclosures.
- **Hazardous areas.** Use intrinsically safe techniques (such as Ethernet-APL) where required; PoE is not one.

---

### Testing and Commissioning

| Check | Why | Typical method |
| --- | --- | --- |
| DC loop resistance | Confirms the power budget; compare against the 12.5 Ω (2-pair) or 6.25 Ω (4-pair) PoE assumptions | Cable certifier |
| DC resistance unbalance between pairs | Unequal pairs cause uneven current sharing and local heating | Cable certifier |
| Voltage at the PD under load | Proves the cable plus connectors deliver the minimum PD voltage | PoE load tester or PD-side measurement |
| Temperature rise in the installed bundle | Verifies thermal assumptions for high-current PoE | Thermal measurement during sustained load [Unverified: not always required by the installation standard] |
| Data-link verification | Data and power coexist; confirm no errors under full load | Link test with PoE load applied |
| Voltage drop for hybrid and 24 V runs | Ensures minimum supply voltage at the farthest node at peak load | Multimeter or logger |

---

### Common Pitfalls

- Treating a PSE power rating as the power available at the PD.
- Confusing PoE *Type* with PoE *Class*.
- Specifying 2-contact M12 D-coded connectors for applications needing four-pair power.
- Running high-current PoE through large, hot bundles without checking temperature rise or LP-rated cable.
- Sizing a 24 V supply conductor by ampacity alone and ignoring voltage drop.
- Using passive PoE injectors on devices that expect standard IEEE PoE signalling.
- Assuming optical fibre or an extender will pass PoE power transparently.
- Assuming one-cable drive systems from different vendors interoperate.

---

### Checkpoint Questions

1. A PoE+ (Type 2) camera needs 20 W at the device. Is Class 4 enough? *(Answer: yes; Class 4 gives up to 25.5 W at the PD.)*
2. Why does four-pair powering reduce heat for the same current per conductor? *(Answer: two loops share the current, so the effective loop resistance halves and $I^2R$ loss falls.)*
3. A 24 V device at the end of 80 m of 1 mm² copper pulls 1 A. Compute the drop. *(Answer: $R_{loop} = \frac{2 \times 0.0172 \times 80}{1} \approx 2.75\ \Omega$, so $\Delta V \approx 2.75$ V.)*
4. Which technology fits a 600 m intrinsically safe process instrument that needs both data and power on one pair? *(Answer: Ethernet-APL, or an intrinsically safe fieldbus such as PROFIBUS PA.)*

---

**Key Points**

- PoE, PoDL, APL, and EtherCAT P put power on the data conductors; hybrid cables add dedicated power conductors inside the same jacket.
- IEEE PoE Types 1–4 span 15.4 W to 90 W at the PSE, and the PD always receives less because of cable loss. Four-pair powering roughly halves that loss.
- Single-pair PoDL (802.3bu and 802.3cg) delivers up to about 52 W over one pair, with 10BASE-T1L reaching 1000 m.
- Voltage drop, temperature rise, connector coding, and environment drive real-world feasibility more than the headline power rating.
- Hazardous areas call for intrinsic-safety-based solutions such as Ethernet-APL, not PoE.

**Conclusion**

Combining power and data reduces cabling cost and complexity, but it converts a data-cabling problem into a power-delivery problem. The workable procedure is to size the load, choose the technique (PoE, PoDL, EtherCAT P, bus power, or hybrid), calculate loop resistance and voltage drop at worst-case temperature, check thermal and code limits, match connectors and jackets to the MICE class, and verify under load during commissioning.

**Related Topics**

- Single-Pair Ethernet connectors and cable categories (IEC 63171, IEC 61156-13)
- Ethernet-APL port profiles and intrinsic-safety power classes
- IEC 61918 installation practice and IEC 61784-5 installation profiles
- Remote powering guidance in ISO/IEC and TIA documents (for example TSB-184-A)
- Grounding, shielding, and EMC for mixed power and data cables
- Industrial PoE switch selection (power budgets, redundancy, temperature range)
- Intrinsic safety fundamentals (IEC 60079 series) and 2-WISE
- One-cable drive and servo technologies