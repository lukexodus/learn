## Vacuum Accumulators and Tanks

A vacuum accumulator (also called a vacuum reservoir, vacuum receiver, or vacuum tank) is a sealed vessel that stores a volume of gas at sub-atmospheric pressure. In a vacuum gripper it sits between the vacuum generator and the suction cups. It supplies a burst of vacuum on demand, smooths pressure fluctuations, extends hold time, and reduces generator cycling. This reference covers the physics, sizing, topologies, hardware, controls, and failure modes of vacuum tanks in robotic end-effectors.

---

### Role in Vacuum Gripper Systems

A **vacuum generator** is either an **ejector** (a Venturi-type device that uses compressed air to entrain gas from the vacuum port) or a **vacuum pump** (vane, diaphragm, claw, or blower type). It has a finite volumetric flow capacity that falls as the vacuum level deepens. Suction cups, tubing, and valves form the **gripper system volume** $V_s$, which is vented to atmosphere at every release and must be re-evacuated at every pick.

A tank decouples *when* gas is removed from *when* vacuum is needed.

| Function | Mechanism | Benefit |
| --- | --- | --- |
| Fast vacuum on demand | Pre-evacuated volume equalizes with the cups on valve opening | Shorter pick response than a generator alone |
| Surge capacity | Stored volume absorbs a transient inflow (leaky or porous surfaces) | Higher usable vacuum during contact |
| Hold-up on supply loss | A check valve traps vacuum in the tank | Time to complete a motion or place the part safely |
| Reduced generator cycling | Larger hysteresis dwell time between starts | Longer pump life, lower compressed-air use |
| Pulsation smoothing | Volume damps diaphragm- or vane-pump ripple | Steadier sensor readings and switching |
| Energy saving | Ejector switches off while the tank holds vacuum | Lower compressed-air consumption |

**Key Points**

- A tank stores *capacity*, not vacuum depth. Depth is set by the generator's achievable vacuum.
- The benefit depends on isolating the tank from the cups with a valve and keeping the flow path (valve and tubing) unrestrictive.
- A tank on the end-effector adds mass and inertia, which counts against the robot's rated payload.

---

### Terminology and Units

Vacuum is quoted in several ways. Mixing gauge and absolute values is a common source of sizing errors, because all gas-law calculations require **absolute** pressure.

| Quantity | Relationship |
| --- | --- |
| Absolute pressure | $p_{abs} = p_{atm} + p_{gauge}$ (gauge is negative for vacuum) |
| Standard atmosphere | 101.325 kPa = 1013.25 mbar = 760 Torr = 29.92 inHg |
| −60 kPa gauge | ≈ 41.3 kPa abs ≈ 310 Torr |
| −80 kPa gauge | ≈ 21.3 kPa abs ≈ 160 Torr |
| −90 kPa gauge | ≈ 11.3 kPa abs ≈ 85 Torr |
| "% vacuum" | $100 \cdot (p_{atm}-p_{abs})/p_{atm}$ (vendor-dependent convention) |

Throughout this reference, $p_{atm} = 101.3$ kPa is used. Local atmospheric pressure varies with weather and altitude, which changes the differential available for holding force.

**Symbols used**

- $V_t$: tank volume (L)
- $V_s$: gripper system volume (cups, tubing, valve internal volume) (L)
- $p_t$: tank absolute pressure before connection (kPa)
- $p_f$: absolute pressure after equalization (kPa)
- $S_{eff}$: effective pumping speed of the generator (L/min)
- $Q_L$: leakage throughput, expressed as pressure × volume per time (kPa·L/min)
- $C$: conductance of the flow path between tank and cups (L/s)

---

### Physics of Vacuum Reservoirs

#### Gas-Law Basis

For slow processes at constant temperature (isothermal), Boyle's law applies:

$$p_1 V_1 = p_2 V_2$$

For fast transients, where the gas does not exchange heat with the walls, a polytropic relation $pV^n = \text{const}$ with $1 \le n \le 1.4$ is more accurate. [Inference] In most gripper-scale systems the isothermal assumption gives a reasonable first estimate, and the temperature transient is small relative to other uncertainties such as valve flow and leakage.

#### Equalization Pressure

When a valve connects a pre-evacuated tank ($V_t$, $p_t$) to a gripper system volume ($V_s$) at atmosphere, the final common pressure is the volume-weighted mean:

$$p_f = \frac{p_t V_t + p_{atm} V_s}{V_t + V_s}$$

Solving for the tank volume needed to reach a target pressure $p_f$:

$$V_t = V_s \cdot \frac{p_{atm} - p_f}{p_f - p_t}$$

The ratio $V_t / V_s$ rises steeply as the target $p_f$ approaches $p_t$. A tank can never deliver a vacuum deeper than its own starting level.

#### Tank Pressure Rise per Pick

After each pick-and-release, the tank has lost some of its vacuum to the system volume. Neglecting generator action during the pick:

$$\Delta p_{pick} = \frac{V_s\,(p_{atm}-p_t)}{V_t + V_s}$$

The number of picks the tank supports before the generator must restart is approximately $\Delta p_h / \Delta p_{pick}$, where $\Delta p_h$ is the hysteresis band.

#### Evacuation Time

For a generator with constant effective speed $S_{eff}$, the time to pump a volume $V$ from $p_i$ to $p_f$ is:

$$t = \frac{V}{S_{eff}} \ln\frac{p_i}{p_f}$$

This is optimistic for ejectors and most pumps, because pumping speed falls as the vacuum deepens. Manufacturer evacuation-time data (time to evacuate a reference volume to a given vacuum) should take precedence over this estimate.

#### Response Time (Flow-Limited)

Once the valve opens, the cup-side pressure approaches the tank pressure with a time constant set by the path conductance:

$$p_c(t) = p_t + (p_{atm}-p_t)\,e^{-t/\tau}, \qquad \tau = \frac{V_s}{C}$$

The model is simplified. At large pressure ratios the flow is choked (approximately constant mass flow), so the early part of the pressure drop is closer to linear in time than exponential. Valve and tubing restrictions often dominate over tank volume in determining pick response.

#### Leakage and Hold Time

For orifice-like leaks, flow becomes choked when the downstream-to-upstream pressure ratio falls below about 0.53. This corresponds to roughly 53.5 kPa abs or lower when the upstream side is atmosphere. In that regime the leakage throughput $Q_L$ is approximately constant, and the pressure rises linearly:

$$t_{hold} = \frac{V_t\,(p_{limit} - p_{start})}{Q_L}$$

Leaks that are laminar or porous (for example, porous cartons or foam) do not follow constant-throughput behavior. Hold time for those cases should be measured.

#### Required Vacuum for Holding

The minimum useful vacuum level (which sets $p_{limit}$) comes from the holding force requirement. For a vertical lift with suction-force-only holding (no friction credit):

$$\Delta p_{req} = \frac{SF \cdot m\,(g + a)}{n \cdot A_{eff}}$$

where $SF$ is the safety factor, $m$ the part mass, $a$ the peak acceleration, $n$ the number of cups, and $A_{eff}$ the effective cup area.

**Example**

For $m = 10$ kg, $a = 5$ m/s², $SF = 2$, $n = 4$, and 50 mm diameter cups ($A = \pi(0.025)^2 \approx 1.96\times10^{-3}$ m²):

$$\Delta p_{req} = \frac{2 \cdot 10 \cdot 14.81}{4 \cdot 1.96\times10^{-3}} \approx 37.7\ \text{kPa}$$

The physical minimum is therefore about −38 kPa gauge. Alarm and refill thresholds are typically set deeper than this minimum to leave margin for cup wear, surface variation, and dynamic loads.

---

### System Topologies

#### Ejector-Fed Reservoir

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" font-family="Arial, Helvetica, sans-serif" font-size="14">

<title>Ejector-Fed Vacuum Reservoir Layout (svg_diagram)</title>

<rect width="900" height="320" fill="`#ffffff`" />

<text x="450" y="24" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Ejector-Fed Vacuum Reservoir Layout (svg_diagram)</text>

<rect x="20" y="140" width="120" height="70" rx="6" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="2" />

<text x="80" y="170" text-anchor="middle" fill="`#111111`">Vacuum Cups</text>

<text x="80" y="190" text-anchor="middle" fill="`#111111`">(Vs)</text>

<rect x="170" y="140" width="100" height="70" rx="6" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<text x="220" y="170" text-anchor="middle" fill="`#111111`">Vacuum</text>

<text x="220" y="190" text-anchor="middle" fill="`#111111`">Valve</text>

<rect x="300" y="140" width="140" height="70" rx="30" fill="`#e6f7e6`" stroke="`#222222`" stroke-width="2" />

<text x="370" y="170" text-anchor="middle" fill="`#111111`">Vacuum Tank</text>

<text x="370" y="190" text-anchor="middle" fill="`#111111`">(Vt)</text>

<rect x="470" y="140" width="100" height="70" rx="6" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<text x="520" y="170" text-anchor="middle" fill="`#111111`">Check</text>

<text x="520" y="190" text-anchor="middle" fill="`#111111`">Valve</text>

<rect x="600" y="140" width="100" height="70" rx="6" fill="`#f3e8fd`" stroke="`#222222`" stroke-width="2" />

<text x="650" y="170" text-anchor="middle" fill="`#111111`">Ejector</text>

<text x="650" y="190" text-anchor="middle" fill="`#111111`">(generator)</text>

<rect x="730" y="140" width="140" height="70" rx="6" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<text x="800" y="170" text-anchor="middle" fill="`#111111`">Exhaust /</text>

<text x="800" y="190" text-anchor="middle" fill="`#111111`">Silencer</text>

<line x1="140" y1="175" x2="168" y2="175" stroke="`#222222`" stroke-width="2" marker-end="url(#arr)" />

<line x1="270" y1="175" x2="298" y2="175" stroke="`#222222`" stroke-width="2" marker-end="url(#arr)" />

<line x1="440" y1="175" x2="468" y2="175" stroke="`#222222`" stroke-width="2" marker-end="url(#arr)" />

<line x1="570" y1="175" x2="598" y2="175" stroke="`#222222`" stroke-width="2" marker-end="url(#arr)" />

<line x1="700" y1="175" x2="728" y2="175" stroke="`#222222`" stroke-width="2" marker-end="url(#arr)" />

<rect x="320" y="50" width="100" height="40" rx="6" fill="`#ffffff`" stroke="`#222222`" stroke-width="2" />

<text x="370" y="75" text-anchor="middle" fill="`#111111`">Vacuum Sensor</text>

<line x1="370" y1="90" x2="370" y2="140" stroke="`#222222`" stroke-width="2" />

<rect x="590" y="50" width="120" height="40" rx="6" fill="`#ffffff`" stroke="`#222222`" stroke-width="2" />

<text x="650" y="75" text-anchor="middle" fill="`#111111`">Compressed Air</text>

<line x1="650" y1="90" x2="650" y2="138" stroke="`#222222`" stroke-width="2" marker-end="url(#arr)" />

<text x="450" y="250" text-anchor="middle" fill="`#111111`">Arrows show the direction of gas removal (cups toward exhaust).</text>

<text x="450" y="274" text-anchor="middle" fill="`#111111`">The tank is pre-evacuated between picks; opening the vacuum valve equalizes tank and cups.</text>

<text x="450" y="298" text-anchor="middle" fill="`#111111`">The check valve traps tank vacuum when the ejector is off or supply air is lost.</text>

</svg>

#### Pick Cycle Sequence

```mermaid
sequenceDiagram
    participant C as Controller
    participant G as Vacuum Generator
    participant T as Vacuum Tank
    participant V as Gripper Valve
    participant U as Cups
    G->>T: Evacuate tank between picks
    T-->>C: Vacuum sensor reports ready level
    C->>G: Stop generator at p_off
    C->>V: Open valve at part contact
    T->>U: Pressure equalizes through valve
    U-->>C: Cup vacuum confirms part sealed
    C->>V: Close valve and vent cups at release
    T-->>C: Tank pressure rises by one pick step
    C->>G: Restart generator at p_on
```

#### Topology Variants

| Topology | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Tank in the branch path (tank between generator and valve, check valve upstream) | Generator refills tank in the background; valve draws from tank | Fast pick response; supports pulsed ejector energy-saving; hold-up on supply loss | Generator must pump the tank volume, so recovery time scales with $V_t$ |
| Direct generator, no tank | Generator connects straight to cups | Lowest mass and volume; simple | No surge or hold-up capacity; generator runs continuously or cycles rapidly |
| Central tank + pump, distributed valves | One large receiver serves multiple gripper zones or stations | Low per-tool mass; stable pressure | Long lines add volume and conductance limits; slower response |
| Per-zone tanks | One small tank per gripper zone | Zone isolation: a leaking zone does not collapse others | More components and mass |
| On-tool tank plus remote pump | Small tank on the end-effector, pump on the cell frame | Fast response with limited tool mass | Needs a check valve and a flexible vacuum line |

---

### Sizing Procedure

```mermaid
flowchart TD
    A["Define gripper system volume Vs and cup count"] --> B["Set minimum holding vacuum from force calculation"]
    B --> C["Choose tank vacuum level p_t from generator capability"]
    C --> D["Compute Vt from equalization target"]
    D --> E["Check hold time against leakage"]
    E --> F{"Hold time sufficient?"}
    F -- No --> G["Increase Vt or reduce leakage"]
    G --> D
    F -- Yes --> H["Check generator refill time within cycle time"]
    H --> I{"Refill fits within cycle?"}
    I -- No --> J["Increase generator capacity or reduce Vt"]
    J --> D
    I -- Yes --> K["Check payload mass, mounting, and port sizes"]
    K --> L["Validate on hardware and set thresholds"]
```

#### Step-by-Step Method

1. **Estimate $V_s$.** Add the internal volume of cups (including bellows), tubing (approximately $\pi d^2 L / 4$), fittings, and valve internal volume.
2. **Set required holding vacuum.** Use the holding-force relation to find $\Delta p_{req}$, then add margin for degradation.
3. **Pick the tank starting vacuum $p_t$.** This must be achievable by the generator at its maximum vacuum, with a margin so the tank does not require the generator's deepest, slowest operating region.
4. **Compute $V_t$** for the desired post-equalization pressure using the equalization relation.
5. **Verify hold time** against estimated or measured leakage.
6. **Verify refill time.** The generator must restore the tank within the available gap between picks, using manufacturer evacuation-time data.
7. **Check mass and mounting** against the robot payload budget.
8. **Validate** with a pressure-versus-time measurement on the real gripper.

#### Worked Example: Equalization

A 2 L tank at −90 kPa gauge ($p_t = 11.3$ kPa abs) is connected to a 0.1 L gripper system at atmosphere:

$$p_f = \frac{11.3 \cdot 2 + 101.3 \cdot 0.1}{2.1} \approx 15.59\ \text{kPa abs}$$

This corresponds to about −85.7 kPa gauge. The tank pressure rise per pick is $\Delta p_{pick} = 0.1 \cdot 90 / 2.1 \approx 4.3$ kPa.

#### Worked Example: Required Tank Volume

To keep the equalized vacuum at or deeper than −81.3 kPa gauge (20 kPa abs) with the same $V_s = 0.1$ L and $p_t = 11.3$ kPa abs:

$$V_t = 0.1 \cdot \frac{101.3 - 20}{20 - 11.3} \approx 0.93\ \text{L}$$

#### Worked Example: Hold Time

A 5 L tank starts at −90 kPa gauge (11.3 kPa abs). The alarm threshold is −60 kPa gauge (41.3 kPa abs). The measured leakage is equivalent to 0.5 L/min of free air at atmosphere, giving $Q_L = 101.3 \cdot 0.5 = 50.65$ kPa·L/min:

$$t_{hold} = \frac{5 \cdot (41.3 - 11.3)}{50.65} \approx 2.96\ \text{min}$$

#### Rule-of-Thumb Interpretation

[Inference] From the sizing relation, targeting an equalized vacuum only a few kPa shallower than the tank level generally requires a tank several to tens of times larger than $V_s$. For example, the target $p_f = 20$ kPa abs from $p_t = 10$ kPa abs requires $V_t \approx 8.1\,V_s$. Exact ratios depend on the target and should be calculated, not assumed.

---

### Generator Cycling and Hysteresis Control

A controller restarts the generator when tank pressure rises to $p_{on}$ and stops it when pressure falls to $p_{off}$. The difference is the **hysteresis band**.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Tank Pressure Hysteresis Cycle (svg_diagram)</title>

<rect width="900" height="360" fill="`#ffffff`" />

<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Tank Pressure Hysteresis Cycle (svg_diagram)</text>

<line x1="80" y1="40" x2="80" y2="300" stroke="`#222222`" stroke-width="2" />

<line x1="80" y1="300" x2="870" y2="300" stroke="`#222222`" stroke-width="2" />

<line x1="80" y1="40" x2="870" y2="40" stroke="`#888888`" stroke-width="1" stroke-dasharray="4,4" />

<text x="865" y="34" text-anchor="end" fill="`#111111`">p_atm = 101.3 kPa abs</text>

<line x1="80" y1="194" x2="870" y2="194" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="865" y="187" text-anchor="end" fill="`#c0392b`">p_on (generator starts)</text>

<line x1="80" y1="245" x2="870" y2="245" stroke="`#1e8449`" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="865" y="263" text-anchor="end" fill="`#1e8449`">p_off (generator stops)</text>

<polyline fill="none" stroke="`#1f4e9c`" stroke-width="2.5" points="100,245 160,236 165,226 225,217 230,207 290,199 295,194 310,245 370,236 375,226 435,217 440,207 500,199 505,194 520,245 580,236 585,226 645,217 650,207 710,199 715,194 730,245 790,236 795,226 855,217" />

<text x="170" y="120" fill="`#111111`">pick: equalization step</text>

<line x1="165" y1="126" x2="165" y2="222" stroke="`#555555`" stroke-width="1" stroke-dasharray="2,3" />

<text x="318" y="285" fill="`#111111`">generator ON: fast re-evacuation</text>

<text x="112" y="280" fill="`#111111`">leak drift</text>

<text x="475" y="335" text-anchor="middle" fill="`#111111`">Time</text>

<text x="25" y="170" text-anchor="middle" transform="rotate(-90 25 170)" fill="`#111111`">Tank absolute pressure</text>

</svg>

#### Cycle Time Model

With the pump running at constant effective speed $S_{eff}$, the run time and off time are:

$$t_{run} = \frac{V_t}{S_{eff}}\ln\frac{p_{on}}{p_{off}}, \qquad t_{off} = \frac{V_t\,(p_{on}-p_{off})}{Q_L}$$

The starts per hour are $3600/(t_{run}+t_{off})$ with times in seconds. This neglects leakage during the run phase, which makes the run-time estimate slightly short.

#### Effect of Tank Size on Cycling

For $S_{eff} = 40$ L/min, $p_{on} = 41.3$ kPa abs, $p_{off} = 21.3$ kPa abs, and $Q_L = 20$ kPa·L/min:

| Tank volume | Run time | Off time | Starts per hour |
| --- | --- | --- | --- |
| 10 L | ≈ 9.9 s | 600 s | ≈ 5.9 |
| 1 L | ≈ 1.0 s | 60 s | ≈ 59.0 |

The product of tank volume and hysteresis band sets the dwell time between starts. A tank ten times larger reduces start frequency about tenfold at the same leakage.

#### Ejector Energy-Saving Mode

Many intelligent ejectors use the same hysteresis logic with a vacuum sensor to switch compressed air off when the tank or cups hold sufficient vacuum. A tank increases the off time and therefore the air saving. Actual savings depend on leakage, cycle pattern, and generator characteristics.

---

### Tank Construction, Materials, and Ports

| Material | Typical Use | Considerations |
| --- | --- | --- |
| Aluminium | On-tool tanks, lightweight systems | Low mass; good machinability; anodizing aids corrosion resistance |
| Steel (coated or galvanized) | Cell-level or central receivers | Rugged and economical; corrosion protection required |
| Stainless steel | Washdown, food, and pharmaceutical settings | Hygienic design and corrosion resistance; heavier and costlier |
| Plastic (e.g., polyamide, PVC, PE) | Small, light, low-cost tanks | Lightweight; wall stiffness, UV exposure, and chemical compatibility need verification |
| Composite or tube-based manifolds | Integrated gripper bodies | Tank volume built into the tool body; shape freedom, but harder to serviceably clean |

**Construction notes**

- A vacuum vessel experiences **external pressure** (up to about 1 bar differential). The relevant failure mode is wall buckling or collapse, so thin-walled vessels need stiffening or adequate thickness. Cylindrical shapes with domed or flat reinforced ends are typical.
- Ports are commonly threaded (G or NPT sizes such as 1/8, 1/4, 3/8) or push-in. Port size must be at least as large as the connected tubing to avoid a flow bottleneck.
- Several ports (inlet, outlet, sensor, gauge, drain) allow a branch layout and sensor placement.
- Pure vacuum vessels generally fall outside overpressure-vessel regulations, but this varies by jurisdiction, and a tank that may also see positive pressure (for example, from blow-off) is a different case. Verify against local codes.

---

### Auxiliary Components

**Check valve (non-return valve).** Placed between the tank and the generator. It traps vacuum when the generator stops or loses supply. A check valve with a low cracking pressure is needed so it opens at small differentials. Check valve leakage is a primary contributor to hold-time loss.

**Vacuum valve (gripper valve).** A solenoid or pilot valve between the tank and cups. Its flow capacity (Cv, Kv, or standard flow rating) determines how quickly the equalization occurs. An undersized valve nullifies the benefit of a large tank.

**Filter.** A filter on the cup side protects the valve, tank, check valve, and generator from dust, packaging fibers, and liquid. Clogged filters raise flow resistance and lower effective pumping speed.

**Vacuum sensor or switch.** Used for hysteresis control and diagnostics. Analog sensors allow trend monitoring (leak-rate estimation); switches are simpler.

**Vacuum gauge.** Local visual indication for commissioning and maintenance.

**Drain or cleaning port.** Allows removal of accumulated condensate or fine contamination. [Inference] This is particularly relevant in wet or dusty environments.

**Blow-off path.** If a blow-off pulse is used for fast release, the check valve and valve arrangement must keep the pulse from pressurizing the tank, and the tank volume must not be in the venting path.

---

### Placement and Mounting on the End-Effector

| Placement | Response | Mass on robot | Typical Use |
| --- | --- | --- | --- |
| On the end-effector, close to the cups | Fastest; minimal line volume and conductance loss | Highest; adds payload and inertia | High-speed pick-and-place, small parts |
| On the robot arm (forearm or base of tool) | Moderate | Moderate | Medium loads |
| Fixed in the cell, remote from the robot | Slowest; long hoses add volume and flow restriction | None | Slow cycles or large central systems |

**Design guidance**

- The tank's mass and its distance from the flange both contribute to the tool's moment load. Include the tank in the end-effector's mass and center-of-gravity calculation against the robot's rated payload.
- Mount the tank rigidly and orient ports to avoid trapping contamination at the low point.
- Keep the tank close to the valve and keep tubing short and large in diameter. A large tank with a long, narrow line behaves like a small tank.
- Do not place the tank in series between the cups and the vacuum valve. This adds dead volume to the cup side that must also be vented at release and slows the release.

---

### Compressed-Air Accumulators for Ejector Supply

A different kind of accumulator appears in ejector-based grippers: a **compressed-air buffer tank** on the supply line. Ejectors consume compressed air in bursts, and a long or narrow supply line causes a supply pressure drop at the tool, which lowers ejector performance. A local buffer tank holds the supply pressure during the burst.

An approximate sizing relation, with free-air consumption $Q$ (NL/s), burst duration $t$ (s), and allowable pressure drop $\Delta p_{allow}$ in the same units as $p_{atm}$:

$$V_{air} \approx \frac{Q\,t\,p_{atm}}{\Delta p_{allow}}$$

**Example**

An ejector consumes 60 NL/min (1 NL/s) during a 2 s burst. The allowable supply drop is 0.05 MPa, with $p_{atm} = 0.1013$ MPa:

$$V_{air} \approx \frac{1 \cdot 2 \cdot 0.1013}{0.05} \approx 4.05\ \text{L}$$

This relation ignores flow from the upstream line during the burst, so it is conservative. A compressed-air accumulator is a **pressure vessel** and may be subject to pressure equipment regulations depending on pressure, volume, and jurisdiction (for example, the Pressure Equipment Directive in the EU or ASME codes in the US). Verify requirements before specifying one.

---

### Code Examples

#### Python Sizing Calculator

```python
import math

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def to_gauge(p_abs_kpa):
    return p_abs_kpa - P_ATM_KPA


def equalized_pressure(v_tank_l, p_tank_abs, v_sys_l, p_sys_abs=P_ATM_KPA):
    return (p_tank_abs * v_tank_l + p_sys_abs * v_sys_l) / (v_tank_l + v_sys_l)


def required_tank_volume(v_sys_l, p_tank_abs, p_target_abs, p_sys_abs=P_ATM_KPA):
    return v_sys_l * (p_sys_abs - p_target_abs) / (p_target_abs - p_tank_abs)


def evacuation_time_s(v_l, s_eff_l_min, p_start_abs, p_end_abs):
    return 60.0 * (v_l / s_eff_l_min) * math.log(p_start_abs / p_end_abs)


def hold_time_s(v_l, p_start_abs, p_limit_abs, leak_kpa_l_min):
    return 60.0 * v_l * (p_limit_abs - p_start_abs) / leak_kpa_l_min


def cycle_stats(v_l, s_eff_l_min, p_on_abs, p_off_abs, leak_kpa_l_min):
    run_s = evacuation_time_s(v_l, s_eff_l_min, p_on_abs, p_off_abs)
    off_s = hold_time_s(v_l, p_off_abs, p_on_abs, leak_kpa_l_min)
    return run_s, off_s, 3600.0 / (run_s + off_s)


if __name__ == "__main__":
    p_t = to_abs(-90.0)

    p_f = equalized_pressure(2.0, p_t, 0.1)
    print(f"Equalized: {p_f:.2f} kPa abs ({to_gauge(p_f):.2f} kPa gauge)")

    v_req = required_tank_volume(0.1, p_t, to_abs(-81.3))
    print(f"Required tank volume: {v_req:.2f} L")

    t_ev = evacuation_time_s(5.0, 20.0, P_ATM_KPA, 15.0)
    print(f"Evacuation time: {t_ev:.1f} s")

    leak = P_ATM_KPA * 0.5  # 0.5 L/min free-air equivalent
    t_h = hold_time_s(5.0, p_t, to_abs(-60.0), leak)
    print(f"Hold time: {t_h:.1f} s")

    for v in (10.0, 1.0):
        run, off, sph = cycle_stats(v, 40.0, to_abs(-60.0), to_abs(-80.0), 20.0)
        print(f"{v:.0f} L tank: {run:.1f} s run, {off:.0f} s off, {sph:.1f} starts/h")
```

**Output**

```text
Equalized: 15.59 kPa abs (-85.71 kPa gauge)
Required tank volume: 0.93 L
Evacuation time: 28.7 s
Hold time: 177.7 s
10 L tank: 9.9 s run, 600 s off, 5.9 starts/h
1 L tank: 1.0 s run, 60 s off, 59.0 starts/h
```

#### IEC 61131-3 Structured Text: Hysteresis Control with Fill Timeout

```text
VAR_INPUT
    vac_kpa      : REAL;   (* tank vacuum, gauge, negative = vacuum *)
END_VAR
VAR_OUTPUT
    eject_on     : BOOL;
    fill_fault   : BOOL;
END_VAR
VAR CONSTANT
    P_ON_KPA     : REAL := -60.0;   (* start when vacuum is shallower than this *)
    P_OFF_KPA    : REAL := -80.0;   (* stop when vacuum is deeper than this *)
END_VAR
VAR
    tFill        : TON;
END_VAR

IF (NOT eject_on) AND (vac_kpa > P_ON_KPA) THEN
    eject_on := TRUE;
END_IF;

IF eject_on AND (vac_kpa <= P_OFF_KPA) THEN
    eject_on := FALSE;
END_IF;

(* Fault if the tank does not reach p_off within the allowed time:
   indicates a leak, blocked filter, or generator failure *)
tFill(IN := eject_on, PT := T#5S);
fill_fault := tFill.Q;
```

The timeout acts as a leak and blockage diagnostic. If the tank cannot be refilled within the expected time, the controller flags a fault before parts are dropped.

---

### Operation, Safety, and Standards

- A vacuum tank **does not guarantee** part retention. It provides time-limited hold-up. Leakage, cup wear, and surface condition all affect actual hold time. [Inference] Where part drop poses a hazard, mechanical retention (for example, secondary clamps or guards) should be considered in addition to vacuum.
- Monitor vacuum level with a sensor and interlock robot motion on a minimum vacuum threshold. Safety-related control functions should be assessed per applicable standards such as ISO 13849-1.
- General rules for pneumatic systems and components are given in ISO 4414. Graphical symbols for fluid power components, including vacuum components, are in ISO 1219-1.
- Plastic tanks and fittings can degrade under UV, solvents, or temperature extremes, which increases collapse risk. Inspect periodically.
- Vent or isolate the vacuum system before maintenance. A tank can retain vacuum after power or air is removed, and sudden valve opening can cause unexpected gripper actuation.

---

### Troubleshooting

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Slow pick response despite a large tank | Restrictive valve, narrow or long tubing | Measure the path conductance; increase tubing diameter and valve flow rating; move tank closer |
| Tank never reaches target vacuum | Leak in fittings or check valve; undersized generator; clogged filter | Leak-down test with the generator isolated; inspect check valve; replace filter |
| Frequent generator restarts | Tank too small, narrow hysteresis band, high leakage | Increase $V_t$ or hysteresis band; locate and fix leaks |
| Slow part release | Tank volume in the venting path; weak blow-off | Isolate the tank from the cup side; check blow-off flow and timing |
| Vacuum drops sharply on contact with porous parts | Surge demand exceeds tank and generator capacity | Increase $V_t$ and valve flow; use low-leakage cups or foam seals suited to the surface |
| Vacuum decays after power or air loss quicker than calculated | Check valve leakage, tank fitting leaks, cup leakage | Measure hold time per component; replace check valve |
| Robot overload or vibration | Tank mass and position add moment | Re-check payload and center of gravity; use lighter materials; relocate |
| Inconsistent results at different sites | Local atmospheric pressure or altitude differences | Calculate holding force with local $p_{atm}$; apply a suitable safety factor |

**Disclaimer.** The formulas and numeric examples assume idealized conditions: isothermal gas, constant pumping speed, constant leakage throughput, and negligible flow resistance. Actual system behavior varies with temperature, leakage character, valve and tubing flow limits, generator characteristics, and supply pressure. Validate any design with pressure-versus-time measurements on the real hardware.

---

### Design Checklist

- [ ] $V_s$ estimated, including tubing and valve internal volume
- [ ] Minimum holding vacuum derived from load, acceleration, and safety factor
- [ ] Tank starting vacuum set within the generator's practical range
- [ ] $V_t$ calculated for the target equalized pressure
- [ ] Hold time checked against measured leakage
- [ ] Generator refill time fits within the cycle gap
- [ ] Check valve placed between tank and generator
- [ ] Valve and tubing sized so conductance does not bottleneck response
- [ ] Tank kept out of the cup-side venting path
- [ ] Filter on the cup side; drain or cleaning provision if needed
- [ ] Sensor thresholds and a fill-timeout fault configured
- [ ] Tank mass included in the payload and center-of-gravity budget
- [ ] Design validated on hardware

---

**Key Points**

- A tank stores vacuum capacity, and the equalization relation $p_f = (p_t V_t + p_{atm} V_s)/(V_t + V_s)$ governs the pick vacuum.
- The ratio $V_t/V_s$ needed grows quickly as the target approaches the tank's own vacuum level.
- Hold time scales with $V_t \cdot \Delta p / Q_L$, and generator start frequency scales inversely with $V_t \cdot \Delta p_h$.
- Valve and tubing conductance often limits pick response more than tank volume does.
- Keep the tank out of the cup-side venting path so release stays fast.
- On-tool tanks trade response speed against payload mass.

**Conclusion**

Vacuum accumulators turn a generator of limited flow into a source of fast, stable vacuum. Correct use depends on calculating the equalization pressure in absolute units, matching the tank to leakage and cycle time, and sizing the valve and tubing so flow does not restrict the benefit. Hysteresis control with a fill-timeout diagnostic provides energy saving and early fault detection, and a check valve provides limited hold-up on supply loss. Tank design is validated by measurement, since idealized calculations omit real flow and leakage effects.

**Related Topics**

- Vacuum ejectors (multi-stage Venturi generators) and performance curves
- Vacuum pumps for gripper systems: vane, diaphragm, claw, and blower types
- Suction cup selection: geometry, materials, and effective area
- Vacuum holding force calculation and safety factors
- Vacuum valves, check valves, and flow coefficients (Cv, Kv)
- Vacuum sensors, switches, and leak-rate diagnostics
- Blow-off and fast release strategies
- Energy-saving ejector control and compressed-air consumption
- Zone-controlled and multi-zone vacuum grippers
- Safety design for vacuum handling (ISO 13849-1, ISO 4414)
- Payload and center-of-gravity budgeting for end-effectors