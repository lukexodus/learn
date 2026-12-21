## Heat Accumulation and Interpass Temperature Control


### Overview

In **Directed Energy Deposition (DED)**, material is melted and deposited track by track and layer by layer, so the part is reheated every time a new layer is added. If the heat delivered by each pass is not removed before the next pass begins, the part warms up progressively. This is **heat accumulation**. It changes the melt pool size, the cooling rate, the microstructure, the residual stress, and the final geometry, and in the worst case it causes collapse of the deposit.

The **interpass temperature** is the temperature of the deposit (at a defined location) immediately before the next pass or layer starts. Controlling it keeps the thermal conditions of each layer comparable to those of the previous one. The concept comes from multi-pass welding, where it is specified as a maximum (and sometimes a minimum) value, and it carries over directly to arc-based, laser-based, and electron-beam DED.

**Key Points**

- **Cause**: each pass adds energy $Q = \eta P / v_t$ per unit length, while heat removal (conduction into the substrate, convection, radiation) is limited by geometry and by the time available between passes.
- **Thin walls and small parts accumulate heat fastest**, because the conduction path to the baseplate is narrow and the layer time is short. Large layers allow natural cooling during the pass itself.
- **The thermal time constant grows with build height** (roughly with the square of the height), so a fixed dwell that works for early layers becomes insufficient later in the build.
- **Effects are both geometric and metallurgical**: wider and lower beads, coarser grains, changed phase fractions, in-situ tempering or aging, altered residual stress, and oxidation of reactive alloys.
- **The window is two-sided**: too hot degrades geometry and properties, and too cold risks lack of fusion, cracking, and high residual stress for some alloys.
- **Control options** include dwell time, temperature-triggered layer starts, heat input reduction, path sequencing, active cooling, and preheating, often combined with sensor feedback.
- **Measurement is difficult**: emissivity changes with temperature, alloy, and surface condition, and the choice of measurement location changes the reported value.

### Physical Basis

#### Energy balance

For a body of volume $V$ with a representative temperature $T$, the energy balance is:

$$\rho\, c_p\, V\,\frac{dT}{dt} = \dot{Q}_{in} - \dot{Q}_{cond} - \dot{Q}_{conv} - \dot{Q}_{rad}$$

with the loss terms:

$$\dot{Q}_{conv} = h_c A_s (T - T_\infty), \qquad \dot{Q}_{rad} = \varepsilon\,\sigma\,A_s\,(T^4 - T_\infty^4)$$

where $h_c$ is the convective coefficient, $A_s$ is the exposed surface area, $\varepsilon$ is emissivity, $\sigma$ is the Stefan-Boltzmann constant, and $T_\infty$ is the ambient temperature. The conduction term $\dot{Q}_{cond}$ describes heat flowing into the baseplate and fixture. Heat input per unit length of travel is:

$$Q = \frac{\eta\,P}{v_t}$$

where $\eta$ is the absorbed fraction of power $P$ (laser power, or arc voltage times current) and $v_t$ is the travel speed.

For a thin wall in the open, conduction into the baseplate usually dominates at low temperatures. Radiation grows with the fourth power of temperature, so it becomes increasingly important as the wall gets hot. [Inference: the crossover depends on geometry, alloy, and surface condition.]

The schematic below shows the heat paths in a thin-wall build.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" role="img" font-family="sans-serif">
<title>Heat Paths in a Thin-Wall DED Build (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Heat Paths in a Thin-Wall Build (svg_diagram)</text>

<polygon points="320,56 304,92 336,92" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />
<ellipse cx="320" cy="100" rx="22" ry="9" fill="red" fill-opacity="0.5" stroke="currentColor" />
<text x="352" y="70" font-size="12" fill="currentColor">Heat input Q = eta P / v</text>

<rect x="290" y="109" width="60" height="131" fill="orange" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="320" y="176" text-anchor="middle" font-size="12" fill="currentColor">Wall</text>

<rect x="110" y="240" width="420" height="30" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="130" y="260" font-size="12" fill="currentColor">Baseplate</text>
<rect x="110" y="270" width="420" height="26" fill="blue" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<text x="320" y="288" text-anchor="middle" font-size="12" fill="currentColor">Water-cooled plate (optional)</text>

<line x1="306" y1="135" x2="306" y2="228" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="334" y1="135" x2="334" y2="228" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="420" y="205" font-size="12" fill="currentColor">Conduction to baseplate</text>
<line x1="415" y1="200" x2="345" y2="190" stroke="currentColor" stroke-width="1" />

<line x1="288" y1="150" x2="226" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="352" y1="150" x2="414" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="222" y="146" text-anchor="end" font-size="12" fill="currentColor">Convection and</text>
<text x="222" y="161" text-anchor="end" font-size="12" fill="currentColor">radiation</text>
<text x="418" y="146" font-size="12" fill="currentColor">Convection and</text>
<text x="418" y="161" font-size="12" fill="currentColor">radiation</text>

<rect x="120" y="105" width="34" height="14" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />
<line x1="156" y1="112" x2="286" y2="122" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="120" y="98" font-size="12" fill="currentColor">Forced gas cooling (optional)</text>

<rect x="560" y="95" width="60" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="590" y="110" text-anchor="middle" font-size="11" fill="currentColor">Pyrometer</text>
<line x1="560" y1="108" x2="352" y2="130" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="590" y="135" text-anchor="middle" font-size="11" fill="currentColor">interpass</text>
<text x="590" y="149" text-anchor="middle" font-size="11" fill="currentColor">temperature</text>

<text x="350" y="350" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Schematic only, not to scale</text>

</svg>

#### Thermal time constant and the accumulation criterion

For a thin wall of height $H$ standing on a massive baseplate, the slowest mode of one-dimensional conduction toward the base (with an insulated top) has a time constant:

$$\tau \approx \frac{4H^2}{\pi^2\,\alpha}, \qquad \alpha = \frac{k}{\rho\,c_p}$$

where $\alpha$ is the thermal diffusivity and $k$ the thermal conductivity. This is an order-of-magnitude estimate that ignores surface losses and the real geometry. Its main message is that **$\tau$ grows with $H^2$**: doubling the wall height quadruples the time the wall needs to cool.

If $t_d$ is the time between the end of one pass and the start of the next, then the ratio $t_d/\tau$ is a useful accumulation criterion:

- $t_d \gg \tau$: the wall returns close to the base temperature before each pass, and little heat accumulates.
- $t_d \lesssim \tau$: a significant fraction of each layer's heat carries over, and the temperature builds up.

A simple recursion captures the behavior. Let $\theta = T - T_\infty$ be the temperature excess before a pass, and $\Delta T$ the net temperature rise caused by one pass:

$$\theta_{k+1} = \left(\theta_k + \Delta T\right)e^{-t_d/\tau}$$

For constant $\tau$ and $t_d$, the pre-pass temperature excess converges to:

$$\theta_{ss} = \Delta T\,\frac{e^{-t_d/\tau}}{1 - e^{-t_d/\tau}}$$

Because $\tau$ increases as the wall grows, the real build does not settle at a constant value, and the pre-pass temperature keeps rising unless the dwell grows or heat input is reduced. [Inference: this lumped recursion overstates the rise at high temperature, since radiation and convection losses increase and $\Delta T$ tends to fall with wall height.]

#### Dwell time needed to reach an interpass limit

If the wall is at temperature $T_{end}$ at the end of a pass and must cool to $T_{ip}$ before the next pass, the dwell follows from the same exponential decay:

$$t_d = \tau\,\ln\!\left(\frac{T_{end} - T_\infty}{T_{ip} - T_\infty}\right)$$

Since $\tau$ scales with $H^2$, the required dwell grows throughout the build.

#### Cooling rate and the preheat effect

For arc and laser heat sources on steels, the classical Rosenthal solutions give the cooling time between 800 °C and 500 °C, $\Delta t_{8/5}$ (a widely used measure of the cooling regime that controls phase transformations in steels). For a thick body, with heat input $Q$ in J/m and temperatures in °C:

$$\Delta t_{8/5} = \frac{Q}{2\pi k}\left[\frac{1}{500 - T_0} - \frac{1}{800 - T_0}\right]$$

and for a thin plate of thickness $d$:

$$\Delta t_{8/5} = \frac{Q^2}{4\pi k\,\rho\,c_p\,d^2}\left[\frac{1}{(500 - T_0)^2} - \frac{1}{(800 - T_0)^2}\right]$$

Here $T_0$ is the temperature of the body before the pass, which is the interpass temperature. The key dependence is that **raising $T_0$ lengthens the cooling time sharply**, because the driving temperature difference shrinks. These formulas come from conventional steel welding, and DED geometries and small pools deviate from them, so they are best used to compare conditions and not to predict absolute values. [Inference: results for small pools and thin walls differ from the ideal solutions.]

The cooling rate is linked to solidification through the thermal gradient $G$ and the solidification rate $R$:

$$\dot{T}_{cool} = G\,R$$

Heat accumulation lowers $G$ (the surroundings are hotter), which coarsens the microstructure and, together with the changed $G/R$ ratio, can shift the solidification mode (columnar versus equiaxed). [Inference: the direction of the shift depends on the alloy and the process.]

#### Effect on melt pool width

Using the Rosenthal pool-width scaling for a thick plate, $w \propto \sqrt{\eta P / \left[(T_m - T_0)\,v_t\right]}$, the width relative to a cold start ($T_0 = 25$ °C) scales as:

$$\frac{w(T_0)}{w(25\,^\circ\mathrm{C})} = \sqrt{\frac{T_m - 25}{T_m - T_0}}$$

with $T_m$ in °C. A hotter wall therefore widens the pool at constant power. If the material feed is unchanged, the bead area is the same, so the bead becomes wider and lower. [Inference: this is a scaling trend, not a prediction of absolute width.]

### Consequences of Heat Accumulation

#### Geometry

- Beads become wider and lower as the wall heats up, so wall width increases with height and layer height drifts. The head's vertical increment then no longer matches the actual layer height.
- Overhangs and unsupported features sag or collapse when the pool becomes large and the underlying material is hot and soft.
- Corners and ends of thin walls overheat first, because heat has fewer paths away from them.
- Distortion increases as the whole part expands and then contracts, especially after the part is released from the fixture.

#### Microstructure and properties

- **Grain and phase coarsening**: slower cooling coarsens grains and laths. In titanium alloys it coarsens the lamellar structure, and in steels it shifts the balance between martensite, bainite, and ferrite.
- **In-situ heat treatment**: each reheating acts as a tempering or aging cycle on material deposited earlier. This can temper martensite, decompose metastable phases, or age precipitation-hardening alloys, producing properties that vary with height. [Inference: whether this is beneficial depends on the alloy and the target properties.]
- **Segregation and detrimental phases**: long times at elevated temperature promote precipitation of undesirable phases in some nickel superalloys, duplex steels, and stainless steels.
- **Property gradients**: the first layers (near the cold baseplate) and the last layers (hot, with no later reheating) see different thermal histories, so hardness and strength often vary along the build direction.

#### Residual stress

A more uniform and warmer part generally has smaller thermal gradients, which can reduce residual stress. Excessive heat input increases the amount of hot, soft material that shrinks on cooling and so also affects distortion. The net effect depends on geometry, restraint, and alloy, and a moderate, steady interpass temperature is normally preferred over large swings. [Inference: results in the literature are mixed and depend on the geometry.]

#### Process stability and surface condition

- Reactive alloys such as titanium oxidize if the deposit is still hot when it leaves the inert shield. The interpass limit and the shielding coverage therefore need to be planned together.
- Arc stability and wire melting can change with substrate temperature.
- Surface waviness and spatter can increase when the pool is large.

#### Alloy-specific guidance

Interpass limits come from welding practice and from the research literature, not from a universal DED standard. The values below are indicative only, and the governing specification for the alloy and application must be followed. [Unverified: ranges vary widely between sources.]

| Alloy family | Main thermal concern | Indicative interpass practice |
| --- | --- | --- |
| Titanium alloys (for example Ti-6Al-4V) | Coarsening of prior-β grains and α laths, oxidation of hot surfaces | Often kept in the low hundreds of °C, and below the temperature at which the surface oxidizes outside the inert shield |
| Low-alloy and high-strength steels | Hardness, hydrogen cracking (too cold), tempering and toughness (too hot) | A defined window, with both a minimum (preheat) and a maximum, set by the steel grade |
| Austenitic stainless steels | Sensitization, hot cracking, distortion | Maximum commonly around 150 °C in welding guidance |
| Duplex and super duplex stainless steels | Austenite-ferrite balance, intermetallic phases | Maximum commonly around 150 °C in welding guidance |
| Nickel superalloys (for example 625 and 718) | Segregation, Laves and other secondary phases, hot cracking | Low maximum, commonly around 100 to 150 °C in welding guidance |
| Aluminum alloys | Softening, coarse grains, hydrogen porosity | Low maximum, commonly around 100 to 150 °C |
| Maraging and tool steels | Controlled aging, cracking | Often controlled preheat with tight limits, and in-situ aging can be exploited |
| Copper alloys | High conductivity leaves the pool starved of heat (lack of fusion) | Preheat is often needed, since the problem is cold, not hot |

The window is set at both ends. Too cold risks lack of fusion, cracking, and high residual stress. Too hot risks the problems listed above.

### Measuring Interpass Temperature

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Thermocouples (spot-welded or inserted) | Contact measurement | Accurate, independent of emissivity | Limited number of points, installation effort, cannot sit on the moving deposit surface |
| Single-color pyrometer | Radiated intensity at one wavelength | Fast, simple, can be mounted on the head | Depends strongly on emissivity, which changes with temperature, oxidation, and roughness |
| Two-color (ratio) pyrometer | Ratio of intensities at two wavelengths | Less sensitive to emissivity and partial obstruction | Assumes a similar emissivity at both wavelengths (gray-body behavior), higher cost |
| Infrared camera | Spatial temperature field | Shows the whole wall and cooling pattern | Needs emissivity calibration, and the pool saturates the image |
| Embedded baseplate sensors | Substrate temperature | Tracks the heat-sink state | Do not measure the deposit itself |

**Practical considerations**

- **Calibrate against thermocouples**: apply a known emissivity correction at the reference location, then check it across the expected temperature range.
- **Define the location and time**: measure at a fixed distance from the start of the next pass, and at a consistent time after the previous pass ends. Different locations on the same layer can differ by tens of degrees.
- **Average over the layer** or monitor the hottest point, depending on whether the rule is a mean or a maximum limit.
- **Account for oxidation**: surface color changes alter emissivity, so a reading that drifts as the surface oxidizes can mislead.
- **Check standards**: arc welding standards define interpass measurement distances and methods, but no widely adopted equivalent exists for all DED processes. [Unverified: check current standards and customer specifications.]

### Control Strategies

| Strategy | How it works | Advantages | Drawbacks and cautions |
| --- | --- | --- | --- |
| Fixed dwell time | Wait a set time between layers | Simple, no sensors | Cannot follow the growing time constant, so it is either too short late in the build or wasteful early |
| Temperature-triggered start | Wait until a measured temperature falls below the limit | Directly enforces the interpass limit, self-adjusts as the wall grows | Needs a reliable sensor, and total build time rises |
| Heat input reduction | Lower power or current, or raise speed, as the part heats up | Keeps build time down | Changes bead geometry, so feed rate and spacing must be adjusted together |
| Pulsed or low-heat-input modes | Pulsed waveforms or controlled-short-circuit arc modes | Lower average heat input per unit length | Smaller process window, possible changes in bead profile |
| Path and sequence planning | Interleave regions, build several parts in alternation, or reorder paths | Adds natural cooling time without idle time | Needs a planning algorithm and compatible geometry |
| Active cooling | Gas jet, cooled baseplate, cooling blocks, or conduction plates | Shortens the dwell | Can induce thermal gradients and distortion, and cooling media must be compatible with the alloy |
| Preheating or heated chamber | Baseplate heater, induction, or heated enclosure | Keeps the temperature above a minimum, which reduces cracking and gradients | Equipment cost, and a hot environment may degrade properties or sensors |
| Model-based or predictive control | A thermal model predicts the temperature and adjusts dwell or parameters | Can anticipate rather than react | Needs a validated and fast model |

```mermaid
flowchart TD
    A[Layer n complete] --> B[Measure wall temperature<br/>at the defined location]
    B --> C{Temperature at or below<br/>maximum interpass limit?}
    C -->|Yes| D{Temperature at or above<br/>minimum interpass limit?}
    D -->|Yes| E[Start layer n+1]
    D -->|No| F[Preheat or shorten idle time]
    F --> B
    C -->|No| G[Dwell or apply active cooling]
    G --> H{Timeout or cooling stalled?}
    H -->|No| B
    H -->|Yes| I[Raise alarm and reduce<br/>heat input for next layers]
    I --> B
    E --> J[Log temperature and dwell<br/>for process record]
```

#### Cautions for active cooling

- **Reactive metals**: water or moisture must not contact hot titanium, aluminum, or magnesium deposits, because of hydrogen pickup and fire risk. Use inert gas cooling or conduction through cooled fixtures instead.
- **Thermal shock**: aggressive cooling of crack-sensitive alloys can cause cracking or distortion.
- **Gas jets** can disturb the shielding atmosphere and the melt pool, so they must be directed carefully and use inert gas when the alloy is oxygen-sensitive.

### Process Planning for Thermal Management

- **Layer time**: the time to complete one layer is the path length divided by the travel speed. Short layers on small parts leave little cooling time, so small parts accumulate heat fastest.
- **Interleaving and parallel parts**: building several parts in alternation, or depositing different regions of the same layer in alternating order, adds cooling time without idle machine time.
- **Path pattern**: continuous spirals deliver steady heat without the pause of arc starts and stops, whereas back-and-forth rasters concentrate heat at the turnarounds. [Inference: the benefit depends on geometry and cooling conditions.]
- **Speed and energy at features**: corners, ends, and thin sections heat faster, so energy and travel speed can be adjusted locally, with the feed rate scaled to keep the bead cross-section constant.
- **Substrate design**: a thicker or cooled baseplate removes more heat, and a baseplate preheated for crack-sensitive alloys reduces the gradient.
- **Part orientation**: building a feature with a larger cross-section per layer lengthens the layer time and improves conduction.
- **Height-dependent schedule**: because $\tau$ grows with height, dwell times or heat input should follow a schedule that depends on the current build height, or a sensor-triggered rule.

### Modeling and Simulation

| Approach | Description | Use |
| --- | --- | --- |
| Analytical (Rosenthal-type) | Closed-form solutions for a moving point source | Scaling of pool width and cooling rate, quick checks |
| Lumped (recursion) models | Single temperature per wall with exponential decay between passes | Estimating dwell time and the trend of interpass temperature |
| Finite element with element activation | Elements are added layer by layer, with a moving heat source model | Thermal histories, distortion, and residual stress for real geometries |
| Reduced-order and layer-lumped models | Simplify the geometry and the heat source | Faster computation for control and planning |
| Data-driven models | Regression or machine learning from sensor data | Prediction and control where physics models are too slow |

**Key Points**

- **Heat source calibration**: the absorbed fraction $\eta$, the pool shape, and the convective and radiative loss coefficients must be calibrated against thermocouple or infrared measurements.
- **Temperature-dependent properties** matter, since conductivity, heat capacity, and emissivity all change substantially between room temperature and the melting range.
- **Model validity**: lumped models are fast but crude, and finite element models are detailed but need calibration and long run times.
- **Closing the loop**: a thermal model can predict the next layer's pre-pass temperature and choose the dwell or heat input in advance, with measurement used to correct the model.

### Monitoring and Closed-Loop Control

A simple control rule for dwell is to hold the next layer until the measured temperature is at or below the limit:

$$t_d = \min\left\{t : T_{meas}(t) \le T_{ip,max}\right\}$$

with a safety timeout. A proportional correction of heat input between layers, based on the measured pre-pass temperature $T_{pre,k}$ and the target $T_{ip}$, can be written as:

$$P_{k+1} = P_k\left[1 - K\,\frac{T_{pre,k} - T_{ip}}{T_{ip} - T_\infty}\right]$$

where $K$ is a small gain, and where $P$ is limited to the stable process window. Power changes shift the bead width and area, so the travel speed and feed rate are usually adjusted together to keep the geometry constant. [Inference: this is a simple illustration of feedback, and practical controllers use tuned gains, filtering, and rate limits.]

**Typical sensors and signals**

- Pyrometer or infrared camera reading the temperature of the deposit before each layer.
- Baseplate thermocouples tracking the overall heat state.
- Melt pool monitoring (size or brightness) to detect pool growth during a pass.
- Layer height scans to detect the geometric consequences of accumulation.
- Logged dwell times and temperatures for the process record and for later correlation with part properties.

### Defects and Mitigation

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Wall widening and height loss with build height | Rising interpass temperature enlarges the pool | Temperature-triggered dwell, heat input scheduling, closed-loop height control |
| Sagging or collapse of overhangs and thin features | Large pool on hot, soft material | Reduce energy input, add dwell, support or tilt the part |
| Coarse microstructure, low strength | Slow cooling at high interpass temperature | Lower the interpass limit, reduce heat input, add active cooling |
| Property gradient along the build | Different thermal histories along the height | Control interpass temperature and use post-process heat treatment to homogenize |
| Detrimental phases (segregation, sigma, Laves) | Long exposure at elevated temperature | Keep the interpass temperature low, and minimize time at temperature |
| Oxidation and discoloration | Hot deposit exposed to air | Keep the deposit under inert gas until cool, use trailing shield or chamber |
| Cracking or lack of fusion in cold regions | Interpass temperature too low | Add preheat, keep a minimum interpass temperature |
| Distortion | Large thermal gradients and uneven heating | Balance heat input, interleave regions, control fixturing |
| Inconsistent properties between parts | Different thermal histories from part to part | Standardize dwell and temperature, log process data |
| Sensor error in temperature control | Emissivity changes, unreliable location | Calibrate against thermocouples, use two-color sensing, define the measurement location |

### Safety

- **Hot surfaces**: deposits stay hot for a long time, so handling and measurement need appropriate protection, and the dwell period is itself a burn hazard.
- **Water near reactive metals**: avoid water contact with hot titanium, aluminum, and magnesium, and with fine powder residues.
- **Electrical hazards**: keep cooling water and thermocouple wiring away from live power cables.
- **Inert gas**: argon used for cooling and shielding displaces oxygen in confined spaces, so ventilation and oxygen monitoring are needed.
- **Radiation and fumes**: standard arc, laser, and electron beam precautions apply.

### Example

**Example**: estimate heat input, the effect of interpass temperature on cooling time and pool width, the thermal time constant and dwell time for two wall heights, and the pre-pass temperature over 30 layers with a fixed short interlayer time versus an adaptive dwell that enforces an interpass limit.

Assumptions: a 316L-like stainless steel thin wall built by laser powder DED, with rounded property values $\rho = 7900\ \mathrm{kg/m^3}$, $c_p = 500\ \mathrm{J/(kg\cdot K)}$, and $k = 25\ \mathrm{W/(m\cdot K)}$. Laser power 1200 W, absorbed fraction 0.35, and travel speed 10 mm/s. A 100 mm wall pass takes 10 s, and each layer is 0.8 mm. Melting temperature 1400 °C, with $T_\infty = 25$ °C. For the dwell example, the wall is at 400 °C at the end of a pass and must cool to a limit of 150 °C. For the recursion, each pass is assumed to raise the wall temperature by a constant $\Delta T = 100\ \mathrm{K}$, the fixed case uses a 3 s interlayer time, and the adaptive case waits until the wall returns to 150 °C. The constant $\Delta T$ and the thermal time constant formula are simplifications chosen for illustration, and the property values are rounded.

```python
import math

# Material (316L-like, rounded values)
rho, cp, k = 7900.0, 500.0, 25.0          # kg/m^3, J/(kg K), W/(m K)
alpha = k/(rho*cp)                         # thermal diffusivity, m^2/s

# 1. Heat input per unit length
eta, P, v = 0.35, 1200.0, 10.0            # absorbed fraction, W, mm/s
Q = eta*P/v                                # J/mm

# 2. Rosenthal thick-plate cooling time between 800 and 500 C vs interpass temperature
def t85(T0):
    return (Q*1e3/(2*math.pi*k))*(1/(500 - T0) - 1/(800 - T0))

# 3. Pool width scaling with interpass temperature (sqrt law)
Tm = 1400.0
def width_ratio(T0):
    return math.sqrt((Tm - 25.0)/(Tm - T0))

# 4. Thermal time constant of a wall of height H (first conduction mode) and dwell time
def tau(H_mm):
    return 4*(H_mm*1e-3)**2/(math.pi**2*alpha)
T_end, T_inf, T_ip = 400.0, 25.0, 150.0
def dwell(H_mm):
    return tau(H_mm)*math.log((T_end - T_inf)/(T_ip - T_inf))

# 5. Layer-by-layer recursion: fixed short interlayer time vs adaptive dwell
N, h, dT, t_pass, t_fixed = 30, 0.8, 100.0, 10.0, 3.0
theta_ip = T_ip - T_inf
th_fix, th_ad = 0.0, 0.0
cum_dwell = 0.0
rows = []
for kk in range(1, N+1):
    H = kk*h
    tk = tau(H)
    # fixed interlayer time
    pre_fix = th_fix
    th_fix = (th_fix + dT)*math.exp(-t_fixed/tk)
    # adaptive dwell: wait until wall returns to the interpass limit
    pre_ad = th_ad
    peak = th_ad + dT
    td = tk*math.log(peak/theta_ip) if peak > theta_ip else 0.0
    th_ad = peak*math.exp(-td/tk)
    cum_dwell += td
    if kk % 5 == 0:
        rows.append((kk, H, tk, T_inf + pre_fix, T_inf + pre_ad, td, cum_dwell))

print(f"Heat input:  {Q:.1f} J/mm")
for T0 in (25, 200, 300, 400):
    print(f"T0 = {T0:3d} C:  t8/5 = {t85(T0):.3f} s,  width ratio = {width_ratio(T0):.3f}")
for H in (16, 32):
    print(f"H = {H} mm:  tau = {tau(H):.1f} s,  dwell {T_end:.0f}->{T_ip:.0f} C = {dwell(H):.1f} s")
print("layer  H(mm)  tau(s)  Tpre_fixed(C)  Tpre_adaptive(C)  dwell(s)  cum_dwell(s)")
for r in rows:
    print(f"{r[0]:5d} {r[1]:6.1f} {r[2]:7.1f} {r[3]:13.0f} {r[4]:17.0f} {r[5]:9.1f} {r[6]:13.0f}")
t_fixed_total = N*(t_pass + t_fixed)
t_adapt_total = N*t_pass + cum_dwell
print(f"Total time fixed 3 s: {t_fixed_total:.0f} s;  adaptive dwell: {t_adapt_total:.0f} s")
```

**Output**



```
Heat input:  42.0 J/mm
T0 =  25 C:  t8/5 = 0.218 s,  width ratio = 1.000
T0 = 200 C:  t8/5 = 0.446 s,  width ratio = 1.070
T0 = 300 C:  t8/5 = 0.802 s,  width ratio = 1.118
T0 = 400 C:  t8/5 = 2.005 s,  width ratio = 1.173
H = 16 mm:  tau = 16.4 s,  dwell 400->150 C = 18.0 s
H = 32 mm:  tau = 65.6 s,  dwell 400->150 C = 72.0 s
layer  H(mm)  tau(s)  Tpre_fixed(C)  Tpre_adaptive(C)  dwell(s)  cum_dwell(s)
    5    4.0     1.0            26               150       0.6             1
   10    8.0     4.1            82               150       2.4             9
   15   12.0     9.2           191               150       5.4            30
   20   16.0    16.4           333               150       9.6            69
   25   20.0    25.6           501               150      15.1           133
   30   24.0    36.9           691               150      21.7           228
Total time fixed 3 s: 390 s;  adaptive dwell: 528 s
```

Interpretation: raising the pre-pass temperature from 25 °C to 400 °C stretches the 800–500 °C cooling time roughly tenfold and widens the pool by about 17% at the same power, which shows how strongly a hot wall changes both microstructure and geometry. The time constant grows with the square of the height, so doubling the wall from 16 mm to 32 mm quadruples both $\tau$ and the dwell needed to reach the same limit. With a fixed 3 s interlayer time, the pre-pass temperature climbs with every layer (to roughly 690 °C by layer 30 in this model), whereas the adaptive dwell holds it at 150 °C at the cost of about 35% more total build time (528 s against 390 s). The adaptive dwell also grows from under a second to over 20 s as the wall rises, which a constant dwell cannot reproduce. The fixed-case temperatures are likely overestimated, since the model assumes a constant temperature rise per pass and ignores radiation and convection losses, which grow strongly at high temperature. Real values must be established with measurements and a calibrated model.

**Conclusion**

Heat accumulation arises whenever the time between passes is short compared with the thermal time constant of the part, and that time constant grows quickly as the build gets taller. The result is a drifting interpass temperature that changes pool size, bead geometry, cooling rate, phase balance, residual stress, and oxidation behavior. Controlling the interpass temperature, within a window set by the alloy, restores repeatability from layer to layer. The most reliable approach combines a height-aware plan (dwell schedule, path sequencing, heat input scheduling, and cooling or preheating as needed) with calibrated temperature measurement and a closed-loop rule that releases each layer only when the deposit is inside its thermal window.

**Related Topics**

- Thermal modeling and finite element simulation with element activation
- Rosenthal solutions, cooling rate, and solidification microstructure
- Residual stress and distortion management
- Melt pool monitoring and closed-loop control
- Pyrometry, emissivity calibration, and infrared thermography
- Path sequencing and interleaved deposition strategies
- Preheating, heated chambers, and active cooling methods
- In-situ heat treatment effects on titanium alloys, steels, and nickel alloys
- Layer height and bead geometry control under changing thermal conditions
- Post-process heat treatment for homogenizing as-built property gradients