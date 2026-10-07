## Energy-Saving and Air-Saving Ejector Controls


### Overview

**Air-saving (energy-saving) ejector control** reduces compressed-air consumption by supplying motive air to a vacuum ejector only when vacuum must be generated or restored, rather than continuously. In a typical gripping cycle, an ejector needs to run only long enough to evacuate the cups and volume to the working level; afterward, a check valve can hold vacuum on a sealed part with zero air consumption. Control logic, sensing, and valve hardware coordinate this behavior.

Refresher on the underlying components:

- A **venturi (ejector) vacuum generator** accelerates compressed air through a converging-diverging nozzle, entraining suction flow by momentum exchange. It has no moving parts and responds quickly, but its air consumption is set by the nozzle throat area and supply pressure whenever it is energized.
- A **vacuum check valve** (non-return valve) on the suction side blocks reverse flow so that vacuum is retained in the cup-side volume after the supply is shut off.
- A **vacuum sensor or switch** measures cup-side vacuum and provides the feedback that triggers supply on and off.

**Key Points**

- Compressed air is generally one of the most expensive plant utilities, so an ejector running continuously is a significant recurring cost [Inference: cost depends on compressor type, load, and leakage].
- Savings potential is highest on **sealed, non-porous parts** with long hold times, and lowest on leaky or porous loads where the ejector must run almost continuously.
- Air-saving control requires three elements: a supply valve, a retention check valve, and a vacuum sensing/decision function.
- Hysteresis thresholds must satisfy the required holding force and safety factor at the lower (restart) threshold, not merely at the upper (shutoff) threshold.
- Additional savings come from right-sizing nozzles, running at the optimum supply pressure, using multi-stage ejectors, supply zoning, and system-level leak management.
- Fail-safe behavior and hold time must be validated, since retention depends on leakage, wear, and contamination.

### Energy Basis

#### Compressed-Air Consumption

For a choked converging nozzle, mass flow depends on throat area and supply pressure:

$$\dot{m}_p = C_d A_t p_0 \sqrt{\frac{\gamma}{R T_0}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{\gamma-1}}}$$

Consumption scales approximately linearly with absolute supply pressure and with throat area. Halving throat area roughly halves air consumption, while reducing supply pressure lowers consumption in proportion to absolute pressure (within the ejector's effective operating window).

#### Energy Cost

With $Q_p$ as compressed-air consumption in normal liters per minute and $e_c$ as the specific energy per normal liter:

$$E = Q_p \cdot t \cdot e_c$$

[Inference] A commonly cited rule of thumb is about 0.1 kWh per normal cubic meter of compressed air at roughly 0.6–0.7 MPa, giving $e_c \approx 1 \times 10^{-4}$ kWh/NL; actual values vary with compressor efficiency, part-load behavior, and leakage.

#### Duty Cycle and Savings

Let $t_{on}$ be the time the supply valve is energized in a cycle and $t_{cycle}$ the total cycle time. The duty factor and air saving relative to continuous operation are:

$$D = \frac{t_{on}}{t_{cycle}}, \qquad \text{Saving} = 1 - D$$

**Example**

An ejector consumes $Q_p = 40$ NL/min. In a 6 s pick-and-place cycle with a sealed part, the ejector runs 0.8 s for initial evacuation and then the check valve holds vacuum. Assume no restarts occur during the cycle.

$$D = \frac{0.8}{6} = 0.133$$

Continuous consumption per cycle: $40 \times \dfrac{6}{60} = 4.0$ NL.

Air-saving consumption per cycle: $40 \times \dfrac{0.8}{60} = 0.533$ NL.

$$\text{Saving} = 1 - 0.133 = 86.7\%$$

**Output**

| Mode | Air per cycle | Relative |
| --- | --- | --- |
| Continuous | 4.0 NL | 100% |
| Air-saving | 0.53 NL | 13.3% |

[Inference] Real savings are lower when the part leaks, when a release blow-off also consumes air, or when restart events occur. Values here are illustrative assumptions.

### Control Architecture

```mermaid
flowchart LR
    A[Compressed Air Supply] --> B[Regulator / Filter]
    B --> C[Supply Valve]
    C --> D[Ejector Nozzle]
    D --> E[Silencer]
    D --- F[Suction Port]
    F --> G[Check Valve]
    G --> H[Vacuum Sensor]
    H --> I[Suction Cups]
    B --> J[Blow-Off Valve]
    J --> K[Flow Restrictor]
    K --> H
    H --> L[Controller: Hysteresis Logic]
    L --> C
    L --> J
```

Required elements:

| Element | Role |
| --- | --- |
| Supply valve (2/2 solenoid) | Switches motive air to the ejector on and off |
| Suction check valve | Retains cup-side vacuum while the supply is off |
| Vacuum sensor | Feedback for shutoff and restart decisions |
| Controller (integrated, PLC, or robot I/O) | Executes hysteresis and timing logic |
| Blow-off valve | Provides release and vacuum destruction |

### Control Strategies

#### Hysteresis (Pressure-Band) Control

The most common strategy uses two thresholds. The supply valve closes when vacuum is deeper than $H_{high}$ and reopens when vacuum decays shallower than $H_{low}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="sans-serif" font-size="12">
<text x="400" y="24" text-anchor="middle" font-weight="bold">Hysteresis Air-Saving Cycle (svg_diagram)</text>
<line x1="70" y1="290" x2="760" y2="290" stroke="#333" stroke-width="2" marker-end="url(#as1)" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333" stroke-width="2" marker-end="url(#as1)" />
<text x="415" y="325" text-anchor="middle">Time</text>
<text x="22" y="170" transform="rotate(-90 22 170)" text-anchor="middle">Vacuum depth</text>
<line x1="70" y1="90" x2="760" y2="90" stroke="#2f7d32" stroke-dasharray="6 4" />
<text x="765" y="94" fill="#2f7d32">H_high</text>
<line x1="70" y1="150" x2="760" y2="150" stroke="#b36b00" stroke-dasharray="6 4" />
<text x="765" y="154" fill="#b36b00">H_low</text>
<polyline points="70,290 150,90 300,110 400,150 430,90 580,110 680,150 710,90" fill="none" stroke="#1f5fa8" stroke-width="3" />
<text x="120" y="70" fill="#1f5fa8">Supply ON</text>
<text x="250" y="70">Supply OFF (check valve holds)</text>
<text x="405" y="70" fill="#1f5fa8">ON</text>
<text x="510" y="70">OFF</text>
<text x="675" y="70" fill="#1f5fa8">ON</text>
</svg>

**Threshold rules:**

- Set $H_{high}$ at the vacuum needed for the required holding force plus margin, not at the ejector's maximum; deeper targets waste air and time.
- Set $H_{low}$ so that the holding force at $H_{low}$ still satisfies the safety factor:

$$F_{hold}(H_{low}) = \frac{|H_{low}| \cdot A_{eff}}{S_f} \geq F_{req}$$

- Choose a hysteresis band $\Delta H = H_{high} - H_{low}$ wide enough to prevent valve chatter (commonly 10–20 kPa [Inference: application dependent]) but narrow enough to protect holding force.

**Restart rate on a leaky part:** with retained volume $V_{ret}$ and steady leak flow $Q_{leak}$ (free-air equivalent), the decay time across the band is approximately:

$$t_{decay} \approx \frac{V_{ret}\,\Delta H}{p_{atm}\,Q_{leak}}$$

so the supply restart frequency is roughly $1 / (t_{decay} + t_{recover})$. [Inference: constant-leak, isothermal approximation.]

**Example**

Retained volume $V_{ret} = 0.3$ L, band $\Delta H = 15$ kPa, leak flow $Q_{leak} = 0.6$ L/min:

$$t_{decay} = \frac{0.3 \times 15}{101.3 \times 0.6} = 0.074\ \text{min} \approx 4.4\ \text{s}$$

**Output**

The supply restarts about every 4.4 s plus recovery time. If recovery takes 0.3 s, the duty factor during hold is roughly $0.3 / 4.7 \approx 6.4\%$, a large saving over continuous running, but valve cycles accumulate.

```python
# Hysteresis air-saving controller with leak diagnostics and valve-cycle limiting (illustrative)
import time

H_HIGH = -65.0            # kPa gauge: close supply when vacuum is deeper than this
H_LOW = -50.0             # kPa gauge: reopen supply when vacuum is shallower than this
MIN_OFF_S = 0.2           # minimum off time to limit valve cycling
MAX_RESTARTS_PER_MIN = 30 # leak alarm threshold
PICK_TIMEOUT_S = 1.5      # maximum time to reach H_HIGH on first evacuation

class AirSavingController:
    def __init__(self):
        self.supply_on = False
        self.t_change = 0.0
        self.t_start = None
        self.restarts = []
        self.fault = None

    def start_pick(self, now):
        self.supply_on = True
        self.t_change = now
        self.t_start = now
        self.fault = None
        self.restarts.clear()

    def step(self, vac_kpa, now):
        # vac_kpa is negative gauge pressure; more negative means deeper vacuum
        if self.t_start is None:
            return self.supply_on, self.fault
        if self.supply_on:
            if vac_kpa <= H_HIGH:
                self.supply_on = False
                self.t_change = now
            elif self.fault is None and now - self.t_start > PICK_TIMEOUT_S and vac_kpa > H_LOW:
                self.fault = "pick_timeout"
        else:
            if vac_kpa >= H_LOW and now - self.t_change >= MIN_OFF_S:
                self.supply_on = True
                self.t_change = now
                self.restarts.append(now)
                self.restarts = [t for t in self.restarts if now - t <= 60.0]
                if len(self.restarts) >= MAX_RESTARTS_PER_MIN:
                    self.fault = "excessive_leak"
        return self.supply_on, self.fault

    def end_pick(self):
        self.supply_on = False
        self.t_start = None
```

**Output**

The controller opens the supply on pick start, closes it upon reaching $H_{high}$, reopens on decay to $H_{low}$, and raises `pick_timeout` or `excessive_leak` faults that the robot logic can act upon.

#### Time-Based (Timed Pulse) Control

The supply is energized for a fixed time $t_{pulse}$, then shut off, relying on the check valve to hold vacuum. There is no sensing dependence for the shutoff decision.

- Simple, cheap, no sensor required for control (a sensor is still recommended for presence monitoring).
- Risk: if the pulse is too short, vacuum is insufficient; if too long, air is wasted. Wear and leakage changes are not compensated.
- Suited to highly repeatable sealed parts and stable conditions.

#### Continuous-with-Blocking (Event-Driven) Control

The robot program energizes the supply only from approach to first confirmed vacuum, then de-energizes it; no restart logic. Restart occurs only through a new pick command.

- Lowest air use, but no protection against slow leaks during long transport.
- Requires strict validation of hold time under worst-case leakage and a vacuum-loss interlock.

#### Adaptive and Learning Control

Modern integrated modules measure evacuation time per cycle and adjust thresholds or pulse timing:

- Track pump-down time and set $H_{high}$ or $t_{pulse}$ to a margin above the typical value.
- Detect drifting leak rates and flag maintenance.
- [Inference] Implementation details and algorithms differ by manufacturer; consult product documentation.

#### Strategy Comparison

| Strategy | Air Saving on Sealed Parts | Robustness to Leaks | Complexity | Sensor Needed |
| --- | --- | --- | --- | --- |
| Continuous (no control) | None | High | Lowest | Optional |
| Timed pulse | High | Low | Low | Optional |
| Hysteresis (sensor-based) | High | High | Moderate | Yes |
| Event-driven, single shot | Highest | Low | Low | Recommended |
| Adaptive/learning | High | High | Higher | Yes |

### Hardware Levers

#### Right-Sizing the Nozzle

Air consumption scales with throat area, whereas suction flow scales less than proportionally, so an oversized nozzle wastes air for negligible cycle-time benefit. Size by the evacuation time requirement:

$$t = \frac{V_{total}}{S_{eff}} \ln\left(\frac{p_{atm}}{p_2}\right) \le t_{allowed}$$

Choose the smallest nozzle that meets $t_{allowed}$ with margin, at the working vacuum flow rather than the free-flow rating.

#### Supply Pressure Optimization

Ejectors have an optimum supply pressure (commonly around 0.4–0.6 MPa [Inference: model dependent]), above which vacuum level or suction flow may not improve and can degrade due to nozzle flow effects. Regulating the supply to the datasheet optimum reduces consumption without loss of performance and can be done with a local regulator at the tool or manifold.

#### Multi-Stage Ejectors

Multi-stage designs deliver higher suction flow per unit of compressed air at low to medium vacuum, so evacuation is faster and the on-time shorter. They shine on porous or leaky loads where single-stage units would have to run continuously.

$$\eta_{air}(p_v) = \frac{Q_s(p_v)}{Q_p}$$

Compare candidates by $\eta_{air}$ at the working vacuum level, not at the maximum vacuum.

#### Pulse Blow-Off and Release

Release consumes air too. Control it by:

- Adjustable pulse duration $t_{blow}$ tuned to the minimum that reliably releases the part.
- A flow restrictor in the blow-off line to avoid over-supplying air.
- Placing the blow-off injection point on the cup side of the isolating valve, so the burst fills only the small local volume.

#### Supply Zoning

On multi-cup grippers, use one ejector (or supply valve) per zone so that only the zones covering the part consume air. For format-adjustable grippers, disable zones over empty areas.

$$Q_{air,total} = \sum_{i \in \text{active zones}} Q_{p,i} \cdot D_i$$

#### Local Air Preparation and Line Design

- Minimize pressure drop between the regulator and ejector; pressure sag reduces vacuum and tempts operators to raise supply pressure.
- Use short, adequately sized supply tubing to the tool.
- Use fast, low-leakage valves; a leaking supply valve wastes air continuously.

### Quantifying and Verifying Savings

#### Measurement Points

| Measurement | Method | Purpose |
| --- | --- | --- |
| Compressed-air flow to the tool | Inline thermal mass flow meter | Baseline and after-improvement comparison |
| Supply valve on-time | Controller counter or timer | Duty factor calculation |
| Restart count per pick | Controller counter | Leak indication |
| Pump-down time | Sensor timestamp difference | Nozzle and filter health |
| Decay rate with supply off | Sensor slope | Leak baseline |

#### Annual Savings Estimate

$$E_{saved} = N_{ej} \cdot Q_p \cdot (D_{before} - D_{after}) \cdot h \cdot 60 \cdot e_c$$

with $N_{ej}$ ejectors, $h$ operating hours per year, and $Q_p$ in NL/min.

**Example**

Twelve ejectors, $Q_p = 45$ NL/min, operating $h = 5{,}000$ h per year. Before: continuous ($D = 1.0$). After: hysteresis control on sealed parts with $D = 0.15$. Using $e_c = 1 \times 10^{-4}$ kWh/NL (assumed):

$$E_{saved} = 12 \times 45 \times (1.0 - 0.15) \times 5000 \times 60 \times 1 \times 10^{-4}$$



$$E_{saved} = 12 \times 45 \times 0.85 \times 30{,}000 = 13{,}770{,}000 \times 10^{-4} \approx 13{,}770\ \text{kWh}$$

Sanity check: $12 \times 45 = 540$; $540 \times 0.85 = 459$; $459 \times 5000 \times 60 = 137{,}700{,}000$ NL; multiplied by $10^{-4}$ gives $13{,}770$ kWh.

**Output**

| Quantity | Value |
| --- | --- |
| Energy before | ~16,200 kWh/yr |
| Energy after | ~2,430 kWh/yr |
| Energy saved | ~13,770 kWh/yr |

At an assumed electricity price of 0.15 currency units per kWh, the saving is roughly 2,066 currency units per year. [Inference: values depend on real duty, leakage, compressor efficiency, and electricity price.]

### Decision Logic

```mermaid
flowchart TD
    A[Load characterization] --> B{Part sealed with low leak?}
    B -- Yes --> C{Hold time long relative to evacuation?}
    B -- No, porous or leaky --> D[Use multi-stage ejector or central pump; hysteresis control with restarts]
    C -- Yes --> E[Hysteresis or timed pulse with check valve]
    C -- No --> F[Short cycles: optimize nozzle size and supply pressure]
    E --> G{Safety-critical hold?}
    G -- Yes --> H[Sensor-based hysteresis plus interlock and mechanical retention]
    G -- No --> I[Timed pulse acceptable if validated]
    D --> J[Validate leakage and restart rate]
    F --> J
    H --> J
    I --> J
```

### Interaction with Safety

Air-saving control changes the failure behavior of the gripper:

- With the supply off, vacuum holds only as long as the check valve and cup seals allow. Validate the **hold time** against the worst-case transfer time and stopping distance.
- A vacuum-loss interlock (sensor-based) must stop or control the robot if vacuum drops below a safe threshold, independent of the air-saving logic.
- On loss of compressed air or power, the ejector cannot restore decayed vacuum, so the retained vacuum is the only holding source. Provide mechanical retention where a dropped load is hazardous.
- The supply valve's spring-return state (normally closed) prevents unintended vacuum on power-up but does not maintain vacuum on power loss; the check valve does.
- Safety-related functions may need to follow ISO 13849-1, ISO 10218, and ISO 4414; verify current editions and regional requirements. Behavior varies with component wear, contamination, and leakage, so validate by test under worst-case conditions.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| No air saving observed | Supply valve stays energized, thresholds set beyond reachable vacuum, control disabled | Verify the setpoints, check the logic and parameter download, confirm $H_{high}$ is reachable |
| Supply valve chatters | Hysteresis band too narrow, pulsating supply, noisy sensor | Widen the band, add filtering and on/off delay |
| Frequent restarts | Leaky cup, worn seal, porous part, leaking check valve or fittings | Replace cups, seal or check valve, use a multi-stage ejector or central source |
| Vacuum decays quickly after shutoff | Check valve leakage or contamination | Replace or clean the check valve, add a filter upstream |
| Part drops during transport | $H_{low}$ too shallow, hold time insufficient, unexpected leak | Deepen $H_{low}$, add margin, enable a vacuum-loss interlock |
| Slow pick despite small nozzle | Nozzle undersized or supply pressure too low | Verify pressure at the inlet under flow, choose a larger nozzle or multi-stage unit |
| Air consumption unexpectedly high | Leaking supply valve, oversized nozzle, blow-off too long | Leak-test the valves, resize the nozzle, shorten the blow-off pulse |
| Valve premature wear | High switching frequency from tight hysteresis | Widen the band, add minimum off time, use valves rated for high cycle counts |
| Erratic behavior after commissioning | Sensor placed upstream of the check valve, port lag | Move the sensor to the cup side, shorten the sensing line |
| Air-saving disabled on porous loads | Restart rate exceeds limits, control falls back to continuous | Accept continuous mode with an efficient multi-stage ejector, or change the vacuum source |

### Commissioning Procedure

1. Measure the baseline: air consumption, pump-down time, and hold decay with the supply off.
2. Determine the required vacuum from the holding-force relation $\Delta p = F_{req} S_f / A_{eff}$.
3. Set $H_{high}$ at the required level plus margin, and $H_{low}$ so that the holding force still meets $S_f$.
4. Set the hysteresis band and a minimum off time to limit valve cycling.
5. Test on sealed, marginal, and worst-case leaky parts; record restart rate and hold time.
6. Configure diagnostics: pick timeout, excessive restart count, decay-rate baseline.
7. Validate safety functions (vacuum-loss interlock, hold time under supply loss).
8. Document the settings and measured savings for maintenance traceability.

### Practical Design Tips

- Set thresholds from the holding-force requirement, not from the ejector's maximum vacuum.
- Confirm the retention check valve has low leakage and low cracking pressure before relying on air-saving.
- Trend evacuation time, restart count, and decay rate per cycle; they indicate leaks and wear early.
- Regulate supply pressure at the ejector's optimum instead of the highest available.
- Choose the smallest nozzle that meets cycle time; use multi-stage units for leaky or porous loads.
- Limit valve switching frequency with hysteresis width and minimum off time to protect valve life.
- Use zoning so that inactive cups consume no air.
- Place the vacuum sensor on the cup side of the check valve so that control reflects real cup vacuum.
- Keep an independent vacuum-loss interlock separate from the air-saving logic.

**Conclusion**

Air-saving ejector control replaces continuous operation with demand-driven operation, using a supply valve, a retention check valve, and cup-side vacuum sensing. On sealed parts, savings above 80% are achievable, while leaky or porous loads gain less and benefit more from multi-stage ejectors or central sources. Hysteresis thresholds must be set from holding-force requirements, hold time must be validated for safety, and savings should be verified by measurement rather than assumed.

### Related Topics

- Multi-Stage Ejectors and Efficiency
- Vacuum Sensing, Switches, and Analog Monitoring
- Vacuum Check Valves and Retention-Time Analysis
- Central versus Point-of-Use Vacuum Generation
- Compressed-Air System Leak Detection and Energy Auditing
- Blow-Off and Release Strategies for Delicate Parts
- IO-Link Diagnostics and Parameterization for Vacuum Modules
- Functional Safety of Vacuum Gripping Systems (ISO 13849-1)