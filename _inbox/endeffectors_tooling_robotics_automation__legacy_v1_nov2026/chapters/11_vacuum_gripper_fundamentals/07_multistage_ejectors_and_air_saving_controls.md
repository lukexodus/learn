## Multistage ejectors and air saving controls


### Purpose and Scope

A **multistage ejector** is a pneumatic vacuum generator that places two or more nozzle-and-diffuser stages in series, so that the exhaust of one stage helps entrain additional suction flow in the next. Compared with a single-stage ejector (one nozzle, one diffuser), a multistage design delivers substantially more suction flow at moderate vacuum levels for the same compressed-air consumption. **Air saving controls** are the sensing, valve, and logic functions that switch the compressed-air supply to the ejector off once the required vacuum is established, and restart it only when leakage lets the vacuum decay below a threshold.

This reference covers the working principle of multistage ejectors, the stage architecture and check-flap mechanism, performance characteristics, selection against single-stage designs, the logic and parameterization of air saving (also called energy-saving or auto-shutoff) control, energy and cost analysis, contamination and maintenance aspects, diagnostics, and verification. All numerical examples are illustrative. Maximum vacuum, flow, air consumption, and control parameters vary by manufacturer, model, and supply pressure, so final selection must be validated against the manufacturer's datasheet and verified on the real system.

**Key Points**

- A multistage ejector reuses the energy of the primary jet several times, which raises **suction flow and evacuation speed at moderate vacuum** and lowers **air consumption per unit of suction flow**.
- Air saving control eliminates most of the compressed-air use during the hold phase on tight (non-porous) loads, but gives little benefit on leaky loads.
- The two technologies are complementary: multistage designs evacuate quickly, and air saving stops the air flow once vacuum is reached.
- Both depend on **clean air, clean vacuum-side filtration, and correct thresholds**. Contamination and mis-set hysteresis are the most common causes of degraded performance.

### Working Principle of Multistage Ejectors

#### Single-Stage Recap

In a single-stage ejector, compressed air passes through a converging-diverging nozzle. The resulting high-velocity jet entrains air from the suction port, the mixed stream passes through a diffuser, and static pressure recovers to roughly atmospheric pressure at the exhaust. The ratio of entrained suction flow to motive air flow is limited, because the jet must entrain all suction flow against the full vacuum level in one step.

#### Cascade Principle

A multistage ejector arranges several nozzle-diffuser pairs in series along one flow axis. The primary jet from the compressed-air nozzle entrains flow from the first suction chamber. The combined stream exits the first diffuser still at high velocity and reduced pressure, and acts as the **motive stream** for the second stage, entraining additional flow from a second suction chamber. The same happens at the third stage, and so on.

The staged arrangement works because later stages operate against a **higher absolute pressure** in their suction chambers than the first stage does, so each stage pumps over a smaller pressure ratio. A rough way to express this is that the total compression ratio from the vacuum port to atmosphere is split across stages:

$$\frac{p_{atm}}{p_{vac}} = \prod_{i=1}^{n} r_i$$

where $p_{vac}$ is the absolute pressure at the vacuum port, $n$ is the number of stages, and $r_i$ is the compression ratio of stage $i$ [Inference: this is a conceptual idealization. Real stage interaction involves mixing losses and shared flow, and the manufacturer's measured curves govern].

Because the pressure ratio per stage is smaller, each stage can entrain a larger mass flow per unit of motive flow. The cascaded stages therefore pump the same total suction flow with less compressed air, particularly at low-to-moderate vacuum.

#### Stage Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img">

<title>Three-Stage Ejector Cascade (svg_diagram)</title>

<rect x="0" y="0" width="800" height="360" fill="`#ffffff`" />

<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Three-Stage Ejector Cascade (svg_diagram)</text>

<rect x="30" y="150" width="90" height="50" fill="`#fff4e0`" stroke="`#333333`" stroke-width="1.5" />

<text x="75" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Compressed</text>

<text x="75" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">air inlet (P)</text>

<rect x="120" y="150" width="140" height="50" fill="`#eef3fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="190" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Stage 1</text>

<rect x="260" y="150" width="140" height="50" fill="`#eef3fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="330" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Stage 2</text>

<rect x="400" y="150" width="140" height="50" fill="`#eef3fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="470" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Stage 3</text>

<rect x="540" y="150" width="110" height="50" fill="`#e9f6ec`" stroke="`#333333`" stroke-width="1.5" />

<text x="595" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Exhaust (E)</text>

<text x="595" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">via silencer</text>

<rect x="150" y="70" width="80" height="55" fill="`#f3e9f7`" stroke="`#333333`" stroke-width="1.5" />

<text x="190" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Chamber 1</text>

<text x="190" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">flap closes first</text>

<rect x="290" y="70" width="80" height="55" fill="`#f3e9f7`" stroke="`#333333`" stroke-width="1.5" />

<text x="330" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Chamber 2</text>

<text x="330" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">flap closes next</text>

<rect x="430" y="70" width="80" height="55" fill="`#f3e9f7`" stroke="`#333333`" stroke-width="1.5" />

<text x="470" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Chamber 3</text>

<text x="470" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#111111`">last to deliver</text>

<line x1="190" y1="125" x2="190" y2="150" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ma)" />

<line x1="330" y1="125" x2="330" y2="150" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ma)" />

<line x1="470" y1="125" x2="470" y2="150" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ma)" />

<line x1="40" y1="225" x2="640" y2="225" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ma)" />

<text x="340" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Main flow: motive jet gains mass flow at each stage</text>

<rect x="150" y="290" width="360" height="40" fill="`#ffffff`" stroke="`#333333`" stroke-width="1" />

<text x="330" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Suction chambers connect to the common vacuum port (V)</text>

</svg>

#### Check Flaps and Staged Evacuation

Each suction chamber of a typical multistage ejector is connected to the common vacuum port through a **check flap** (a thin reed or membrane valve). The flaps allow flow from the port into the chamber but block reverse flow.

Operation proceeds in sequence:

1. **At low vacuum** (start of evacuation, large pressure in the vacuum circuit), all chambers are open and all stages pump in parallel, giving the **highest combined suction flow**.
2. **As vacuum rises**, the pressure in the port approaches the level the first-stage chamber can pump to. The later stages, which can only draw down to a shallower vacuum, see the port pressure fall below their capability. Their flaps close, since the stage pressure is now higher than the port pressure on the flap's other side.
3. **At high vacuum**, only the first stage (typically the stage with the strongest vacuum capability) continues to deliver flow, and the curve approaches that of a small single-stage ejector.

The result is an ejector whose capability **adapts to the vacuum level**: very high flow at low vacuum, falling in steps toward the maximum vacuum. This behavior produces the characteristic stepped or shouldered curve of multistage ejectors.

```mermaid
flowchart LR
    A["Vacuum port pressure high (start of evacuation)"] --> B["All chambers open: 3 stages pump in parallel"]
    B --> C["Port pressure falls below stage 3 capability"]
    C --> D["Flap 3 closes, stages 1 and 2 continue"]
    D --> E["Port pressure falls below stage 2 capability"]
    E --> F["Flap 2 closes, stage 1 continues to maximum vacuum"]
```

### Performance Characteristics

#### Characteristic Curve Comparison

The curves relate suction flow $Q_s$ to vacuum level $\Delta p$ at a fixed supply pressure.

| Feature | Single-stage | Multistage |
| --- | --- | --- |
| Free-flow suction rate | Moderate | Significantly higher for similar air use [Inference: gain depends on model] |
| Curve shape | Smooth, monotonic decline | Stepped decline with a shoulder at each stage transition |
| Maximum vacuum | High (typically in the range of about 85% to 93%) [Unverified: model-dependent] | Similar to or slightly lower than a comparable single-stage |
| Evacuation time to moderate vacuum | Longer | Shorter |
| Air consumption per unit suction flow | Higher | Lower |
| Sensitivity to leakage | Vacuum drops sharply with leakage on a small-flow unit | Better tolerance at moderate vacuum because of high flow capacity |
| Tolerance to dirt | Higher | Lower (small passages and flaps) |

#### Operating Point with Leakage

As with any ejector, the vacuum achieved at the cup is set by the intersection of the ejector curve with the leakage curve:

$$Q_s(\Delta p_{op}) = Q_L(\Delta p_{op})$$

For a multistage ejector on a leaky load, the high-flow shoulder of the curve can sustain a **higher operating vacuum** than a single-stage unit consuming the same air. On a tight load with negligible leakage, the operating point approaches the maximum vacuum, where the advantage of multistage designs largely disappears, and the choice is dictated by evacuation time.

#### Efficiency Metric

The air-to-suction ratio introduced for ejectors is

$$\eta_{flow} = \frac{Q_s(\Delta p)}{Q_p}$$

where $Q_p$ is the compressed-air consumption at the rated supply pressure. For multistage ejectors $\eta_{flow}$ is higher at low to moderate $\Delta p$. Compare designs **at the vacuum level of your application**, not at free flow, since a design that is more efficient at 20 kPa may be no better at 70 kPa.

#### Worked Example 1: Evacuation Time Comparison

A system of volume $V = 0.2\ \mathrm{L}$ must reach $\Delta p = 60\ \mathrm{kPa}$.

- Single-stage candidate: effective average pumping speed over the range $Q_{eff,1} = 12\ \mathrm{L/min}$
- Multistage candidate (same air consumption): $Q_{eff,2} = 30\ \mathrm{L/min}$ [illustrative values]

Using

$$t_{ev} \approx \frac{V}{Q_{eff}}\ln\!\left(\frac{p_{atm}}{p_{atm}-\Delta p}\right) \times 60, \qquad \ln\!\left(\frac{101.3}{41.3}\right) = 0.897$$



$$t_{ev,1} = \frac{0.2}{12}\times 0.897 \times 60 = 0.90\ \mathrm{s}, \qquad t_{ev,2} = \frac{0.2}{30}\times 0.897 \times 60 = 0.36\ \mathrm{s}$$

The multistage design is 2.5 times faster in this example. [Inference: the constant-pumping-speed model is simplified, and the real result depends on the stepped curve and where the last flap closes. Use datasheet evacuation times.]

### Selecting Between Single-Stage and Multistage

| Application condition | Preferred type | Reason |
| --- | --- | --- |
| Tight, non-porous parts, small volume, high vacuum needed | Single-stage | Simple, robust, high maximum vacuum |
| Large volume or many cups, fast cycle time | Multistage | Faster evacuation |
| Moderately porous or leaky parts (cardboard, textured surfaces) | Multistage | High flow at moderate vacuum |
| Very porous parts (foam, uncoated paper, wood) | Multistage with large capacity, or blower or pump | Flow demand may exceed ejector capability |
| Dusty or dirty environment, no filtration possible | Single-stage | Fewer small passages and flaps |
| Highest maximum vacuum required (thin, heavy, or smooth parts with low-friction demand) | Single-stage with high-vacuum nozzle | Maximum vacuum |
| Energy cost sensitive | Multistage plus air saving | Lowest air use |
| Compact tool with minimal weight | Either, per datasheet mass and size | Compare mounted size |

**Key Points**

- Select on the **vacuum level and flow required at the real operating point**, not on the highest catalog number.
- Multistage ejectors usually give the best result for medium-vacuum, medium-leakage applications such as cartons and packaging.
- Fully tight, high-vacuum applications often work best with a compact single-stage unit.

### Air Saving Controls

#### Why Air Saving Matters

A continuously running ejector consumes compressed air throughout the cycle, including the hold phase when only a small flow is needed to offset leakage. Compressed air is among the most expensive industrial utilities, because only a small fraction of the electrical energy input to a compressor becomes useful pneumatic energy [Inference: typical overall efficiency is low, and the plant's actual cost per normal cubic meter varies]. On a tight load, most of the air is wasted after the vacuum is established.

#### Basic Principle

Air saving relies on three elements working together:

1. A **vacuum sensor** that measures the vacuum level.
2. A **non-return (check) valve** in the vacuum path that traps the vacuum when the nozzle supply stops.
3. A **supply valve** (solenoid or pilot-operated) that switches compressed air to the nozzle.

When the measured vacuum exceeds an upper threshold, the supply valve closes. The check valve retains the vacuum, which then decays slowly through leakage. When the vacuum drops below a lower threshold, the supply valve opens and the ejector restores the vacuum.

#### Threshold and Hysteresis Parameters

| Parameter | Common name | Meaning |
| --- | --- | --- |
| $H_{off}$ | Upper threshold, switch-off point, setpoint | Vacuum level at which the supply valve closes |
| $H_{on}$ | Lower threshold, restart point | Vacuum level at which the supply valve reopens |
| $h = H_{off} - H_{on}$ | Hysteresis | Difference between the two thresholds |
| $\Delta p_{req}$ | Required vacuum | Minimum vacuum from the holding force calculation, with safety factor |
| $\Delta p_{max}$ | Maximum vacuum | Ejector capability on a sealed load |

The thresholds must satisfy the ordering

$$\Delta p_{req} < H_{on} < H_{off} \le \Delta p_{max}$$

with enough margin between $\Delta p_{req}$ and $H_{on}$ to cover sensor accuracy, control scan delay, and any decay that occurs during the restart evacuation.

#### Control Logic

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Evacuating: Vacuum ON command
    Evacuating --> Holding: Vacuum reaches H_off, supply valve closes
    Holding --> Evacuating: Vacuum falls below H_on, supply valve reopens
    Evacuating --> Fault: Time limit exceeded without reaching H_off
    Holding --> Releasing: Vacuum OFF command
    Evacuating --> Releasing: Vacuum OFF command
    Releasing --> Idle: Blow-off complete
    Fault --> Idle: Reset
```

Typical additional elements of the logic:

- **Evacuation time monitor:** A timer starts when the supply valve opens. If $H_{off}$ is not reached within a limit, a "part not gripped" or leakage fault is flagged.
- **Part-present signal:** A digital output that is true when vacuum is above a separate part-detect threshold $H_{pd}$ (set below $H_{on}$ but above the vacuum reached with no part).
- **Leakage or restart counter:** A count of supply-valve restarts per hold period, used as a leak indicator.
- **Blow-off control:** Timed or sensor-terminated pulse after the vacuum-off command.

#### Duty Fraction and Air Use

During the hold phase, the vacuum decays from $H_{off}$ toward $H_{on}$ with leakage. With a simple exponential decay model with time constant $\tau = V/Q_L$ (volume over leakage flow), the off-time between restarts is

$$t_{off} \approx \tau\,\ln\!\left(\frac{H_{off}}{H_{on}}\right)$$

The on-time $t_{on}$ is the time to recharge from $H_{on}$ to $H_{off}$, which the ejector curve determines. The nozzle duty fraction during holding is

$$D = \frac{t_{on}}{t_{on}+t_{off}}$$

and the average air consumption during holding is $Q_{avg} = D\,Q_p$. [Inference: this linear-leakage exponential model is a first approximation, and real decay often differs because leakage depends on vacuum level. Measure the decay curve.]

**Worked Example 2: Restart Interval and Duty Fraction**

- Volume $V = 0.1\ \mathrm{L}$, leakage flow referred to the vacuum level $Q_L = 0.5\ \mathrm{L/min}$, so $\tau = 0.1/0.5 = 0.2\ \mathrm{min} = 12\ \mathrm{s}$
- $H_{off} = 75\ \mathrm{kPa}$, $H_{on} = 65\ \mathrm{kPa}$

$$t_{off} \approx 12 \times \ln\!\left(\frac{75}{65}\right) = 12 \times 0.143 = 1.72\ \mathrm{s}$$

If the recharge takes $t_{on} = 0.1\ \mathrm{s}$:

$$D = \frac{0.1}{0.1 + 1.72} = 0.055$$

The nozzle runs for about 5.5% of the hold time, so average hold-phase air use is about 5.5% of continuous operation. If the leakage were ten times larger ($\tau = 1.2\ \mathrm{s}$, $t_{off} = 0.17\ \mathrm{s}$), the duty fraction would rise to $D = 0.1/(0.1+0.17) = 0.37$, which shows how quickly the benefit shrinks with leakage.

#### Choosing Thresholds

| Consideration | Guidance |
| --- | --- |
| Minimum required vacuum | Set $H_{on}$ above $\Delta p_{req}$ by a margin that covers sensor error, transients, and decay during restart |
| Hysteresis width | Wide enough to avoid rapid valve cycling (chatter), narrow enough that the holding force stays within a stable band |
| Valve life | Each restart counts as a valve cycle, so very narrow hysteresis shortens solenoid life |
| Maximum vacuum | Set $H_{off}$ below the ejector's actual maximum on the real part, otherwise the supply valve may never close |
| Part variation | Use thresholds tested on the worst-case part and worn cups |
| Dynamic events | Allow extra margin for acceleration, since holding force is evaluated at the lowest vacuum in the band, that is $H_{on}$ |

A key principle is that **holding force must be verified at $H_{on}$**, not at $H_{off}$, because the vacuum fluctuates between the two levels during a hold.

**Worked Example 3: Verifying the Margin at the Lower Threshold**

- Required vacuum from holding force calculation with safety factor: $\Delta p_{req} = 45\ \mathrm{kPa}$
- Chosen thresholds: $H_{off} = 70\ \mathrm{kPa}$, $H_{on} = 58\ \mathrm{kPa}$
- Margin at the lower threshold: $58 - 45 = 13\ \mathrm{kPa}$, or about 29% above the requirement

This margin must cover sensor tolerance (for example, $\pm 3\ \mathrm{kPa}$), response delay, and a possible vacuum drop during the dynamic phase. It is adequate in this example.

### Types of Air Saving Implementations

| Implementation | Description | Characteristics |
| --- | --- | --- |
| Electronic (sensor and controller on the ejector) | Integrated sensor, microcontroller, and solenoid | Adjustable thresholds, diagnostics, IO-Link access, most flexible |
| External (PLC-based) | PLC reads a vacuum sensor and drives a valve | Fully customizable logic, but adds scan-time latency and wiring |
| Pneumatic self-regulating | Pneumatic valve closes supply when vacuum reaches a mechanical setpoint | No electronics, fixed behavior, limited diagnostics |
| Combined with vacuum reservoir | Buffer volume increases the trapped vacuum | Longer off-time, but longer evacuation and release |

**Pneumatic self-regulating designs** use the vacuum level to move a diaphragm or piston that closes the supply path. They need no electrical signals, but the thresholds are fixed or only mechanically adjustable, and diagnostic data are not available [Inference: behavior varies by design].

**Electronic designs** are the usual choice for robot tooling, because thresholds can be changed per part recipe and the same device reports vacuum level, cycle counts, and fault status.

### Integrated Compact Multistage Ejectors with Air Saving

A typical compact end-effector unit combines the following in one housing:

| Element | Function |
| --- | --- |
| Multistage ejector body | Vacuum generation |
| Supply valve (normally closed or normally open) | Admits compressed air to the nozzle |
| Check valve | Holds vacuum when supply is off |
| Blow-off valve and throttle | Release pulse for fast, controlled detachment |
| Vacuum sensor | Level measurement |
| Controller and interface | Thresholds, outputs, IO-Link or digital I/O |
| Silencer | Noise reduction |
| Filter (optional integrated) | Contamination protection |

**Valve behavior on power failure** is a design choice:

- **Normally closed supply valve:** On power loss the nozzle stops and the check valve holds the vacuum for a short time. Air use is minimal, but vacuum decays.
- **Normally open supply valve:** On power loss the ejector keeps running, which maintains vacuum while air is available. This design costs air, but is more fail-safe for dropped loads [Inference: it protects against electrical loss but not against loss of compressed air].

Selection should follow the risk assessment, and the behavior should be verified on the actual device.

### Energy and Cost Analysis

#### Air Consumption Estimate

The average air consumption over a cycle with air saving is

$$Q_{avg} = Q_p\,\frac{t_{ev} + D\,t_{hold} + t_{blow}\cdot\kappa}{t_{cycle}}$$

where $t_{ev}$ is the evacuation time, $t_{hold}$ the hold time, $t_{blow}$ the blow-off duration, and $\kappa = Q_{blow}/Q_p$ the ratio of blow-off flow to nozzle flow.

#### Worked Example 4: Annual Savings

- Ejector consumption $Q_p = 80\ \mathrm{NL/min}$ at the operating pressure
- Cycle time 6 s, hold phase 4 s, evacuation 0.3 s, blow-off 0.2 s with $\kappa = 0.5$
- Duty fraction during hold $D = 0.05$

Without air saving, the ejector runs for about 4.5 s of the 6 s cycle:

$$Q_{avg,no} = 80 \times \frac{4.5}{6} = 60\ \mathrm{NL/min}$$

With air saving:

$$Q_{avg,as} = 80\times\frac{0.3 + 0.05\times4 + 0.5\times0.2}{6} = 80\times\frac{0.6}{6} = 8.0\ \mathrm{NL/min}$$

The average flow falls by $52\ \mathrm{NL/min}$, a reduction of about 87%. For continuous operation of 6000 hours per year:

$$\Delta V = 52\ \mathrm{NL/min} \times 60 \times 6000\ \mathrm{h} = 1.87\times10^{7}\ \mathrm{NL} = 18{,}700\ \mathrm{Nm^3}$$

If the plant's compressed-air cost is, for example, $0.02 per normal cubic meter (an assumed figure that varies widely by plant), the saving is about $374 per year per ejector. A cell with dozens of ejectors multiplies this accordingly. [Inference: the cost per normal cubic meter depends on compressor efficiency, electricity price, pressure level, and leakage losses. Use measured plant data.]

### Limits and Trade-Offs of Air Saving

| Limitation | Explanation | Countermeasure |
| --- | --- | --- |
| Little saving on leaky loads | Duty fraction approaches 1 when leakage is high | Use a high-flow multistage ejector, lower vacuum targets, or an alternative vacuum source |
| Valve wear | Each restart cycles the solenoid | Widen hysteresis, use rated long-life valves, monitor counters |
| Vacuum fluctuation | Holding force varies between $H_{on}$ and $H_{off}$ | Verify at $H_{on}$, and use a buffer volume if needed |
| Decay on air loss | Check valve gives only short-term hold | Redundancy and mechanical support for hazardous loads |
| Check-valve leakage | Worn or dirty check valves speed decay | Maintenance, filter, and leak-down tests |
| Slow release | Trapped vacuum in a large volume delays release | Blow-off valve sized to the volume |
| Sensor drift | Wrong thresholds lead to premature loss or wasted air | Periodic verification and recalibration where possible |
| Added complexity | Parameters and logic to commission | Standard parameter sets per part class, and parameter backup |

### Multistage Ejector Limitations

- **Contamination sensitivity:** The small passages and thin check flaps clog or stick with dust, oil mist, or liquid. Install a vacuum-side filter and use clean, dry compressed air.
- **Orientation and vibration:** Some designs with floating flaps or elements should be mounted in the manufacturer's recommended orientation [Inference: verify in the datasheet].
- **Lower tolerance of back-pressure:** Exhaust blockage or an undersized silencer degrades staged operation significantly, because each stage depends on a clear exhaust path.
- **Stepped curve:** The shoulders in the characteristic can produce slightly irregular evacuation speed near the stage transitions. This is normal and should be read from the datasheet curve.
- **Noise character:** Multistage designs may produce a different noise spectrum, and noise levels vary with silencer design and supply pressure.
- **Cost and size:** Multistage units are usually larger and more expensive than single-stage units of similar vacuum capability [Unverified: model-dependent].

### Compressed Air Supply and Installation

| Item | Guidance |
| --- | --- |
| Supply pressure | Operate at the datasheet optimum, usually regulated near the ejector. Higher pressure usually raises air use without improving vacuum |
| Regulator and line | Place the regulator close to the ejector, with a line sized for peak flow to avoid inlet pressure collapse |
| Air quality | Clean, dry air to the specified ISO 8573-1 class, with a filter upstream of the ejector |
| Vacuum filter | Fit between cups and ejector, and size for the flow rate to avoid a pressure drop that limits flow |
| Silencer | Keep clear, and size for the flow. A blocked silencer affects all stages |
| Tubing | Short, rigid, large-bore hose from cups to ejector to minimize volume and flow resistance |
| Tool changers | Check air passage cross-section and flow capacity, since restrictive passages reduce inlet pressure |

### Condition Monitoring and Diagnostics

Air saving controllers and multistage ejectors generate useful diagnostic data when sensors and counters are available.

| Indicator | Normal behavior | Deviation and likely causes |
| --- | --- | --- |
| Evacuation time to $H_{off}$ | Stable for the same part | Rising: clogged filter, worn cups, leaks, flap sticking, low supply pressure |
| Restart rate during hold | Low and stable for tight parts | Rising: cup wear, leaking fittings, check-valve leakage |
| Nozzle duty fraction | Low on tight loads | Rising: leakage growth |
| Maximum vacuum reached | Stable | Falling: nozzle wear, exhaust blockage, flap leakage |
| Supply pressure at inlet | At the setpoint | Falling: regulator drift, supply restriction |
| Supply valve cycle count | Within rated life | Near rating: plan replacement |
| Pick-fail count | Low | Rising: misalignment, gripper wear, wrong part |
| Release time | Stable | Rising: blocked blow-off path, filter clogging |

**Baseline practice:** At commissioning with new cups, clean filters, and nominal supply pressure, record evacuation time, restart rate, duty fraction, and maximum vacuum for each part class. Trend these values and alarm on relative drift, not only on absolute thresholds, because part and temperature variations shift absolute values.

### Python Helper for Air Saving Analysis

```python
"""Air saving duty and savings estimator (illustrative)."""
import math


def hold_off_time_s(volume_l: float, leak_lpm: float,
                    h_off_kpa: float, h_on_kpa: float) -> float:
    tau_s = (volume_l / leak_lpm) * 60.0
    return tau_s * math.log(h_off_kpa / h_on_kpa)


def duty_fraction(t_on_s: float, t_off_s: float) -> float:
    return t_on_s / (t_on_s + t_off_s)


def average_flow_lpm(q_p_lpm: float, t_ev_s: float, d_hold: float,
                     t_hold_s: float, t_blow_s: float, kappa: float,
                     t_cycle_s: float) -> float:
    return q_p_lpm * (t_ev_s + d_hold * t_hold_s + kappa * t_blow_s) / t_cycle_s


def check_margin(h_on_kpa: float, dp_req_kpa: float, sensor_tol_kpa: float) -> float:
    return (h_on_kpa - sensor_tol_kpa) - dp_req_kpa


if __name__ == "__main__":
    t_off = hold_off_time_s(0.1, 0.5, 75.0, 65.0)
    d = duty_fraction(0.1, t_off)
    print(f"t_off = {t_off:.2f} s, duty fraction = {d:.3f}")

    q_no = 80.0 * 4.5 / 6.0
    q_as = average_flow_lpm(80.0, 0.3, 0.05, 4.0, 0.2, 0.5, 6.0)
    print(f"Average flow without air saving: {q_no:.1f} NL/min")
    print(f"Average flow with air saving:    {q_as:.1f} NL/min")
    print(f"Reduction: {100.0 * (1.0 - q_as / q_no):.0f} %")

    margin = check_margin(58.0, 45.0, 3.0)
    print(f"Vacuum margin at H_on (after sensor tolerance): {margin:.1f} kPa")
```

**Output**

Representative output (consistent with the worked examples):

```text
t_off = 1.72 s, duty fraction = 0.055
Average flow without air saving: 60.0 NL/min
Average flow with air saving:    8.0 NL/min
Reduction: 87 %
Vacuum margin at H_on (after sensor tolerance): 10.0 kPa
```

### Safety and Fail-Safe Considerations

- **Check-valve hold time is limited.** It gives a short delay after loss of compressed air or power, and the delay depends on leakage and volume. Measure the decay time and compare it with the time the system needs to reach a safe state.
- **Air saving reduces energy, and increases dependence on the sensor and check valve.** A failed sensor or a leaking check valve may cause holding force to fall without obvious warning, so monitor restart rate and include a vacuum-loss alarm that stops or slows the robot.
- **Redundancy for hazardous loads:** Use independent ejectors and sensors per cup circuit, mechanical support, and reduced-acceleration modes on vacuum warning.
- **Compressed air safety:** Do not direct exhaust or blow-off at people, and use silencers and guards.
- **Safety function boundary:** Vacuum monitoring and air saving logic are not certified safety functions. Where a risk assessment requires one, use components and architectures validated to the applicable functional safety standards (for example ISO 13849-1), and confirm regional requirements [Inference].

### Commissioning and Verification

| Test | Method | Pass criterion |
| --- | --- | --- |
| Supply pressure | Measure at the ejector inlet during operation | At the datasheet optimum, within tolerance |
| Evacuation time | Valve on to $H_{off}$ with the real cups, tubing, and part | At or below the cycle target with margin |
| Maximum vacuum | Seal the cups on a flat plate, record steady vacuum | Within the datasheet range, and above $H_{off}$ |
| Decay test | Close the supply with the part held, record vacuum versus time | Decay rate gives acceptable restart interval and hold time |
| Threshold verification | Run the full cycle and log the vacuum band | Vacuum stays between $H_{on}$ and $H_{off}$, no chatter |
| Holding force at lower threshold | Pull-off and shear tests with vacuum at $H_{on}$ | Force at or above the requirement including safety factor |
| Worst-case test | Worn cups, partly clogged filter, minimum supply pressure, worst part | Requirements still met |
| Power and air loss test | Remove electrical power and air supply separately | Part retention or controlled behavior as designed |
| Release test | Blow-off at the target part | Clean release without displacing the part |
| Baseline recording | Store evacuation time, restart rate, duty fraction | Reference for diagnostics |

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Choosing multistage for a very dirty, unfiltered environment | Flap sticking, clogged passages, lost performance | Add a vacuum filter, or choose a more robust single-stage unit |
| Setting $H_{on}$ too close to $\Delta p_{req}$ | Holding force dips below requirement during decay or dynamic events | Add margin for sensor error, delay, and transients |
| Setting $H_{off}$ above achievable vacuum | Supply valve never closes, so no air is saved | Set $H_{off}$ below the verified maximum on the real part |
| Hysteresis too narrow | Valve chatter, short solenoid life | Widen the band and monitor counters |
| Verifying holding force only at $H_{off}$ | Overestimated margin | Verify at $H_{on}$ |
| Expecting savings on leaky loads | Little or no reduction in air use | Measure leakage first, and consider higher-flow generation |
| Ignoring the exhaust path | Back-pressure reduces staged performance | Keep the silencer clear and correctly sized |
| Running above the optimum supply pressure | Higher air use without better vacuum | Regulate to the datasheet optimum |
| No evacuation-time timeout | Undetected failed picks | Add a time limit and fault output |
| Relying on the check valve as a safety measure | Drop on loss of air | Redundancy and mechanical support |
| No baseline data | Gradual degradation unnoticed | Record and trend commissioning values |

### Quick-Reference Checklist

1. Derive the required vacuum and force from the holding force calculation, with safety factor.
2. Measure or estimate leakage on the real part and surface.
3. Decide between single-stage and multistage using the required flow at the operating vacuum and the cleanliness of the environment.
4. Overlay the datasheet curve at the actual supply pressure with the leakage curve, and confirm the operating point.
5. Check evacuation time for the real volume against the cycle target.
6. Set $H_{off}$ below the verified maximum vacuum and $H_{on}$ above $\Delta p_{req}$ with margin, then verify holding force at $H_{on}$.
7. Provide a vacuum-side filter, clean dry air, a clear silencer, and short rigid tubing.
8. Add timeout, part-present, and vacuum-loss monitoring, and decide the valve failure state from the risk assessment.
9. Verify decay, restart behavior, release, and worst-case conditions on the real system.
10. Record a baseline and trend evacuation time, restart rate, and duty fraction.

**Key Points**

- Multistage ejectors cascade several nozzle-diffuser stages with check flaps, which gives **high suction flow at low to moderate vacuum** and lower air use per unit of flow, with a stepped characteristic curve.
- Single-stage ejectors remain preferred for tight loads needing the highest vacuum, and for contaminated environments.
- Air saving combines a **vacuum sensor, a check valve, and a supply valve** with two thresholds, and can cut compressed-air use by a large factor on tight loads.
- The key design rules are $\Delta p_{req} < H_{on} < H_{off} \le \Delta p_{max}$ and verification of holding force at $H_{on}$.
- Savings fall rapidly as leakage rises, so leakage on the real part decides whether air saving is worthwhile.
- Filtration, clean air, a clear exhaust, and baseline-based diagnostics maintain performance over the life of the system.

**Conclusion**

Multistage ejectors and air saving controls address the two main weaknesses of simple ejector systems: limited suction flow at moderate vacuum and continuous compressed-air consumption. The cascade of nozzle stages and check flaps raises evacuation speed and air efficiency where leakage is moderate, while threshold-based supply switching with a check valve removes most of the air use during holding on tight loads. A sound design matches the ejector curve to the measured leakage, sets thresholds with margin and verifies holding force at the lower threshold, protects the small internal passages with filtration, and monitors evacuation time and restart rate to detect degradation. Manufacturer data and on-system verification remain the final authority, and hazardous loads require redundancy and certified safety architectures beyond these controls.

**Next Steps**

- Obtain the characteristic curves of candidate single-stage and multistage ejectors at the plant supply pressure, and overlay measured leakage curves from the real parts.
- Measure decay on the prototype and choose $H_{on}$ and $H_{off}$ to balance air savings, valve life, and holding margin.
- Define a baseline and condition-monitoring plan using evacuation time, restart rate, duty fraction, and supply pressure.
- Evaluate decentralized placement and redundant circuits for safety-relevant loads.

**Related Topics**

- Vacuum generation with ejectors
- Holding force calculation and safety factors
- Vacuum cup types, materials, and selection
- Electric vacuum pumps and regenerative blowers
- Vacuum sensing, switches, and part-present detection
- Compressed-air quality, filtration, and ISO 8573-1
- Energy-saving control and compressed-air cost analysis
- Foam grippers and area grippers for porous surfaces
- Gripper diagnostics and condition data