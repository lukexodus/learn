## Power Supply Sizing and Selection


### Overview

A PLC system is only as reliable as the power that feeds it. Power supply sizing and selection covers three related jobs: (1) sizing the **PLC rack/backplane supply** that powers the CPU and I/O modules, (2) sizing the **24 VDC control/field supply** that powers sensors, actuators, relays, and HMIs, and (3) selecting the supply's **input characteristics, protection, redundancy, and environmental ratings** so it survives real plant conditions.

An undersized supply causes brownouts, spurious CPU faults, and intermittent I/O failures that are notoriously hard to diagnose. An oversized supply wastes cabinet space and money, and can be too "stiff" for downstream protective devices to trip on a fault. The goal is a supply with adequate capacity, headroom, and fault behavior.

**Key Points**

- Separate the **logic/backplane power** (internal to the PLC rack) from the **field/load power** (sensors, outputs, valves).
- Size to the **worst-case simultaneous load**, not the average.
- Always add **design margin** (typically 20–25%) plus a **future-expansion allowance**.
- Check the **derating curves** for temperature and altitude.
- Verify that the supply's **short-circuit/overcurrent behavior** can trip your downstream breakers.

---

### Power Architecture in a PLC Panel

```mermaid
flowchart TD
    A[AC Mains 120/230/400 VAC] --> B[Main Disconnect and Fusing]
    B --> C[Surge Protection / EMI Filter]
    C --> D[Control Transformer - optional]
    C --> E[24 VDC Power Supply - Field/Control]
    C --> F[PLC Rack Power Supply - Backplane]
    F --> G[CPU Module]
    F --> H[Digital/Analog I/O Modules via Backplane]
    E --> I[Electronic Circuit Breaker / Distribution]
    I --> J[Input Sensors]
    I --> K[Output Loads: Relays, Solenoids]
    I --> L[HMI / Networking Switches]
    I --> M[Field-powered I/O Module Terminals]
```

Some PLC families use a **single integrated supply** (compact PLCs, where the CPU has a built-in supply), while modular platforms use a **dedicated rack power supply module** that produces the internal logic voltages (commonly 5 VDC and/or 3.3 VDC, sometimes with 24 VDC for backplane-fed field circuits) from an AC or 24 VDC input.

---

### Step 1: Define the Load Categories

Build a load inventory in three groups.

**1. Backplane (logic) load**

The current drawn from the rack supply by each module. Manufacturers publish this in the module datasheet as **backplane current draw**, usually at 5 VDC (and sometimes at 24 VDC or 3.3 VDC).

**2. Field-side 24 VDC load**

- Sensors (proximity, photoelectric, transmitters)
- Discrete output loads (solenoids, contactor coils, pilot lights)
- Relays and interposing relays
- Analog loop power (4–20 mA transmitters)
- HMIs, industrial switches, gateways, and remote I/O

**3. Inrush and transient loads**

Solenoids, contactors, motors on soft starters, capacitive loads, and DC-DC converters can draw multiples of their steady-state current at turn-on.

---

### Step 2: Calculate the Backplane Load

For each voltage rail, sum the module current draws:

$$I_{rail} = \sum_{i=1}^{n} I_{module,i}$$

Then convert to power for the supply's total budget:

$$P_{backplane} = \sum_{rails} V_{rail} \cdot I_{rail}$$

**Example: Backplane budget (5 VDC rail)**

| Module | Qty | Current per Module (5 VDC) | Subtotal |
| --- | --- | --- | --- |
| CPU | 1 | 1.20 A | 1.20 A |
| 16-pt DC Input | 3 | 0.10 A | 0.30 A |
| 16-pt Relay Output | 2 | 0.18 A | 0.36 A |
| 8-ch Analog Input | 2 | 0.25 A | 0.50 A |
| Ethernet Comm Module | 1 | 0.45 A | 0.45 A |
| **Total** |  |  | **2.81 A** |

The figures above are illustrative. Use the actual datasheet values for your platform.

$$P_{5V} = 5\ \text{V} \times 2.81\ \text{A} = 14.05\ \text{W}$$

Apply a 25% margin:

$$I_{required} = 2.81\ \text{A} \times 1.25 \approx 3.51\ \text{A}$$

**Selection result:** choose a rack supply rated for at least $3.51$ A on the 5 VDC rail, in practice the next standard size up (for example a 5 A or higher rating). If the platform's supply is fixed in rating, verify that the total does not exceed the rated capacity and reserve slots for growth.

**Key Points**

- Check **every rail**, not just the 5 VDC rail. A supply can be within its total watt rating yet overloaded on one rail.
- Some platforms publish a **power budget table** or **configuration tool** that performs this check automatically. Use it as a cross-check, not a replacement for understanding the calculation.
- Some modules also draw from a **24 VDC backplane rail**; add these separately.

---

### Step 3: Calculate the Field 24 VDC Load

Sum steady-state currents for all field loads on the 24 VDC supply.

$$I_{load} = \sum_{k=1}^{m} I_{device,k}$$

**Example: Field 24 VDC budget**

| Device | Qty | Current Each | Subtotal |
| --- | --- | --- | --- |
| Proximity sensors (PNP) | 24 | 0.015 A | 0.36 A |
| Photoelectric sensors | 10 | 0.030 A | 0.30 A |
| 4–20 mA transmitters (max) | 6 | 0.022 A | 0.132 A |
| Solenoid valves (24 VDC, 4 W) | 12 | 0.167 A | 2.00 A |
| Interposing relays (coil 24 VDC) | 8 | 0.040 A | 0.32 A |
| Pilot lights (LED) | 10 | 0.020 A | 0.20 A |
| HMI (10-inch panel) | 1 | 0.80 A | 0.80 A |
| Industrial Ethernet switch | 1 | 0.30 A | 0.30 A |
| **Total steady-state** |  |  | **4.412 A** |

**Apply diversity carefully.** If all 12 solenoids could energize simultaneously in a worst-case sequence, do **not** apply a diversity factor to them. Only reduce a load when the process logic guarantees that devices cannot all be on at once.

**Margin and expansion:**

$$I_{design} = I_{load} \times (1 + M_{margin} + M_{expansion})$$

With a 20% operating margin and a 10% expansion allowance:

$$I_{design} = 4.412 \times (1 + 0.20 + 0.10) = 4.412 \times 1.30 \approx 5.74\ \text{A}$$

**Selection result:** a 24 VDC supply rated for at least 5.74 A, so a standard **10 A** unit is a common choice. The next standard rating above the requirement also gives room for temperature derating and inrush.

---

### Step 4: Account for Inrush and Peak Loads

Steady-state sizing alone can miss transient events.

**Common inrush sources:**

- **Capacitive input stages** of DC-DC converters, HMIs, and drives' control boards.
- **Solenoid and contactor coils**, whose pull-in current can exceed hold current by a large factor (often several times, but confirm from the datasheet).
- **Multiple loads energizing together** after a power restoration or a sequenced start.

**Supply behavior under overload varies by design:**

| Overload characteristic | Behavior | Implication |
| --- | --- | --- |
| Constant-current limiting | Output current is held at a set limit while voltage falls | Can start large capacitive loads gracefully, but voltage sag may reset the PLC |
| Hiccup mode | Supply shuts off and retries periodically | Avoids overheating, but may fail to start a heavy load |
| Foldback | Current is reduced as voltage falls | Can prevent startup into a heavy load |
| Power boost (short-term overload, e.g. 150% for a few seconds) | Delivers extra current for a limited time | Helpful for inrush and for tripping breakers, so check the datasheet duration |

**Key Points**

- If inrush exceeds what the supply can deliver, the output voltage collapses and can **brown out the PLC CPU**.
- Consider **sequencing** (staggered energization) or a **separate supply** for inductive/heavy loads so that they cannot disturb the logic supply.

---

### Step 5: Select the Supply Topology and Input

**AC input vs. DC input**

- **AC-input** (120/230 VAC or wide-range 100–240 VAC): most common for panel supplies. Verify the supply accepts the site's nominal voltage with tolerance, and note whether it is single-phase or three-phase.
- **DC-input**: used in mobile, telecom, or battery-backed systems.
- **Three-phase input**: preferred for high-power supplies (for example 20 A and above) because of balanced loading and better tolerance for single-phase loss on some designs.

**Input voltage range and hold-up time**

- Select a **wide-range input** when the site voltage is unreliable or the panel will ship worldwide.
- **Hold-up (ride-through) time**: the interval the output stays within tolerance after input loss, commonly specified in milliseconds at full load. Check that it exceeds the typical mains dropout duration you must tolerate, and consider a **buffer module** or **UPS** for longer ride-through.

**Power factor and inrush current on the AC side**

- Large supplies often include **power factor correction (PFC)**, which is relevant to upstream breaker and generator sizing.
- **AC inrush current** at switch-on can nuisance-trip upstream breakers. Choose breakers with an appropriate trip characteristic and verify against the supply's inrush specification.

---

### Step 6: Efficiency, Heat, and Derating

**Efficiency** relates output power to input power:

$$\eta = \frac{P_{out}}{P_{in}} \times 100\%$$

**Heat dissipated inside the cabinet** is a real design constraint:

$$P_{loss} = P_{out}\left(\frac{1}{\eta} - 1\right)$$

**Example:** a 240 W output supply at 92% efficiency:

$$P_{loss} = 240 \times \left(\frac{1}{0.92} - 1\right) \approx 20.9\ \text{W}$$

Add this to the panel's total heat load when sizing cabinet cooling.

**Derating**

Most supplies are rated at full output only up to a specified ambient temperature (commonly around 40 to 60 °C, depending on the model). Above that, the allowable output falls along a published derating curve. Similar derating usually applies at high **altitude**, where thinner air cools less effectively (many datasheets specify a limit above roughly 2,000 m; confirm per product).

**Rule of thumb:** size so that, at the **worst-case ambient inside the enclosure** (not room ambient), the derated output still exceeds the design current. Cabinet interiors are often significantly hotter than the surrounding room.

**Key Points**

- Read the **derating curve** for both temperature and mounting orientation, since some supplies must be mounted vertically for rated cooling.
- Provide the **clearances** the datasheet requires above, below, and beside the unit.

---

### Step 7: Protection and Fault Coordination

**Upstream (input) protection**

- Use a fuse or breaker sized to the supply's **recommended input protection**, taking into account inrush.

**Downstream (output) protection**

A supply that can deliver plenty of current is not automatically safe for the wiring. Two goals conflict:

1. The supply must be **stiff enough** to trip a downstream breaker or fuse quickly during a short circuit on a branch.
2. The wiring on each branch must be **protected below its ampacity**.

**Electronic circuit breakers (ECBs) and multi-channel distribution modules** solve this by dividing a large supply into several **current-limited branches**, often with adjustable trip currents and remote status/alarm contacts. A fault on one branch then cannot pull the whole 24 VDC bus down.

**Class 2 / limited-energy considerations**

Where a regional standard requires **limited-energy (Class 2 or equivalent)** circuits, the supply or a downstream limiter must keep output within the specified voltage and power limits. Confirm the applicable standard for your jurisdiction; requirements vary.

**Overvoltage and surge protection**

- Choose a supply with **output overvoltage protection (OVP)** to protect the PLC and sensors from a regulator fault.
- Use **surge protective devices (SPDs)** on the AC input where the installation is exposed to lightning or switching transients.

---

### Step 8: Redundancy and Availability

For processes where a supply failure means lost production or a safety concern, add redundancy.

**Redundancy options**

| Scheme | Description | Trade-offs |
| --- | --- | --- |
| N+1 with redundancy module | Two supplies feed a diode or MOSFET-based redundancy module that ORs the outputs | Blocks a failed supply from dragging down the bus, and can report failure by contact |
| Separate feeds | Each supply is fed from a different upstream circuit or source | Protects against upstream power loss too |
| Battery/UPS-backed DC | A DC UPS or buffer module keeps the bus alive through outages | Adds battery maintenance and a defined runtime |

**Sizing rule for N+1**

Each supply must be able to carry **100% of the load alone**. If the load is 8 A, each of the two supplies must be rated for at least 8 A (with margin), not 4 A.

**Key Points**

- Use a **redundancy module** rather than simply paralleling two supplies through their terminals. Direct paralleling without the proper feature can cause current-sharing problems and provides no isolation against a shorted supply.
- Some supplies are explicitly rated for **parallel operation** for capacity or redundancy. Use only the models and connection methods the manufacturer specifies.
- Monitor supply health (DC-OK relay contact or signal) in the PLC so that a degraded supply raises an alarm before the second one fails.

---

### Step 9: Voltage Drop and Distribution

The 24 VDC voltage available at the load is lower than at the supply terminals because of wire resistance:

$$V_{drop} = I \cdot R_{wire} \cdot 2 \cdot L / 1000$$

where $R_{wire}$ is the wire resistance in ohms per 1000 length units, $L$ is the one-way run length in the same units, and the factor of 2 accounts for the supply and return conductors. Keep units consistent.

**Example:** a 1.0 A load at the end of a 30 m run of wire with a resistance of about 8.0 Ω per km (roughly 2.5 mm² copper, nominal):

$$V_{drop} = 1.0 \times 8.0 \times \frac{2 \times 30}{1000} = 0.48\ \text{V}$$

That leaves about 23.5 V at the load, which is acceptable for most 24 VDC devices whose lower limit is commonly 19.2 V (a −20% tolerance), but confirm each device's rated input range.

**Practice**

- Set the supply's output to the **upper end of its adjustment range** (for example 24.5 to 24.8 V, within the range permitted by the loads) to compensate for cable drops.
- Use **heavier conductors** on long runs or heavy loads.
- Keep **logic power** and **noisy inductive load power** on separate branches or separate supplies.

---

### Step 10: Isolation, Grounding, and Noise

- Prefer supplies with **safe isolation** (SELV/PELV output) between input and output, in line with the applicable safety standard.
- Decide whether the 24 V return (0 V) is **grounded** (PELV) or left floating, following the PLC manufacturer's guidance and local standards. Grounding affects ground-fault detection and noise behavior.
- Use **separate supplies** for analog instrumentation loops when switching noise from a shared supply is a concern, or add appropriate filtering.
- Keep the supply's output ripple and noise within the PLC's and analog modules' tolerance, since datasheets specify allowable ripple.

---

### Step 11: Compliance and Environmental Ratings

Check the supply's certifications and environmental ratings against the installation:

- **Safety approvals**: for example UL/cUL listing (often UL 508 or UL 61010 families for industrial control), CE marking, and IEC/EN 61010 or 62368 as applicable.
- **Hazardous locations**: if installed in a classified area, use a supply approved for that classification, or mount it outside the area.
- **Marine, rail, or heavy-industry approvals**: required for those sectors.
- **Ingress protection** and **vibration/shock** ratings, relevant for supplies mounted outside a standard cabinet.
- **EMC compliance** (emissions and immunity) suitable for the industrial environment.

Specific approval requirements depend on the country, industry, and site. Confirm with the authority having jurisdiction.

---

### Worked Sizing Example (End to End)

**Scenario:** A packaging machine panel with a modular PLC, a 10-inch HMI, remote sensors, and 12 solenoid valves.

**1. Backplane (5 VDC):** total 2.81 A (from Step 2) → require ≥ 3.51 A with 25% margin → select the rack supply rated at or above this.

**2. Field 24 VDC:** total 4.412 A steady-state (from Step 3).

**3. Design current:**

$$I_{design} = 4.412 \times 1.30 \approx 5.74\ \text{A}$$

**4. Inrush check:** the 12 solenoids draw about 2.0 A total at hold; if the pull-in is, for example, roughly 3 times hold for a short time, the momentary demand is about 6.0 A for the solenoids alone, so the peak is roughly 4.412 − 2.0 + 6.0 = 8.4 A. [Inference] The 3× pull-in factor is an assumed value for illustration. Use the actual valve datasheet.

**5. Supply selection:** a **10 A, 24 VDC** DIN-rail supply. It covers the 5.74 A design current, and its power boost or overload capability can cover the ~8.4 A momentary peak.

**6. Temperature derating:** inside the cabinet the ambient reaches 50 °C. If the chosen model is rated for full output to 60 °C, no derating is needed. If it were rated only to 45 °C, apply the datasheet derating curve and re-check that the derated output still exceeds 5.74 A.

**7. Heat load:** a 10 A × 24 V = 240 W maximum output. At the actual 4.4 A load (about 106 W) and 92% efficiency, the loss is:

$$P_{loss} = 106 \times \left(\frac{1}{0.92} - 1\right) \approx 9.2\ \text{W}$$

**8. Protection:** feed the solenoid group and the sensor/logic group through a multi-channel electronic circuit breaker module, with each channel set below the wire ampacity.

**9. Availability decision:** the panel is not safety-critical, so a single supply is acceptable, with a DC-OK contact wired to a PLC input for alarming.

**Output (summary of the selection)**

| Item | Selected / Result |
| --- | --- |
| Rack (backplane) supply | Rated ≥ 3.51 A on 5 VDC |
| Field supply | 24 VDC, 10 A, DIN rail, wide-range AC input |
| Design current | 5.74 A |
| Estimated peak | ~8.4 A (assumed valve pull-in) |
| Distribution | Multi-channel ECB, branches tripped below wire ampacity |
| Monitoring | DC-OK contact to PLC input |

---

### Selection Checklist

1. Inventory all loads by category (backplane, field, inrush).
2. Sum currents per rail and per voltage.
3. Apply margin (about 20–25%) and an expansion allowance.
4. Verify inrush and peak capability (power boost, current limiting mode).
5. Confirm input voltage range, frequency, and hold-up time.
6. Apply temperature, altitude, and mounting derating.
7. Compute heat dissipation and add it to the cabinet thermal budget.
8. Coordinate output protection (ECBs, fuses) with wire ampacity and fault-trip behavior.
9. Decide on redundancy, and use a proper redundancy module if required.
10. Check voltage drop on long runs and set the output voltage accordingly.
11. Verify isolation, grounding scheme, and noise requirements.
12. Confirm certifications and environmental ratings for the site.

---

### Common Mistakes

- Sizing to the **average** load instead of the worst-case simultaneous load.
- Ignoring **backplane current draw** on the rack supply and only sizing the 24 VDC field supply.
- Forgetting **derating** at real in-cabinet temperatures.
- Powering **noisy inductive loads** and **logic/analog circuits** from the same unprotected branch.
- Paralleling two supplies directly without a redundancy module or a parallel-rated design.
- Using an oversized supply with **no branch protection**, so a short circuit does not trip any breaker and overheats wiring.
- Neglecting **voltage drop** on long field cable runs.
- Leaving out a **spare capacity** allowance, which forces a supply replacement at the first machine modification.

---

### Diagnosing Power Supply Problems

| Symptom | Possible Cause | Check |
| --- | --- | --- |
| CPU resets or faults intermittently | Backplane rail overloaded or sagging during inrush | Measure rail voltage under load and during outputs switching |
| 24 VDC drops when solenoids energize | Supply current limit reached or wire drop | Scope the bus, review the supply's overload mode |
| Supply cycles on and off (hiccup) | Overload or short on output | Disconnect branches one by one |
| Supply overheating | Derating not applied, poor ventilation, insufficient clearance | Check ambient, clearances, and load |
| Nuisance upstream breaker trips at power-up | AC inrush current | Verify breaker curve versus inrush specification |
| Analog readings noisy | Shared supply noise or ground loops | Inspect ripple and grounding, consider separate supply |

Behavior and thresholds vary by manufacturer and model. Consult the specific datasheet for exact values.

---

### Conclusion

Correct power supply sizing and selection is a structured process: inventory loads, sum them per rail, add margin and inrush allowances, apply derating, coordinate protection, and decide on redundancy and monitoring. Treating the supply as a designed subsystem, rather than an afterthought, prevents most intermittent PLC faults and greatly simplifies later expansion and troubleshooting.

**Related Topics**

- Electronic circuit breakers and 24 VDC distribution
- Redundancy modules and DC UPS/buffer modules
- Grounding and shielding practices for PLC panels (PELV/SELV)
- Cabinet thermal management and heat load calculation
- PLC backplane architecture and power budgeting tools
- Surge protection and power quality for control panels
- Wire sizing, ampacity, and voltage drop for control circuits
- Power supply monitoring and diagnostics in PLC programs