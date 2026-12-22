## Holding force calculation and safety factors


### Purpose and Scope

**Holding force** in a vacuum gripper is the maximum force the gripper can exert on a workpiece, through the pressure difference acting across the sealed contact area, without the part detaching or sliding. **Safety factors** are the multipliers applied to the theoretical force so that the gripper still retains the part under real-world uncertainty (leakage, dynamics, surface condition, supply variation, wear).

This reference covers vacuum grippers driven by ejectors (pneumatic vacuum generators), vacuum pumps, and blowers, using suction cups, foam pads, and area grippers. It applies to the typical industrial pick-and-place, palletizing, packaging, sheet handling, and machine-tending context. All numerical examples are illustrative. Final selection must be validated against the manufacturer's datasheet and verified on the real system, because cup stiffness, leakage behavior, vacuum level, and force ratings vary by vendor, model, and surface.

Two distinct load directions are always evaluated:

| Direction | Mechanism | Governing quantity |
| --- | --- | --- |
| Normal (lift-off, "pull-off") | Vacuum pressure difference acts on the sealed area | Theoretical holding force $F_{th}$ |
| Tangential (shear, "slide") | Friction at the cup-part interface, driven by the normal force | Friction force $\mu F_N$ |

**Key Points**

- Holding force depends on the **effective sealed area** and the **vacuum level actually achieved at the cup**, not on the pump's rated maximum vacuum.
- Shear load is carried by **friction**, so it is usually the weaker direction for vertical or highly dynamic handling. Orientation matters more than mass alone.
- Safety factors combine many uncertainties. They must be justified in the design record and verified by test.

### Fundamentals of Vacuum Holding Force

#### Pressure Difference

Vacuum gripping works because atmospheric pressure outside the cup is higher than the pressure inside. The net force is produced by the **differential pressure**:

$$\Delta p = p_{atm} - p_{abs,cup}$$

where $p_{atm}$ is the ambient absolute pressure (approximately 101.3 kPa at sea level) and $p_{abs,cup}$ is the absolute pressure inside the cup. Vacuum level is often quoted as a **gauge** (relative) value, for example $-60\ \mathrm{kPa}$, which corresponds to $\Delta p = 60\ \mathrm{kPa}$ regardless of altitude (the gauge value is already relative to the local atmosphere).

Vacuum level is also expressed as a percentage of vacuum or in other units. Conversion reference:

| Quantity | Equivalent |
| --- | --- |
| 1 bar | 100 kPa = 100 000 Pa |
| 1 mbar | 100 Pa = 0.1 kPa |
| 1 kPa | 7.50 mmHg (Torr) |
| 1 inHg | 3.386 kPa |
| −0.6 bar (gauge) | $\Delta p$ = 60 kPa (about 60% vacuum) |
| −0.8 bar (gauge) | $\Delta p$ = 80 kPa (about 80% vacuum) |

**Altitude note:** For systems that produce an absolute pressure (for example a pump with a fixed absolute limit), available $\Delta p$ falls as ambient pressure falls with altitude. For ejector systems the achievable gauge vacuum also changes, so derate when operating well above sea level [Inference: derating magnitude depends on the vacuum generator type, so consult the manufacturer's data].

#### Theoretical Holding Force

The theoretical normal holding force for a single cup is

$$F_{th} = \Delta p \cdot A$$

where $A$ is the **effective sealed area** (m²) and $\Delta p$ is in Pa. For a circular cup of effective diameter $d$:

$$A = \frac{\pi d^2}{4}, \qquad F_{th} = \Delta p \cdot \frac{\pi d^2}{4}$$

A convenient practical form uses $\Delta p$ in kPa, $d$ in mm, and $F$ in N:

$$F_{th}\ [\mathrm{N}] = \Delta p\ [\mathrm{kPa}] \times \frac{\pi\, d^2\ [\mathrm{mm^2}]}{4} \times 10^{-3}$$

**Worked Example 1: Single Cup Theoretical Force**

- Cup effective diameter: $d = 40\ \mathrm{mm}$
- Vacuum level: $\Delta p = 60\ \mathrm{kPa}$

$$A = \frac{\pi \times 40^2}{4} = 1256.6\ \mathrm{mm^2}$$



$$F_{th} = 60 \times 1256.6 \times 10^{-3} \approx 75.4\ \mathrm{N}$$

This is the force at which a perfectly sealed, rigid cup on a flat, non-porous surface would just hold. It is not the usable force.

#### Effective Diameter Versus Nominal Diameter

The pressure acts over the area **inside the sealing lip**, so the effective diameter is determined by the contact geometry, not simply the printed cup size.

- **Flat cups:** The effective diameter is close to the inner sealing-lip diameter, though it can differ from the catalog nominal diameter.
- **Bellows cups:** The effective area depends on the compression state and lip geometry. Manufacturers often publish the force for a defined vacuum level instead of a diameter.
- **Foam pads and area grippers:** The effective area is the area of the open (non-blocked) seal region, which changes with the number of open zones and part size.

Whenever the datasheet gives a tested holding force at a stated vacuum level, prefer that over a computed value from nominal diameter, since the manufacturer has accounted for lip geometry and deformation.

#### Multiple Cups

For $N_c$ identical cups sharing the load, the total theoretical force is

$$F_{th,total} = N_c \cdot \Delta p \cdot A$$

This assumes **equal vacuum at every cup** and **equal load sharing**. In practice, a single failed seal on a shared vacuum circuit lowers the vacuum at all cups. That is why the number of **independent vacuum circuits** matters for safety (see below).

### From Theoretical Force to Usable Holding Force

The theoretical value is reduced by real conditions. A conceptual breakdown:

$$F_{usable} = \frac{F_{th}}{S}$$

with a total safety factor $S$ that accounts for the effects below. In practice $S$ is chosen from application-specific factors, and the individual contributions are assessed rather than blindly multiplied.

| Effect | Why it reduces holding force |
| --- | --- |
| Leakage (rough, porous, curved, or contaminated surface) | Vacuum level at the cup falls below the generator's maximum |
| Cup deformation and flexing | Effective sealing area changes under load and shear |
| Vacuum level variation | Supply pressure fluctuation, ejector wear, filter clogging |
| Dynamic loads | Acceleration and deceleration add inertial force |
| Angled or vertical orientation | Shear load is carried by friction |
| Part movement and sloshing (liquids, flexible parts) | Added unexpected load components |
| Cup wear and aging | Seal-lip hardening, wear, and cracking |
| Temperature | Cup material hardness and seal behavior change |
| Peel and moment loading | Off-center load tilts the cup and breaks the seal edge |

### Load Cases and Required Holding Force

#### Gravity and Acceleration (Normal Direction)

For a horizontal lift (cups on top of the part, load direction parallel to the vacuum force), the required force is

$$F_{req,N} = m\,(g + a)$$

where $m$ is the part mass (kg), $g = 9.81\ \mathrm{m/s^2}$, and $a$ is the peak vertical acceleration (m/s²).

#### Shear Load (Vertical or Side Grip)

If the part's weight acts parallel to the cup face (cups on a vertical side face), the load is carried by friction. The required **normal** force (vacuum force) to prevent sliding is

$$F_{req,N} \ge \frac{m\,(g + a)}{\mu}$$

Combined with the safety factor:

$$F_{th,total} \ge \frac{S \cdot m\,(g + a)}{\mu}$$

Typical friction coefficients between cup materials and part surfaces (indicative ranges only, always verify by test):

| Cup material on part surface | Approximate $\mu$ (dry) |
| --- | --- |
| Nitrile (NBR), clean steel or glass | 0.4 to 0.7 |
| Silicone, clean smooth surface | 0.5 to 0.9 |
| Polyurethane (PU), clean smooth surface | 0.5 to 0.8 |
| Any elastomer on oily or wet surface | 0.1 to 0.3 |
| Foam (closed-cell) on cardboard | 0.5 to 0.9 |

[Unverified: generic literature and catalog ranges. Real friction depends on surface roughness, contamination, hardness, and temperature.]

#### Orientation Factor Summary

| Orientation | Dominant load direction on cups | Typical requirement |
| --- | --- | --- |
| Cups on top face, lifting vertically | Normal (pull-off) | $F_{th} \ge S\,m\,(g+a)$ |
| Cups on vertical side face | Shear (friction) | $F_{th} \ge S\,m\,(g+a)/\mu$ |
| Cups on inclined face (angle $\alpha$ from horizontal) | Combined normal and shear | Evaluate both components |
| Cups on underside (part hangs on cups) | Normal (pull-off) | Same as top-face lift |

For an **inclined face** at angle $\alpha$ between the cup face plane and horizontal, with total load $F_w = m(g+a)$ acting vertically:

- Component **normal** to the cup face (pulling away): $F_{\perp} = F_w \cos\alpha$
- Component **parallel** to the cup face (shear): $F_{\parallel} = F_w \sin\alpha$

Required vacuum normal force (so that friction carries the shear component and the vacuum carries the normal component):

$$F_{th} \ge S\left(F_{\perp} + \frac{F_{\parallel}}{\mu}\right)$$

[Inference: this expression is conservative in that it adds the pull-off load to the friction requirement. Check the sign for the actual geometry, because for a part resting on the cups from above, the normal load reduces vacuum demand.]

#### Rotational and Centrifugal Loads

If the robot rotates the part, additional loads arise:

- Centrifugal force: $F_c = m\,\omega^2\,r$, where $r$ is the radius from the rotation axis to the part CoG.
- Tangential force from angular acceleration: $F_t = m\,\alpha_{ang}\,r$.

Add these vectorially to gravity and linear acceleration, and take the worst-case orientation in the cycle.

#### Resultant Load

For a general motion, use the resultant load vector:

$$F_{res} = m\sqrt{(g_{eff})^2 + a_x^2 + a_y^2 + a_z^2}$$

where $g_{eff}$ is the gravity component projected onto the load direction. Resolve $F_{res}$ into components normal and parallel to each cup face.

### Moments and Off-Center Loading

Cups placed away from the CoG, or heavy parts held on one side, produce **moments** that load cups unevenly. A cup holding capacity is limited by the moment that would lift one edge of the cup (peeling).

For a group of cups, the force on the most heavily loaded cup under a moment $M$ about the group centroid is

$$F_{cup,max} = \frac{F_w}{N_c} + \frac{M\,r_{max}}{\sum_{i=1}^{N_c} r_i^2}$$

where $r_i$ are distances of each cup from the neutral axis and $r_{max}$ is the largest. This treats the cup array as a rigid pattern and assumes load sharing proportional to distance [Inference: real cups have finite stiffness and the distribution can differ].

**Worked Example 2: Four Cups with Offset CoG**

- Part mass: $m = 6\ \mathrm{kg}$, peak vertical acceleration $a = 5\ \mathrm{m/s^2}$
- $F_w = 6 \times (9.81 + 5) = 88.9\ \mathrm{N}$
- Four cups on a rectangle, spacing $\pm 0.10\ \mathrm{m}$ along the length direction
- CoG offset from the centroid by $e = 0.04\ \mathrm{m}$ along that direction
- $M = F_w \cdot e = 88.9 \times 0.04 = 3.56\ \mathrm{N\,m}$

Cups lie at $r_i = \pm 0.10\ \mathrm{m}$ (two on each side): $\sum r_i^2 = 4 \times 0.01 = 0.04\ \mathrm{m^2}$.

$$F_{cup,max} = \frac{88.9}{4} + \frac{3.56 \times 0.10}{0.04} = 22.2 + 8.9 = 31.1\ \mathrm{N}$$

With a safety factor $S = 2$, each cup must provide at least $62.2\ \mathrm{N}$ of theoretical holding force. The design should check this value, not only the average load per cup of $22.2\ \mathrm{N}$.

### Safety Factors

#### Principles

- Apply $S$ to the **worst-case load** in the full cycle, including emergency stop, collision, and process disturbances.
- Apply it to the **vacuum level actually achievable at the cup** (after leakage and flow resistance), not the generator's rated maximum.
- Separate the **normal** and **shear** cases, since each has different uncertainties.
- Where a drop causes injury or severe damage, add **redundancy** (independent circuits, mechanical support, or form-fit features) in addition to a higher $S$.

#### Typical Safety Factor Ranges

Common practice among vacuum-component manufacturers and handling guidelines, expressed as ranges. The correct value is application-specific, so use the vendor's recommendation if available.

| Application condition | Typical $S$ (normal lift) | Typical $S$ (shear / vertical hold) |
| --- | --- | --- |
| Horizontal lift, smooth non-porous, low dynamics, controlled environment | 1.5 to 2 | Not applicable |
| General industrial horizontal handling | 2 | Not applicable |
| Rough, slightly porous, or contaminated surface | 2.5 to 3 | Higher, verify by test |
| Vertical (side) gripping, friction-dependent | Not applicable | 3 to 4 |
| High acceleration, rapid stop, or impact | 3 or higher | 4 or higher |
| Heavy, hazardous, or personnel-exposed loads | Per risk assessment, with redundancy | Per risk assessment, with redundancy |

[Unverified: these are widely quoted rule-of-thumb values. Authoritative values come from the component manufacturer, application standards, and the project risk assessment.]

A frequently cited practical rule is **$S \ge 2$ for horizontal lifting and $S \ge 4$ for vertical (shear) holding**, because friction-based holding has greater scatter.

#### Composite Safety Factor

Instead of a single lump value, a composite factor can be built from individual contributions to make the reasoning visible:

$$S = S_{leak}\cdot S_{dyn}\cdot S_{surf}\cdot S_{wear}\cdot S_{supply}$$

| Factor | Typical contribution | Description |
| --- | --- | --- |
| $S_{leak}$ | 1.1 to 1.5 | Leakage at seal, tubing, fittings |
| $S_{dyn}$ | 1.1 to 1.5 | Residual dynamic uncertainty beyond the computed $a$ |
| $S_{surf}$ | 1.0 to 1.5 | Surface roughness, oil, dust, porosity |
| $S_{wear}$ | 1.1 to 1.3 | Cup aging and wear between replacements |
| $S_{supply}$ | 1.05 to 1.2 | Supply pressure and vacuum-generator variation |

[Inference: the multiplicative form is a transparent engineering convention, and its product can be conservative. Do not apply it blindly, and test the real system.]

**Worked Example 3: Composite Factor**

$S = 1.2 \times 1.2 \times 1.2 \times 1.15 \times 1.1 \approx 2.19$, which is consistent with the common $S \approx 2$ rule for horizontal lifting.

### Complete Sizing Procedure

```mermaid
flowchart TD
    A["1. Collect data: mass, geometry, surface, motion, orientation, environment"] --> B["2. Determine worst-case load: g, acceleration, rotation, E-stop"]
    B --> C["3. Resolve load into normal and shear components per cup face"]
    C --> D["4. Select safety factor S per condition and risk"]
    D --> E["5. Compute required total holding force"]
    E --> F["6. Choose vacuum level achievable at the cup, not generator maximum"]
    F --> G["7. Compute required effective cup area and cup count"]
    G --> H["8. Check moment loads and worst-loaded cup"]
    H --> I["9. Check shear versus friction and cup stiffness"]
    I --> J{"All cups satisfy S?"}
    J -- "No" --> K["Increase cup size or count, add form-fit, lower dynamics, add circuits"]
    K --> C
    J -- "Yes" --> L["10. Check evacuation time, flow, and generator capacity"]
    L --> M["11. Verify by test: pull-off, shear, dynamic, leak-down"]
```

#### Step 1: Required Total Force

For a horizontal lift:

$$F_{th,req} = S \cdot m\,(g + a)$$

For shear-governed holding:

$$F_{th,req} = \frac{S \cdot m\,(g + a)}{\mu}$$

#### Step 2: Required Cup Area and Diameter

With $N_c$ cups sharing the load and a design vacuum $\Delta p$:

$$A_{req} = \frac{F_{th,req}}{N_c \cdot \Delta p}, \qquad d_{req} = \sqrt{\frac{4\,A_{req}}{\pi}}$$

Choose the next available cup size at or above $d_{req}$, taking the worst-loaded cup from the moment check into account.

#### Step 3: Quick Sizing Form

For a rapid estimate in common units:

$$d_{req}\ [\mathrm{mm}] \approx \sqrt{\frac{4 \times 10^{3} \cdot S\,m\,(g+a)}{\pi \cdot N_c \cdot \Delta p\ [\mathrm{kPa}]}}$$

#### Worked Example 4: End-to-End Horizontal Lift

**Application:** Lifting a flat steel bracket (non-porous, clean, slightly oily) with cups on the top face.

| Input | Value |
| --- | --- |
| Part mass | $m = 3.0\ \mathrm{kg}$ |
| Peak vertical acceleration | $a = 8\ \mathrm{m/s^2}$ |
| Cups | $N_c = 4$ |
| Achievable vacuum at cup | $\Delta p = 60\ \mathrm{kPa}$ |
| Safety factor | $S = 2$ |

$$F_{th,req} = 2 \times 3.0 \times (9.81 + 8) = 106.9\ \mathrm{N}$$



$$A_{req} = \frac{106.9}{4 \times 60\,000} = 4.45 \times 10^{-4}\ \mathrm{m^2} = 445\ \mathrm{mm^2}$$



$$d_{req} = \sqrt{\frac{4 \times 445}{\pi}} \approx 23.8\ \mathrm{mm}$$

A cup with an effective diameter of at least 24 mm is adequate, so a 25 mm or 30 mm nominal cup could be selected (checking the vendor's tested force). Next, check moments using the cup layout, and confirm that four cups at 60 kPa are achievable by the generator flow capacity.

#### Worked Example 5: Vertical (Shear) Hold

**Application:** Holding the same 3.0 kg bracket against a vertical wall of the gripper (cups on the side face, load in shear).

- $\mu = 0.4$ (slightly oily surface, conservative)
- $S = 4$, $a = 8\ \mathrm{m/s^2}$, $N_c = 4$, $\Delta p = 60\ \mathrm{kPa}$

$$F_{th,req} = \frac{4 \times 3.0 \times 17.81}{0.4} = 534\ \mathrm{N}$$



$$A_{req} = \frac{534}{4 \times 60\,000} = 2.23 \times 10^{-3}\ \mathrm{m^2} = 2225\ \mathrm{mm^2}, \qquad d_{req} \approx 53.2\ \mathrm{mm}$$

The shear-governed requirement is about **five times larger in area** than the horizontal case for the same part, which shows why orientation dominates sizing. Options to reduce the requirement include a higher-friction cup material, a form-fit support shoulder that carries the weight, reduced acceleration, or an underside support.

### Vacuum Level, Leakage, and Flow

#### Achievable Vacuum at the Cup

The vacuum at the cup depends on the generator's capability, the volume to evacuate, and the leakage through the seal and the part.

For an ejector or pump with volumetric flow capacity $Q$ and a total leakage flow $Q_L$ through the seal, the steady-state vacuum is limited by how much flow remains available to maintain the vacuum. With high leakage (porous parts, rough surfaces), the achievable $\Delta p$ falls substantially, and the holding force falls in proportion.

Practical consequences:

- Verify the **vacuum level on the real part**, with the real cup, and not just on a sealed test plate.
- For porous materials (cardboard, wood, foam), use a **high-flow generator** and often a lower vacuum target, with foam pads or area grippers designed for leakage.
- For non-porous, smooth surfaces (glass, sheet metal), a higher-vacuum, lower-flow generator suffices.

#### Evacuation Time

The time to evacuate a volume $V$ (cup, tubing, and manifold) from atmospheric pressure to the target is estimated, for a constant effective pumping speed $Q_{eff}$ (free-air-equivalent flow), by

$$t \approx \frac{V}{Q_{eff}}\,\ln\!\left(\frac{p_{atm}}{p_{target}}\right)$$

where $p_{target}$ is the target absolute pressure.

**Worked Example 6: Evacuation Time**

- System volume $V = 0.05\ \mathrm{L}$ (50 mL), effective flow $Q_{eff} = 20\ \mathrm{L/min}$
- Target: $\Delta p = 60\ \mathrm{kPa}$, so $p_{target} = 101.3 - 60 = 41.3\ \mathrm{kPa}$

$$t \approx \frac{0.05}{20}\,\ln\!\left(\frac{101.3}{41.3}\right) \times 60\ \mathrm{s} = 0.0025 \times 0.897 \times 60 \approx 0.13\ \mathrm{s}$$

[Inference: this constant-pumping-speed model is a simplification. Real ejectors lose pumping speed as vacuum rises, so measured times are typically longer. Use the generator's published evacuation-time curves.]

The pick cycle must wait at least this time (plus margin) before starting motion, or a **vacuum-reached** signal from a vacuum switch or sensor should be used to release the robot motion.

#### Leakage and Hold Time

If the vacuum source is shut off after pickup (energy-saving "air-saving" mode with a non-return valve), the vacuum decays through leakage. A simple exponential decay model for constant leakage conductance:

$$\Delta p(t) = \Delta p_0\, e^{-t/\tau}, \qquad \tau = \frac{V}{Q_L}$$

with $\tau$ the decay time constant, $V$ the volume, and $Q_L$ the leakage flow at the reference pressure. The hold time until the holding force falls below the required level is

$$t_{hold} = \tau\,\ln\!\left(\frac{\Delta p_0}{\Delta p_{min}}\right), \qquad \Delta p_{min} = \frac{F_{th,req}}{N_c\,A}$$

[Inference: real leakage depends on pressure, so this model is only a first approximation. Measure the actual decay curve.]

### Surface and Material Considerations

| Surface / material | Sealing behavior | Recommended approach |
| --- | --- | --- |
| Glass, polished metal, smooth plastic | Excellent seal, low leakage | Flat cups, high vacuum, lower flow |
| Painted or oily sheet metal | Good seal, low friction | Higher $S$ in shear, soft cups, check oil resistance |
| Rough, cast, or textured surface | Leakage through texture | Soft or bellows cups, foam seal, higher flow |
| Corrugated cardboard, packaging | Porous, uneven | Foam pads, bellows cups, high-flow generator, lower vacuum target |
| Wood, MDF, particle board | Porous | Area grippers with foam, high flow |
| Bags, films, flexible packaging | Deformation, leakage at folds | Bellows or soft cups, reduced vacuum to avoid damage |
| Curved parts (tubes, domes) | Seal-line mismatch | Cup profile matched to radius, or bellows |
| Wet or dusty surfaces | Reduced friction, leakage | Filters, higher $S$, wet-rated cups |

**Key Points**

- Choose **cup hardness** to match the surface. Soft lips seal rough surfaces but deform under shear and moment. Harder lips resist shear but seal poorly on rough surfaces.
- Cup **material** affects chemical resistance, temperature range, marking of the part (non-marking compounds exist), and wear life.
- **Bellows** cups tolerate height differences and angled faces but are less stiff in shear and under dynamic loads.

### Cup Shear Capacity and Stiffness

The shear force a cup can transmit before sliding is limited by the friction on the sealed lip:

$$F_{shear,max} = \mu\,F_N, \qquad F_N = \Delta p\,A + F_{press}$$

where $F_{press}$ is any additional pressing force from the robot at pick-up (usually small, and not relied on in design). Soft cups and bellows also **deflect laterally** under shear. Excessive lateral deflection shifts the part and can break the seal, so for high-dynamic or vertical handling prefer:

- Flat cups with reinforced or ribbed lips, or short, stiff cups.
- Cups with anti-slip lip patterns or non-slip surfaces.
- Cup support or **form-fit guides** that carry the shear (for example, edge stops that prevent sliding).

### Redundancy, Fail-Safe Design, and Power Loss

Where a dropped load could harm people or cause severe damage, treat the vacuum system as a safety-relevant part of the handling system.

| Measure | Purpose |
| --- | --- |
| Independent vacuum circuits (one generator per cup group) | One seal failure does not collapse vacuum on all cups |
| Non-return (check) valve at each cup or circuit | Retains vacuum briefly if supply is lost |
| Vacuum reservoir (buffer tank) | Extends hold time after power loss |
| Vacuum switch or sensor on each circuit | Monitors that required vacuum is present before and during motion |
| Mechanical support (shoulders, forks, hooks) | Carries the load if vacuum fails |
| Reduced-acceleration mode on warning | Maintains holding margin during degraded vacuum |
| Controlled reaction to supply loss | Defined stop and slow-lowering behavior |

**Safety boundary:** Vacuum monitoring and safety factors do not by themselves constitute a certified safety function. Where a risk assessment requires a safety-rated function (for example, protection against a falling load over people), architecture and components must be validated to the applicable standards (for example ISO 13849-1, ISO 14118, or product-specific standards for lifting devices). Applicable standards and permitted use differ by region and application, so confirm requirements for the specific case [Inference].

Pay attention to the difference between vacuum **lifting devices** (a regulated machine category with specific requirements in many jurisdictions, for example vacuum lifters for heavy loads) and **robotic end-effectors** for light industrial handling. For heavy or personnel-exposed loads, higher safety factors and dedicated standards apply, often with factors substantially above those typical for light pick-and-place [Unverified: confirm the standard and factor for the specific equipment category].

### Vacuum Monitoring and Control Strategy

| Element | Function |
| --- | --- |
| Vacuum sensor (analog or switch) | Confirms threshold vacuum reached before motion; detects loss during handling |
| Setpoint and hysteresis | Switch-on at the required vacuum, with a deadband to avoid chatter |
| Part-present detection | Distinguishes "part gripped" (vacuum builds) from "no part" (vacuum cannot build) |
| Leak detection | Monitors decay rate or generator duty to flag worn cups or filters |
| Energy-saving ejector control | Turns the ejector off once vacuum is reached, and re-triggers on decay below a threshold |
| Blow-off (release pulse) | Breaks the vacuum quickly to release the part and clear the cup |

**Setpoint guidance:** Set the "vacuum reached" threshold at or above the minimum required vacuum for the computed load with its safety factor, and set the re-start threshold with enough margin so that vacuum never falls below the required minimum between control cycles. Use the **minimum** vacuum value verified on the real part and cup, not the generator's maximum.

### Special Cases

#### Porous and Leaky Parts

For high-leakage parts, the achievable vacuum depends on the flow. A simple model for the vacuum with a leak of effective area $A_L$ is not reliable analytically, so:

- Use manufacturer flow-versus-vacuum curves for the generator.
- Use high-flow generators or blowers with low target vacuum (for example, 10 to 40 kPa).
- Recalculate the required area using the lower $\Delta p$, which often leads to large foam or area grippers.

$$A_{req} = \frac{S \cdot m\,(g+a)}{\Delta p_{achievable}}$$

#### Heavy Sheet Handling and Flexing Parts

Large flexible sheets sag between cups, and peel loads at the cup edges grow. Add cups to reduce span, use cup arrays that follow the sheet's stiffness, and consider peel-resistant cups. Evaluate bending of the sheet as well as holding force.

#### Cups on Moving or Curved Conveyors

Relative motion between cup and part during pick-up (tracking error) adds shear at contact. Ensure the cup compensates by compliance (bellows, spring-loaded cups) and that the speed match is tight.

#### Cleanroom and Delicate Parts

For wafers, glass substrates, and optical parts, the holding force must be limited by the part's allowable **contact pressure and local stress**, not just maximized. The peak force on a delicate part is

$$\sigma_{contact} = \frac{\Delta p\,A}{A_{lip}}$$

where $A_{lip}$ is the actual annular contact area of the lip. Use low vacuum, soft, non-marking cups, and large contact areas.

### Python Sizing Helper

```python
"""Vacuum gripper holding force and cup sizing helper (illustrative)."""
import math
from dataclasses import dataclass

G = 9.81


@dataclass
class Load:
    mass_kg: float
    accel_ms2: float
    mu: float = 0.5               # cup-part friction (used for shear cases)
    orientation: str = "top"      # "top" (normal lift) or "side" (shear)


def required_force_n(load: Load, safety: float) -> float:
    fw = load.mass_kg * (G + load.accel_ms2)
    if load.orientation == "side":
        return safety * fw / load.mu
    return safety * fw


def required_cup_diameter_mm(force_n: float, n_cups: int, dp_kpa: float) -> float:
    area_m2 = force_n / (n_cups * dp_kpa * 1000.0)
    return math.sqrt(4.0 * area_m2 / math.pi) * 1000.0


def theoretical_force_n(d_mm: float, dp_kpa: float) -> float:
    return dp_kpa * (math.pi * d_mm ** 2 / 4.0) * 1e-3


def worst_cup_force_n(fw: float, n_cups: int, moment_nm: float,
                      radii_m: list[float]) -> float:
    r_max = max(abs(r) for r in radii_m)
    sum_r2 = sum(r * r for r in radii_m)
    return fw / n_cups + moment_nm * r_max / sum_r2


def evacuation_time_s(volume_l: float, flow_lpm: float, dp_kpa: float,
                      patm_kpa: float = 101.3) -> float:
    p_target = patm_kpa - dp_kpa
    return (volume_l / flow_lpm) * math.log(patm_kpa / p_target) * 60.0


if __name__ == "__main__":
    # Horizontal lift (Worked Example 4)
    top = Load(mass_kg=3.0, accel_ms2=8.0, orientation="top")
    f_top = required_force_n(top, safety=2.0)
    print(f"Top lift: F_th,req = {f_top:.1f} N, "
          f"d_req = {required_cup_diameter_mm(f_top, 4, 60):.1f} mm")

    # Vertical shear hold (Worked Example 5)
    side = Load(mass_kg=3.0, accel_ms2=8.0, mu=0.4, orientation="side")
    f_side = required_force_n(side, safety=4.0)
    print(f"Side hold: F_th,req = {f_side:.0f} N, "
          f"d_req = {required_cup_diameter_mm(f_side, 4, 60):.1f} mm")

    # Moment check (Worked Example 2)
    fw = 6.0 * (G + 5.0)
    f_cup = worst_cup_force_n(fw, 4, fw * 0.04, [0.10, 0.10, -0.10, -0.10])
    print(f"Worst-loaded cup: {f_cup:.1f} N -> required theoretical "
          f"{2.0 * f_cup:.1f} N at S=2")

    # Evacuation time (Worked Example 6)
    print(f"Evacuation time: {evacuation_time_s(0.05, 20.0, 60.0):.2f} s")
```

**Output**

Representative output (matches the worked examples above):

```text
Top lift: F_th,req = 106.9 N, d_req = 23.8 mm
Side hold: F_th,req = 534 N, d_req = 53.2 mm
Worst-loaded cup: 31.1 N -> required theoretical 62.2 N at S=2
Evacuation time: 0.13 s
```

### Verification Testing

Calculation must be confirmed on the real system, since cups, parts, and generators vary.

| Test | Method | Pass criterion |
| --- | --- | --- |
| Static pull-off | Attach the part and apply a load through a force gauge or calibrated weights, normal to the cup face, until detachment | Detachment force $\ge S \times$ required load |
| Static shear | Apply a load parallel to the cup face until slip | Slip force $\ge S \times$ required shear load |
| Dynamic run | Run the worst-case motion profile at full speed with the real part | No slip, no vacuum drop below the threshold, no part shift |
| Worst-surface test | Repeat on the worst-case surface (oily, rough, worn cup) | Same pass criterion |
| Supply variation | Repeat at minimum supply pressure and with a partly clogged filter | Same pass criterion |
| Leak-down | Cut the vacuum source and record the decay | Hold time $\ge$ required time to safe state |
| Emergency stop | Execute an E-stop at the highest speed with the part | Part remains held |
| Cup wear check | Test with worn cups at the end of the replacement interval | Same pass criterion, or tighten the replacement interval |

Record measured values, test conditions (cup type, vacuum level, temperature, supply pressure), and the margin achieved.

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Using the generator's maximum vacuum in $\Delta p$ | Overestimated force, drop on leaky parts | Use the vacuum measured at the cup on the real part |
| Ignoring shear and friction | Part slides in vertical or dynamic handling | Evaluate the shear case separately with a realistic $\mu$ |
| Using the nominal cup diameter as effective diameter | Force error | Use the vendor's tested force or the effective sealed area |
| Assuming equal load per cup | Overloaded edge cup, peel failure | Compute the moment distribution, and size for the worst cup |
| Single circuit for all cups | One leak drops all cups | Use separate circuits or check valves |
| Neglecting acceleration and E-stop | Drop during dynamic events | Add peak acceleration and E-stop to the load case |
| Choosing the cup solely by force | Poor sealing or part damage | Match cup material, hardness, and shape to the surface |
| No vacuum monitoring | Undetected leak, drops | Use a sensor or switch with a defined threshold |
| Optimistic friction coefficient | Slip on oily or wet surfaces | Use a conservative $\mu$ and verify by test |
| Not accounting for cup wear | Force reserve vanishes over time | Set a replacement interval, and trend vacuum or evacuation time |
| Ignoring altitude | Reduced $\Delta p$ at elevated sites | Derate with the manufacturer's data |
| Skipping verification | Unknown margin | Perform the tests listed above |

### Documentation of the Sizing Decision

Record the following so the selection is auditable:

- Input data and assumptions: mass, acceleration, orientation, surface, friction, vacuum level, supply pressure.
- Load cases (normal, shear, rotation, E-stop) and the governing case.
- Safety factors with their justification (composite breakdown or standard reference).
- Cup type, material, hardness, effective diameter, cup count, and layout.
- Moment and worst-cup calculation.
- Vacuum generator type, flow, evacuation time, and monitoring setpoints.
- Redundancy and fail-safe measures.
- Verification test results and measured margins.
- Conditions under which the sizing is no longer valid (new part, higher speed, different surface).

### Quick-Reference Checklist

1. Determine the worst-case load (gravity, acceleration, rotation, E-stop) and orientation.
2. Resolve the load into normal and shear components at each cup face.
3. Choose $S$ per application: about 2 or more for horizontal lifting, 4 or more for vertical shear, and higher for hazardous cases.
4. Use the vacuum level achievable **at the cup on the real part**.
5. Compute the required theoretical force and cup area: $F_{th} = \Delta p\,A$.
6. Check moments and the worst-loaded cup.
7. Check shear against friction ($\mu F_N$), or add form-fit support.
8. Confirm generator flow, evacuation time, and vacuum monitoring.
9. Add redundancy for safety-relevant loads.
10. Verify with pull-off, shear, dynamic, leak-down, and E-stop tests, and document.

**Key Points**

- Holding force follows $F_{th} = \Delta p \cdot A$, but the usable force is $F_{th}/S$, where $S$ accounts for leakage, dynamics, surface, wear, and supply variation.
- **Orientation governs sizing.** Shear-loaded (vertical) holds can need several times the cup area of a normal-lift hold for the same part.
- Use the **vacuum at the cup**, not the generator's maximum, and size the **worst-loaded cup** under moments.
- Typical practice is $S \approx 2$ for horizontal lifts and $S \approx 4$ for vertical holds, with higher values and redundancy for hazardous loads. Manufacturer data and the risk assessment decide the final value.
- Monitoring, independent circuits, buffer volume, and mechanical support turn a calculated margin into a robust system.
- Verification testing with real parts, worn cups, and minimum supply conditions is the only reliable confirmation of the margin.

**Conclusion**

Vacuum holding force calculation starts from a simple relation, $F_{th} = \Delta p \cdot A$, and becomes a design discipline once the load case, orientation, friction, leakage, moments, and uncertainty are included. A sound procedure resolves the worst-case load into normal and shear components, applies a justified safety factor, sizes cups for the worst-loaded position at the vacuum level actually achievable on the real surface, and then confirms the result by test. Where failure of the grip could injure people or cause severe damage, redundancy and certified safety architectures complement, and never replace, an adequate safety factor. Manufacturer data, applicable standards, and the project risk assessment remain the final authority.

**Next Steps**

- Build a spreadsheet or script that implements the normal, shear, moment, and evacuation-time checks for a shortlist of cups and generators.
- Measure the real friction coefficient and the achievable vacuum on the actual part surfaces, including worst-case contamination.
- Evaluate form-fit supports or edge stops that carry the shear load, and compare the cup count and size needed.
- Define monitoring thresholds, redundancy, and a verification plan, and record the results with the sizing documentation.

**Related Topics**

- Vacuum cup types, materials, and selection
- Vacuum generators: ejectors, pumps, and blowers
- Vacuum flow, evacuation time, and energy-saving control
- Foam grippers and area grippers for porous surfaces
- Vacuum sensing, switches, and part-present detection
- Safety standards and redundancy for vacuum handling
- Electric gripper sizing procedure
- Gripper diagnostics and condition data
- Cup wear, maintenance intervals, and leak diagnostics