## Vacuum pumps, blowers, and central vacuum systems


### Purpose and Scope

Where an ejector turns compressed air into vacuum, **electrically driven vacuum sources** generate vacuum mechanically. This reference covers three families used with robotic vacuum grippers:

| Family | Principle | Typical role in gripper systems |
| --- | --- | --- |
| **Vacuum pumps** (positive displacement) | Trap and move discrete volumes of gas from the suction port to the exhaust | High vacuum, low to moderate flow, tight loads, on-tool or near-tool |
| **Blowers** (dynamic or regenerative, also side-channel, and high-speed turbo types) | Impart velocity or pressure to the gas with an impeller | High flow, low to moderate vacuum, porous loads and large area grippers |
| **Central vacuum systems** | One or more large generators plus a receiver (reservoir), piping, and zone valves serving many grippers | Palletizing, packaging, and multi-robot cells with many cups |

Also covered: sizing against flow and vacuum targets, evacuation and response time, receiver design, piping losses, control strategies, filtration, and the energy and maintenance comparison with ejectors. All numerical examples are illustrative. Pump curves, ratings, and reference conditions vary by manufacturer, model, and altitude, so final selection must be validated against the manufacturer's datasheet and verified on the real system.

**Key Points**

- **Pumps** favor deep vacuum, **blowers** favor flow, and ejectors favor low weight and fast response at the tool. The best source depends on the leakage, volume, vacuum level, and cycle time of the real application.
- Electrically driven sources are usually much more energy efficient than ejectors on leaky or continuous loads, but they add motor mass, piping volume, and maintenance items.
- The vacuum at the cup is set by the intersection of the **source characteristic** and the **load (leakage) characteristic**, after losses in tubing, filters, and valves.
- A central system gains efficiency and serviceability through a receiver and variable-speed or on-off control, but must be designed for pressure drop, redundancy, and zoning.

### Fundamental Quantities and Units

| Quantity | Symbol | Common units | Notes |
| --- | --- | --- | --- |
| Vacuum level (gauge) | $\Delta p$ | kPa, mbar, % vacuum, inHg | Relative to local atmosphere |
| Absolute pressure | $p_{abs}$ | kPa, mbar(abs), Torr | $p_{abs} = p_{atm} - \Delta p$ |
| Volumetric flow (pumping speed) | $S$ or $Q$ | m³/h, L/min, ft³/min (CFM) | Defined at the inlet pressure |
| Ultimate (end) vacuum | $p_{ult}$ | mbar(abs) or % | Reached with the inlet blocked |
| Shaft power | $P$ | W, kW | Depends on vacuum level |
| Evacuation time | $t_{ev}$ | s | For a stated volume and target |

**Reference-condition caution.** Datasheets quote flow either as **actual inlet flow** at the stated inlet pressure or as **free-air flow** at atmospheric conditions. Pumping speed measured at the inlet is the physically meaningful quantity for evacuation calculations. Always check which definition and which unit system (including "normal" or "standard" conditions) the datasheet uses before comparing models.

Useful conversions: $1\ \mathrm{m^3/h} = 16.67\ \mathrm{L/min}$, $1\ \mathrm{CFM} \approx 1.699\ \mathrm{m^3/h}$, $1\ \mathrm{kPa} = 10\ \mathrm{mbar}$.

### Vacuum Source Technologies

#### Positive-Displacement Pumps

| Type | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Diaphragm pump** | Flexing membrane with inlet and outlet valves | Oil-free, compact, quiet, moderate vacuum (often up to about 80% to 90%) [Unverified: model-dependent], low maintenance cost | Limited flow, pulsating, diaphragm and valve wear |
| **Rotary vane (dry)** | Carbon or composite vanes sliding in an eccentric rotor | Good flow at moderate to high vacuum, oil-free, medium duty | Vane wear, carbon dust, periodic vane replacement |
| **Rotary vane (oil-lubricated)** | Oil-sealed vanes | Deep vacuum, high efficiency, long continuous duty | Oil mist and exhaust filter, oil changes, contamination risk |
| **Piston pump (dry, linear or rotary)** | Reciprocating piston with seals | Compact, good efficiency, oil-free | Wear of piston seals, vibration, noise |
| **Claw pump** | Two interlocking claw rotors, non-contact | Oil-free, high flow, robust, long life | Larger and heavier, higher cost |
| **Screw pump** | Twin screws, non-contact | Very high flow, durable, central system use | Large, expensive, sound and heat |
| **Roots (lobe) booster** | Lobed rotors, used with a backing pump | Raises flow at higher vacuum | Needs backing pump, heat at high pressure ratios |
| **Liquid ring pump** | Rotating liquid ring forms compression chambers | Tolerates liquids and vapors | Needs service liquid, relatively low efficiency |

Positive-displacement pumps provide an approximately constant **volumetric displacement per revolution**, so the inlet pumping speed stays high down to near the ultimate vacuum and then falls.

#### Blowers

| Type | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Regenerative (side-channel) blower** | Impeller with blades in a side channel gives repeated acceleration to the gas | Oil-free, high flow, low vibration, long life, good for low to moderate vacuum | Limited maximum vacuum, noise, heating at deep vacuum |
| **Radial (centrifugal) blower or fan** | Impeller with radial outflow | Very high flow, low vacuum | Low vacuum depth, mostly for large area suction |
| **High-speed turbo blower** | High-speed impeller, often with inverter drive | High efficiency at high flow, variable output | Cost, controls, limited vacuum depth |
| **Multi-stage blowers** | Several impellers in series | Higher vacuum than single-stage | Larger, higher cost |

Blowers are **dynamic machines**. Their pressure rise is limited by impeller tip speed, so vacuum depth is typically modest (on the order of tens of kPa) [Unverified: depends on type and model], and flow falls steeply as the vacuum approaches the maximum. They are well matched to **porous loads** (cardboard, wood, foam, perforated sheet) and large area grippers where flow, not depth, governs.

#### Source Characteristics Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">

<title>Qualitative Flow-versus-Vacuum Characteristics of Vacuum Sources (svg_diagram)</title>

<rect x="0" y="0" width="760" height="400" fill="`#ffffff`" />

<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Qualitative Flow-versus-Vacuum Characteristics of Vacuum Sources (svg_diagram)</text>

<line x1="80" y1="340" x2="700" y2="340" stroke="`#333333`" stroke-width="1.5" marker-end="url(#va)" />

<line x1="80" y1="340" x2="80" y2="60" stroke="`#333333`" stroke-width="1.5" marker-end="url(#va)" />

<text x="390" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Vacuum level (increasing to the right)</text>

<text x="30" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`" transform="rotate(-90 30 200)">Inlet flow</text>

<path d="M80,90 C200,95 260,140 300,330" fill="none" stroke="`#1f5fa8`" stroke-width="2.5" />

<text x="310" y="230" font-family="Arial, sans-serif" font-size="12" fill="`#1f5fa8`">Blower: high flow, shallow vacuum</text>

<path d="M80,200 C300,205 520,230 610,335" fill="none" stroke="`#c0392b`" stroke-width="2.5" />

<text x="470" y="215" font-family="Arial, sans-serif" font-size="12" fill="`#c0392b`">Rotary vane / claw pump</text>

<path d="M80,300 C300,302 560,310 650,336" fill="none" stroke="`#2e7d32`" stroke-width="2.5" />

<text x="400" y="298" font-family="Arial, sans-serif" font-size="12" fill="`#2e7d32`">Diaphragm pump: low flow, deep vacuum</text>

<path d="M80,150 C180,200 400,300 660,336" fill="none" stroke="`#8e44ad`" stroke-width="2.5" stroke-dasharray="6,4" />

<text x="150" y="130" font-family="Arial, sans-serif" font-size="12" fill="`#8e44ad`">Ejector (for comparison)</text>

</svg>

### Choosing a Source: Selection Matrix

| Application condition | Preferred source | Reason |
| --- | --- | --- |
| Few cups, tight non-porous parts, small tool, fast cycles | Compact ejector at the tool | Lightest, fastest response |
| Few cups, tight parts, no compressed air available | Small diaphragm pump | Oil-free, low flow is enough |
| Many cups or long runs, tight parts, continuous use | Dry rotary vane or claw pump | Efficient at deep vacuum, high continuous duty |
| Porous or rough parts (cardboard, wood, perforated) | Regenerative blower or high-flow pump | Flow dominates, vacuum moderate |
| Large area gripper with foam seal | Blower | Very high flow at low vacuum |
| Many robots or stations, shared supply | Central pump or blower with receiver | Efficiency, serviceability, one maintenance point |
| Cleanroom, food, or pharma | Oil-free pump or blower, filtered, with suitable exhaust handling | Avoids oil contamination |
| Energy cost critical | Electric pump or blower with control | Lower energy per unit of suction flow than continuous ejectors [Inference: depends on leakage and utilization] |
| Explosive atmosphere | Source with the correct ATEX/hazardous-area rating | Compliance |

**Hybrid practice:** A central source feeding a distributed network of **small on-tool valves** (no ejector) is common. A hybrid, with a central supply for the bulk flow and a small ejector or valve block at the tool for fast release, is also used.

### Sizing a Vacuum Pump or Blower

#### Step 1: Required Vacuum Level

From the holding force calculation, determine the minimum vacuum $\Delta p_{req}$ at the cup (with the safety factor applied). The source must reach comfortably more than this, because tubing, filters, valves, and leakage cause a loss between the source and the cup.

$$\Delta p_{source,min} \ge \Delta p_{req} + \Delta p_{loss}$$

where $\Delta p_{loss}$ is the pressure drop in the circuit under the leakage flow, so the vacuum measured at the cup is lower than at the pump inlet.

#### Step 2: Required Flow

Two flow components are needed:

1. **Leakage flow** $Q_L$ at the working vacuum. This is dominant for porous or rough parts.
2. **Evacuation flow** to remove the volume in the required time.

The required flow at the pump inlet for the evacuation time target is

$$S_{ev} \approx \frac{V_{tot}}{t_{ev}}\,\ln\!\left(\frac{p_{atm}}{p_{atm}-\Delta p_{req}}\right)\cdot f_{curve}$$

with $V_{tot}$ the total circuit volume (cups, tubing, filters, valve block, receiver if open), and $f_{curve}$ a correction factor (commonly 1.2 to 2) that covers the decline of pumping speed with rising vacuum [Inference: the right value depends on the pump's curve]. The pump should be selected so that, at the working vacuum,

$$S(\Delta p_{req}) \ge \left(Q_L + S_{ev}\right) \cdot S_{margin}$$

with a margin $S_{margin}$ of about 1.2 to 1.5 for wear and variation [Inference: engineering practice].

#### Step 3: Account for Pressure Drop in the Circuit

The pump inlet flow is not the flow at the cup. For turbulent or transitional flow in tubing, pressure drop rises roughly with the square of flow, and the effective pumping speed at the cup falls. As a first estimate the effective speed at the cup, $S_{eff}$, for a pump speed $S_p$ connected through a conductance $C$ in series is

$$\frac{1}{S_{eff}} = \frac{1}{S_p} + \frac{1}{C}$$

where $C$ is the flow conductance of tubing, fittings, filters, and valves. The effective speed is therefore always lower than both the pump speed and the conductance. A narrow or long hose can throttle a large pump, wasting its capacity.

**Worked Example 1: Conductance Limiting**

- Pump speed $S_p = 100\ \mathrm{L/min}$ at the working vacuum
- Tubing and filter conductance $C = 150\ \mathrm{L/min}$

$$\frac{1}{S_{eff}} = \frac{1}{100} + \frac{1}{150} = 0.01667 \Rightarrow S_{eff} = 60\ \mathrm{L/min}$$

Raising the conductance to $600\ \mathrm{L/min}$ (larger bore, shorter hose, low-resistance filter) gives $S_{eff} = 85.7\ \mathrm{L/min}$, which shows how the circuit often limits performance more than the pump.

#### Step 4: Evacuation Time Check

With effective speed $S_{eff}$ at the cups:

$$t_{ev} \approx \frac{V_{tot}}{S_{eff}}\,\ln\!\left(\frac{p_{atm}}{p_{atm}-\Delta p_{req}}\right)$$

**Worked Example 2: Evacuation Time**

- $V_{tot} = 1.5\ \mathrm{L}$ (cups, tubing, and filter on a multi-cup gripper)
- Required vacuum $\Delta p_{req} = 50\ \mathrm{kPa}$, so $p_{target} = 51.3\ \mathrm{kPa}$
- $S_{eff} = 60\ \mathrm{L/min}$

$$t_{ev} \approx \frac{1.5}{60}\times\ln\!\left(\frac{101.3}{51.3}\right)\times 60 = 0.025\times0.680\times60 \approx 1.02\ \mathrm{s}$$

If the cycle target is 0.4 s, options include a smaller circuit volume (decentralize), a higher effective speed, a buffer (receiver) vacuum, or an ejector at the tool. [Inference: constant pumping speed is an approximation. Use the manufacturer's evacuation-time data for the real curve.]

#### Step 5: Power and Duty

The ideal isothermal power for pumping flow $S$ from inlet pressure $p_1$ to exhaust pressure $p_2 \approx p_{atm}$ is

$$P_{iso} = p_1\,S\,\ln\!\left(\frac{p_2}{p_1}\right)$$

Real shaft power is higher by the overall efficiency $\eta$:

$$P_{shaft} = \frac{P_{iso}}{\eta}$$

Datasheets give shaft or electrical power versus vacuum. **Duty rating** (continuous versus intermittent) matters: small diaphragm pumps are often rated for limited continuous duty or specific duty cycles at deep vacuum [Inference: confirm for the chosen model].

**Worked Example 3: Isothermal Power**

- Inlet absolute pressure $p_1 = 40\ \mathrm{kPa}$, flow $S = 60\ \mathrm{L/min} = 1.0\times10^{-3}\ \mathrm{m^3/s}$, exhaust $p_2 = 101.3\ \mathrm{kPa}$

$$P_{iso} = 40\,000 \times 1.0\times10^{-3}\times\ln\!\left(\frac{101.3}{40}\right) = 40\times0.929 \approx 37\ \mathrm{W}$$

With an overall efficiency of 0.4, shaft power is roughly 93 W. Compare this with the compressed-air power for an ejector of equivalent suction (hundreds of watts in typical examples), to see why electric sources are more efficient on continuous loads [Inference: depends on both machines' actual performance and on compressor efficiency].

#### Step 6: Sizing Workflow

```mermaid
flowchart TD
    A["1. Required vacuum at cup from holding force and safety factor"] --> B["2. Measure or estimate leakage flow on real parts"]
    B --> C["3. Total circuit volume and evacuation time target"]
    C --> D["4. Required effective pumping speed at cup"]
    D --> E["5. Design circuit conductance: tubing, filters, valves"]
    E --> F["6. Required pump speed at working vacuum from series model"]
    F --> G["7. Choose pump or blower type by vacuum depth and flow"]
    G --> H{"Datasheet curve meets flow at working vacuum?"}
    H -- "No" --> I["Change type, size, add receiver, reduce volume, or decentralize"]
    I --> D
    H -- "Yes" --> J["8. Check power, duty rating, noise, heat, exhaust"]
    J --> K["9. Define control: on-off, receiver, VFD, zones, monitoring"]
    K --> L["10. Verify on the real system and record baseline"]
```

### Central Vacuum Systems

#### Architecture

A central vacuum system supplies many grippers or stations from one or more large sources.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">

<title>Central Vacuum System Architecture (svg_diagram)</title>

<rect x="0" y="0" width="800" height="400" fill="`#ffffff`" />

<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Central Vacuum System Architecture (svg_diagram)</text>

<rect x="30" y="80" width="130" height="60" fill="`#eef3fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="95" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Pump / blower 1</text>

<text x="95" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">(duty)</text>

<rect x="30" y="170" width="130" height="60" fill="`#eef3fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="95" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Pump / blower 2</text>

<text x="95" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">(standby)</text>

<rect x="210" y="110" width="110" height="90" fill="`#fff4e0`" stroke="`#333333`" stroke-width="1.5" />

<text x="265" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Receiver</text>

<text x="265" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">+ pressure sensor</text>

<rect x="370" y="110" width="110" height="90" fill="`#f3e9f7`" stroke="`#333333`" stroke-width="1.5" />

<text x="425" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Main header</text>

<text x="425" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">+ filter / separator</text>

<rect x="540" y="50" width="120" height="50" fill="`#e9f6ec`" stroke="`#333333`" stroke-width="1.5" />

<text x="600" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Zone valve A</text>

<rect x="540" y="150" width="120" height="50" fill="`#e9f6ec`" stroke="`#333333`" stroke-width="1.5" />

<text x="600" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Zone valve B</text>

<rect x="540" y="250" width="120" height="50" fill="`#e9f6ec`" stroke="`#333333`" stroke-width="1.5" />

<text x="600" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Zone valve C</text>

<rect x="690" y="50" width="90" height="50" fill="`#ffffff`" stroke="`#333333`" stroke-width="1.5" />

<text x="735" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Gripper 1</text>

<rect x="690" y="150" width="90" height="50" fill="`#ffffff`" stroke="`#333333`" stroke-width="1.5" />

<text x="735" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Gripper 2</text>

<rect x="690" y="250" width="90" height="50" fill="`#ffffff`" stroke="`#333333`" stroke-width="1.5" />

<text x="735" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Gripper 3</text>

<line x1="160" y1="110" x2="208" y2="140" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="160" y1="200" x2="208" y2="170" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="320" y1="155" x2="368" y2="155" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="480" y1="140" x2="538" y2="80" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="480" y1="155" x2="538" y2="175" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="480" y1="175" x2="538" y2="275" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="660" y1="75" x2="688" y2="75" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="660" y1="175" x2="688" y2="175" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<line x1="660" y1="275" x2="688" y2="275" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ca)" />

<text x="400" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Flow direction toward the pumps (suction side); exhaust and silencer not shown</text>

</svg>

#### Components of a Central System

| Component | Function | Design notes |
| --- | --- | --- |
| Pump(s) or blower(s) | Generate vacuum | Duty plus standby (N+1) for availability, sized for peak simultaneous demand |
| Receiver (vacuum tank) | Buffer volume that stabilizes vacuum and cuts cycling | Sized from the demand profile (see below) |
| Pressure sensor and controller | Maintains setpoint with hysteresis or speed control | Placed at the receiver and, ideally, near the point of use |
| Main header and branches | Carry the flow | Sized for low pressure drop at peak flow |
| Filters and separators | Protect the pump from dust, liquid, and debris | Central filter plus local filters at grippers |
| Zone and isolation valves | Switch grippers on and off, isolate faults | Fast, large-bore valves close to the gripper |
| Check valves | Prevent back-flow into a zone when pressure rises | Per zone or per cup group |
| Blow-off supply | Provides release pulse | Local compressed air valve, or a small local source |
| Exhaust and silencer | Handles noise and exhaust gas | Oil mist separator for oil-lubricated pumps |
| Monitoring | Vacuum, motor current, temperature, run-hours | Alarm and maintenance planning |

#### Receiver Sizing

The receiver smooths demand and limits pump starts. For a pump that switches on at a low-vacuum threshold and off at a high one, the receiver of volume $V_r$ is drawn down by the average demand flow $Q_d$ (and refilled by the pump flow $S_p$ minus demand). A common approximation for the time to move between the thresholds $p_{hi}$ and $p_{lo}$ (absolute pressures, with $p_{hi} > p_{lo}$ meaning $p_{hi}$ is the weaker vacuum) is

$$t_{fill} \approx \frac{V_r}{S_p - Q_d}\,\ln\!\left(\frac{p_{hi}}{p_{lo}}\right), \qquad t_{drain} \approx \frac{V_r}{Q_d}\,\ln\!\left(\frac{p_{hi}}{p_{lo}}\right)$$

with $Q_d$ referred to the receiver pressure level [Inference: constant flows are a simplification, and demand fluctuates]. The cycle period is $t_{fill} + t_{drain}$, and the pump start count per hour is

$$N_{starts} = \frac{3600}{t_{fill} + t_{drain}}$$

A larger receiver lowers the start rate and smooths the vacuum, while a smaller one responds faster to evacuation of the receiver itself. The receiver also provides **short-term hold** if a pump trips, which supports orderly shutdown.

**Worked Example 4: Receiver Cycling**

- $V_r = 50\ \mathrm{L}$, $S_p = 600\ \mathrm{L/min}$, average demand $Q_d = 200\ \mathrm{L/min}$
- Thresholds: pump on at $\Delta p = 55\ \mathrm{kPa}$ ($p_{hi} = 46.3\ \mathrm{kPa}$ abs), off at $\Delta p = 70\ \mathrm{kPa}$ ($p_{lo} = 31.3\ \mathrm{kPa}$ abs); $\ln(46.3/31.3) = 0.392$

$$t_{fill} \approx \frac{50}{400}\times0.392\times60 = 2.9\ \mathrm{s}, \qquad t_{drain} \approx \frac{50}{200}\times0.392\times60 = 5.9\ \mathrm{s}$$



$$N_{starts} = \frac{3600}{2.9 + 5.9} \approx 410\ \mathrm{starts/hour}$$

This is too frequent for most motors, which suggests a larger receiver, a wider hysteresis band, or variable-speed control. Doubling $V_r$ halves the start rate in this model. Check the motor manufacturer's permitted starts per hour [Inference: limit depends on motor and starter type].

#### Piping Design

For long lines, **pressure drop** reduces the vacuum at the grippers. For a straight section of length $L$ and diameter $D$ with gas flow, Darcy-type scaling shows the drop grows in proportion to length, to the square of flow in the turbulent regime, and inversely with the fifth power of diameter:

$$\Delta p_{pipe} \propto \frac{L\,Q^2}{D^5}$$

The strong dependence on diameter makes **oversizing the main header** one of the cheapest ways to reduce losses. Practical guidance:

- Size mains and branches for low velocity at peak flow, and verify the vacuum at the farthest gripper under full demand.
- Minimize bends, small orifices, and restrictive quick couplers and rotary joints.
- Keep branch length to each gripper short, and place the zone valve close to the gripper to limit the volume that must be evacuated at each pick.
- Pitch lines so condensate or liquids drain to a separator rather than flooding the pump.
- Use leak-tight joints, since leakage in a large system wastes pump capacity continuously.

For a distributed system, the **volume between the zone valve and the cups** sets the evacuation time, and the **flow conductance of the supply line** sets how quickly the receiver can feed that volume. A fast pick can therefore be limited by line conductance even when the pump is oversized.

### Control Strategies

| Strategy | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Continuous run | Pump always on | Simple, steady vacuum, few starts | Wasted energy at low demand, heat |
| On-off with receiver | Pump starts and stops between two vacuum thresholds | Lower energy, simple | Start frequency limits, vacuum band |
| Variable-speed drive (VFD or EC motor) | Speed follows demand, holding a vacuum setpoint | Efficient at part load, steady vacuum, soft start | Cost, minimum speed limits, commissioning |
| Throttling or bypass (vacuum relief) | Relief valve admits air to hold the setpoint | Simple pressure regulation | Wastes energy, since the pump still runs at full flow |
| Multi-pump sequencing | Lead, lag, and standby pumps with rotation | Capacity staging, redundancy, even wear | Requires a controller and logic |
| Demand-based zone valving | Open zones only during picks | Less volume and leakage drawn | Valve count, response time |

**Key Points**

- Prefer **speed control or on-off with a receiver** over throttling. Throttling holds the vacuum but leaves the pump drawing full power.
- Add **hysteresis** and a minimum off-time or start-count limit to protect the motor.
- For blowers, note that power can rise or fall with vacuum depth depending on the type, so verify the operating range for stable thermal behavior. Running a regenerative blower deep into its blocked-flow region can overheat it [Inference: confirm in the datasheet].

#### Combining a Central Source with Local Air Saving

Valves at each gripper can **close** when the part is held, so that the central source supplies leakage only. Local check valves keep the vacuum in a zone briefly during a pump trip. With sufficiently tight parts, the central source then runs at low load, and variable speed reduces power further.

### Response Time and Release

Central systems evacuate by drawing from the receiver, so response time is set by the **volume between the zone valve and the cups** and the **conductance of that path**, not by the pump alone. Release in a central system is slower than for an ejector with a blow-off, because the vacuum must be broken in the downstream volume. Typical release strategies:

| Release method | Description | Notes |
| --- | --- | --- |
| Vent valve (atmosphere) | Opens the cup circuit to atmosphere | Simple, release time depends on volume and orifice size |
| Blow-off pulse | Short compressed-air pulse into the circuit | Faster, needs compressed air at the tool |
| Local pressure source | Small pump or blower, or a local air tank, for release | Used where compressed air is unavailable |
| Reversed or neutral valve position | Valve connects cups to atmosphere on de-energize | Defines fail-safe behavior |

Choose valve and release strategies so that release is quick enough for the cycle and gentle enough not to displace the part.

### Filtration, Contamination, and Exhaust

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Dust and particles | Wear of vanes, claws, and bearings, clogged filters | Inline filters at each gripper and a central filter before the pump |
| Liquids (coolant, water, condensate) | Corrosion, flooding of the pump, motor damage | Liquid separators with float shut-off, drains, sloped lines |
| Oil mist from oil-lubricated pumps | Contamination of the workplace and products | Exhaust oil mist filter, piped exhaust |
| Heat | Reduced life and efficiency | Ventilation, cooling, rated duty cycle |
| Noise | Operator exposure | Silencers, enclosures, remote installation |
| Exhaust gas | Possible contamination of the cleanroom or process | Pipe the exhaust out of the room, use filtered outlets |

**Key Points**

- Locate the **filter near the gripper** to protect valves and tubing, and a **second, larger filter or separator at the central unit** to protect the pump. Both need a service schedule.
- Monitor **filter pressure drop** or evacuation time to schedule replacement before performance drops.
- Dry (oil-free) machines suit food, pharma, and cleanroom work, but still need exhaust consideration per the application standard.

### Energy Comparison with Ejectors

For a fair comparison, use the **specific energy per unit of suction volume** at the working vacuum, including the compressor for the compressed-air case:

$$e = \frac{P_{input}}{S(\Delta p_{op})}$$

| Aspect | Continuous ejector | Ejector with air saving | Electric pump or blower |
| --- | --- | --- | --- |
| Energy at tight load | Highest | Low (duty fraction small) | Low with on-off, receiver, or VFD |
| Energy at leaky load | High | Close to continuous | Moderate, lowest per unit flow |
| Weight at tool | Very low | Low | Zero at tool if central, otherwise high |
| Response time | Very fast | Very fast | Slower with long lines and volumes |
| Maintenance | Filters, silencers | Same plus valves | Wear parts, filters, motors, oil where used |
| Capital cost | Low | Low to moderate | Moderate to high |

[Inference: Ranking depends on plant utilization, leakage, compressed-air cost, and electricity price. Compute the specific energy with measured plant data.]

**Worked Example 5: Simple Annual Energy Comparison**

- Electric pump at the working point: 0.35 kW electrical, running 6000 h/year at an average 60% load factor with receiver control: $0.35\times0.6\times6000 = 1260\ \mathrm{kWh}$
- Continuous ejector consuming $80\ \mathrm{NL/min}$ of compressed air. At an assumed specific compressor energy of $0.11\ \mathrm{kWh/Nm^3}$ (illustrative, varies with pressure and efficiency): $80\times60\times6000/1000 = 28\,800\ \mathrm{Nm^3}$, and $28\,800\times0.11 = 3168\ \mathrm{kWh}$

Under these assumptions the electric source uses about 40% of the energy of the continuous ejector. With air saving on a tight load, the ejector's energy may fall below the pump's, which shows why the comparison must be done on the real duty profile.

### Safety and Fail-Safe Considerations

- **Loss of power or pump trip:** The vacuum decays through leakage. Check valves per zone and a receiver provide short-term hold. Measure the decay time and compare it with the time the system needs to reach a safe state.
- **Redundancy:** Use N+1 pumps and independent circuits for safety-relevant loads, and mechanical support (shoulders, forks) in addition to vacuum.
- **Vacuum monitoring per zone:** A sensor at each gripper, not only at the central receiver, detects local failures such as a torn cup or a closed valve.
- **Degraded mode:** On a vacuum warning, reduce acceleration or stop in a controlled way.
- **Machine safety:** Guard rotating machinery, hot surfaces, and exhaust. Control noise and handle oil mist where applicable.
- **Safety function boundary:** Vacuum monitoring and control logic are not certified safety functions. Where a risk assessment requires a safety function (for example, for loads over people), use architectures and components validated to the applicable standards (for example ISO 13849-1), and confirm regional requirements, including those for vacuum lifting devices [Inference].

### Condition Monitoring and Diagnostics

| Indicator | Normal behavior | Deviation and likely causes |
| --- | --- | --- |
| Receiver pump-down time | Stable at constant demand | Rising: filter clogging, leaks, vane or diaphragm wear |
| Ultimate vacuum | Stable | Falling: worn vanes or diaphragm, valve leakage |
| Motor current or power | Stable at a given vacuum | Rising: bearing wear, blocked exhaust. Falling: loss of pumping action |
| Pump run-hours and starts | Within the maintenance plan | Near limits: schedule service |
| Zone evacuation time | Stable per gripper | Rising: line leakage, cup wear, blocked filter |
| Zone leakage rate (pressure-decay test) | Low | Rising: cup, fitting, or valve leakage |
| Temperature of pump or motor | Within the rating | Rising: ventilation, overload, deep vacuum operation |
| Filter differential pressure | Low | Rising: replace the element |
| Oil level and condition (oil-lubricated) | In range | Contaminated or low: service |

**Baseline practice:** Record pump-down time, ultimate vacuum, current draw, and zone evacuation times at commissioning, with clean filters and new cups. Trend them against the baseline and alarm on relative drift.

### Python Helper for First-Pass Checks

```python
"""Vacuum pump / central system first-pass helper (illustrative)."""
import math

P_ATM_KPA = 101.3


def effective_speed(s_pump_lpm: float, conductance_lpm: float) -> float:
    return 1.0 / (1.0 / s_pump_lpm + 1.0 / conductance_lpm)


def evacuation_time_s(volume_l: float, s_eff_lpm: float, dp_kpa: float) -> float:
    p_target = P_ATM_KPA - dp_kpa
    return (volume_l / s_eff_lpm) * math.log(P_ATM_KPA / p_target) * 60.0


def isothermal_power_w(p1_kpa_abs: float, s_lpm: float) -> float:
    s_m3s = s_lpm / 1000.0 / 60.0
    return p1_kpa_abs * 1000.0 * s_m3s * math.log(P_ATM_KPA / p1_kpa_abs)


def receiver_cycle(v_r_l: float, s_p_lpm: float, q_d_lpm: float,
                   dp_on_kpa: float, dp_off_kpa: float):
    p_hi = P_ATM_KPA - dp_on_kpa
    p_lo = P_ATM_KPA - dp_off_kpa
    ln_r = math.log(p_hi / p_lo)
    t_fill = v_r_l / (s_p_lpm - q_d_lpm) * ln_r * 60.0
    t_drain = v_r_l / q_d_lpm * ln_r * 60.0
    return t_fill, t_drain, 3600.0 / (t_fill + t_drain)


if __name__ == "__main__":
    print(f"S_eff (100 || 150 L/min): {effective_speed(100, 150):.1f} L/min")
    print(f"S_eff (100 || 600 L/min): {effective_speed(100, 600):.1f} L/min")
    print(f"Evacuation time: {evacuation_time_s(1.5, 60.0, 50.0):.2f} s")
    print(f"Isothermal power: {isothermal_power_w(40.0, 60.0):.0f} W")
    tf, td, n = receiver_cycle(50.0, 600.0, 200.0, 55.0, 70.0)
    print(f"Receiver: fill {tf:.1f} s, drain {td:.1f} s, {n:.0f} starts/h")
```

**Output**

Representative output (consistent with the worked examples, with small rounding differences):

```text
S_eff (100 || 150 L/min): 60.0 L/min
S_eff (100 || 600 L/min): 85.7 L/min
Evacuation time: 1.02 s
Isothermal power: 37 W
Receiver: fill 2.9 s, drain 5.9 s, 410 starts/h
```

### Commissioning and Verification

| Test | Method | Pass criterion |
| --- | --- | --- |
| Ultimate vacuum | Block the pump inlet, record the steady vacuum | Within the datasheet range |
| Pump-down time | Time to reach the setpoint for the receiver or circuit | At or below the design value |
| Vacuum at the farthest gripper | Measure at full demand | Above $\Delta p_{req}$ plus margin |
| Evacuation time per gripper | Valve on to threshold, with real cups, tubing, and part | At or below the cycle target with margin |
| Leakage test per zone | Isolate the zone and record pressure decay | Within the allowed leakage |
| Hold time on pump trip | Stop the pump with grippers on parts, record decay | Longer than the time to safe state |
| Start frequency | Log pump starts under production demand | Within the motor's permitted starts per hour |
| Thermal run | Run at the worst duty until temperature stabilizes | Below the temperature limits |
| Redundancy test | Switch off the duty pump, check standby takeover | Seamless, vacuum maintained |
| Filter and separator check | Check differential pressure and drains | Within limits |
| Baseline recording | Store pump-down, current, evacuation, leakage | Reference for diagnostics |

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Sizing on catalog free-air flow rather than flow at the working vacuum | Undersized source | Read the curve at the working vacuum |
| Ignoring tubing and filter conductance | Pump capacity wasted, slow evacuation | Compute the series speed, enlarge the bore, shorten lines |
| Choosing a blower for deep vacuum | Cannot reach the required level | Use a pump for high vacuum, a blower for flow |
| Choosing a small diaphragm pump for continuous heavy duty | Overheating, early wear | Check the duty rating, or use a vane or claw pump |
| No receiver or too small a receiver | Excessive starts, vacuum swings | Size the receiver from the demand profile |
| Throttling to regulate vacuum | Wasted energy | Use speed control or on-off with a receiver |
| No filter or separator before the pump | Wear, flooding, failure | Add local and central filtration, with drains |
| Long distances with small mains | Low vacuum at remote grippers | Oversize the main header and verify at the farthest point |
| Zone valve far from the gripper | Slow evacuation and release | Place valves near the cups |
| Single pump for a critical load | Loss of vacuum on failure | N+1 redundancy and local check valves |
| Ignoring exhaust and oil mist | Contamination and noise | Piped exhaust, mist filters, silencers |
| No baseline data | Gradual degradation unnoticed | Record and trend commissioning values |
| Treating monitoring as a safety function | Unsafe design for hazardous loads | Redundancy and certified architectures |

### Quick-Reference Checklist

1. Derive the required vacuum and force from the holding force calculation, with safety factor.
2. Measure leakage on the real parts and surfaces.
3. Compute total circuit volume and the evacuation time target.
4. Decide between ejector, pump, blower, or hybrid from the needed vacuum depth, flow, response time, and energy.
5. Design the circuit conductance (bore, length, filters, valves), then compute the effective speed at the cups.
6. Select the pump or blower from datasheet curves at the working vacuum, with margin and a duty rating that fits.
7. For central systems, add a receiver, N+1 redundancy, zone valves near the cups, and filters and separators.
8. Choose the control strategy (receiver with on-off, or variable speed), and limit starts per hour.
9. Add per-zone vacuum sensors, leak tests, and release strategy.
10. Verify on the real system, including hold time on pump trip, and record a baseline.

**Key Points**

- **Pumps** serve deep vacuum, **blowers** serve high flow at moderate vacuum, and **central systems** share a source among many grippers with a receiver, zone valves, and redundancy.
- The achieved vacuum depends on the series combination of source speed and **circuit conductance**, so piping and filters often limit performance.
- Evacuation time follows $t_{ev} \approx (V/S_{eff})\ln\!\left(p_{atm}/(p_{atm}-\Delta p_{req})\right)$, so reducing volume near the cups is as effective as enlarging the pump.
- Receivers, hysteresis, and variable-speed control reduce energy and motor starts, while throttling wastes energy.
- Electric sources are generally more energy efficient than continuous ejectors on leaky or continuous loads, but ejectors with air saving can be competitive on tight loads with low duty.
- Filtration, liquid separation, exhaust handling, redundancy, and baseline-based diagnostics determine reliability over the life of the installation.

**Conclusion**

Vacuum pumps, blowers, and central vacuum systems complement ejectors where flow, energy efficiency, or shared infrastructure matter more than minimal tool weight. A sound design starts from the required vacuum and measured leakage, selects the source type by depth and flow, sizes the circuit so its conductance does not throttle the source, and uses a receiver with appropriate control to limit energy use and starts. In central systems, zone valves close to the cups, per-zone sensing, N+1 redundancy, and proper filtration make the installation robust and serviceable. Manufacturer data and verification on the real system remain the final authority, and hazardous loads require redundancy and certified safety architectures beyond these measures.

**Next Steps**

- Gather datasheet curves for candidate pumps and blowers, and overlay measured leakage curves for the actual parts.
- Model the circuit conductance and volume, and prototype the zone layout with valves close to the grippers.
- Size the receiver and set hysteresis or speed control from a measured demand profile, and check motor start limits.
- Define baseline and condition-monitoring plans for pump-down time, current, and zone evacuation times.

**Related Topics**

- Vacuum generation with ejectors
- Multistage ejectors and air saving controls
- Holding force calculation and safety factors
- Vacuum cup types, materials, and selection
- Foam grippers and area grippers for porous surfaces
- Vacuum sensing, switches, and part-present detection
- Vacuum circuit design: tubing, valves, and manifolds
- Compressed-air quality, filtration, and ISO 8573-1
- Gripper diagnostics and condition data