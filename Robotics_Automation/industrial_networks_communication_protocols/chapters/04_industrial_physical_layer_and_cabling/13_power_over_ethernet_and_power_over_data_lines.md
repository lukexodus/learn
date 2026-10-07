## Power over Ethernet and Power over Data Lines


Power over Ethernet (PoE) delivers DC electrical power to network devices over the same twisted-pair cabling that carries data, removing the need for separate power wiring at cameras, wireless access points, IP phones, sensors, HMIs, and industrial I/O. "Power over Data Lines" (PoDL) is the analogous mechanism for **single-pair Ethernet** (SPE) physical layers (for example, 10BASE-T1L and 100BASE-T1), where power and data share one twisted pair. In industrial networks, these mechanisms simplify installation, enable centralized backup power, and reduce cabinet space, but they impose constraints on cable gauge, length, temperature, connector current rating, and power budgeting.

### Terminology

- **PSE (Power Sourcing Equipment):** The device that supplies power, either an **endspan** (a PoE-capable switch port) or a **midspan** (an injector placed between a non-PoE switch and the powered device).
- **PD (Powered Device):** The device that receives power.
- **PoDL PSE / PoDL PD:** The corresponding roles in single-pair systems.
- **Classification:** A negotiation that tells the PSE how much power a PD requires.
- **Alternative A / Alternative B:** The pairs used to carry power in 10/100BASE-T PoE (pairs 1-2 and 3-6 are the data pairs on 100 Mb/s links; pairs 4-5 and 7-8 are the spare pairs).
- **4-pair power:** Power delivered on all four pairs simultaneously, used by IEEE 802.3bt.

### Standards Overview

| Standard | Common Name | Year (approx.) | PSE Output at Port | PD Available Power | Pairs Used | Cable Category (min.) |
| --- | --- | --- | --- | --- | --- | --- |
| IEEE 802.3af | PoE (Type 1) | 2003 | 15.4 W | 12.95 W | 2 | Cat 3 or better |
| IEEE 802.3at | PoE+ (Type 2) | 2009 | 30 W | 25.5 W | 2 | Cat 5 or better |
| IEEE 802.3bt Type 3 | PoE++ / 4PPoE | 2018 | 60 W | 51 W | 4 | Cat 5e or better |
| IEEE 802.3bt Type 4 | PoE++ / 4PPoE | 2018 | 90 to 100 W | 71.3 W | 4 | Cat 5e or better (Cat 6A recommended for longest/hottest runs) |
| IEEE 802.3bu | PoDL (1-pair) | 2016 | Classes 0 to 9, up to about 50 W | Varies by class | 1 | Single balanced pair |
| IEEE 802.3cg | 10BASE-T1L / T1S, with PoDL | 2019 | See PoDL classes | Varies by class | 1 | Single balanced pair |

Values are representative of the standards' published figures. Actual delivered power depends on cable resistance and the specific PSE and PD implementations, and should be verified against the standard and product datasheets.

**Key Points**

- **Type** describes the power level class family (Type 1 to Type 4). **Class** (0 to 8) describes the power level negotiated by an individual PD.
- Voltage at the PSE output ranges approximately from 44 to 57 V DC (Type 1 minimum 44 V, Type 3/4 up to 57 V). Nominal supply for PoE systems is usually **48 V** or **54 V**.
- PoE is classified as an **SELV** (safety extra-low voltage) or **LPS** (limited power source) circuit in most contexts, which simplifies installation regulations compared to mains-voltage wiring. [Inference] Local electrical codes should still be consulted for installation rules and cable listing requirements.

### Power Delivery Fundamentals

#### PoE Circuit Model

Power is applied as a **common-mode** DC voltage over the pairs. At the PSE, the DC source is coupled to the center tap of the Ethernet magnetics (transformers), and the PD extracts it from its own center tap. The differential data signal passes through the transformer, while the DC is carried as common-mode current split across both conductors of each pair, so the conductor pairs act as a parallel DC path.

```mermaid
flowchart LR
    PS[DC Power Supply 44 to 57 V] --> PSE[PSE Controller]
    PSE --> MAG1[PSE Magnetics Center Tap]
    MAG1 -->|Data plus common-mode DC| CAB[Twisted-pair cable up to 100 m]
    CAB --> MAG2[PD Magnetics Center Tap]
    MAG2 --> PDIF[PD Interface and Detection Circuit]
    PDIF --> DCDC[Isolated DC-DC Converter]
    DCDC --> LOAD[PD Load]
    MAG2 -->|Differential data| PHY[PD Ethernet PHY]
    MAG1 -->|Differential data| PHY2[PSE Ethernet PHY]
```

#### Power Loss in the Cable

The power dissipated in the cable conductors is:

$$P_{loss} = I^2 R_{loop}$$

The power available at the PD is:

$$P_{PD} = P_{PSE} - P_{loss} = V_{PSE} I - I^2 R_{loop}$$

For a 4-pair configuration, the current divides across two pairs in parallel per polarity, so the effective loop resistance is reduced. This is the primary reason 802.3bt can deliver much higher power at a similar current per conductor.

A worked figure of the current per conductor:

$$I_{pair} = \frac{I_{total}}{2}$$

for a two-pair-per-polarity arrangement, assuming balanced current sharing.

**Example**

Estimating cable loss for a 100 m Cat 5e run in a 2-pair 802.3at system.

Assumptions:

- Type 2 PSE minimum output voltage: 50 V
- Maximum channel DC loop resistance for Type 2 (per standard, Class 2 channel): 12.5 Ω for 2-pair
- Maximum PSE current: 600 mA (Type 2 continuous current per pair set)

$$P_{loss} = I^2 R_{loop} = (0.6)^2 \times 12.5 = 4.5 \text{ W}$$



$$P_{PD} \approx (50 \times 0.6) - 4.5 = 30 - 4.5 = 25.5 \text{ W}$$

This matches the 802.3at PD power of 25.5 W, showing how the standard's guaranteed PD power accounts for worst-case cable loss.

**Output**

The figure of 25.5 W is the guaranteed minimum power at the PD input under worst-case channel conditions. Real installations with shorter or lower-resistance cable deliver more headroom.

### Detection, Classification, and Power-Up Sequence

PoE uses a protective handshake so that a PSE never applies full voltage to a non-PoE device.

1. **Detection:** The PSE applies a low voltage (about 2.7 to 10 V) and measures the resulting current to detect a valid **signature resistance** of approximately **25 kΩ** at the PD. A standard non-PoE device does not present this signature and is not powered.
2. **Classification:** The PSE applies a higher voltage (about 15.5 to 20.5 V) and reads the PD's class current signature (802.3af/at), or uses **multi-event classification** (802.3at/bt) and, optionally, **Link Layer Discovery Protocol (LLDP)** for finer power negotiation.
3. **Power-up:** The PSE ramps up to the operating voltage. The PD's inrush current is limited during startup.
4. **Power-on and monitoring:** The PSE monitors current. If overload, short circuit, or **loss of the maintain power signature (MPS)** occurs, it removes power.
5. **Power removal:** On disconnection (detected via MPS timeout), removal, or fault, the port powers down and returns to detection.

```mermaid
stateDiagram-v2
    [*] --> Detection
    Detection --> Classification: Valid 25 kOhm signature
    Detection --> Detection: No valid signature
    Classification --> PowerUp: Class determined
    PowerUp --> PowerOn: Inrush complete
    PowerOn --> Detection: Overload, short, or MPS lost
    PowerOn --> Detection: Cable disconnected
```

#### Classes and Power Levels

| Class | Standard | Typical PSE Output | Typical PD Power |
| --- | --- | --- | --- |
| 0 | 802.3af | 15.4 W | 0.44 to 12.95 W |
| 1 | 802.3af | 4 W | 0.44 to 3.84 W |
| 2 | 802.3af | 7 W | 3.84 to 6.49 W |
| 3 | 802.3af | 15.4 W | 6.49 to 12.95 W |
| 4 | 802.3at | 30 W | 12.95 to 25.5 W |
| 5 | 802.3bt | 45 W | 40 W |
| 6 | 802.3bt | 60 W | 51 W |
| 7 | 802.3bt | 75 W | 62 W |
| 8 | 802.3bt | 90 W | 71.3 W |

Classes 5 to 8 require 4-pair power. Class values should be cross-checked with the standard edition in use.

#### Autoclass and LLDP Power Negotiation

- **Autoclass (802.3bt):** The PD measures its own maximum consumption at startup, and the PSE adjusts its power allocation. This reduces over-allocation of the power budget.
- **LLDP power-via-MDI TLV:** Allows dynamic renegotiation of power between PSE and PD after link-up, allowing a PD to request more or less power during operation.
- **PoE budget:** A PoE switch has a total power budget (for example, 240 W) that may be less than the sum of all port maximums. Ports may be prioritized and shut down in a defined order in overload.

### Cabling Considerations for PoE

#### Conductor Gauge and Resistance

Conductor resistance controls cable loss, and thicker conductors carry more current with less heat.

| Conductor | Approx. DC Resistance per 100 m (per conductor, at 20 °C) |
| --- | --- |
| 24 AWG solid copper | About 9.4 Ω |
| 23 AWG solid copper | About 7.5 Ω |
| 22 AWG solid copper | About 5.9 Ω |
| 26 AWG stranded (patch cord) | About 14 to 15 Ω |

Values are approximate. Copper-clad aluminum (CCA) has significantly higher resistance and is not acceptable for PoE in standards-compliant cabling, since it can overheat and exceed loss limits. Use pure solid or stranded copper conductors.

#### Temperature Rise and Bundling

- Cable heating results from $I^2R$ losses. At 4-pair, high-power levels, bundles of tightly packed cables can experience significant temperature rise, which increases resistance and insertion loss.
- Guidance from cabling standards (for example, TIA TSB-184-A and ISO/IEC TR 11801-9-1) address **maximum bundle size** and **ambient temperature derating** for cables carrying 4-pair power.
- Higher-category cables (Cat 6A) and larger-gauge conductors reduce temperature rise. Rules such as the recommended maximum bundle size vary with category, cable construction, installation method (conduit, tray, open air), and ambient temperature, so use the standard's tables.

#### Connector Wear and Unmating Under Load

- Disconnecting a powered PD can produce **arcing** at the contacts because a DC current is interrupted. Repeated mating under load erodes the contact plating at the point where the contacts separate.
- IEC 60603-7 modular connectors are tested under 4-pair PoE conditions in relevant standards, with improved contact designs to move the arcing location away from the signal contact zone. [Inference] Component compliance with the current-carrying requirements for the target PoE level should be confirmed via manufacturer data.
- Industrial **M12 D-coded** connectors are typically limited to 100 Mb/s with lower current per contact. **M12 X-coded** supports 4-pair Gigabit and higher, with current ratings that depend on the manufacturer (commonly around 0.5 A per contact for standard X-coded and higher for power-optimized variants). [Unverified] Confirm the per-contact current rating in the connector datasheet before specifying 802.3bt loads.

#### Shielding, Grounding, and Isolation

- PoE injects common-mode DC current in the same conductors as data. Cable and connector shield continuity is unaffected, but the PD's isolation must meet the required **1500 V** (or 2250 V DC in some variants) isolation between the PoE circuit and chassis/earth, per the standard.
- Ground loops and surge coupling on long outdoor runs need **surge protection** (data-line surge protectors that support PoE current) at building entries and for outdoor cameras and access points.

### Industrial Use and Design Considerations

#### Typical Industrial PoE Applications

- IP cameras and video analytics at plant perimeters and process areas
- Wireless access points and industrial Wi-Fi/mesh nodes
- Remote I/O and sensor gateways in distributed cabinets
- HMI panels, thin clients, and displays
- Industrial IoT gateways and edge devices
- Access control readers, intercoms, and paging speakers
- LED lighting and building automation nodes

#### Industrial-Grade PoE Switches

| Feature | Consideration |
| --- | --- |
| Input voltage | Wide DC input (for example, 12 to 57 V DC, 24 V DC nominal, or dedicated 48 to 57 V DC for high-power PoE) |
| Redundant power inputs | Dual DC inputs and relay alarm outputs |
| Temperature | -40 to +75 °C or wider, with power derating specified per temperature |
| Ports | M12 or RJ45, with PoE per-port budgeting and priority |
| Monitoring | Per-port PoE status, power draw, and fault logging via SNMP, web UI, or industrial protocols |
| PoE scheduling and reset | Scheduled on/off and remote power-cycling of a stuck PD |
| Mounting and protection | DIN-rail, fanless, IP-rated variants for field mounting |

**Key Points**

- A PoE switch requires a **DC supply sized for the total PoE budget plus the switch's own consumption**, with headroom. Undersized power supplies cause PoE ports to be shut down or limited by the switch's budget management.
- Some industrial switches use a **boost converter** to raise a 24 V DC supply up to the 50 to 57 V needed for PoE, which adds input current and should be reflected in the power supply and fuse sizing. [Inference] Efficiency figures (typically 85 to 95 percent) vary per product, so consult the datasheet.

#### Power Budgeting Procedure

1. List each PD with its **maximum** power at the PD (not its typical draw).
2. Add the **cable loss allowance** to convert PD power to required PSE port power, or use the PSE class allocation directly.
3. Sum the port allocations and compare with the switch **total PoE budget**.
4. Apply a design margin (for example, 20 percent).
5. Size the DC source for the PoE budget plus switch base load, divided by converter efficiency.

$$P_{supply} = \frac{P_{PoE,total} + P_{switch}}{\eta}$$

**Example**

An industrial switch feeds eight cameras at 12 W each (PD-side) and two access points at 25 W each (PD-side), using 802.3at where needed.

- PD total: $8 \times 12 + 2 \times 25 = 96 + 50 = 146$ W
- Assume worst-case allocation via class: 8 cameras at Class 3 (15.4 W at PSE) and 2 APs at Class 4 (30 W at PSE): $8 \times 15.4 + 2 \times 30 = 123.2 + 60 = 183.2$ W
- With a 20 percent margin: $183.2 \times 1.2 \approx 219.8$ W
- Assume the switch consumes 20 W and the internal converter efficiency $\eta = 0.90$:

$$P_{supply} = \frac{219.8 + 20}{0.90} \approx 266.4 \text{ W}$$

A supply of at least 270 to 300 W at the required input voltage would be selected, and the switch's stated PoE budget must be at least about 220 W.

**Output**

The design yields a power budget check that must pass on two constraints: the switch's rated total PoE budget, and the external DC supply capacity. Actual measured draw of the PDs is normally lower than class allocation, but the class-based figure is the safe design value.

#### Distance and Length Limits

- The standard channel limit for twisted-pair Ethernet is **100 m** (90 m permanent link plus patch cords).
- PoE does not change the data channel length limit, but the **DC loop resistance** limit can constrain the usable power at long distances, especially with thin or stranded patch cords.
- Devices called **PoE extenders** or repeaters can extend reach beyond 100 m by regenerating the signal and re-supplying power. Chained extenders add latency and reduce reliability, so limit their use in deterministic control networks.
- For long runs, using 23 AWG or 22 AWG solid conductors, or **Cat 6A** cable, reduces DC loss.

### Non-Standard and Legacy Approaches

- **Passive PoE:** Injects fixed voltage (for example, 12, 24, or 48 V) onto spare pairs with no detection or classification. Plugging a non-PoE device into such a port can **damage it**. Passive PoE is not standards-compliant, and mixing it with 802.3af/at/bt gear is hazardous.
- **Proprietary high-power schemes:** Some vendors extend beyond IEEE ranges (for example, Cisco UPOE at 60 W and Cisco UPOE+ at 90 W, which predate or parallel 802.3bt). [Inference] Interoperability with standards-based PDs should be verified.

### Power over Data Lines (PoDL) and Single-Pair Ethernet

#### Motivation

Single-pair Ethernet (SPE) reduces cable weight, connector size, and cost, and extends reach in automation (10BASE-T1L up to about 1000 m) and automotive (100BASE-T1, 1000BASE-T1) contexts. Because there is only one pair, power must share the same two conductors as data.

#### Key Standards

- **IEEE 802.3bu:** Defines PoDL for 1-pair systems, including 100BASE-T1 and 1000BASE-T1.
- **IEEE 802.3cg:** Defines 10BASE-T1L (long reach, up to 1000 m, 1.0 Vpp or 2.4 Vpp) and 10BASE-T1S (short reach, multidrop), and includes PoDL for 10BASE-T1L.
- **IEC 63171-6:** Industrial single-pair connector (the "industrial style" SPE interface, with variants for IP20 and IP65/IP67 environments). [Unverified] Confirm exact part numbers and profiles in the current edition.
- **IEC 63171-2 / IEC 63171-5** and related parts describe other SPE connector families, with details varying by part.
- **IEC 61156-13 and 61156-14 (and associated ISO/IEC 11801-3 profiles):** Cabling specifications for SPE.
- **SPE cable classes:** Cable types are described by insertion-loss and other transmission properties for the target distance and speed. [Inference] Conductor gauges commonly used include 18 AWG for 1000 m 10BASE-T1L links and 22 AWG for shorter links.

#### PoDL Coupling

Because the power and data share the same wires:

- The data signal (high-frequency differential) and power (DC) are separated using a **coupling network** consisting of inductors (to block data signals from the power supply) and capacitors (to block DC from the PHY).
- The inductors must maintain **high impedance across the signal bandwidth** and must not saturate at the rated DC current, or they distort the data. This is one of the primary design challenges in PoDL.

```mermaid
flowchart LR
    PSU[DC Source] --> L1[Inductor Coupling PSE]
    L1 --> LINE[Single balanced pair]
    PHY1[PSE PHY] --> C1[DC Blocking Capacitors PSE]
    C1 --> LINE
    LINE --> L2[Inductor Coupling PD]
    LINE --> C2[DC Blocking Capacitors PD]
    L2 --> LOAD[PD DC-DC and Load]
    C2 --> PHY2[PD PHY]
```

#### PoDL Voltage and Power Classes

PoDL defines multiple **power classes** (Class 0 to Class 9, in 802.3bu) covering nominal source voltages such as 12 V, 24 V, and 48 V and different current limits. Representative approach:

| PoDL Class Family | Nominal Source Voltage | Purpose |
| --- | --- | --- |
| Low-voltage classes | 12 V | Small sensors, low-power nodes |
| Medium-voltage classes | 24 V | Industrial field devices, common in process/factory automation |
| High-voltage classes | 48 V | Higher-power nodes |

Exact class definitions (voltage, current, minimum PD power) are set by the standard and should be referenced directly in design. The 802.3cg amendment identifies a subset of classes suited to 10BASE-T1L.

**Key Points**

- PoDL uses its own **detection and classification** procedure, different from four-pair PoE, because there are no spare pairs and the data PHY shares the line.
- In process automation, **10BASE-T1L with PoDL** is associated with the **Advanced Physical Layer (APL)** initiative, which combines 10BASE-T1L with intrinsic-safety power limitation (Ethernet-APL, using a "2-WISE" approach for hazardous areas) so that field devices in explosion-hazardous zones can be powered and connected over a single pair. [Inference] Ethernet-APL power classes and port profiles (for example, SPE "A" and "C" classes with specific power levels) are defined by the APL project and IEC standards, and current values should be confirmed from the APL specification.

#### PoDL vs. PoE Comparison

| Attribute | PoE (802.3af/at/bt) | PoDL (802.3bu / 802.3cg) |
| --- | --- | --- |
| Pairs | 2 or 4 | 1 |
| Typical data rates | 10/100/1000/2.5G/5G/10GBASE-T | 10BASE-T1L/T1S, 100BASE-T1, 1000BASE-T1 |
| Typical reach | 100 m | Up to about 1000 m (10BASE-T1L), 15 to 40 m (automotive 100/1000BASE-T1) |
| Power injection | Center-tap of transformers or spare pairs | Inductor/capacitor coupling on the same pair |
| Maximum power | Up to about 71 W at PD | Up to about tens of watts, depending on class and cable |
| Connector | RJ45 (8P8C), M12 D/X-coded | IEC 63171 family, M8/M12 SPE, automotive connectors |
| Typical domain | Building and factory IT/OT, cameras, APs | Field-level process and factory automation, automotive |

### Safety, Compliance, and Practical Concerns

- **Overload and short-circuit protection:** PSEs limit current and disconnect. Per-port current limiting, foldback, and thermal protection are typical.
- **Surge and lightning:** Outdoor PoE runs require surge protection devices rated for the PoE voltage and current and correct grounding.
- **Hazardous areas:** Standard PoE is not intrinsically safe. Ethernet-APL provides the intrinsically safe route for SPE, and other PoE deployments in hazardous zones require appropriate certified equipment and enclosures.
- **Fire and cable listing:** Cabling carrying higher power may be subject to cable listing or limited-power-circuit rules in electrical codes. [Inference] Local code requirements, for example NEC Article 725 and Article 840 in the United States, should be checked for the jurisdiction.
- **Backup power:** Centralizing PoE at a switch fed by a UPS provides power continuity to critical PDs, provided the switch, PSE, and network path all remain powered.
- **EMC:** Switching converters in PoE PSEs and PDs can generate conducted and radiated noise. Proper filtering and layout are needed to protect data integrity.

### Troubleshooting

| Symptom | Possible Cause | Investigation |
| --- | --- | --- |
| PD does not power up | No valid detection signature, wrong class, or PSE budget exhausted | Check PSE port status, verify PoE enabled, confirm PD signature and available budget |
| PD powers up then resets | Voltage drop or current limit, or PD inrush too high | Measure voltage at the PD, check cable length and gauge, check for a marginal connector |
| Link up but no power | Non-PoE port, PoE disabled, or data-only cable or patch panel issue | Confirm PoE-capable port, test each pair, check for damaged or miswired conductors |
| Power OK but link drops at high load | Thermal rise in cable bundle, degraded contacts | Measure cable temperature, reduce bundle size, replace with higher-category cable |
| Intermittent power loss | Corroded or worn connector, unmated-under-load damage | Inspect and replace connector or patch cord |
| Switch shuts down PoE ports | Switch PoE budget exceeded or DC input undervoltage | Review budget, priorities, and supply capacity, check DC input voltage under load |
| PD damaged after connection | Passive PoE source connected to a non-PoE device | Verify PSE type, replace with standards-compliant PSE or an appropriate injector |
| PoDL link errors under power | Coupling inductor saturation, or insufficient decoupling | Check PoDL class vs. current, review coupling network and cable resistance |

**Recommended practices**

- Specify **standards-based PoE** with detection and classification. Avoid passive PoE in mixed environments.
- Use **solid copper** cable of sufficient category and gauge for high-power or long-reach applications, and avoid CCA.
- Choose connectors rated for the **per-contact current** at the maximum PoE level and temperature.
- Keep bundles small or use derating guidance for 4-pair, high-power installations.
- Document a **PoE power budget** per switch and per cabinet, and monitor actual per-port power draw over time.
- Use **midspan injectors** or PoE-capable switches with wide-temperature ratings for field cabinets.
- For SPE, verify that cable, connectors, coupling components, and PHYs all support the selected **PoDL class**.

**Conclusion**

PoE and PoDL consolidate power and data on shared copper, and their limits come from three coupled constraints: the standard's voltage/current/power class, the DC resistance and thermal behavior of the cable and connectors, and the power budget of the PSE and its supply. Multi-pair PoE (IEEE 802.3af/at/bt) uses detection and classification handshakes and common-mode injection through transformer center taps, while single-pair PoDL (IEEE 802.3bu/cg) separates DC and data with inductive and capacitive coupling and underpins Ethernet-APL and SPE field-level networking. Sound designs size the power budget from PD maximums, select copper cabling and connectors for the intended current and temperature, and protect against overload, surge, and hazardous-area risks. Actual delivered power and thermal behavior vary with installation conditions and product implementation, so datasheets and the applicable standard editions should govern final specification.

**Related Topics**

- IEEE 802.3bt autoclass, LLDP power negotiation, and PoE management via SNMP
- Cable bundle heating, TIA TSB-184-A, and ISO/IEC TR 11801-9-1 derating guidance
- M12 X-coded and D-coded connector current ratings and PoE compatibility
- Single-Pair Ethernet: 10BASE-T1L, 10BASE-T1S, 100BASE-T1, 1000BASE-T1
- IEC 63171 single-pair connector families
- Ethernet-APL and intrinsically safe power over SPE for hazardous areas
- PoDL coupling network design and inductor saturation
- Surge protection and grounding for outdoor PoE and SPE runs
- DC power distribution and redundancy for industrial switches (24 V DC, 48 V DC, dual-input)
- Midspan injectors, PoE extenders, and PoE splitters