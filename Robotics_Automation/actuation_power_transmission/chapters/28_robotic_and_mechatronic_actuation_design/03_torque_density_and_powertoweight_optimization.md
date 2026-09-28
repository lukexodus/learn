## Torque Density and Power-to-Weight Optimization


### Overview

Torque density and power-to-weight optimization is the design discipline of maximizing an actuator's delivered torque or power relative to its mass and volume — a governing constraint in mobile robots, legged robots, aerospace actuators, and any application where every gram and cubic centimeter of actuation hardware must be justified against a payload, endurance, or performance budget. This item covers the fundamental scaling relationships, the contribution of each subsystem (motor, transmission, thermal management, structure) to overall torque density, and the principal design levers used to optimize it.

### Defining Torque Density and Power-to-Weight

$$\text{Torque density} = \frac{\tau_{continuous}}{m_{actuator}} \quad \left[\frac{\text{N·m}}{\text{kg}}\right]$$



$$\text{Power-to-weight ratio} = \frac{P}{m_{actuator}} = \frac{\tau \cdot \omega}{m_{actuator}} \quad \left[\frac{\text{W}}{\text{kg}}\right]$$

**Key Points**

- Torque density is typically specified at **continuous (thermally sustainable) torque**, not peak/momentary torque, since continuous torque is limited by heat dissipation capacity rather than instantaneous electromagnetic or mechanical force limits, and is the figure most relevant to sustained-duty applications.
- Peak torque (often 2–5x continuous torque, application-dependent) is limited primarily by magnetic saturation, drive electronics current limits, and short-term thermal capacity (thermal mass absorbing heat before it must be dissipated), and is relevant for burst-load or impact-tolerant maneuvers.
- Volumetric torque density ($\text{N·m}/\text{L}$ or $\text{N·m}/\text{m}^3$) is a complementary metric that matters independently of mass density where packaging volume, not mass, is the binding constraint (e.g., a joint that must fit within a slender robotic limb).

### Motor-Level Torque Density Drivers

#### Fundamental Motor Torque Scaling

For a given electromagnetic motor topology, torque scales approximately with the **rotor volume** and the **air-gap shear stress** (a figure of merit representing how much tangential force per unit rotor surface area a given magnetic/winding design can sustain thermally):

$$\tau \approx \sigma \cdot 2\pi r^2 L$$

where $\sigma$ is the air-gap shear stress, $r$ is rotor radius, and $L$ is rotor stack length. Because torque scales with $r^2$ (through the shear-stress-times-area relationship) while mass scales roughly with $r^2 L$ as well for a fixed aspect ratio, **larger-diameter, shorter (pancake-style) motor designs generally achieve higher torque density than long, small-diameter designs** for a given mass, which is why high torque density "torque motors" and frameless direct-drive motors are typically flat, large-diameter designs.

**Key Points**

- Higher pole-count designs generally permit thinner back-iron and shorter magnetic flux paths, reducing motor mass for a given torque capability, which is why high torque density motors (including direct-drive torque motors) commonly use high pole counts relative to conventional industrial motors.
- Rare-earth permanent magnets (neodymium-iron-boron, NdFeB) provide substantially higher magnetic flux density per unit volume than ferrite or alnico magnets, directly improving achievable air-gap shear stress and therefore torque density; this is the dominant magnet technology in high-torque-density robotic and aerospace motors. [Inference] Specific magnet grade selection (e.g., temperature-rated NdFeB grades) involves trade-offs with maximum operating temperature and cost that are application-specific.
- Winding configuration (e.g., concentrated/fractional-slot windings vs. distributed windings) affects both torque density and torque ripple; concentrated windings are common in high-torque-density robotic actuators for their shorter end-turns (reducing resistive losses and axial length) though often at the cost of higher torque ripple than distributed windings. [Unverified] The specific magnitude of the torque-density-versus-ripple trade-off varies by winding pattern and pole/slot combination and should be evaluated via the specific motor's design data.

#### Thermal Management as a Torque Density Limiter

Since continuous torque density is fundamentally limited by the actuator's ability to dissipate resistive ($I^2R$) heat without exceeding winding insulation or magnet temperature limits, thermal design is often the single largest lever for improving continuous torque density beyond a given motor's baseline electromagnetic design:

| Thermal Strategy | Effect on Torque Density |
| --- | --- |
| Liquid cooling (integrated cooling jacket) | Substantially increases continuous torque density by removing heat far faster than natural convection or air cooling; common in high-performance robotic and aerospace actuators |
| Improved thermal path (potting compounds, direct winding-to-housing thermal contact) | Moderate improvement, lower cost/complexity than active cooling |
| Higher-temperature-rated winding insulation and magnet grades | Allows operation closer to material limits, increasing usable continuous torque without additional cooling hardware |
| Increased external surface area (finned housings) | Modest improvement via enhanced natural convection, at the cost of some added mass/volume |

### Transmission-Level Torque Density Contribution

As covered elsewhere in this chapter, the transmission stage multiplies motor torque by the reduction ratio, so **transmission torque density and efficiency directly compound with motor torque density** in the overall actuator figure of merit:

$$\tau_{output,continuous} = \tau_{motor,continuous} \cdot N \cdot \eta_{transmission}$$

**Key Points**

- Harmonic strain wave drives generally offer the highest torque-density contribution among transmission types at a given single-stage volume, which is why they dominate compact, high-torque-density robotic joint designs.
- Cycloidal drives offer somewhat lower torque density than harmonic drives at comparable size but higher torsional stiffness and shock tolerance, representing a torque-density-versus-robustness trade-off rather than a strictly inferior alternative.
- Transmission efficiency losses ($\eta_{transmission}$, commonly 0.7–0.95 depending on technology and ratio) directly reduce delivered output torque density for a given motor, and also convert to heat that must be managed within the actuator's thermal budget — a transmission with lower efficiency both reduces torque output and increases the cooling burden.

### System-Level Optimization Levers

**Key Points**

- **Co-design of motor and transmission** (rather than selecting each independently) is standard practice in high-torque-density actuator development: a smaller, higher-speed, lower-torque motor paired with a higher-ratio transmission can sometimes achieve higher overall torque density than a larger low-speed motor with a lower-ratio transmission, but at the cost of increased reflected inertia (as covered under direct drive vs. geared actuation) and potentially reduced transmission efficiency at higher ratios.
- **Structural mass minimization** (housing, bearings, output flange) through topology optimization, additive manufacturing, and high-strength lightweight materials (aluminum alloys, titanium, carbon fiber composites) contributes directly to overall actuator torque density since structural components are "dead weight" relative to torque production.
- **Integration and packaging density** — combining motor, transmission, encoder, and controller electronics into a single compact housing (as is standard in modern robotic joint modules) reduces mass and volume overhead from separate housings, couplings, and mounting hardware compared to a "stacked" assembly of discrete off-the-shelf components.
- **Duty cycle-aware sizing**: since continuous torque is thermally limited while peak torque is not, actuators for applications with intermittent high-torque demand (e.g., legged robot joints during brief stance-phase loading) can be sized closer to their peak/thermal-transient torque capability rather than their steady-state continuous rating, improving effective torque density for that specific duty cycle. [Inference] This sizing approach requires accurate knowledge of the actual duty cycle (torque-vs-time profile) and thermal time constants; underestimating duty cycle severity risks thermal damage, so this technique is typically validated with thermal modeling or testing rather than applied as a blanket derating rule.

### Illustrative Torque Density Comparison (Qualitative)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="monospace" font-size="11">
<text x="130" y="18" font-size="13" font-weight="bold">Qualitative Torque Density by Architecture (svg_diagram)</text>
<line x1="70" y1="220" x2="600" y2="220" stroke="#333" stroke-width="1" />
<line x1="70" y1="220" x2="70" y2="40" stroke="#333" stroke-width="1" />
<text x="20" y="45" fill="#333">τ/mass</text>
<rect x="100" y="160" width="60" height="60" fill="#1a73e8" />
<text x="90" y="235" fill="#333" font-size="10">Direct drive</text>
<rect x="220" y="110" width="60" height="110" fill="#34a853" />
<text x="205" y="235" fill="#333" font-size="10">Geared (planetary)</text>
<rect x="340" y="70" width="60" height="150" fill="#fbbc04" />
<text x="325" y="235" fill="#333" font-size="10">Cycloidal-geared</text>
<rect x="460" y="50" width="60" height="170" fill="#d93025" />
<text x="445" y="235" fill="#333" font-size="10">Harmonic-geared</text>
</svg>

*(Illustrative relative ordering only — actual torque density figures depend heavily on specific motor, transmission product, and thermal design; [Unverified] the qualitative ordering shown reflects commonly cited industry trends rather than a universal ranking applicable to every specific product comparison.)*

### Example: Torque Density Calculation and Comparison

**Direct drive actuator:** motor produces $\tau_{continuous} = 20\ \text{N·m}$ at mass $m = 2.0\ \text{kg}$:

$$\text{Torque density} = \frac{20}{2.0} = 10\ \text{N·m/kg}$$

**Geared actuator:** motor produces $\tau_{motor} = 2\ \text{N·m}$ continuous, transmission ratio $N = 100$, efficiency $\eta = 0.85$, combined motor+transmission mass $m = 1.2\ \text{kg}$:

$$\tau_{output} = 2 \times 100 \times 0.85 = 170\ \text{N·m}$$



$$\text{Torque density} = \frac{170}{1.2} \approx 141.7\ \text{N·m/kg}$$

This comparison illustrates why geared actuation (particularly with high-torque-density transmissions like harmonic or cycloidal drives) typically dominates direct drive on a pure torque-density basis, even though direct drive retains advantages in backlash, backdrivability, and control bandwidth as covered separately in this chapter.

**Related Topics**

- Direct drive vs. geared actuation trade-offs (torque density vs. backdrivability/bandwidth)
- Motor thermal modeling and continuous vs. peak torque rating methodology
- Harmonic and cycloidal drive torque density and efficiency characteristics
- Topology optimization and additive manufacturing for lightweight actuator structures
- Duty-cycle-based actuator sizing and thermal time constant analysis