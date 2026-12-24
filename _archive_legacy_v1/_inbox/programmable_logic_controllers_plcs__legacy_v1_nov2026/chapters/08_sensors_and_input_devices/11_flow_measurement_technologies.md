## Flow Measurement Technologies


### Overview

Flow measurement quantifies how much fluid (liquid, gas, steam, or slurry) moves past a point in a pipe, duct, or open channel. In PLC-based systems, flow instruments provide inputs for batching, blending, ratio control, custody transfer, energy monitoring, leak detection, pump and compressor protection, and process optimization.

Flow can be expressed in several ways:

- **Volumetric flow rate** ($Q$): volume per unit time (for example, m³/h, L/min, GPM).
- **Mass flow rate** ($\dot{m}$): mass per unit time (for example, kg/h, lb/min).
- **Velocity** ($v$): the average speed of the fluid in the pipe (m/s).
- **Totalized flow**: the accumulated volume or mass over time, obtained by integrating the rate.

The fundamental relationships are:

$$Q = v\,A, \qquad \dot{m} = \rho\,Q = \rho\,v\,A$$

where $A$ is the pipe's cross-sectional area ($A = \pi D^2/4$ for a circular pipe of inner diameter $D$) and $\rho$ is the fluid density.

**Key Points**

- No single flow technology is best for all fluids and conditions. Selection depends on fluid type, conductivity, viscosity, cleanliness, temperature, pressure, pipe size, accuracy, turndown, pressure drop, and cost.
- Flow technologies measure different physical effects (differential pressure, vortex shedding, electromagnetic induction, transit time, Coriolis force, thermal dispersion, positive displacement, or rotation of a turbine). Each has a characteristic installation requirement and failure mode.
- The PLC is usually responsible for scaling, filtering, totalizing, compensation, alarming, and diagnostics.

### Fundamental Fluid Concepts

#### Reynolds Number

The Reynolds number characterizes the flow regime and strongly affects the accuracy of many flow meters:

$$Re = \frac{\rho\,v\,D}{\mu} = \frac{v\,D}{\nu}$$

where $\mu$ is dynamic viscosity and $\nu = \mu/\rho$ is kinematic viscosity.

- **Laminar flow**: $Re$ below about 2,000.
- **Transitional flow**: roughly 2,000 to 4,000.
- **Turbulent flow**: above about 4,000. Most industrial meters assume or require turbulent flow.

#### Velocity Profile

In turbulent flow, the velocity profile is relatively flat, whereas laminar flow has a parabolic profile. Disturbances such as elbows, valves, pumps, and reducers distort the profile and cause swirl, which is why most meters specify minimum straight-pipe runs upstream and downstream.

#### Continuity and Bernoulli's Principle

For an incompressible fluid, conservation of mass gives:

$$A_1 v_1 = A_2 v_2$$

Bernoulli's equation (ignoring losses and elevation change) relates pressure and velocity:

$$P_1 + \tfrac{1}{2}\rho v_1^2 = P_2 + \tfrac{1}{2}\rho v_2^2$$

These relationships underpin differential-pressure flow measurement.

#### Key Performance Terms

- **Turndown ratio (rangeability)**: the ratio of maximum to minimum flow that the meter can measure within stated accuracy. A meter with a 10:1 turndown can measure from 10% to 100% of its maximum flow.
- **Accuracy**: stated as a percentage of reading (% of rate), a percentage of full scale (% FS), or a combination. A %-of-rate specification is more favorable at low flows.
- **Repeatability**: the ability to reproduce the same reading under identical conditions.
- **Pressure drop (permanent pressure loss)**: energy lost due to the meter's presence.
- **Straight-run requirement**: the number of pipe diameters ($D$) of undisturbed pipe needed upstream and downstream (for example, 10D upstream, 5D downstream).

### Classification of Flow Measurement Technologies

| Category | Technologies |
| --- | --- |
| Differential pressure (DP) | Orifice plate, venturi tube, flow nozzle, Pitot tube, averaging Pitot (Annubar-type), V-cone, wedge |
| Velocity | Turbine, vortex shedding, electromagnetic, ultrasonic (transit-time and Doppler), insertion paddlewheel |
| Mass | Coriolis, thermal mass |
| Positive displacement (PD) | Oval gear, nutating disc, rotary vane, piston, diaphragm (gas) |
| Variable area | Rotameter |
| Open channel | Weir, flume with level measurement |
| Discrete flow detection | Paddle flow switch, thermal flow switch |

### Illustration: Flow Meter Principles

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" role="img" aria-labelledby="fl1">
<title id="fl1">Flow Meter Operating Principles (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Flow Meter Operating Principles (svg_diagram)</text>


<text x="190" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Orifice Plate (DP)</text>

<rect x="40" y="80" width="300" height="50" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="190" y1="80" x2="190" y2="100" stroke="currentColor" stroke-width="5" />

<line x1="190" y1="110" x2="190" y2="130" stroke="currentColor" stroke-width="5" />

<line x1="50" y1="105" x2="130" y2="105" stroke="currentColor" stroke-width="1.5" />

<polygon points="130,105 120,100 120,110" fill="currentColor" />

<line x1="250" y1="105" x2="330" y2="105" stroke="currentColor" stroke-width="1.5" />

<polygon points="330,105 320,100 320,110" fill="currentColor" />

<line x1="150" y1="80" x2="150" y2="50" stroke="currentColor" />

<line x1="230" y1="80" x2="230" y2="50" stroke="currentColor" />

<text x="190" y="152" text-anchor="middle" font-size="11" fill="currentColor">P1 (high) at upstream tap, P2 (low) at downstream tap</text>



<text x="570" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Vortex Shedding</text>

<rect x="420" y="80" width="300" height="50" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="505" y="85" width="10" height="40" fill="currentColor" />

<circle cx="545" cy="95" r="5" fill="none" stroke="currentColor" />

<circle cx="575" cy="115" r="5" fill="none" stroke="currentColor" />

<circle cx="605" cy="95" r="5" fill="none" stroke="currentColor" />

<circle cx="635" cy="115" r="5" fill="none" stroke="currentColor" />

<text x="570" y="152" text-anchor="middle" font-size="11" fill="currentColor">Shedder bar creates alternating vortices, frequency ~ velocity</text>



<text x="190" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Electromagnetic Meter</text>

<rect x="40" y="225" width="300" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="150" y="190" width="80" height="12" fill="none" stroke="currentColor" stroke-width="1.5" transform="translate(0,12)" />

<rect x="150" y="298" width="80" height="12" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="190" y="226" text-anchor="middle" font-size="10" fill="currentColor">coil (N)</text>

<text x="190" y="321" text-anchor="middle" font-size="10" fill="currentColor">coil (S)</text>

<circle cx="120" cy="255" r="5" fill="currentColor" />

<circle cx="260" cy="255" r="5" fill="currentColor" />

<text x="120" y="275" text-anchor="middle" font-size="10" fill="currentColor">electrode</text>

<text x="260" y="275" text-anchor="middle" font-size="10" fill="currentColor">electrode</text>

<text x="190" y="345" text-anchor="middle" font-size="11" fill="currentColor">Voltage induced across electrodes, proportional to velocity</text>



<text x="570" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Transit-Time Ultrasonic</text>

<rect x="420" y="225" width="300" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="460" y="205" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="650" y="285" width="30" height="20" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="475" y1="225" x2="665" y2="285" stroke="currentColor" stroke-dasharray="5 3" />

<text x="570" y="345" text-anchor="middle" font-size="11" fill="currentColor">Upstream vs. downstream transit time difference gives velocity</text>



<text x="190" y="385" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Coriolis Meter</text>

<path d="M60 440 Q 120 400 190 440 Q 260 480 320 440" fill="none" stroke="currentColor" stroke-width="3" />

<text x="190" y="500" text-anchor="middle" font-size="11" fill="currentColor">Vibrating tube twists in proportion to mass flow</text>



<text x="570" y="385" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Thermal Mass</text>

<rect x="420" y="405" width="300" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<circle cx="540" cy="435" r="7" fill="none" stroke="currentColor" stroke-width="2" />

<circle cx="600" cy="435" r="7" fill="currentColor" />

<text x="570" y="500" text-anchor="middle" font-size="11" fill="currentColor">Heated sensor cooling versus reference sensor gives mass flux</text>

</svg>

### Differential Pressure (DP) Flow Meters

A constriction in the pipe (the **primary element**) creates a pressure drop that is related to flow. A DP transmitter (the **secondary element**) measures the pressure difference.

#### Governing Equation

For an incompressible fluid through an orifice, nozzle, or venturi:

$$Q = C_d\,\varepsilon\,A_t\,\sqrt{\frac{2\,\Delta P}{\rho\,(1-\beta^4)}}$$

where:

- $C_d$ is the discharge coefficient (depends on geometry and Reynolds number).
- $\varepsilon$ is the expansion factor (equal to 1 for incompressible liquids, and less than 1 for gases and steam).
- $A_t$ is the throat or bore area.
- $\beta = d/D$ is the diameter ratio (bore diameter over pipe diameter).
- $\Delta P$ is the differential pressure.

The key consequence is that **flow is proportional to the square root of the differential pressure**:

$$Q \propto \sqrt{\Delta P}$$

This has two practical results:

1. The DP signal is nonlinear with flow, so the PLC (or transmitter) must apply **square-root extraction** to obtain a linear flow reading.
2. Accuracy deteriorates at low flow, since a 10% flow corresponds to only 1% of the full-scale DP. Typical usable turndown is about 3:1 to 5:1 for a basic orifice (higher with modern smart transmitters).

#### Square-Root Extraction

If the transmitter outputs a 4–20 mA signal proportional to DP, the percent flow is:

$$\%Flow = 100\,\sqrt{\frac{\%\Delta P}{100}}$$

and the engineering-unit flow is:

$$Q = Q_{max}\,\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

**Worked Example**

A transmitter is ranged 0–100 inH₂O for 0–500 GPM. At a measured $\Delta P = 25$ inH₂O:

$$Q = 500\,\sqrt{\frac{25}{100}} = 500 \times 0.5 = 250\ \text{GPM}$$

A reading of 25% DP corresponds to 50% flow.

#### Types of DP Primary Elements

| Element | Characteristics |
| --- | --- |
| **Orifice plate** | Lowest cost, widely standardized (ISO 5167, AGA-3), but has a higher permanent pressure loss and its sharp edge wears with erosive fluids |
| **Venturi tube** | Low permanent pressure loss, good for dirty fluids and large pipes, but expensive and large |
| **Flow nozzle** | Handles high velocities and steam, with moderate pressure loss |
| **Pitot tube** | Measures local velocity at a point, with low pressure drop, but sensitive to profile and plugging |
| **Averaging Pitot** | Multiple sensing ports across the pipe diameter, with low pressure loss and easy insertion |
| **V-cone** | Cone-shaped constriction, tolerant of short straight runs and conditioned profiles |
| **Wedge** | Suited to slurries and viscous fluids |

#### Tap Locations and Impulse Lines

- **Flange taps**, **corner taps**, and **D and D/2 taps** are the common orifice tap arrangements.
- Impulse lines connect the taps to the transmitter. Their arrangement depends on the fluid:
  - **Liquids**: transmitter below the pipe, or taps at the side, so that gas bubbles can vent.
  - **Gases**: transmitter above the pipe, so that condensate drains back.
  - **Steam**: condensate pots (seal pots) keep the impulse legs equally filled with condensate.
- A **three- or five-valve manifold** allows isolation and zeroing of the transmitter.

**Advantages**: well understood and standardized, no moving parts, suitable for many fluids and high temperatures and pressures.

**Limitations**: nonlinear output, limited turndown, permanent pressure loss, impulse line plugging or freezing, and sensitivity to upstream disturbances.

### Velocity-Based Technologies

#### Turbine Flow Meters

A rotor with blades spins in the flow stream at a rate proportional to the fluid velocity. A magnetic pickup (or other sensor) generates a pulse each time a blade passes. The output frequency is proportional to volumetric flow:

$$f = K\,Q \quad\Rightarrow\quad Q = \frac{f}{K}$$

where $K$ is the **K-factor** (pulses per unit volume) found by calibration.

- **Output**: a pulse train (or frequency), read by a PLC high-speed counter input or frequency-capable module.
- **Strengths**: high accuracy for clean, low-viscosity liquids and gases, wide turndown (about 10:1 or more), and fast response.
- **Limitations**: moving parts and bearings that wear. Particles can damage the rotor. Accuracy depends on viscosity and requires straight runs. The meter should not be overspun, as with gas blowdown or a sudden gas purge of a liquid line.

#### Vortex Shedding Flow Meters

A bluff body (shedder bar) placed in the flow generates alternating vortices downstream. The shedding frequency is proportional to velocity:

$$f = \frac{St\,v}{d}$$

where $St$ is the Strouhal number (approximately constant, about 0.2, over a wide Reynolds-number range) and $d$ is the width of the bluff body. The volumetric flow follows from $Q = vA$.

- **Strengths**: no moving parts, suits liquids, gases, and steam, with moderate accuracy (commonly about ±1% of rate), and good temperature and pressure range. It is widely used for steam measurement.
- **Limitations**: needs a minimum Reynolds number (typically above about 10,000 for linear operation), so it performs poorly at low flow and with high-viscosity fluids. It is sensitive to pipe vibration and needs straight runs. Pressure loss is moderate.
- **Output**: pulse/frequency, 4–20 mA, or digital communication.

#### Electromagnetic (Magmeter) Flow Meters

Based on Faraday's law of induction. A conductive fluid moving through a magnetic field $B$ induces a voltage across electrodes separated by the pipe diameter $D$:

$$E = k\,B\,D\,v$$

where $k$ is a constant of the meter design.

- **Requirements**: the fluid must be electrically conductive (typically above about 5 µS/cm, vendor-dependent). It cannot measure hydrocarbons, most gases, or deionized water at low conductivity.
- **Strengths**: no moving parts and no obstruction. Pressure drop is essentially zero. It is unaffected by density, temperature, viscosity, and pressure (within limits). It handles slurries, corrosive fluids, and dirty liquids, and has a wide turndown (often 100:1 or more) with high accuracy (about ±0.2% to ±0.5% of rate).
- **Limitations**: pipe must be full (empty-pipe detection is often included). Electrodes can coat. Requires correct grounding with grounding rings or electrodes. Air bubbles and entrained solids can cause noise.
- **Liner and electrode materials** must be chosen for chemical compatibility (for example, PTFE, rubber, or polyurethane liners, and stainless steel, Hastelloy, or titanium electrodes).

#### Ultrasonic Flow Meters

**Transit-time (time-of-flight)**: Two transducers send ultrasonic pulses with and against the flow. The difference in transit time is proportional to velocity:

$$v = \frac{L}{2\cos\theta}\cdot\frac{t_{up}-t_{down}}{t_{up}\,t_{down}}$$

where $L$ is the acoustic path length, $\theta$ is the angle between the path and the pipe axis, $t_{down}$ is the transit time with the flow, and $t_{up}$ is the transit time against it. For small differences, this reduces to $\Delta t \approx 2 L v \cos\theta / c^2$, where $c$ is the speed of sound in the fluid.

**Doppler**: Sound is reflected from particles or bubbles in the fluid, and the frequency shift is proportional to velocity: $\Delta f = 2 f_0 v\cos\theta / c$. This suits dirty or aerated fluids.

| Type | Best for | Limitation |
| --- | --- | --- |
| Transit-time | Clean liquids and gases with few particles | Heavy solids or bubbles attenuate the signal |
| Doppler | Slurries, wastewater, liquids with particles or bubbles | Less accurate, and needs scatterers |
| Clamp-on | Retrofit without process interruption | Depends on pipe material, wall condition, and coupling |
| Inline (wetted) | Higher accuracy | Requires cutting the pipe |
| Multipath | Custody transfer and gas metering | Higher cost |

- **Strengths**: non-intrusive options, no pressure drop, and bidirectional measurement. Clamp-on versions are easy to install.
- **Limitations**: depend on acoustic properties, pipe condition, and profile. Entrained gas reduces accuracy. Clamp-on accuracy is typically lower than inline.

#### Insertion Paddlewheel Meters

A small paddlewheel inserted into the pipe rotates in proportion to velocity and produces a pulse or frequency output. It is a low-cost choice for clean water, but it can be fouled by debris.

### Mass Flow Technologies

#### Coriolis Mass Flow Meters

One or more tubes are vibrated at their resonant frequency. Fluid flowing through the tubes produces Coriolis forces that cause a phase shift (twist) between sensors at the inlet and outlet sides of the tube. The phase or time shift is proportional to mass flow:

$$\dot{m} = K_s\,\Delta t$$

where $\Delta t$ is the time difference between the sensor signals and $K_s$ is a calibration constant dependent on the tube geometry and stiffness.

The resonant frequency also depends on the density of the fluid in the tubes, which allows the meter to output **density** in addition to mass flow. Many Coriolis meters also provide fluid temperature, and derived values such as concentration (for example, °Brix or % solids) and volumetric flow ($Q = \dot{m}/\rho$).

- **Strengths**: direct mass measurement, very high accuracy (about ±0.1% of rate or better), independent of flow profile (so little straight run is needed), and it measures density simultaneously. It handles a wide range of liquids and gases, and has wide turndown.
- **Limitations**: higher cost, size and weight for large lines, sensitivity to external vibration and mounting stress, pressure drop for some tube designs, and entrained gas can disturb tube oscillation (although modern transmitters mitigate this).
- **Typical uses**: custody transfer, batching, blending, chemical dosing, and food and beverage.

#### Thermal Mass Flow Meters

A heated sensor and a reference temperature sensor are placed in the flow. The flowing gas cools the heated element, and the power required to maintain a constant temperature difference (or the temperature difference at constant power) is related to the **mass flux**. A simplified relation from King's law is:

$$P = (a + b\,(\rho v)^{n})\,\Delta T$$

where $P$ is the heater power, $\rho v$ is the mass flux, $\Delta T$ is the temperature difference between the heated and reference elements, and $a$, $b$, $n$ are empirical constants (with $n$ about 0.5).

- **Strengths**: measures gas mass flow directly with no need for temperature or pressure compensation, low pressure drop, wide turndown (often 100:1), and good low-flow sensitivity. It is common for compressed air, natural gas, biogas, and combustion air.
- **Limitations**: calibrated for a specific gas or gas mixture (a change in composition changes the reading). Moisture, condensation, and dirt on the sensor can cause errors. Needs straight runs and a fully developed profile.

### Positive Displacement Meters

Positive displacement (PD) meters trap and count fixed volumes of fluid as it passes through (for example, oval gear, nutating disc, rotary vane, and diaphragm designs). The rate of rotation is proportional to volume.

$$Q = V_{rev}\,N$$

where $V_{rev}$ is the volume displaced per revolution and $N$ is the revolution rate.

- **Strengths**: excellent for viscous fluids (oils, fuels, resins), high accuracy independent of the flow profile, no straight run needed, and good at low flows.
- **Limitations**: moving parts wear, there is pressure drop, and solids can jam the mechanism. Not suitable for slurries and abrasive fluids. They should be protected with strainers and need periodic maintenance.
- **Output**: usually pulses through a pulse transmitter or encoder.

### Variable Area Meters (Rotameters)

A float rises in a vertical tapered tube until the annular area between the float and the tube wall balances the forces on the float. The float position indicates the flow on a scale.

- **Strengths**: simple, low cost, no power, direct visual indication, and good for low flows.
- **Limitations**: must be mounted vertically, limited accuracy (about ±2% FS), and glass tubes may break. Electronic versions with limit switches or analog outputs (magnetic float follower or inductive sensors) allow PLC interfacing.

### Open-Channel Flow

For partially filled channels and flumes (such as wastewater, irrigation, and stormwater), flow is inferred from the **level (head)** upstream of a known hydraulic structure.

**V-notch weir**:

$$Q = C\,H^{5/2}$$

**Rectangular weir** (simplified):

$$Q = C\,L\,H^{3/2}$$

**Parshall flume**: $Q = K\,H_a^{\,n}$ (with $K$ and $n$ dependent on throat width).

where $H$ is the head above the weir crest, $L$ is the crest length, and $C$, $K$, $n$ are empirical constants determined by weir or flume geometry and units. The PLC reads a level signal (often ultrasonic or radar) and applies the head-to-flow equation or a lookup table.

### Flow Switches (Discrete Flow Detection)

Where only the presence or absence of flow is needed (for example, pump protection or cooling-water confirmation), a flow switch gives a discrete output.

- **Paddle (vane) switches**: a paddle deflects in the flow and actuates a magnetic or mechanical switch.
- **Thermal flow switches**: the cooling of a heated element indicates flow, with no moving parts.
- **Variable-area switches**: a piston or float reaches a set position.

These are wired to PLC digital inputs, with an on-delay (for example, 3 to 10 s) in the program to prevent nuisance trips from startup transients or pulsation.

### Technology Selection

```mermaid
flowchart TD
    A["Define fluid and requirements"] --> B{"Need mass flow directly?"}
    B -- Yes --> C{"Liquid or gas?"}
    C -- Liquid --> C1["Coriolis"]
    C -- Gas --> C2["Thermal mass or Coriolis"]
    B -- No --> D{"Conductive liquid?"}
    D -- Yes --> D1["Electromagnetic"]
    D -- No --> E{"Clean low-viscosity fluid?"}
    E -- Yes --> E1["Turbine, vortex, or ultrasonic"]
    E -- No --> F{"Viscous fluid?"}
    F -- Yes --> F1["Positive displacement or Coriolis"]
    F -- No --> G{"Large pipe or steam or high temperature?"}
    G -- Yes --> G1["Vortex, DP with averaging Pitot, or multipath ultrasonic"]
    G -- No --> G2["Orifice DP or rotameter for simple needs"]
```

#### Comparison Matrix

Values are typical, and they differ by vendor and model. Verify them against the datasheet of the actual instrument.

| Technology | Measures | Typical Accuracy | Typical Turndown | Fluid Suitability | Pressure Drop | Moving Parts |
| --- | --- | --- | --- | --- | --- | --- |
| Orifice (DP) | Volumetric (inferred) | ±1–2% of rate | 3:1 – 5:1 | Clean liquids, gases, steam | Moderate–High | No |
| Venturi (DP) | Volumetric (inferred) | ±0.5–1.5% | 3:1 – 5:1 | Liquids, gases, some slurries | Low | No |
| Averaging Pitot | Volumetric (inferred) | ±1–2% | ~5:1 | Clean liquids, gases, steam | Very low | No |
| Turbine | Volumetric | ±0.25–1% | 10:1+ | Clean, low-viscosity | Moderate | Yes |
| Vortex | Volumetric | ±1% | 10:1 – 20:1 | Liquids, gases, steam | Moderate | No |
| Electromagnetic | Volumetric | ±0.2–0.5% | 100:1 | Conductive liquids and slurries | None | No |
| Ultrasonic (transit-time) | Volumetric | ±0.5–2% | 50:1+ | Clean liquids, gases | None | No |
| Ultrasonic (Doppler) | Volumetric | ±2–5% | ~10:1 | Dirty liquids, slurries | None | No |
| Coriolis | Mass, density | ±0.1–0.5% | 20:1 – 100:1 | Most liquids, gases | Low–Moderate | No (vibrating tubes) |
| Thermal mass | Mass (gas) | ±1–2% | 100:1 | Gases | Very low | No |
| Positive displacement | Volumetric | ±0.1–0.5% | 10:1 – 100:1 | Viscous liquids | Moderate–High | Yes |
| Rotameter | Volumetric | ±2% FS | 10:1 | Clean liquids, gases | Low | Float |

### Installation Practices

- **Straight runs**: follow the manufacturer's recommendations (for example, 10D to 20D upstream and 5D downstream for many DP, vortex, and turbine meters). Flow conditioners (tube bundles or perforated plates) can shorten required runs.
- **Full pipe**: electromagnetic and ultrasonic meters require a completely filled pipe. Install them in rising sections or low points, and avoid placing them at the highest point of the line or at a free-discharge outlet.
- **Orientation**: follow the manufacturer's guidance (for example, horizontal tube arrangement for liquids with some Coriolis designs, vertical upward flow for rotameters).
- **Grounding**: electromagnetic meters need proper grounding so that the process fluid and meter reference potential are equal.
- **Strainers and filters**: protect turbine, PD, and thermal meters from debris.
- **Bypass and isolation valves**: allow maintenance without shutting down the process.
- **Vibration and mounting**: isolate Coriolis and vortex meters from pump and pipe vibration.
- **Temperature and pressure effects**: keep the transmitter electronics within the specified ambient range, and use remote mounting if needed.
- **Direction**: observe the flow arrow on the body.

### PLC Interfacing

#### Signal Types

| Output | Typical Use | PLC Interface |
| --- | --- | --- |
| 4–20 mA (rate) | DP transmitters, magmeters, Coriolis, vortex | Analog input module |
| Pulse / frequency | Turbine, vortex, PD, magmeter, paddlewheel | High-speed counter or frequency input |
| Digital communication | HART, PROFIBUS PA, FOUNDATION Fieldbus, PROFINET, EtherNet/IP, Modbus, IO-Link | Fieldbus/network interface |
| Discrete (relay/transistor) | Flow switches, alarm outputs | Digital input |

Pulse inputs have the advantage that totalization can be done by counting pulses in the PLC without any loss from the analog conversion, and a high-speed counter will not miss pulses the way the scan cycle can for fast signals.

```mermaid
flowchart LR
    S["Flow sensor / transmitter"] --> T{"Output type"}
    T -- "4-20 mA" --> AI["Analog input module"]
    T -- "Pulse / frequency" --> HSC["High-speed counter input"]
    T -- "Fieldbus" --> NET["Network interface"]
    AI --> SC["Scaling and square-root extraction if DP"]
    HSC --> FR["Frequency to rate and pulse totalizer"]
    NET --> DV["Process value, status, diagnostics"]
    SC --> LG["Filtering, alarms, totalizing, PID"]
    FR --> LG
    DV --> LG
```

### Programming Examples

#### Analog Flow Scaling with Square-Root Extraction and Low-Flow Cutoff

```iecst
FUNCTION_BLOCK FB_FlowDP
VAR_INPUT
    iRaw        : INT;              // Raw counts from analog input
    rRawMin     : REAL := 0.0;      // Counts at 4 mA (module-specific)
    rRawMax     : REAL := 27648.0;  // Counts at 20 mA (module-specific)
    rQmax       : REAL := 500.0;    // Flow at 20 mA (e.g., GPM)
    rCutoffPct  : REAL := 1.0;      // Low-flow cutoff in % of DP span
END_VAR
VAR_OUTPUT
    rFlow       : REAL;             // Linearized flow (engineering units)
    rDPpct      : REAL;             // Differential pressure, % of span
    bFault      : BOOL;
END_VAR
VAR
    rmA         : REAL;
END_VAR

rmA := 4.0 + 16.0 * (INT_TO_REAL(iRaw) - rRawMin) / (rRawMax - rRawMin);

// NAMUR NE43-style fault limits
bFault := (rmA < 3.6) OR (rmA > 21.0);

IF NOT bFault THEN
    rDPpct := LIMIT(0.0, (rmA - 4.0) / 16.0 * 100.0, 100.0);
    IF rDPpct < rCutoffPct THEN
        rFlow := 0.0;               // Suppress noise-driven reading at zero flow
    ELSE
        rFlow := rQmax * SQRT(rDPpct / 100.0);
    END_IF
END_IF
// On fault the last value is held; consuming logic must check bFault.
END_FUNCTION_BLOCK
```

The low-flow cutoff matters because the square-root function amplifies noise near zero. Many smart DP transmitters can perform the square-root extraction internally, so confirm where the extraction is done to avoid applying it twice.

#### Pulse Input: Frequency to Flow and Totalizer

This example assumes the PLC's high-speed counter (or a periodic scan) provides a cumulative pulse count. It computes the rate from pulse differences over a fixed sample time and accumulates the total.

```iecst
FUNCTION_BLOCK FB_PulseFlow
VAR_INPUT
    udiPulseCount : UDINT;          // Free-running counter value from HSC
    rKFactor      : REAL := 100.0;  // Pulses per liter (from calibration tag)
    rSampleTime   : REAL := 1.0;    // Sample period in seconds
    bResetTotal   : BOOL;
END_VAR
VAR_OUTPUT
    rFlowLpm      : REAL;           // Flow rate in L/min
    rTotalLiters  : REAL;           // Totalized volume in L
END_VAR
VAR
    udiPrev       : UDINT;
    udiDelta      : UDINT;
    bInit         : BOOL := FALSE;
    tonSample     : TON;
END_VAR

// Run the calculation once per sample period
tonSample(IN := NOT tonSample.Q, PT := REAL_TO_TIME(rSampleTime * 1000.0));

IF tonSample.Q THEN
    IF NOT bInit THEN
        udiPrev := udiPulseCount;
        bInit   := TRUE;
    ELSE
        // Unsigned subtraction handles counter rollover in modulo arithmetic
        udiDelta := udiPulseCount - udiPrev;
        udiPrev  := udiPulseCount;

        // pulses / (pulses per liter) = liters in this period
        rTotalLiters := rTotalLiters + UDINT_TO_REAL(udiDelta) / rKFactor;
        // liters per sample period -> liters per minute
        rFlowLpm := (UDINT_TO_REAL(udiDelta) / rKFactor) * (60.0 / rSampleTime);
    END_IF
END_IF

IF bResetTotal THEN
    rTotalLiters := 0.0;
END_IF
END_FUNCTION_BLOCK
```

**Key Points**

- Counting pulses accumulates exactly, and the rate is an average over the sample window. A longer window gives a smoother rate but slower response, and at very low flows few pulses arrive per window, so the rate becomes quantized.
- Use a 32-bit counter, or handle rollover for narrower counters. Keep the totalizer in a retentive (battery- or non-volatile-backed) memory area if the total must survive a power cycle. The REAL data type loses precision for large totals (about 7 significant digits), so use LREAL or accumulate in DINT/LINT for long-term totals.

#### Flow Switch Confirmation with Delay

```iecst
PROGRAM PRG_CoolingFlowProtect
VAR
    bFlowSwitch : BOOL;     // Digital input, TRUE = flow present
    bPumpRun    : BOOL;     // Pump running status
    tonNoFlow   : TON;
    bNoFlowTrip : BOOL;
END_VAR

// Allow 5 s after pump start for flow to establish before declaring a fault
tonNoFlow(IN := bPumpRun AND NOT bFlowSwitch, PT := T#5s);
bNoFlowTrip := tonNoFlow.Q;
END_PROGRAM
```

**Output** (behavior summary): If the pump is running and flow is absent for 5 continuous seconds, `bNoFlowTrip` becomes TRUE. A momentary flow dropout shorter than 5 s resets the timer and does not trip.

#### Flow Ratio Control (Blending)

Ratio control keeps a "wild" stream and a "controlled" stream in a set ratio:

$$SP_{B} = R \times PV_{A}$$

where $PV_A$ is the measured flow of the wild stream A, $R$ is the desired ratio, and $SP_B$ becomes the setpoint of the PID controller regulating stream B.

```iecst
// Pseudocode-style ST: ratio setpoint for stream B (limits and PID call depend on platform)
rFlowB_SP := LIMIT(rMinB, rRatio * rFlowA_PV, rMaxB);
// rFlowB_SP is then passed to the stream B PID controller as its setpoint
```

#### Batching with Flow Totalization

```iecst
PROGRAM PRG_Batch
VAR
    fbFlow       : FB_PulseFlow;
    udiPulses    : UDINT;
    bStart       : BOOL;
    bValve       : BOOL;
    rTarget      : REAL := 500.0;   // liters
    rPreAct      : REAL := 5.0;     // liters closed early for in-flight material
    bDone        : BOOL;
    rtStart      : R_TRIG;
END_VAR

rtStart(CLK := bStart);

IF rtStart.Q THEN
    fbFlow.bResetTotal := TRUE;     // Clear total at batch start
    bValve := TRUE;
    bDone  := FALSE;
ELSE
    fbFlow.bResetTotal := FALSE;
END_IF

fbFlow(udiPulseCount := udiPulses);

// Close the valve early by the pre-act (anticipation) amount
IF bValve AND (fbFlow.rTotalLiters >= (rTarget - rPreAct)) THEN
    bValve := FALSE;
    bDone  := TRUE;
END_IF
END_PROGRAM
```

The **pre-act** (or "in-flight" compensation) accounts for material that continues to flow while the valve closes. It is typically tuned from actual batch results (for example, by comparing delivered quantities to targets and adjusting).

### Compensation and Corrections

#### Gas Flow Compensation

Volumetric gas flow depends on pressure and temperature, so measurements are usually corrected to standard (reference) conditions. From the ideal-gas relationship:

$$Q_{std} = Q_{act}\,\frac{P_{act}}{P_{std}}\cdot\frac{T_{std}}{T_{act}}\cdot\frac{1}{Z}$$

where temperatures are absolute (kelvin) and pressures are absolute, $P_{std}$ and $T_{std}$ are the reference conditions (for example, 101.325 kPa and 273.15 K or 288.15 K, which vary by industry and contract), and $Z$ is the compressibility factor for real-gas behavior.

For DP meters on gases and steam, the density $\rho$ in the flow equation also changes with pressure and temperature, so the PLC typically uses pressure and temperature transmitters to compute density and correct the flow in real time.

#### Mass from Volumetric

$$\dot{m} = \rho(T,P)\,Q$$

When using a volumetric meter, the PLC can calculate mass flow with a density value that is measured, computed from temperature, or looked up from a table.

#### Viscosity and Reynolds-Number Effects

Turbine and DP meters have a calibration that changes with viscosity (or Reynolds number). Where large viscosity swings exist, use a meter that is less sensitive (Coriolis, PD, or magmeter), or apply a correction curve.

#### Temperature Effects in Liquids

Volumetric measurements of liquids such as petroleum products are often corrected to a base temperature using volume correction factors defined in industry standards (for example, API MPMS tables). This is part of custody-transfer systems.

### Calibration and Verification

- **Master meter comparison**: compare the in-service meter with a reference meter in series.
- **Gravimetric (weigh-tank) method**: collect fluid in a tank over a measured time and compare the weighed mass to the totalized reading.
- **Volumetric prover**: used for custody-transfer liquid meters.
- **Zero check**: for Coriolis and magmeters, perform a zero check or zero adjustment with the line completely full and flow stopped (using the isolation valves).
- **Electronic verification**: many modern meters offer built-in diagnostics that verify electronic and sensor health (for example, coil resistance on magmeters or tube stiffness on Coriolis), which can support traceable verification without removal.
- **DP transmitter calibration**: apply known pressures to verify zero, span, and square-root function.
- Record as-found and as-left data, and set recalibration intervals by criticality and drift history.

### Troubleshooting

| Symptom | Possible Cause | Typical Action |
| --- | --- | --- |
| Flow reading non-zero at zero flow | Zero offset, noise, unfiltered square-root extraction, vibration, or leaking valve | Apply a zero adjustment or low-flow cutoff, check isolation valves, add filtering |
| Reading erratic or noisy | Entrained gas or air, pulsation, electrical noise, incorrect grounding | Fix the source (vent air, add a dampener), check shielding and grounding |
| Reading too low or too high on a DP meter | Plugged or leaking impulse lines, changes in density, worn orifice edge | Purge or rod the lines, check wet-leg or condensate level, inspect the plate |
| Magmeter reads zero or unstable | Empty or partially full pipe, fouled electrodes, low conductivity, poor grounding | Verify full pipe, clean electrodes, check grounding rings |
| Vortex meter reads zero at low flow | Flow below the minimum Reynolds number or minimum velocity | Reduce the meter size or choose another technology |
| Turbine meter drifts or slows | Worn bearings, debris, viscosity change | Inspect and service, install a strainer |
| Coriolis zero drifts or reading unstable | Mounting stress, vibration, gas entrainment, or an incorrect zero | Re-mount, isolate vibrations, re-zero with full line and no flow |
| Pulse total incorrect | Wrong K-factor, missed pulses (slow scan or no high-speed input), counter rollover | Use a high-speed counter, verify the K-factor, handle rollover |
| Ultrasonic signal weak or lost | Gas bubbles, scaling or deposit in the pipe, poor coupling (clamp-on) | Reposition, clean, improve the coupling or choose another mounting location |
| Reading changes with fluid composition | Thermal meter calibrated for a different gas, or density change | Reconfigure the gas type, or use a Coriolis instead |

### Safety and Reliability Considerations

- **Hazardous areas**: choose instruments certified for the area classification (ATEX, IECEx, or NEC/CEC), and use intrinsically safe barriers or approved enclosures as needed.
- **Pressure and temperature ratings**: verify that the flange rating, material, and electronics ratings suit the process, including upset and cleaning conditions (such as steam-in-place sanitation).
- **Fail-safe behavior**: configure what the meter and PLC do on loss of signal (hold, zero, or alarm), and design interlocks so a failed flow input drives the process to a safe state.
- **Redundancy**: critical measurements (for example, combustion air to a burner) may use redundant or diverse meters with comparison logic.
- **Functional safety**: where a flow measurement is part of a safety instrumented function, use certified instruments and verify the required Safety Integrity Level (SIL) and proof-test interval (see IEC 61511).
- **Custody transfer**: legal metrology requirements (for example, OIML and API standards) apply to billing-grade measurements and may restrict adjustments and require sealing.

### Best Practices

- Select the technology on the **fluid and process conditions first**, then on accuracy and cost.
- Check the **turndown** against the expected operating range, not just the maximum flow.
- Specify **straight-run** and installation requirements early in piping design.
- Use **pulse inputs with high-speed counters** for totalization where accuracy matters.
- Keep **totalizers in retentive memory** and use data types with enough precision.
- Implement **signal validation** in the PLC (range checks, rate-of-change limits, and comparisons between redundant or related measurements, such as pump speed versus flow).
- Document **K-factors, ranges, density or compensation assumptions, and calibration data** in the PLC program and in asset records.
- Behavior and specifications vary by manufacturer, model, firmware, and installation, so verify details against the actual device documentation.

**Conclusion**

Flow measurement spans a diverse set of technologies, each exploiting a different physical effect: pressure differential, vortex shedding, electromagnetic induction, acoustic transit time, Coriolis force, thermal dispersion, volumetric displacement, or rotation. The best choice depends on the fluid's properties, the required accuracy and turndown, the installation constraints, and the cost of ownership. In a PLC system, the reliable use of a flow signal depends on correct scaling (including square-root extraction for DP meters), pulse handling, compensation for gas and liquid properties, totalization, diagnostics, and fail-safe logic. Combining the right sensor with sound installation and programming practice gives dependable measurement for control, batching, monitoring, and billing.

**Related Topics**

- Differential Pressure Transmitters and Impulse Line Design
- Analog Scaling, Square-Root Extraction, and Signal Filtering
- High-Speed Counter Inputs and Frequency Measurement
- Gas Flow Compensation: Pressure, Temperature, and Compressibility
- Coriolis Meter Setup, Zeroing, and Diagnostics
- Batching and Blending Control Strategies
- Ratio and Cascade Control with Flow Loops
- HART, PROFIBUS PA, and Industrial Ethernet Device Integration
- Custody Transfer, Provers, and Legal Metrology
- Open-Channel Flow and Level-Based Flow Calculation