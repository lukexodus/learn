## Multi-Stage Ejectors and Efficiency


### Overview

A **multi-stage ejector** (cascade or multi-stage venturi vacuum generator) chains two or more nozzle-diffuser stages in series within a single body. The exhaust of the first stage, which is a mixture of primary (motive) air and entrained suction air, does not vent directly to atmosphere. Instead, it acts as the driving flow for a second stage, and so on. Each subsequent stage entrains additional air through its own suction path, so the total suction flow rises well beyond what a single nozzle of the same compressed-air consumption can deliver.

Refresher on the underlying device: a **single-stage ejector** (venturi vacuum generator) accelerates compressed air through a converging-diverging nozzle, and the resulting high-velocity jet entrains air from a suction port by momentum exchange, lowering static pressure at that port. It consumes compressed air continuously while running.

**Key Points**

- Multi-stage ejectors trade a small reduction in peak vacuum for a large increase in suction flow at low and medium vacuum levels.
- Air efficiency (suction flow per unit of compressed air) is typically several times higher than single-stage units at working vacuum levels of about -20 to -60 kPa gauge.
- They suit porous, leaky, or large-volume loads (cardboard, foam, bags, sheet stacks) where flow at moderate vacuum, not peak vacuum, determines performance.
- They are less suited to sealed, non-porous parts requiring the deepest possible vacuum with minimal flow, where a single-stage unit is usually adequate and simpler.
- Efficiency is only realized if air-saving control, correct supply pressure, and clean filtration are also implemented.

### Operating Principle

#### Cascade Entrainment

In a two-stage ejector, the primary nozzle discharges into the first mixing throat and diffuser. The stage-1 exhaust is still moving fast and carries considerable kinetic energy. It passes to a second, larger mixing section, where it entrains further suction flow through separate ports, before the combined flow exits through the final diffuser and silencer.

The vacuum port is common, but internal ports open in sequence:

- **At low vacuum (high flow region):** All stages contribute suction flow, and the ports of the downstream stages are open to the suction chamber.
- **At high vacuum:** Pressure differences close the internal flap or ball valves of downstream stages (or their contribution becomes negligible), and only the first stage remains effective, so the peak vacuum is set essentially by the first stage.

[Inference] Many commercial designs use internal check features (reed valves or flaps) between stages so that downstream stages do not leak air back into the suction chamber when vacuum is deep. Implementation varies by manufacturer.

#### Entrainment Ratio

The fundamental figure of merit for any ejector is the entrainment ratio:

$$\omega = \frac{\dot{m}_s}{\dot{m}_p}$$

where $\dot{m}_s$ is the secondary (suction) mass flow and $\dot{m}_p$ is the primary (motive) mass flow. For a cascade with $n$ stages, each stage has its own entrainment ratio $\omega_i$, and the total suction flow is the sum of contributions:

$$\dot{m}_{s,total} = \sum_{i=1}^{n} \dot{m}_{s,i}$$

The primary mass flow is set only by the first nozzle (choked flow), so total entrainment ratio increases with each added stage:

$$\omega_{total} = \frac{\sum_{i=1}^{n} \dot{m}_{s,i}}{\dot{m}_p}$$

Choked primary mass flow, which depends only on nozzle throat area and supply conditions:

$$\dot{m}_p = C_d A_t p_0 \sqrt{\frac{\gamma}{R T_0}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{\gamma-1}}}$$

Because the primary flow is fixed by the first nozzle regardless of how many stages follow, additional stages effectively "recycle" the jet's residual momentum to pump more air.

#### Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 320" width="820" height="320" font-family="sans-serif" font-size="13">
<text x="410" y="24" text-anchor="middle" font-weight="bold">Three-Stage Ejector Cascade (svg_diagram)</text>
<rect x="100" y="110" width="600" height="80" fill="#f2f2f2" stroke="#333" stroke-width="2" />

<line x1="260" y1="110" x2="260" y2="190" stroke="#333" stroke-width="2" />
<line x1="420" y1="110" x2="420" y2="190" stroke="#333" stroke-width="2" />
<line x1="580" y1="110" x2="580" y2="190" stroke="#333" stroke-width="2" />

<line x1="20" y1="150" x2="200" y2="150" stroke="#1f5fa8" stroke-width="4" marker-end="url(#ms1)" />
<text x="20" y="135" fill="#1f5fa8">Supply p0</text>

<text x="180" y="105" text-anchor="middle">Stage 1</text>
<text x="340" y="105" text-anchor="middle">Stage 2</text>
<text x="500" y="105" text-anchor="middle">Stage 3</text>
<text x="640" y="105" text-anchor="middle">Silencer</text>

<line x1="180" y1="250" x2="180" y2="192" stroke="#b36b00" stroke-width="3" marker-end="url(#ms2)" />
<line x1="340" y1="250" x2="340" y2="192" stroke="#b36b00" stroke-width="3" marker-end="url(#ms2)" />
<line x1="500" y1="250" x2="500" y2="192" stroke="#b36b00" stroke-width="3" marker-end="url(#ms2)" />
<rect x="150" y="250" width="380" height="24" fill="#ffe3c2" stroke="#b36b00" stroke-width="2" />
<text x="340" y="292" text-anchor="middle" fill="#b36b00">Common suction chamber → vacuum cups</text>

<line x1="700" y1="150" x2="790" y2="150" stroke="#555" stroke-width="4" marker-end="url(#ms3)" />
<text x="705" y="135" fill="#555">Exhaust</text>
</svg>

### Performance Characteristics

#### Vacuum-Flow Curve Comparison

The defining feature of a multi-stage ejector is a flow curve that is much higher at low to medium vacuum and converges toward the single-stage curve at deep vacuum.

| Vacuum Level (kPa gauge) | Single-Stage Flow (relative) | Multi-Stage Flow (relative) |
| --- | --- | --- |
| -10 | 1.0 | 3–5× |
| -30 | 1.0 | 2.5–4× |
| -50 | 1.0 | 1.5–2.5× |
| -70 | 1.0 | ~1–1.3× |
| Max vacuum | Highest peak | Slightly lower peak |

[Inference] The ratios above are indicative for equal compressed-air consumption and vary widely with design; always use the manufacturer's curve for the exact model.

#### Typical Specifications

| Parameter | Single-Stage | Multi-Stage |
| --- | --- | --- |
| Max vacuum (gauge) | About -88 to -93 kPa | About -80 to -90 kPa |
| Peak suction flow | Low–moderate | Moderate–very high |
| Air consumption for equal nozzle size | Similar | Similar (first nozzle sets it) |
| Evacuation time (porous or large volume) | Long | Short |
| Best supply pressure | About 0.4–0.6 MPa | About 0.4–0.6 MPa |

**Conclusion**

Choose by the **flow at the working vacuum level** required to hold the load against its leakage, not by the headline maximum vacuum.

### Efficiency Metrics

#### Air Efficiency

$$\eta_{air}(p_v) = \frac{Q_s(p_v)}{Q_p}$$

where $Q_s$ is suction flow in NL/min at vacuum level $p_v$ and $Q_p$ is compressed-air consumption in NL/min. Since $Q_s$ varies with vacuum, $\eta_{air}$ must always be quoted at a stated vacuum level.

#### Specific Energy per Vacuum Work

An energy-oriented metric relates compressor input power to the useful pneumatic work done in evacuating a volume. For isothermal pumping of a volume $V$ from $p_{atm}$ to $p$:

$$W_{ideal} = p_{atm} V \ln\left(\frac{p_{atm}}{p}\right)$$

The compressed-air energy consumed during the same period is:

$$E_{air} = \frac{Q_p \, t \, e_{c}}{1}$$

where $e_c$ is the specific energy per normal liter of compressed air at the supply pressure. [Inference] A commonly cited rule of thumb is roughly 0.1 kWh per normal cubic meter of compressed air at about 0.6–0.7 MPa in industrial systems, so about $1 \times 10^{-4}$ kWh per normal liter, though actual values depend on compressor type, load, and leakage.

The overall ejector energy efficiency is then:

$$\eta_{energy} = \frac{W_{ideal}}{E_{air}}$$

which is typically very low (a few percent) for all ejectors, but multi-stage designs improve it by a factor comparable to their gain in suction flow.

#### Comparison Example

**Example**

Evacuate a 0.5 L volume (cups and tubing) to -60 kPa gauge on a porous carton, holding against a leak. Compare a single-stage and a two-stage ejector at the same supply pressure and comparable nozzle size. All flow values below are illustrative assumptions, not manufacturer data.

Assumed effective suction flows over the pump-down range:

- Single-stage: $Q_{eff,1} = 15$ NL/min, air consumption $Q_{p,1} = 40$ NL/min
- Two-stage: $Q_{eff,2} = 45$ NL/min, air consumption $Q_{p,2} = 42$ NL/min

Isothermal evacuation time estimate, with $p_{atm} = 101.3$ kPa abs. and $p_{target} = 41.3$ kPa abs.:

$$t \approx \frac{V}{Q_{eff}} \ln\left(\frac{p_{atm}}{p_{target}}\right) = \frac{V}{Q_{eff}} \times 0.897$$

Single-stage:

$$t_1 = \frac{0.5}{15} \times 0.897 = 0.0299\ \text{min} \approx 1.8\ \text{s}$$

Two-stage:

$$t_2 = \frac{0.5}{45} \times 0.897 = 0.00997\ \text{min} \approx 0.6\ \text{s}$$

Air efficiency at the working level:

$$\eta_{air,1} = \frac{15}{40} = 0.375, \qquad \eta_{air,2} = \frac{45}{42} = 1.07$$

Air used during pump-down (consumption times time):

$$V_{air,1} = 40 \times 0.0299 = 1.20\ \text{NL}, \qquad V_{air,2} = 42 \times 0.00997 = 0.42\ \text{NL}$$

**Output**

| Metric | Single-Stage | Two-Stage |
| --- | --- | --- |
| Evacuation time | ~1.8 s | ~0.6 s |
| Air efficiency at working level | 0.38 | 1.07 |
| Compressed air per pump-down | ~1.20 NL | ~0.42 NL |

[Inference] The constant-$Q_{eff}$ approximation ignores the fall of flow with deepening vacuum and any leakage flow; a real pump-down is longer, and the target level may be unreachable if leakage flow exceeds the ejector's flow at that level.

### Leakage and the Holding Condition

For a leaky load, the steady vacuum level is reached where the ejector's suction flow equals the leak flow through the load and seals:

$$Q_s(p_v) = Q_{leak}(p_v)$$

Graphically, this is the intersection of the ejector curve and the leak characteristic. A multi-stage ejector's higher flow at moderate vacuum shifts this intersection to a deeper vacuum for leaky loads, which is why it holds porous parts that a single-stage unit cannot.

```mermaid
flowchart TD
    A[Define load: area, mass, acceleration] --> B[Required vacuum level from holding force]
    B --> C{Surface sealed?}
    C -- Yes, non-porous --> D[Single-stage ejector: deepest vacuum, low flow]
    C -- No, porous or leaky --> E[Estimate leak flow at working vacuum]
    E --> F[Select multi-stage: flow at working vacuum exceeds leak flow with margin]
    D --> G[Check evacuation time against cycle time]
    F --> G
    G --> H{Air use acceptable?}
    H -- No --> I[Add air-saving control and check valve]
    H -- Yes --> J[Finalize selection]
    I --> J
```

### Design Features of Multi-Stage Units

#### Internal Structure

- **Nozzle cartridge (stage 1):** Sets primary mass flow and peak vacuum.
- **Intermediate mixing and diffuser sections:** Progressively larger cross-sections for stages 2 and 3.
- **Stage check elements:** Flaps or reeds that seal downstream suction paths at deep vacuum to prevent back-flow.
- **Silencer:** Integrated, often porous-plastic or sintered elements; dust ingestion and blocking are common failure sources.

#### Integrated Functions

Modern multi-stage ejector modules typically combine:

- Supply valve (normally closed or normally open, depending on fail-safe requirements)
- Blow-off (release) valve with adjustable flow
- Suction-port check valve for vacuum retention
- Vacuum sensor or pressure switch with hysteresis settings
- Integrated air-saving logic
- IO-Link or discrete I/O for diagnostics

### Air-Saving Control

#### Hysteresis Control

Because a multi-stage ejector reaches the target vacuum quickly on sealed loads, the supply can then be shut off and the check valve retains vacuum. On leaky loads, the supply cycles.

```python
# Air-saving supervisory logic for a multi-stage ejector (illustrative)
import time

H_HIGH = -60.0   # kPa gauge: shut supply when vacuum is deeper than this
H_LOW  = -45.0   # kPa gauge: re-enable supply when vacuum is shallower than this
LEAK_ALARM_CYCLES = 20   # supply cycles per minute that signal excessive leakage

class EjectorController:
    def __init__(self):
        self.supply_on = False
        self.cycle_times = []

    def step(self, vacuum_kpa, now=None):
        now = time.monotonic() if now is None else now
        if self.supply_on and vacuum_kpa <= H_HIGH:
            self.supply_on = False
        elif (not self.supply_on) and vacuum_kpa >= H_LOW:
            self.supply_on = True
            self.cycle_times.append(now)
            # keep only the last 60 s of restart events
            self.cycle_times = [t for t in self.cycle_times if now - t <= 60.0]
        return self.supply_on

    def leak_alarm(self):
        return len(self.cycle_times) >= LEAK_ALARM_CYCLES
```

**Output**

On a sealed part the supply valve opens once, closes on reaching $H_{high}$, and remains closed. On a leaky part the supply cycles more often, and the restart-rate counter provides a leak diagnostic.

#### Setting the Thresholds

- Set $H_{high}$ at the vacuum needed for holding force plus a safety margin, not at the ejector's maximum.
- Keep the hysteresis band wide enough to avoid valve chatter (typically 10–20 kPa) but narrow enough that the holding force never drops below the requirement at $H_{low}$.
- Verify that the holding force at $H_{low}$ still satisfies the required safety factor.

### Selection Procedure

1. Compute required holding force $F_{req} = m(g + a)$ and pick the cup count and size.
2. Compute the required vacuum level from $\Delta p = \dfrac{F_{req} \, S_f}{A}$.
3. Estimate the system volume and required pump-down time from the cycle-time budget.
4. Classify the load surface: sealed, slightly leaky, or porous.
5. Read the candidate ejector's flow curve at the working vacuum level and compare it against the leak flow plus evacuation demand.
6. Select single-stage for sealed loads at deep vacuum, multi-stage otherwise.
7. Confirm the compressed-air supply capacity (pressure and flow at the ejector inlet during operation, including line drops).
8. Specify air-saving control, a blow-off valve, filtration, and a silencer.

### Comparison of Vacuum Generation Approaches

| Criterion | Single-Stage Ejector | Multi-Stage Ejector | Electric Vacuum Pump or Blower |
| --- | --- | --- | --- |
| Peak vacuum | Highest of ejectors | Slightly lower | Up to about -99 kPa (rotary vane) |
| Flow at moderate vacuum | Low | High | High to very high |
| Air efficiency | Low | Moderate to high | Not applicable (electric) |
| On-tool mounting | Yes | Yes | Usually remote |
| Complexity | Low | Moderate | Higher |
| Noise | High without silencer | Moderate with silencer | Moderate |
| Typical use | Sealed parts, fast small cups | Cartons, foam, bags, large grippers | Central systems, palletizing, very high flow |

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Lower flow than the datasheet | Supply pressure sagging under flow; undersized tubing | Measure pressure at the inlet while running; enlarge supply tubing and fittings |
| Peak vacuum below expectation | Stage check elements worn or dirty; silencer clogged | Clean or replace the cartridge; replace the silencer |
| Slow pump-down over time | Suction filter clogging; cup wear | Replace filter; inspect cups and lip seals |
| Whistling or unusual noise | Contaminated or partially blocked stage ports | Clean the unit; verify filtration |
| High air consumption | Air-saving disabled or thresholds too tight; leaking load | Enable and retune hysteresis; improve sealing or use a higher-flow generator |
| Erratic vacuum readings | Moisture or oil in supply air | Add a dryer and coalescing filter |

### Practical Design Tips

- Use the flow curve at the working vacuum for selection, since headline peak flow is measured near zero vacuum.
- Multi-stage units are more sensitive to silencer and exhaust backpressure; keep exhaust paths unobstructed.
- Filter suction-side contaminants at 30-50 µm and supply air at 5 µm or finer [Inference: check the manufacturer specification for the exact rating].
- Run at the manufacturer's optimal supply pressure; excess pressure can reduce performance in some nozzle designs and only wastes air.
- Log evacuation time and supply restart rate per cycle as predictive-maintenance indicators.
- On multi-cup grippers, use zoned ejectors so that a failed cup does not collapse the vacuum in the whole gripper.

### Related Topics

- Ejector Nozzle Geometry and Choked Flow Design
- Air-Saving Circuits and Compressed-Air Energy Cost
- Vacuum Retention Check Valves and Reservoirs
- Vacuum Sensors, Switches, and Flow Monitoring
- Porous-Media and Foam Grippers
- Vacuum Pumps and Regenerative Blowers
- Compressed Air Quality and Conditioning (ISO 8573-1)
- IO-Link Diagnostics for Pneumatic Modules