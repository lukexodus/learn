## Sustainability and Energy-Efficient Networking


### Scope and Motivation

**Sustainability in industrial networking** covers two related objectives:

| Objective | Question | Examples |
| --- | --- | --- |
| **Green networks** (reducing the footprint of the network itself) | How much energy and embodied carbon do switches, gateways, wireless access points, cabling, and cabinet cooling consume? | Low-power switches, port shutdown, Single Pair Ethernet, right-sized links, longer hardware lifetimes |
| **Green by networks** (using the network to reduce the footprint of the plant) | How can communication enable energy monitoring, idle-time shutdown, load scheduling, and process optimization? | Sub-metering over OPC UA or MQTT, PROFIenergy pause commands, demand response, predictive maintenance |

The second objective usually has the larger payoff. Network equipment is typically a small share of a plant's electricity use compared with motors, heating, compressed air, and process loads [Inference, site-dependent]. A network that costs a few kilowatts but enables a 1% to 3% reduction in a multi-megawatt plant is a net gain. The reverse is also possible: monitoring systems that consume more energy than they save should be rejected, so the trade-off must be calculated explicitly.

Industrial networks add constraints that general IT energy-saving guides do not address:

- **Determinism.** Many sleep mechanisms add wake-up latency and jitter that cyclic control traffic cannot tolerate.
- **Safety and availability.** Energy savings must never weaken safety functions, redundancy, or recovery time.
- **Long lifetimes.** Equipment runs 15 to 25 years, so embodied carbon, repairability, and long-term firmware support matter as much as operating power.
- **Harsh environments.** Fanless, wide-temperature, DIN-rail hardware trades some efficiency for robustness.
- **Constrained devices.** Battery-powered wireless sensors make every transmitted byte an energy cost.

---

### Sustainability Framework

#### Operational and Embodied Carbon

| Component | Definition | Typical drivers in networks |
| --- | --- | --- |
| **Operational energy and emissions** | Electricity consumed during use, multiplied by the carbon intensity of the supply | Idle power of switches and APs, PoE loads, cabinet cooling, edge compute |
| **Embodied emissions** | Emissions from raw materials, manufacturing, transport, and end-of-life | Switch and gateway manufacturing, copper and fiber cabling, packaging |

Operational emissions for a device over time:

$$C_{op} = E \cdot CI = P \cdot t \cdot CI$$

where $E$ is energy in kWh, $P$ is average power in kW, $t$ is time in hours, and $CI$ is the grid carbon intensity in kg CO₂e per kWh.

For low-power devices on a clean grid, embodied emissions can exceed lifetime operational emissions [Inference]. This changes decisions: replacing working hardware solely for a small efficiency gain may increase total emissions.

#### Carbon Payback of an Efficiency Upgrade

A replacement is only justified on carbon grounds if it pays back its embodied emissions within the remaining useful life:

$$t_{payback} = \frac{C_{embodied}}{\Delta P \cdot 8760 \cdot CI}$$

with $\Delta P$ in kW, $8760$ the hours per year, and $t_{payback}$ in years.

**Example**

Assume (placeholder values) a replacement switch has $C_{embodied} = 150$ kg CO₂e, saves $\Delta P = 6$ W $= 0.006$ kW, and the grid is $CI = 0.45$ kg CO₂e/kWh.

$$\text{annual saving} = 0.006 \times 8760 \times 0.45 = 23.65\ \text{kg CO}_2\text{e/yr}$$



$$t_{payback} = \frac{150}{23.65} \approx 6.3\ \text{years}$$

If the old switch could run another 8 years, replacement breaks even. If it fails to save more power or the grid decarbonizes, the payback lengthens. Use measured values for the real product and grid.

#### Greenhouse Gas Accounting Scopes

The GHG Protocol groups emissions into three scopes. For network equipment:

| Scope | Meaning | Network relevance |
| --- | --- | --- |
| **Scope 1** | Direct emissions from owned sources | Generally not applicable to network equipment, except diesel backup generators |
| **Scope 2** | Emissions from purchased electricity | Electricity used by switches, gateways, APs, and cooling. Location-based and market-based methods can give different results. |
| **Scope 3** | Value-chain emissions | Embodied emissions of purchased hardware, cloud services, and end-of-life |

#### Management Systems

**ISO 50001** defines an energy management system (EnMS): establish an energy baseline, define **energy performance indicators (EnPIs)**, set targets, measure, and improve continuously. It is the usual vehicle for turning network-enabled energy data into managed outcomes.

---

### Power Models and Metrics

#### Energy Proportionality

Network equipment is rarely energy-proportional: its power barely falls when traffic falls. A linear model captures this:

$$P(u) = P_{idle} + (P_{max} - P_{idle})\,u, \qquad 0 \le u \le 1$$

The **energy proportionality index** is:

$$EP = 1 - \frac{P_{idle}}{P_{max}}$$

An ideal proportional device has $EP = 1$, and a device whose power does not change has $EP = 0$.

**Example**

A 24-port access switch has $P_{idle} = 18$ W and $P_{max} = 24$ W (illustrative).

$$EP = 1 - \frac{18}{24} = 0.25$$

At 15% utilization:

$$P = 18 + (24 - 18)(0.15) = 18.9\ \text{W}$$

Because traffic changes power by only a few percent, **powering fewer devices, ports, and links** (consolidation and shutdown) saves far more than shaping traffic on devices that stay on.

#### Energy per Bit

$$e = \frac{P}{R_{throughput}}\quad[\text{J/bit}]$$

**Example**

The same switch has 24 ports at 1 Gbit/s, for 24 Gbit/s aggregate capacity.

- At 100% load: $e = \dfrac{24}{24\times10^{9}} = 1.0\ \text{nJ/bit}$.
- At 15% load (3.6 Gbit/s): $e = \dfrac{18.9}{3.6\times10^{9}} = 5.25\ \text{nJ/bit}$.

Energy per bit is more than five times worse at low utilization. This is the quantitative reason that "low utilization on always-on hardware" is the typical industrial situation to fix.

#### Facility-Level Efficiency

For cabinets, server rooms, and edge sites, **Power Usage Effectiveness (PUE)** is defined (ISO/IEC 30134-2) as:

$$PUE = \frac{E_{total\ facility}}{E_{IT\ equipment}}$$

A control-cabinet air conditioner that draws as much as the equipment inside it gives $PUE \approx 2$. Raising the allowed cabinet temperature (within equipment ratings) or using passive cooling is often cheaper than efficiency work on the switches themselves.

#### Metrics Summary

| Metric | Formula or definition | Use |
| --- | --- | --- |
| Idle power | $P_{idle}$ | Dominant term for most OT network equipment |
| Energy proportionality | $1 - P_{idle}/P_{max}$ | Compare designs |
| Energy per bit | $P/R$ | Compare efficiency at a given load |
| W per port | $P/N_{ports}$ | Procurement comparison |
| PUE | $E_{facility}/E_{IT}$ | Cabinet and edge-room overhead |
| Specific energy consumption (SEC) | kWh per unit produced | Plant-level KPI for network-enabled savings |
| Carbon intensity | kg CO₂e per kWh | Convert energy to emissions |

---

### Where Energy Goes in an Industrial Network

The values below are typical ranges and illustrative only. They vary by product, load, and PoE budget, so use datasheets and measurements.

| Component | Typical power (illustrative) | Notes |
| --- | --- | --- |
| Unmanaged DIN-rail switch (5 to 8 ports) | 2 to 6 W | Little control over power |
| Managed access switch (24 ports) | 15 to 40 W without PoE load | Idle power dominates |
| Core or distribution switch | 100 to 500 W | Fans, redundant PSUs, line cards |
| Industrial firewall | 20 to 60 W | Inspection engines |
| Wireless access point | 8 to 20 W | PoE-powered |
| PoE endpoints (cameras, APs, IP phones, some I/O) | 5 to 90 W each | PoE budget often exceeds switch base power |
| Edge gateway or industrial PC | 5 to 50 W | Always-on compute |
| Cabinet cooling | Often comparable to the IT load | Facility overhead (see PUE) |
| Field I/O and instruments | 1 to 10 W each | Large device counts |

Power delivered over PoE is counted at the switch, but it is mostly consumed by the endpoints. Treat PoE as an energy budget to manage, not as switch overhead.

---

### Techniques for Energy-Efficient Networking

#### Link Layer: Energy Efficient Ethernet (IEEE 802.3az)

IEEE 802.3az (2010), known as Energy Efficient Ethernet (EEE), defines a **Low Power Idle (LPI)** mode in which a link enters a low-power state during idle periods and returns to active operation when a frame is queued. Published research on real-time Ethernet reports that EEE can deliver considerable power savings with limited impact on network performance in the cases studied, including a simulation study of Ethernet POWERLINK. The results depend on traffic patterns and assumptions, so they should be validated for each network.

**The determinism problem.** Waking a link takes time ($T_w$). Approximate PHY wake times are about 30 µs for 100BASE-TX and about 16.5 µs for 1000BASE-T, with sleep entry times of roughly 200 µs and 182 µs respectively. These values are approximate and should be checked against the standard and the PHY datasheet. A frame arriving on a sleeping link may wait for $T_w$, which appears as added latency and jitter.

**Simplified low-power fraction.** For a cyclic stream with period $T_c$ and frame wire time $t_f$, the idle gap is $T_c - t_f$. The fraction of each cycle available in low power, if wake-up can be scheduled just before the next frame, is approximately:

$$f_{LPI} \approx \frac{T_c - t_f - T_s - T_w}{T_c}$$

where $T_s$ is the sleep-entry time. This is an upper-bound model [Inference]. Real PHYs also send periodic refresh signals and may not support predictive waking.

**Example**

A 128-byte frame on 100 Mbit/s has $1024 + 160 = 1184$ wire bits (payload plus preamble and inter-frame gap), so $t_f = 11.84\ \mu s$. Take $T_s = 200\ \mu s$ and $T_w = 30\ \mu s$.

- Cycle $T_c = 1\ \text{ms}$: $f_{LPI} \approx \dfrac{1000 - 11.84 - 200 - 30}{1000} \approx 0.76$, so up to about 76% of the time in LPI.
- Cycle $T_c = 250\ \mu s$: $f_{LPI} \approx \dfrac{250 - 11.84 - 230}{250} \approx 0.03$, so about 3%, which is negligible.

Short cycles leave no useful idle time, and the wake delay would add jitter comparable to the cycle itself. **Guidance:** disable EEE on links carrying deterministic or TSN traffic, and allow it on office, camera, engineering, and best-effort ports where wake latency is irrelevant.

#### Right-Sizing Speed, Ports, and Topology

- **Disable unused ports.** An unused but enabled port can keep its PHY powered. Disabling also removes an unauthorized-device entry point.
- **Run links at the lowest speed that meets the need.** A 100 Mbit/s control link does not need a 1 Gbit/s PHY. Many PHYs draw less at lower speeds.
- **Consolidate switches.** Fewer, higher-density devices can use less power than many lightly loaded ones, provided redundancy requirements are still met.
- **Choose fanless or high-efficiency power supplies** where the thermal design allows it.
- **Avoid oversizing PoE budgets.** Power supplies run less efficiently at very low load.

#### Single Pair Ethernet and Power over Data Lines

**Single Pair Ethernet (SPE)** runs Ethernet over one twisted pair. **IEEE 802.3cg (10BASE-T1L)** supports 10 Mbit/s over up to about 1 km. **Ethernet-APL** builds on it for process-industry field devices, providing power and data on one pair with options for hazardous areas. Benefits include fewer cables and connectors (lower embodied material) and replacing multiple legacy wiring technologies. Power budgets for SPE devices are limited, so confirm the power class of each device [verify specifics per APL profile].

**Power over Ethernet (PoE).** IEEE 802.3bt supports up to 60 W (Type 3) and 90 W (Type 4) at the power sourcing equipment, with less delivered at the powered device after cable loss. Cable loss follows:

$$P_{loss} = I^{2} R_{loop}$$

**Example**

A powered device draws about 25 W at 50 V, so $I = 0.5$ A. Assume a two-pair-parallel loop resistance of $R_{loop} = 6.25\ \Omega$ for a 100 m run (illustrative).

$$P_{loss} = (0.5)^2 \times 6.25 = 1.56\ \text{W}$$

That is about 6% of the delivered power. Shorter runs, better cable, and higher-voltage classes reduce it. PoE scheduling (powering APs and cameras off outside operating hours) can save more than any per-port optimization.

#### Device-Level Energy Management: PROFIenergy

**PROFIenergy** is a profile of the PROFINET industrial Ethernet protocol, developed in response to a request from an automotive manufacturers' group (the AIDA group) for an open, standardized method of controlling energy use in automation systems. It was published in 2010 and is designed to place energy-consuming devices such as robots, conveyors, handling systems, and I/O into sleep modes during non-productive periods. The controller sends pause commands and queries device state, so the network carries the energy-management commands for the plant.

Other ecosystems use different mechanisms for similar goals: vendor-specific power modes in drives and controllers, OPC UA methods for state transitions, and energy data exposed through information models. Check the specific vendors and companion specifications in use [Unverified for specific OPC UA companion specifications].

#### Break-Even Analysis for Sleep Modes

A device should enter a pause or sleep mode only if the gap is long enough that the savings exceed the cost of transition. Let $P_{idle}$ be idle power, $P_{sleep}$ sleep power, and $E_{trans}$ the extra energy consumed by entering and leaving sleep. The net saving over a gap of length $t$ is:

$$\Delta E(t) = (P_{idle} - P_{sleep})\,t - E_{trans}$$

The break-even gap is:

$$t_{BE} = \frac{E_{trans}}{P_{idle} - P_{sleep}}$$

Sleep is also bounded by wake time: the gap must exceed the time to wake and re-synchronize, plus a safety margin.

**Example**

A cell has $P_{idle} = 1.8$ kW, $P_{sleep} = 0.15$ kW, and $E_{trans} = 0.10$ kWh.

$$t_{BE} = \frac{0.10}{1.65} = 0.0606\ \text{h} \approx 3.6\ \text{min}$$

- A 12-minute gap: $\Delta E = 1.65 \times 0.2 - 0.10 = 0.23$ kWh saved.
- A 60-minute gap: $\Delta E = 1.65 \times 1 - 0.10 = 1.55$ kWh saved.
- A 2-minute gap: $\Delta E = 1.65 \times 0.0333 - 0.10 = -0.045$ kWh, so sleeping wastes energy.

#### Protocol and Payload Efficiency

Every byte sent costs energy in radios, switches, and CPUs. The largest effects appear on battery and constrained links:

| Technique | Effect |
| --- | --- |
| **Report by exception** (change-based reporting, deadbands, DNP3 unsolicited responses, MQTT with change-driven publishing) | Fewer messages than fixed-rate polling |
| **Subscriptions and publish/subscribe** instead of polling | Removes request traffic. OPC UA subscriptions and PubSub, and MQTT, follow this model. |
| **Compact encodings** (binary OPC UA, CBOR, Protocol Buffers instead of verbose JSON or XML) | Smaller payloads |
| **Batching** | Fewer wake-ups for radios and sleeping devices |
| **TLS session resumption and long-lived connections** | Avoids repeating handshakes. Larger handshakes, such as those from post-quantum cryptography (cryptographic algorithms with larger keys and signatures), make this more valuable. |
| **Tuned keep-alive intervals** | Aggressive keep-alives keep radios awake |
| **Local aggregation and filtering at the edge** | Send summaries, not raw samples |

#### Wireless and Battery-Powered Devices

For a duty-cycled device with active current $I_a$ for $t_a$ seconds per reporting period $T$ and sleep current $I_s$ otherwise:

$$I_{avg} = \frac{I_a t_a + I_s (T - t_a)}{T}, \qquad \text{life} = \frac{Q}{I_{avg}}$$

where $Q$ is battery capacity.

**Example**

A sensor reports every $T = 900$ s with $I_a = 120$ mA for $t_a = 4$ s and $I_s = 5\ \mu$A, on a $Q = 19$ Ah primary cell.

$$I_{avg} = \frac{0.120 \times 4 + 0.000005 \times 896}{900} = 0.538\ \text{mA}$$



$$\text{life} = \frac{19}{0.000538} \approx 35{,}300\ \text{h} \approx 4.0\ \text{years}$$

If a larger security handshake doubles the active time to $t_a = 8$ s:

$$I_{avg} = \frac{0.120 \times 8 + 0.000005 \times 892}{900} = 1.07\ \text{mA}, \qquad \text{life} \approx 2.0\ \text{years}$$

Active radio time dominates battery life, so reducing bytes and transmissions matters more than reducing CPU load.

| Technology | Energy-saving mechanism | Notes |
| --- | --- | --- |
| **LoRaWAN Class A** | Device wakes only to transmit, then opens short receive windows | Lowest power, limited downlink latency |
| **NB-IoT and LTE-M** | Power Saving Mode (PSM) and extended discontinuous reception (eDRX) | Long sleep, but the device is unreachable during PSM |
| **Wi-Fi (802.11ax)** | Target Wake Time (TWT) schedules wake-ups | Needs AP and client support |
| **Bluetooth Low Energy** | Connection intervals, advertising intervals | Short-range |
| **WirelessHART and ISA100.11a** | Time-slotted, scheduled radio use | Designed for battery field devices |
| **5G RedCap and other reduced-capability profiles** | Lower complexity and power than full 5G devices | Check support in the network and modules [verify] |

#### Redundancy Versus Energy

Resilience mechanisms cost energy. Some examples:

| Mechanism | Energy effect |
| --- | --- |
| **PRP (Parallel Redundancy Protocol)** | Every frame is sent on two independent networks, so infrastructure and traffic are duplicated |
| **HSR (High-availability Seamless Redundancy)** | Frames travel both ways around a ring, doubling link load |
| **Ring protocols (MRP, RSTP)** | A blocked port is still powered |
| **Redundant power supplies** | Two supplies each at low load can be less efficient than one |

Redundancy is a safety and availability requirement chosen by risk assessment. Do not remove it for energy reasons. Instead, choose efficient hardware for the redundant paths, and use redundancy mechanisms matched to the availability need (for example, fast ring recovery where zero-loss switchover is not required).

#### Traffic Scheduling and Sleep Windows

Time-Sensitive Networking (TSN) is a set of IEEE 802.1 standards that adds deterministic delivery to Ethernet, including time-aware gating with gate control lists (IEEE 802.1Qbv). Because TSN schedules are known in advance, bursts could in principle be arranged to create long, predictable idle periods that enable sleep. Research on energy-aware traffic shaping for industrial Ethernet exists, including work that combines traffic prediction with EEE, but production support is limited [Inference]. Treat it as an emerging direction and validate in a lab or digital twin.

#### Edge Compute and Data Movement

- Process data near the source to reduce backhaul traffic, but account for the power of always-on edge servers.
- Use efficient hardware (low-power CPUs, accelerators only where they pay off).
- Quantize and prune machine learning models used for anomaly detection or predictive maintenance.
- Run heavy analytics in batches and schedule them to low-carbon or low-demand periods where operations allow.

#### Power Distribution

- Use high-efficiency power supplies with good efficiency at low load.
- Consider 24 V DC distribution within cabinets to avoid repeated AC/DC conversion.
- Size supplies to the load and avoid heavily oversized units.
- For backup batteries, track lifecycle and regulatory requirements. The EU Battery Regulation introduces a digital battery passport for industrial batteries, reported to become mandatory in February 2027 [verify scope and date].

---

### Reference Architecture: Energy Management Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 290" width="860" height="290" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="860" height="290" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) Energy Management Data and Control Loop</text>
<rect x="20" y="50" width="170" height="110" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="105" y="76" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Plant Loads</text>
<text x="105" y="100" text-anchor="middle" font-size="10" fill="#111111">motors, robots, HVAC,</text>
<text x="105" y="116" text-anchor="middle" font-size="10" fill="#111111">compressed air, lighting</text>
<text x="105" y="136" text-anchor="middle" font-size="10" fill="#111111">+ power and energy meters</text>
<rect x="235" y="50" width="170" height="110" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="320" y="76" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Industrial Network</text>
<text x="320" y="100" text-anchor="middle" font-size="10" fill="#111111">itself optimized:</text>
<text x="320" y="116" text-anchor="middle" font-size="10" fill="#111111">port policy, EEE where safe,</text>
<text x="320" y="132" text-anchor="middle" font-size="10" fill="#111111">SPE, right-sized links</text>
<rect x="450" y="50" width="170" height="110" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="535" y="76" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Energy Platform</text>
<text x="535" y="100" text-anchor="middle" font-size="10" fill="#111111">historian, EnMS (ISO 50001)</text>
<text x="535" y="116" text-anchor="middle" font-size="10" fill="#111111">baselines, EnPIs, forecasts</text>
<text x="535" y="132" text-anchor="middle" font-size="10" fill="#111111">carbon accounting</text>
<rect x="665" y="50" width="170" height="110" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="750" y="76" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Actions</text>
<text x="750" y="100" text-anchor="middle" font-size="10" fill="#111111">pause idle equipment</text>
<text x="750" y="116" text-anchor="middle" font-size="10" fill="#111111">(e.g. PROFIenergy), schedule</text>
<text x="750" y="132" text-anchor="middle" font-size="10" fill="#111111">loads, demand response</text>
<line x1="190" y1="105" x2="233" y2="105" stroke="#444444" stroke-width="1.5" marker-end="url(#arr6)" />
<line x1="405" y1="105" x2="448" y2="105" stroke="#444444" stroke-width="1.5" marker-end="url(#arr6)" />
<line x1="620" y1="105" x2="663" y2="105" stroke="#444444" stroke-width="1.5" marker-end="url(#arr6)" />
<text x="211" y="96" text-anchor="middle" font-size="9" fill="#444444">kWh, kW</text>
<text x="426" y="96" text-anchor="middle" font-size="9" fill="#444444">OPC UA / MQTT</text>
<text x="641" y="96" text-anchor="middle" font-size="9" fill="#444444">decisions</text>
<path d="M750,160 L750,205 L105,205 L105,162" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr6)" />
<text x="430" y="223" text-anchor="middle" font-size="10" fill="#111111">Commands return over the network: safe, scheduled, reversible, and excluded for safety functions</text>
<text x="430" y="262" text-anchor="middle" font-size="10" fill="#444444">Net benefit = plant energy saved minus the energy and embodied carbon of the monitoring and control system</text>
</svg>

#### Decision Flow for Low-Power Modes

```mermaid
flowchart TD
    A[Candidate device or link] --> B{Safety function or safety related traffic?}
    B -->|yes| X[Exclude from sleep policy]
    B -->|no| C{Deterministic cyclic traffic with tight jitter budget?}
    C -->|yes| D[Keep link active and optimize elsewhere: speed, unused ports, power supplies]
    C -->|no| E{Idle gap predictable and longer than break-even and wake time?}
    E -->|no| D
    E -->|yes| F{Wake behavior tested for time sync, reconnection, and security handshake?}
    F -->|no| G[Pilot in a lab or digital twin]
    G --> F
    F -->|yes| H[Enable scheduled low-power mode with monitoring and rollback]
```

---

### Example: Network Energy and Carbon Baseline (Python)

This script estimates annual energy, cost, and carbon for a network inventory using the linear power model, then evaluates three savings scenarios. All power values, utilization figures, tariffs, and carbon factors are placeholders. Replace them with measured data and your own grid factor.

```python
HOURS_PER_YEAR = 8760
TARIFF_USD_PER_KWH = 0.12
CARBON_KG_PER_KWH = 0.45          # use your own location- or market-based factor

# (name, count, idle_W, max_W, utilization)
INVENTORY = [
    ("access switch 24p", 20,  18.0,  24.0, 0.15),
    ("core switch 48p",    2, 120.0, 160.0, 0.30),
    ("industrial firewall", 4,  35.0,  50.0, 0.40),
    ("wireless AP",        30,   8.0,  14.0, 0.20),
]

def device_power(idle_w, max_w, util):
    return idle_w + (max_w - idle_w) * util

baseline_w = sum(n * device_power(i, m, u) for _, n, i, m, u in INVENTORY)
baseline_kwh = baseline_w * HOURS_PER_YEAR / 1000
print(f"Baseline: {baseline_w:.1f} W | {baseline_kwh:.1f} kWh/yr | "
      f"{baseline_kwh * TARIFF_USD_PER_KWH:.2f} USD/yr | "
      f"{baseline_kwh * CARBON_KG_PER_KWH:.1f} kg CO2e/yr")

# (name, watts_saved, hours_per_year_saved)
SCENARIOS = [
    ("Ports disabled",  60.0,                 HOURS_PER_YEAR),   # 200 ports at 0.3 W each
    ("AP schedule",     20 * 9.2,             10 * 365),         # 20 APs off 10 h per day
    ("Switch refresh",  10 * 6.0,             HOURS_PER_YEAR),   # 10 switches, 6 W less each
]

total_kwh = 0.0
for name, watts, hours in SCENARIOS:
    kwh = watts * hours / 1000
    total_kwh += kwh
    print(f"{name}: {kwh:.1f} kWh/yr")

print(f"Total savings: {total_kwh:.1f} kWh/yr ({100 * total_kwh / baseline_kwh:.1f}%) | "
      f"{total_kwh * TARIFF_USD_PER_KWH:.2f} USD | "
      f"{total_kwh * CARBON_KG_PER_KWH:.1f} kg CO2e")
```

**Output**

```text
Baseline: 1082.0 W | 9478.3 kWh/yr | 1137.40 USD/yr | 4265.2 kg CO2e/yr
Ports disabled: 525.6 kWh/yr
AP schedule: 671.6 kWh/yr
Switch refresh: 525.6 kWh/yr
Total savings: 1722.8 kWh/yr (18.2%) | 206.74 USD | 775.3 kg CO2e
```

The "Switch refresh" scenario ignores embodied carbon. Apply the payback formula before including it in a sustainability plan.

---

### Example: Sleep Decision with Break-Even (Python)

This implements the break-even rule for pausing an idle production cell. Use it as a planning tool. Actual pause commands depend on the protocol and device, and safety-relevant equipment is excluded.

```python
P_IDLE_KW = 1.8
P_SLEEP_KW = 0.15
E_TRANS_KWH = 0.10          # extra energy for entering and leaving sleep
T_WAKE_S = 90               # time for the cell to become ready
MARGIN_S = 60               # safety margin

delta_kw = P_IDLE_KW - P_SLEEP_KW
t_be_s = E_TRANS_KWH / delta_kw * 3600
min_gap_s = max(t_be_s, T_WAKE_S + MARGIN_S)
print(f"break-even: {t_be_s:.0f} s ({t_be_s / 60:.1f} min); minimum usable gap: {min_gap_s:.0f} s")

def decide(gap_min):
    gap_s = gap_min * 60
    net_kwh = delta_kw * (gap_s / 3600) - E_TRANS_KWH
    action = "sleep" if gap_s >= min_gap_s else "stay idle"
    return f"gap={gap_min:5.1f} min -> {action:<9} (net {net_kwh:+.3f} kWh)"

for gap in (2, 12, 60):
    print(decide(gap))
```

**Output**

```text
break-even: 218 s (3.6 min); minimum usable gap: 218 s
gap=  2.0 min -> stay idle  (net -0.045 kWh)
gap= 12.0 min -> sleep      (net +0.230 kWh)
gap= 60.0 min -> sleep      (net +1.550 kWh)
```

---

### Example: Port Energy Policy (Illustrative Pseudo-Configuration)

The syntax below is vendor-neutral pseudo-configuration and does not match any specific product. Use your switch vendor's commands.

```text
! Unused ports are disabled and documented
interface range unused-ports
  shutdown
  description "unused: disabled by energy policy"

! Deterministic cell uplinks: no low-power idle, speed matched to need
interface range cell-realtime-uplinks
  no energy-efficient-ethernet
  speed 100

! Non-real-time ports may use low-power idle
interface range office-and-camera-ports
  energy-efficient-ethernet

! Scheduled PoE shutdown for non-critical wireless access points
poe schedule night-off
  apply ap-ports
  off 22:00 06:00
```

Test each rule in a lab first. Verify that scheduled PoE shutdown does not disable devices that are used for safety communication, alarms, or maintenance access.

---

### Embodied Carbon, Circularity, and Regulation

#### Design for Longevity

| Practice | Benefit |
| --- | --- |
| Specify long supported lifetimes and security-update commitments | Avoids forced early replacement |
| Prefer modular chassis, hot-swap supplies, and standard form factors | Repair and upgrade without full replacement |
| Choose fanless and wide-temperature designs where appropriate | Fewer wear parts, no dust ingress path |
| Require repair and spare-part availability in contracts | Longer service life |
| Plan take-back, refurbishment, and certified recycling | Reduces e-waste |
| Standardize on fewer hardware variants | Fewer spares, simpler maintenance |
| Use fiber and copper sizing appropriate for future speeds | Avoid re-cabling |

Security and sustainability interact. A switch that stops receiving firmware updates may have to be replaced for security reasons long before it wears out, so supplier update commitments are a sustainability criterion.

#### Regulatory and Reporting Context

| Area | Status (verify at source) |
| --- | --- |
| **EU Ecodesign for Sustainable Products Regulation (ESPR, Regulation 2024/1781)** | It came into force in July 2024, replacing the earlier Ecodesign Directive, and adds digital product passports, green public procurement rules, and limits on destroying unsold products. Reporting describes ICT and electronics among the priority product categories considered for early rules. |
| **Digital Product Passport (DPP)** | A structured set of product data (materials, performance, substances of concern, carbon footprint, lifecycle instructions) linked to a unique product identifier. The EU Joint Research Centre published a methodology for defining DPP data requirements in March 2026. Asset Administration Shell submodels for carbon footprint are being used to model such data [Unverified, check current IDTA submodel status]. |
| **EU sustainability reporting (CSRD, CS3D)** | An Omnibus I Directive was reported as formally approved with major changes to scope and obligations. Check the current thresholds and timing for your organization. |
| **EU Battery Regulation** | Digital battery passport for industrial batteries, with a reported February 2027 start [verify]. |
| **Energy efficiency of networks and equipment** | Voluntary and sector programs (for example ETSI methodologies for mobile network energy assessment, ITU-T recommendations on ICT energy and emissions) exist. Consult the current versions. |
| **Standards for EEE, PoE, SPE** | IEEE 802.3az (EEE), 802.3bt (PoE), 802.3cg (10BASE-T1L) |

Regulations and reporting thresholds change often, so confirm applicability with compliance specialists. Networks contribute to product-level data needs mostly through the carbon and energy information that devices must expose and that suppliers must provide.

---

### Measurement and Monitoring

Optimization needs measurements, not datasheet values.

| Measurement | Method |
| --- | --- |
| **Per-device power** | Inline power meters, smart PDUs, switch-reported power telemetry (SNMP, NETCONF, gNMI, vendor APIs) |
| **PoE power per port** | Switch PoE telemetry, with LLDP power negotiation data |
| **Link utilization** | Interface counters, flow export |
| **Cabinet temperature and cooling energy** | Sensors and sub-meters |
| **Plant loads** | Power quality meters and sub-meters (Modbus, OPC UA, MQTT gateways) |
| **Carbon intensity** | Utility, market-based contract data, or published grid factors, ideally time-resolved |

Good practice:

- Define the **measurement boundary** (which loads belong to the network) before collecting data.
- Establish a **baseline** over a representative period covering production modes and seasons.
- Track **EnPIs** such as network kWh per production unit or W per active port.
- Use **time-resolved carbon intensity** only where operations allow load shifting. Many OT loads cannot move.
- Quantify the **overhead** of the measurement system itself so that the net benefit is real.

---

### Implementation Workflow

1. **Set scope and boundary.** Decide whether the project covers network equipment only or plant energy enabled by the network, and align with the site's ISO 50001 program if present.
2. **Inventory.** List devices, ports, PoE loads, speeds, firmware, redundancy roles, and cabinet conditions.
3. **Measure.** Capture power and utilization for a representative period.
4. **Classify links and devices.** Mark safety, deterministic, and non-real-time categories, which decide what can use low-power modes.
5. **Quick wins.** Disable unused ports, right-size speeds, schedule PoE for non-critical devices, tune cabinet temperature setpoints within equipment limits.
6. **Protocol efficiency.** Move from polling to subscriptions or report-by-exception where applicable, compact payloads, tune keep-alives.
7. **Device energy management.** Enable plant-side pause and sleep modes (for example PROFIenergy) after break-even analysis and safety review.
8. **Pilot and verify.** Test low-power modes for wake behavior, time synchronization, security handshakes, and monitoring continuity in a lab or digital twin.
9. **Procure for efficiency and longevity.** Add efficiency, idle-power, repairability, support-lifetime, and carbon-data requirements to purchasing specifications.
10. **Monitor and improve.** Track EnPIs, review quarterly, and feed results into management of change.

---

### Trade-Offs and Interactions

| Interaction | Concern | Guidance |
| --- | --- | --- |
| **Sleep and security monitoring** | Sleeping devices create gaps that anomaly detection may flag, and wake-up commands are an attack surface | Authenticate and log pause and wake commands, tag scheduled sleeps as expected context |
| **Sleep and time synchronization** | Devices that wake must re-synchronize clocks (for example IEEE 802.1AS) before they take part in scheduled traffic | Include sync time in wake-time budgets |
| **Sleep and safety** | Safety functions must not depend on devices that may be asleep | Exclude safety-related equipment from sleep policies |
| **EEE and TSN** | Wake latency breaks deterministic timing | Disable EEE on scheduled traffic links |
| **Efficiency and redundancy** | Redundant paths cost energy | Retain redundancy per risk assessment, choose efficient hardware |
| **Consolidation and failure domains** | Fewer, larger devices raise the impact of a single failure | Weigh against availability targets |
| **Energy data and cybersecurity** | Metering networks add devices and connections | Place under the same segmentation and access controls as other OT |
| **Replacement and embodied carbon** | New hardware carries embodied emissions | Use the payback calculation, prefer firmware and configuration measures first |
| **Thermal cycling** | Frequent power cycling can stress equipment | Respect manufacturer limits on power cycles |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Enabling EEE everywhere | Added latency and jitter on control links | Allow EEE only on non-real-time ports |
| Optimizing traffic shaping while devices stay on | Little saving, since power barely depends on load | Focus on powering off or consolidating |
| Replacing working hardware for small efficiency gains | Embodied carbon exceeds savings | Compute carbon payback first |
| Ignoring PoE and cabinet cooling | Largest energy terms missed | Measure PoE endpoints and PUE of cabinets |
| Sleeping devices with short idle gaps | Net energy loss, wear | Apply break-even and wake-time rules |
| Treating energy data as harmless | New attack surface and privacy of production schedules | Secure metering networks, restrict access |
| Using datasheet typical values | Misleading baselines | Measure real power and utilization |
| Forgetting monitoring overhead | Net benefit overstated | Subtract the energy of meters, gateways, and analytics |
| Letting redundancy drift for savings | Availability and safety erosion | Decide redundancy by risk assessment only |
| Neglecting support lifetime | Early forced replacement for security | Require long firmware support in procurement |

---

### Key Points

- Sustainability in industrial networking has two sides: reducing the network's own footprint and using the network to cut plant energy. The second usually delivers more, but must be net of the monitoring system's overhead.
- Network equipment has poor energy proportionality, so idle power dominates. Disabling unused ports, consolidating devices, and scheduling power for non-critical equipment saves more than traffic shaping.
- Energy Efficient Ethernet (IEEE 802.3az) can save power on idle links, but wake latency makes it unsuitable for deterministic and TSN links. Enable it only on non-real-time ports.
- PROFIenergy and similar mechanisms let the controller put idle equipment into sleep modes. Apply a break-even calculation before sleeping, and exclude safety functions.
- Protocol efficiency (report by exception, subscriptions, compact encodings, session reuse) matters most on battery and radio links, where active transmission time dominates energy use.
- Embodied carbon often outweighs operational savings for low-power devices, so compute carbon payback before replacing working hardware and design for longevity, repairability, and long support lifetimes.
- Regulation (ESPR, digital product passports, sustainability reporting) is changing. Verify current requirements and expect devices to expose carbon and energy data.
- Redundancy, safety, security monitoring, and time synchronization constrain energy saving and must be handled explicitly.

### Conclusion

Energy-efficient industrial networking is mainly an exercise in measurement, prioritization, and restraint. The largest gains come from turning off or consolidating what is not needed, right-sizing links and power, reducing unnecessary traffic on constrained devices, and using the network to coordinate idle-time shutdown and monitoring across the plant. These measures must be weighed against determinism, safety, redundancy, and security, and against the embodied carbon of any replacement hardware. Teams that baseline energy, classify links by timing criticality, and verify each low-power mode before rollout can achieve savings without degrading reliability, while procurement requirements for efficiency, longevity, and carbon data prepare them for evolving regulation.

**References**

- [Energy Efficient Ethernet for Real-Time Industrial Networks (Vitturi and Tramarin, IEEE TASE)](https://data.cnr.it/data/http://www.cnr.it/ontology/cnr/individuo/prodotto/ID283294)
- [Energy Efficient Ethernet for the Industrial Communication Scenario (ETFA 2013)](https://data.cnr.it/data/http:/www.cnr.it/ontology/cnr/individuo/prodotto/ID261214)
- [PI White Paper: Assessing PROFIenergy's Potential](https://fi.profibus.com/downloads/pi-white-paper-assessing-profienergys-potential)
- [Sustainability Regulatory Updates, March 2026 (Eurofins)](https://sustainabilityservices.eurofins.com/news/sustainability-regulatory-updates-march-2026-2/)
- [ESPR guide (Circularise)](https://www.circularise.com/guides/espr/)
- [Regulatory Compliance in 2026 (PSQR)](https://psqr.eu/publications-resources/regulatory-compliance-2026/)

### Related Topics

- IEEE 802.3az Energy Efficient Ethernet parameters and PHY behavior
- Single Pair Ethernet (10BASE-T1L, 100BASE-T1, 1000BASE-T1) and Ethernet-APL
- Power over Ethernet (IEEE 802.3bt) power budgeting and scheduling
- PROFIenergy, OPC UA energy models, and vendor energy-management profiles
- ISO 50001 energy management systems and energy performance indicators
- Life cycle assessment and embodied carbon of electronic equipment
- Digital Product Passports and Asset Administration Shell carbon-footprint submodels
- Time-Sensitive Networking scheduling and energy-aware traffic shaping
- Low-power wireless (LoRaWAN, NB-IoT PSM and eDRX, Wi-Fi TWT, WirelessHART)
- Edge computing efficiency and model quantization for industrial analytics
- Demand response and carbon-aware scheduling in industrial facilities
- Digital twins for energy and network optimization