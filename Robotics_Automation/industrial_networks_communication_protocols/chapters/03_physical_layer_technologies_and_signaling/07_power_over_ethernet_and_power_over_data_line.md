## Power over Ethernet and Power over Data Line


### Overview

Power over Ethernet (PoE) and Power over Data Line (PoDL) are physical-layer techniques that deliver electrical power to a device over the same conductor pair(s) used for data communication, eliminating the need for a separate power cable run. PoE applies to standard multi-pair Ethernet cabling (typically Cat5e and above), while PoDL is a companion standard designed specifically for single twisted-pair Ethernet variants (such as 10BASE-T1L/100BASE-T1, used in Ethernet-APL and automotive/industrial single-pair Ethernet). Both are governed by IEEE 802.3 standards and are foundational to simplifying field-device wiring in industrial networks, particularly for sensors, IP cameras, wireless access points, and remote I/O modules.

### PoE Standards Evolution

**Key Points**

| Standard | Common Name | Max Power at PSE | Max Power at PD | Pairs Used |
| --- | --- | --- | --- | --- |
| IEEE 802.3af | PoE | 15.4 W | 12.95 W | 2 pairs |
| IEEE 802.3at | PoE+ | 30 W | 25.5 W | 2 pairs |
| IEEE 802.3bt Type 3 | PoE++ / 4PPoE | 60 W | 51 W | 4 pairs |
| IEEE 802.3bt Type 4 | PoE++ / 4PPoE | 100 W | 71.3 W | 4 pairs |

The difference between power sourced at the Power Sourcing Equipment (PSE) and power delivered at the Powered Device (PD) reflects resistive loss across the cable run, which becomes a significant design factor as cable length approaches the standard's 100 m limit.

### PoE System Roles

**Key Points**

- **PSE (Power Sourcing Equipment)**: The device that injects power onto the cable — typically a PoE-enabled switch port or a standalone midspan injector.
- **PD (Powered Device)**: The end device drawing power — an IP camera, wireless access point, VoIP phone, or industrial sensor/actuator with a PoE-capable interface.
- **Midspan injector**: A device inserted between a non-PoE switch and the PD to add power onto an existing data link without replacing the switch.
- **Splitter**: A device that separates power and data at the PD end, useful when the PD itself lacks native PoE circuitry and instead needs a standard DC barrel connector.

### Power Delivery Modes (Alternative A vs Alternative B)

**Key Points**

Over 4-pair (10/100/1000BASE-T) cabling, PoE can deliver power using either:

- **Alternative A**: Power is carried on the same pairs used for data (pairs 1-2 and 3-6 in 10/100BASE-T, or all four pairs in Gigabit, using phantom power via center-tapped transformers), so data and power share conductors simultaneously without interference, since power is DC and data is AC-coupled.
- **Alternative B**: Power is carried on the spare pairs (pairs 4-5 and 7-8) not used for 10/100BASE-T data (this distinction disappears for Gigabit and above, where all four pairs carry data, so Alternative B superimposes power the same way Alternative A does via center-tapped transformers).

Type 3 and Type 4 (802.3bt / 4PPoE) mandate the use of all four pairs simultaneously to reach higher power levels, effectively combining Alternative A and B pair sets to double current-carrying capacity and halve resistive loss per pair.

### Detection and Classification Process

**Key Points**

Before applying full power, a PSE performs a safety negotiation sequence to avoid energizing non-PoE-compatible legacy equipment:

1. **Detection**: The PSE applies a small probing voltage (2.7–10.1 V) and measures the resulting current to check for a specific 25 kΩ signature resistor in the PD. A valid signature confirms the connected device is PoE-compliant before any significant power is applied.
2. **Classification**: The PSE applies a higher probe voltage (15.5–20.5 V) and measures current draw to place the PD into a power class (Class 0 through Class 8 under 802.3bt), which the PSE uses to allocate an appropriate power budget rather than defaulting to maximum output for every port.
3. **Power-up**: Once classification succeeds, the PSE ramps to operating voltage (typically 44–57 V DC nominal, commonly 48 V) and begins supplying power.
4. **Maintain Power Signature (MPS)**: The PD must continuously present a minimum current draw (or the PSE periodically probes) so the PSE can detect disconnection and remove power promptly, which is a key safety mechanism preventing energized exposed contacts on a disconnected cable.

### Illustration: PoE Detection/Classification/Power-Up Sequence (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.arrow { stroke: #1a5fb4; stroke-width: 2; fill: none; marker-end: url(#arrow); }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">PoE Detection/Classification Sequence (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" class="box" />
<text x="45" y="90" class="lbl">Detection</text>
<rect x="220" y="60" width="140" height="50" class="box" />
<text x="235" y="90" class="lbl">Classification</text>
<rect x="410" y="60" width="140" height="50" class="box" />
<text x="425" y="90" class="lbl">Power-Up</text>
<rect x="410" y="150" width="140" height="50" class="box" />
<text x="425" y="180" class="lbl">MPS Monitoring</text>
<path d="M170,85 L220,85" class="arrow" />
<path d="M360,85 L410,85" class="arrow" />
<path d="M480,110 L480,150" class="arrow" />

<text x="30" y="140" class="lbl">2.7-10.1V probe</text>

<text x="220" y="140" class="lbl">15.5-20.5V probe</text>

<text x="410" y="140" class="lbl">44-57V DC applied</text>

<text x="410" y="230" class="lbl">Loss of MPS -&gt; power removed</text>

</svg>

### Power over Data Line (PoDL)

**Key Points**

PoDL (IEEE 802.3bu, later folded into 802.3-2018 and subsequent revisions) extends power delivery to single-pair Ethernet physical layers, which are increasingly used in industrial and automotive networks (100BASE-T1, 1000BASE-T1, and 10BASE-T1L used in Ethernet-APL). Because only one differential pair carries both data and power, PoDL uses a different architectural model than 4-pair PoE:

- **Unidirectional PoDL**: Power flows in a single defined direction from a designated PSE to a PD, mirroring the classic PoE topology.
- **Bidirectional PoDL**: Either end can act as PSE or PD, negotiated at link establishment, allowing more flexible topologies such as daisy-chained field devices.
- **Voltage classes**: PoDL defines multiple voltage classes (nominally ranging from around 12 V up to 50 V across defined classes) delivering power ranging from roughly 1 W up to about 50 W depending on class and cable length, allowing designers to match power budget to device type (a simple sensor vs. a powered field instrument with local computation).

**Ethernet-APL Power Classes**

Ethernet-APL, built on 10BASE-T1L with a PoDL-derived power scheme, defines specific port power classes for process automation field devices, since these often operate in intrinsically safe hazardous areas requiring energy-limited power delivery (as covered under Intrinsic Safety design constraints). [Inference: exact Ethernet-APL power class values continue to be refined by the standardization bodies as the specification matures; consult the current IEC/ISA Ethernet-APL specification for authoritative class definitions.]

### Power Budget and Voltage Drop Calculation

**Example**

For a PoE PD requiring 25.5 W at the device (802.3at Class 4), delivered over a 100 m Cat5e run with approximately 12.5 Ω loop resistance (round-trip, both conductors) at typical 48 V nominal system voltage:

Current draw:

$$I = \frac{P}{V} = \frac{25.5\text{W}}{48\text{V}} \approx 0.531\text{A}$$

Voltage drop across the cable:

$$V_{drop} = I \times R_{loop} = 0.531\text{A} \times 12.5\Omega \approx 6.64\text{V}$}

Resulting delivered voltage at the PD:

$$V_{PD} = 48\text{V} - 6.64\text{V} \approx 41.4\text{V}$$

This illustrates why the standard specifies a lower guaranteed minimum PD input voltage (30 V for 802.3at) than the PSE's nominal output — the standard's power budget already accounts for expected cable loss at maximum specified length and gauge. [Inference: actual loop resistance depends on conductor gauge (commonly 24 AWG) and temperature; real installations should use manufacturer cable specifications rather than this illustrative value.]

### Practical Design Considerations

**Key Points**

- **Cable gauge and length**: Thinner gauge (26 AWG patch cords) or longer runs increase resistive loss, potentially causing insufficient voltage at the PD even when the PSE budget appears adequate on paper.
- **Aggregate power budget on switches**: A PoE switch has a total power budget shared across all ports; oversubscription (allocating more classified power than the switch's total supply can provide) requires either power capping or per-port prioritization schemes.
- **Thermal considerations**: Higher-power PoE classes (Type 3/4) increase cable bundle heating in high-density conduit runs, which can require derating of maximum cable length or cable category per relevant cabling standards (e.g., TIA-568 bundle heating guidance).
- **Surge and lightning exposure**: Outdoor PoE runs (e.g., to an outdoor camera or wireless bridge) benefit from PoE-rated surge protectors, since the power conductors are now exposed to the same lightning-induced surge risks as any outdoor cable run.
- **Legacy/passive PoE**: Non-standard "passive PoE" (fixed-voltage injection without detection/classification) is common in low-cost wireless equipment but lacks the safety negotiation of standards-based PoE and risks damaging non-PoE-aware equipment if miswired; distinct from IEEE 802.3-compliant PoE described above.

### Mermaid Diagram: PoE vs PoDL Topology Comparison

```mermaid
flowchart LR
    subgraph PoE["Standard PoE (4-pair Ethernet)"]
        SW[PoE Switch/PSE] -->|Cat5e/6, up to 100m| CAM[IP Camera/PD]
    end
    subgraph PoDL["PoDL (Single-Pair Ethernet)"]
        CTRL[Field Switch/PSE] -->|Single twisted pair, up to 1000m APL| SENSOR[Field Sensor/PD]
        SENSOR -->|Bidirectional negotiation optional| CTRL2[Downstream Device]
    end
```

**Next Steps**

- Single-Pair Ethernet (SPE) Physical Layer Standards
- Ethernet-APL Power Class Definitions and Segment Design
- PoE Switch Power Budget Planning and Oversubscription Management
- Cable Bundle Heating and Category Cable Derating (TIA-568)
- Intrinsic Safety Constraints on Powered Field Networks
- Structured Cabling Standards for Industrial Ethernet Deployments