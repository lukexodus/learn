## The International System of Units and Dimensional Analysis


### Overview

The International System of Units (SI) is the globally standardized system of measurement maintained by the Bureau International des Poids et Mesures (BIPM). It underpins every sensor specification, calibration certificate, and control-system computation in robotics and automation. Dimensional analysis is the complementary mathematical discipline for tracking, verifying, and converting the physical dimensions carried by quantities through engineering equations. Together they form the language in which sensor accuracy, measurement uncertainty, and system behavior are expressed unambiguously.

### The Seven SI Base Units

Since the 2019 redefinition, all seven base units are defined by fixing the numerical values of fundamental physical constants, rather than by physical artifacts.

| Quantity | Unit | Symbol | Defining Constant |
| --- | --- | --- | --- |
| Time | second | $s$ | Fixed frequency of the caesium-133 hyperfine transition, $\Delta\nu_{Cs}$ |
| Length | metre | $m$ | Fixed value of the speed of light, $c$ |
| Mass | kilogram | $kg$ | Fixed value of the Planck constant, $h$ |
| Electric current | ampere | $A$ | Fixed value of the elementary charge, $e$ |
| Temperature | kelvin | $K$ | Fixed value of the Boltzmann constant, $k_B$ |
| Amount of substance | mole | $mol$ | Fixed value of the Avogadro constant, $N_A$ |
| Luminous intensity | candela | $cd$ | Fixed luminous efficacy of 540 THz radiation |

**Key Points**

- The kilogram is no longer defined by the physical prototype (the International Prototype Kilogram); it is derived from the Planck constant via a Kibble balance.
- The metre is defined such that $c = 299{,}792{,}458\ m/s$ exactly.
- All other SI units — called **derived units** — are formed by algebraic combinations of these seven base units.

### Derived Units Relevant to Robotics and Automation

Derived units carry compound dimensions built from the base set. The table below lists units that appear constantly in sensor datasheets and control equations.

| Quantity | Unit | Symbol | In Base Units |
| --- | --- | --- | --- |
| Force | newton | $N$ | $kg \cdot m \cdot s^{-2}$ |
| Pressure | pascal | $Pa$ | $kg \cdot m^{-1} \cdot s^{-2}$ |
| Energy | joule | $J$ | $kg \cdot m^2 \cdot s^{-2}$ |
| Power | watt | $W$ | $kg \cdot m^2 \cdot s^{-3}$ |
| Electric charge | coulomb | $C$ | $A \cdot s$ |
| Voltage | volt | $V$ | $kg \cdot m^2 \cdot s^{-3} \cdot A^{-1}$ |
| Resistance | ohm | $\Omega$ | $kg \cdot m^2 \cdot s^{-3} \cdot A^{-2}$ |
| Frequency | hertz | $Hz$ | $s^{-1}$ |
| Angular velocity | radian/second | $rad/s$ | $s^{-1}$ |
| Magnetic flux density | tesla | $T$ | $kg \cdot s^{-2} \cdot A^{-1}$ |

For a rotational encoder reading angular velocity, or an IMU reporting linear acceleration in $m/s^2$, the underlying quantity is always traceable back to this base-unit decomposition — this traceability is exactly what dimensional analysis exploits.

### SI Prefixes

Prefixes scale a unit by powers of ten and are essential when reading sensor resolution specs (e.g., a MEMS accelerometer noise density in $\mu g/\sqrt{Hz}$).

| Prefix | Symbol | Factor |
| --- | --- | --- |
| tera | $T$ | $10^{12}$ |
| giga | $G$ | $10^{9}$ |
| mega | $M$ | $10^{6}$ |
| kilo | $k$ | $10^{3}$ |
| milli | $m$ | $10^{-3}$ |
| micro | $\mu$ | $10^{-6}$ |
| nano | $n$ | $10^{-9}$ |
| pico | $p$ | $10^{-12}$ |

**Example**

A datasheet specifies a pressure sensor resolution of $1\ kPa$. Converted: $1\ kPa = 1{,}000\ Pa = 1{,}000\ kg \cdot m^{-1} \cdot s^{-2}$.

### Dimensional Analysis: Core Principle

Dimensional analysis rests on the **principle of dimensional homogeneity**: every additive term in a physically valid equation must carry identical dimensions. This is used to:

1. Verify the correctness of a derived formula before implementing it in firmware or a control loop.
2. Derive the functional form of a relationship between physical quantities when the underlying physics is only partially known (via the Buckingham π theorem).
3. Convert between unit systems (e.g., imperial sensor datasheets to SI-based control software).

Dimensions are denoted with square brackets: $[L]$ for length, $[M]$ for mass, $[T]$ for time, $[I]$ for current, $[\Theta]$ for temperature, $[N]$ for amount, $[J]$ for luminous intensity.

**Example**

Check the dimensional homogeneity of the kinematic equation used in dead-reckoning odometry:

$$x = x_0 + v_0 t + \frac{1}{2}at^2$$

- $[x] = [L]$
- $[v_0 t] = [L T^{-1}][T] = [L]$
- $[\frac{1}{2}at^2] = [L T^{-2}][T^2] = [L]$

All three terms reduce to $[L]$, confirming the equation is dimensionally consistent — a necessary (but not sufficient) condition for correctness.

### The Buckingham π Theorem

For a physical problem involving $n$ variables expressed in $k$ independent fundamental dimensions, the relationship can be reduced to an equation of $n - k$ dimensionless groups (π groups). This is the formal basis for deriving dimensionless numbers used in sensor and actuator design — for instance, the **Reynolds number** ($Re = \rho v L / \mu$) governing flow-sensor behavior, or the **Strouhal number** used in vortex-shedding flow meters.

**Key Points**

- Reduces experimental design space: instead of testing every combination of $n$ variables independently, only $n-k$ dimensionless groups need be swept.
- Widely applied in calibrating flow sensors, thermal sensors, and scaled robotic testbeds (e.g., relating a scaled prototype's dynamics to a full-size robot via Froude number matching).

### Unit Systems Encountered in Practice

| System | Base Length | Base Mass | Base Time | Notes |
| --- | --- | --- | --- | --- |
| SI (MKS) | metre | kilogram | second | Standard for control software and firmware |
| CGS | centimetre | gram | second | Occasionally seen in older physics/sensor literature |
| Imperial/US Customary | foot/inch | pound-mass | second | Common in US industrial datasheets (e.g., PSI, in-lbs torque) |

[Inference] Robotics stacks (ROS/ROS 2 conventions, for example) standardize internally on SI units (metres, radians, seconds) specifically to eliminate unit-mismatch bugs when integrating sensors and actuators sourced from vendors using differing native unit systems; a system's actual internal convention should be confirmed against its documentation.

### Unit Conversion Methodology (Factor-Label / Dimensional Analysis Method)

The safest way to convert between units is by multiplying by conversion factors expressed as ratios equal to 1, allowing units to cancel algebraically.

**Example**

Convert an IMU angular rate reading of $250\ {}^\circ/s$ to $rad/s$ for use in a quaternion integration algorithm:

$$250\ \frac{{}^\circ}{s} \times \frac{\pi\ rad}{180\ {}^\circ} = 4.363\ rad/s$$

The degree units cancel, leaving the correct target dimension.

### Dimensional Analysis in Sensor Signal Chains

Every stage of a sensor's signal chain — transducer, signal conditioning, ADC, digital scaling — introduces a unit transformation that must be dimensionally tracked.

```mermaid
flowchart LR
    A["Physical Quantity<br/>e.g., Pressure [Pa]"] --> B["Transducer<br/>Pa to mV"]
    B --> C["Signal Conditioning<br/>mV to V (amplified)"]
    C --> D["ADC<br/>V to counts (digital, dimensionless)"]
    D --> E["Firmware Scaling<br/>counts to Pa (engineering units)"]
    E --> F["Application Layer<br/>Pa used in control law"]
```

**Key Points**

- The ADC stage converts a dimensioned analog quantity (volts) into a dimensionless digital count — the "unit" reappears only after firmware applies the sensor's characterized scale factor and offset (typically in $\text{engineering-unit}/\text{count}$).
- Loss of dimensional tracking at this stage is a common source of scaling bugs in embedded sensor drivers.

### Diagram: SI Base and Derived Unit Relationships

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" font-family="sans-serif">
<text x="400" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">SI Base Units and Selected Derived Units (svg_diagram)</text>

<g font-size="13" fill="#ffffff">
<rect x="40" y="70" width="90" height="40" rx="6" fill="#2563eb" />
<text x="85" y="95" text-anchor="middle">metre (m)</text>



```
<rect x="40" y="130" width="90" height="40" rx="6" fill="#2563eb" />
<text x="85" y="155" text-anchor="middle">kilogram (kg)</text>

<rect x="40" y="190" width="90" height="40" rx="6" fill="#2563eb" />
<text x="85" y="215" text-anchor="middle">second (s)</text>

<rect x="40" y="250" width="90" height="40" rx="6" fill="#2563eb" />
<text x="85" y="275" text-anchor="middle">ampere (A)</text>

<rect x="40" y="310" width="90" height="40" rx="6" fill="#2563eb" />
<text x="85" y="335" text-anchor="middle">kelvin (K)</text>
```

</g>

<g font-size="13" fill="#ffffff">
<rect x="330" y="70" width="110" height="40" rx="6" fill="#059669" />
<text x="385" y="95" text-anchor="middle">newton (N)</text>



```
<rect x="330" y="130" width="110" height="40" rx="6" fill="#059669" />
<text x="385" y="155" text-anchor="middle">pascal (Pa)</text>

<rect x="330" y="190" width="110" height="40" rx="6" fill="#059669" />
<text x="385" y="215" text-anchor="middle">watt (W)</text>

<rect x="330" y="250" width="110" height="40" rx="6" fill="#059669" />
<text x="385" y="275" text-anchor="middle">volt (V)</text>

<rect x="330" y="310" width="110" height="40" rx="6" fill="#059669" />
<text x="385" y="335" text-anchor="middle">tesla (T)</text>
```

</g>

<g font-size="13" fill="#1a1a1a">
<rect x="600" y="70" width="160" height="40" rx="6" fill="#fbbf24" />
<text x="680" y="95" text-anchor="middle">Force/Torque Sensors</text>



```
<rect x="600" y="130" width="160" height="40" rx="6" fill="#fbbf24" />
<text x="680" y="155" text-anchor="middle">Pressure/Flow Sensors</text>

<rect x="600" y="190" width="160" height="40" rx="6" fill="#fbbf24" />
<text x="680" y="215" text-anchor="middle">Power/Energy Monitors</text>

<rect x="600" y="250" width="160" height="40" rx="6" fill="#fbbf24" />
<text x="680" y="275" text-anchor="middle">Voltage/ADC Interfaces</text>

<rect x="600" y="310" width="160" height="40" rx="6" fill="#fbbf24" />
<text x="680" y="335" text-anchor="middle">Magnetometers/Encoders</text>
```

</g>

<g stroke="#9ca3af" stroke-width="1.5" fill="none">
<line x1="130" y1="90" x2="330" y2="90" />
<line x1="130" y1="150" x2="330" y2="150" />
<line x1="130" y1="210" x2="330" y2="210" />
<line x1="130" y1="270" x2="330" y2="270" />
<line x1="130" y1="330" x2="330" y2="330" />



```
<line x1="440" y1="90" x2="600" y2="90" />
<line x1="440" y1="150" x2="600" y2="150" />
<line x1="440" y1="210" x2="600" y2="210" />
<line x1="440" y1="270" x2="600" y2="270" />
<line x1="440" y1="330" x2="600" y2="330" />
```

</g>

<text x="400" y="400" text-anchor="middle" font-size="12" fill="`#4b5563`">Base units combine algebraically to form derived units, which parameterize real sensor outputs.</text>

</svg>

### Common Pitfalls in Applied Dimensional Consistency

- **Mixed unit systems in a single calculation** — e.g., mixing a datasheet torque value in $lb \cdot in$ with a control law expecting $N \cdot m$ without explicit conversion.
- **Angle unit ambiguity** — radians are dimensionless (a ratio of arc length to radius, $[L]/[L] = 1$) but are frequently tracked as a pseudo-unit; failing to distinguish degrees from radians is a very common bug in trigonometric sensor-fusion code.
- **Implicit unit assumptions in firmware constants** — a magic-number scale factor hardcoded without a comment documenting its units and derivation.
- **Confusing mass and weight** — mass ($kg$) is invariant; weight (a force, $N$) depends on local gravitational acceleration $g$, relevant when calibrating load cells or force-torque sensors across locations. [Inference] this distinction is a well-documented practical source of calibration error in load-cell-based robotic force sensing, though the magnitude of the resulting error depends on the specific installation's latitude/altitude and the sensor's rated precision.

### Related Topics

- Measurement Uncertainty and Error Propagation
- Sensor Calibration and Traceability to SI Standards
- Accuracy, Precision, and Resolution in Sensor Specifications
- Static and Dynamic Sensor Characteristics
- Buckingham π Theorem and Dimensionless Groups in Fluid/Flow Sensing
- Analog-to-Digital Conversion and Quantization Error