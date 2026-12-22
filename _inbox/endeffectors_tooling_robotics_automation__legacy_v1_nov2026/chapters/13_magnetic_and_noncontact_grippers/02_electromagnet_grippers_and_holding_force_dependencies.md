## Electromagnet Grippers and Holding Force Dependencies

### Overview

An **electromagnet gripper** holds ferromagnetic workpieces with a magnetic field produced by a current-carrying coil wound around a soft-iron core. Because the field exists only while current flows, the gripper can be switched on and off electrically. It needs no moving jaws, tolerates part-position error, and is used for sheet-metal handling, steel plate and bar transfer, scrap handling, and pick-and-place of bulk ferrous parts.

The **holding force** (also called holding force, pull-off force, or adhesion force) is the normal force needed to detach the workpiece from the pole faces. It is highly non-linear in the air gap, coil current, workpiece thickness, workpiece material, and temperature, so a catalog rating alone is never sufficient for design.

**Key Points**

- Holding force is governed by the Maxwell stress principle: force scales with the **square of flux density** and linearly with **pole area**.
- The air gap (including paint, scale, rust, and rough surfaces) is usually the dominant dependency.
- Catalog ratings assume a thick, flat, ground, low-carbon steel plate at rated voltage and a cold coil. Real-world force is often a fraction of that.
- Heating raises coil resistance and reduces current (for voltage drive), cutting force during long duty cycles.
- Residual magnetism, power loss, and tangential (shear) loading are the main practical risks.

### Operating Principle

A coil with $N$ turns carrying current $I$ produces a magnetomotive force (MMF):

$$\mathcal{F}_m = NI$$

This drives flux $\Phi$ through a closed magnetic circuit: core, air gap, workpiece, air gap, return path. The circuit follows a magnetic Ohm's law:

$$NI = \Phi \left(\mathcal{R}_{core} + \mathcal{R}_{gap} + \mathcal{R}_{work}\right)$$

where each reluctance is $\mathcal{R} = l / (\mu A)$. Since $\mu_r$ of soft iron is on the order of $10^3$ or more while air has $\mu_r = 1$, a gap of fractions of a millimeter can dominate the total reluctance.

(svg_diagram) The figure below shows the cross-section of a pot (cup-type) electromagnet and its flux path.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Pot electromagnet magnetic circuit (svg_diagram)">

<title>Pot Electromagnet Magnetic Circuit (svg_diagram)</title>

<rect x="0" y="0" width="640" height="380" fill="`#ffffff`" />

<text x="320" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Pot Electromagnet Magnetic Circuit (svg_diagram)</text>



<rect x="140" y="60" width="360" height="30" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<rect x="140" y="60" width="30" height="160" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<rect x="470" y="60" width="30" height="160" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<rect x="300" y="60" width="40" height="160" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />



<rect x="175" y="95" width="120" height="120" fill="`#e0a458`" stroke="`#333333`" stroke-width="2" />

<rect x="345" y="95" width="120" height="120" fill="`#e0a458`" stroke="`#333333`" stroke-width="2" />

<text x="235" y="160" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Coil (N, I)</text>

<text x="405" y="160" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Coil (N, I)</text>



<rect x="100" y="240" width="440" height="50" fill="`#6c7a89`" stroke="`#333333`" stroke-width="2" />

<text x="320" y="320" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Workpiece (thickness t, permeability, saturation limit)</text>



<line x1="520" y1="220" x2="520" y2="240" stroke="`#333333`" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />

<text x="530" y="234" font-family="sans-serif" font-size="12" fill="`#222222`">air gap g</text>



<line x1="320" y1="100" x2="320" y2="262" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />

<line x1="320" y1="265" x2="155" y2="265" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />

<line x1="155" y1="265" x2="155" y2="80" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />

<line x1="155" y1="75" x2="318" y2="75" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />



<line x1="320" y1="265" x2="485" y2="265" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />

<line x1="485" y1="265" x2="485" y2="80" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />

<line x1="485" y1="75" x2="322" y2="75" stroke="`#c0392b`" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arr)" />



<text x="320" y="48" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Cup base (thickness t_b)</text>

<text x="110" y="150" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Outer pole</text>

<text x="530" y="150" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Outer pole</text>

<text x="320" y="352" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#c0392b`">Dashed red = magnetic flux path Φ</text>

<text x="320" y="190" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Center pole</text>

</svg>

### Common Electromagnet Gripper Constructions

| Construction | Description | Typical Use | Notes |
| --- | --- | --- | --- |
| Pot / cup (circular) | Coil in an annular groove; center pole and outer ring | Round or flat parts, plates | Compact; flux is well contained |
| Rectangular / bar | Rectangular cup or E-core | Plates, bars, sheet stacks | Larger area, easy to array |
| Lifting (circular, scrap) | Large coil, wide pole | Scrap, billets | High power; thermally limited |
| Multi-pole array | Several small poles in a matrix | Sheet de-stacking, thin parts | Penetration depth set by pole pitch |
| Electropermanent hybrid | Permanent magnet(s) switched by a coil pulse | Hold with zero power | Related technology; see Related Topics |

### Magnetic Circuit Force Model

For a pot magnet where the flux crosses the gap twice (center pole to workpiece, workpiece to outer pole), and under the simplification of negligible leakage, fringing, and workpiece reluctance, the gap flux density is:

$$B = \frac{\mu_0 NI}{2g + l_{fe}/\mu_r}$$

with $l_{fe}$ the iron path length and $\mu_r$ its relative permeability. The Maxwell stress force summed over both poles of total area $A$ is:

$$F = \frac{B^2 A}{2\mu_0}$$

Combining these in the **unsaturated** regime:

$$F = \frac{\mu_0 (NI)^2 A}{8\left(g + \dfrac{l_{fe}}{2\mu_r}\right)^2}$$

In the **saturated** regime, $B$ is clamped near $B_{sat}$ of the weakest section in the flux path, and force no longer rises with current:

$$F_{max} \approx \frac{B_{sat}^2 A}{2\mu_0}$$

This puts a ceiling on pole pressure. At $B = 1.0$ T the pressure is about 0.40 MPa, and at $B = 1.5$ T about 0.90 MPa (roughly 40 and 90 N/cm²). Real grippers fall below these ideal upper bounds because of leakage, fringing, partial gaps, and non-ideal workpieces. [Inference] Practical ratings are commonly well below these ceilings.

### Holding Force Dependencies

```mermaid
flowchart LR
    V["Supply voltage V"] --> I["Coil current I = V/R(T)"]
    T["Coil temperature"] --> R["Coil resistance R(T)"]
    R --> I
    I --> NI["MMF = N x I"]
    NI --> B["Gap flux density B"]
    G["Effective air gap g"] --> B
    S["Surface condition, coatings, rust"] --> G
    P["Part flatness and tilt"] --> G
    B --> F["Holding force F = B^2 A / 2 mu0"]
    A["Pole area A"] --> F
    SAT["Saturation: cup base, workpiece thickness, material"] --> B
    F --> SH["Shear capacity = mu_s x F"]
```

#### Air Gap

The effective air gap is the single most sensitive parameter. In the unsaturated regime $F \propto 1/g_{eff}^2$. Anything non-magnetic between the pole face and the part acts as an air gap: paint, scale, rust, oil film, protective coatings, burrs, plate bow, and surface roughness.

Results from the first-order model (24 V coil, 24 Ω, $N = 200$, 1 A, $NI = 200$ A-turns, total pole area 20 cm², iron path 100 mm, $\mu_r = 1000$, $B_{sat} = 1.6$ T) are shown below.

| Air Gap (mm) | Flux Density B (T) | Force (N) | Force (kgf) |
| --- | --- | --- | --- |
| 0.02 | 1.600 (saturated) | 2037 | 207.7 |
| 0.05 | 1.257 | 1257 | 128.1 |
| 0.10 | 0.838 | 559 | 57.0 |
| 0.20 | 0.503 | 201 | 20.5 |
| 0.50 | 0.228 | 41.5 | 4.2 |
| 1.00 | 0.120 | 11.4 | 1.2 |
| 2.00 | 0.061 | 3.0 | 0.3 |

Going from 0.1 mm to 1 mm removes roughly 98% of the force in this model. This is why rough, painted, or rusty parts can fail at a fraction of rated capacity.

#### Coil MMF (Ampere-Turns)

In the unsaturated regime $F \propto (NI)^2$. Doubling the ampere-turns quadruples force until the magnetic circuit saturates. After saturation, adding current mainly adds heat. The coil is therefore sized so that the working point sits near, but not far into, saturation at the expected operating gap.

#### Supply Voltage

For a voltage-driven coil, $I = V/R$ and so $F \propto V^2$ in the unsaturated regime. In the model, a $\pm 10\%$ supply tolerance moves force as follows:

| Supply Voltage (V) | Force at g = 0.1 mm (N) |
| --- | --- |
| 21.6 (−10%) | 452 |
| 24.0 (nominal) | 559 |
| 26.4 (+10%) | 676 |

A 10% undervoltage therefore costs about 19% of force. Size for the minimum supply voltage, not nominal.

#### Coil Temperature and Duty Cycle

Copper resistance rises with temperature:

$$R(T) = R_{20}\left[1 + \alpha\,(T - 20)\right], \qquad \alpha_{Cu} \approx 0.00393\ \text{K}^{-1}$$

With constant voltage, current falls as the coil heats.

| Coil Temp Rise (K) | Resistance (Ω) | Current (A) | Force at g = 0.1 mm (N) |
| --- | --- | --- | --- |
| 0 | 24.00 | 1.000 | 559 |
| 20 | 25.89 | 0.927 | 480 |
| 40 | 27.77 | 0.864 | 417 |
| 60 | 29.66 | 0.809 | 366 |
| 80 | 31.55 | 0.761 | 323 |

A hot coil at +80 K delivers about 58% of its cold force. Mitigations are to use current regulation (constant-current drive), apply thermal derating in sizing, or lower the duty cycle. Continuous-duty (100% ED) coils are rated for a steady-state temperature rise, while intermittent-duty coils can be driven harder for short periods but overheat if held on.

#### Pole Area and Flux Density Limit

Force scales linearly with pole area at fixed $B$. Enlarging the pole area at constant MMF lowers $B$, and with unsaturated gap-dominated conditions the force depends on $B^2A$. Designers pick pole area so the center pole and outer pole carry the same flux at roughly equal flux density, which for a pot magnet means roughly equal center and outer pole areas.

#### Cup Base and Core Cross-Section (Internal Saturation)

The flux must return radially through the cup base without saturating it. If the center pole has diameter $d$ and the base thickness is $t_b$, the flux crosses a cylindrical section of area $\pi d t_b$, giving:

$$B_{base} = B_{pole}\,\frac{A_c}{\pi d\, t_b} = B_{pole}\,\frac{d}{4\,t_b}$$

To avoid base saturation, the minimum base thickness is approximately:

$$t_{b,min} \approx \frac{d}{4}\,\frac{B_{pole}}{B_{sat}}$$

For $d = 35.7$ mm at $B_{pole} = B_{sat}$, $t_{b,min} \approx 8.9$ mm. A thinner base clips the achievable pole flux density and wastes magnet mass.

#### Workpiece Thickness

The same geometry argument applies to the workpiece. Flux fans radially from the center pole into the part. At the smallest radius the available cross-section is about $\pi d\, t$, so a part thinner than $t_{b,min}$ saturates before the pole does, and the force is limited by the part rather than by the gripper.

Model results (same gripper, $g = 0.1$ mm):

| Workpiece Thickness (mm) | Force at 200 A-turns (N) | Force at 400 A-turns (N) |
| --- | --- | --- |
| 2 | 102 | 102 |
| 4 | 410 | 410 |
| 6 | 559 | 922 |
| 9 | 559 | 2037 |
| 12 | 559 | 2037 |
| 20 | 559 | 2037 |

Two behaviors are visible. Thin parts saturate and the force collapses roughly with $t^2$, and for thin parts adding current gives no benefit. For thick parts the force follows the MMF-limited curve. Handling thin sheet therefore needs a different strategy, such as a multi-pole array with a small pole pitch, or an accepted lower rating.

#### Workpiece Material

Relative permeability and saturation flux density of the workpiece control how much flux it can carry.

| Workpiece Material | Typical Relative Holding Capacity [Inference] |
| --- | --- |
| Low-carbon steel (e.g., mild steel plate) | 100% (reference) |
| Cast iron | Roughly 50–90% |
| Hardened or alloy tool steels | Roughly 50–80% |
| 400-series (ferritic/martensitic) stainless | Roughly 30–60% |
| Austenitic stainless, aluminum, copper, brass | Approximately 0 (non-magnetic) |

These percentages are approximate guidance rather than universal values. Behavior varies with alloy, heat treatment, and cold working, and the manufacturer's derating curves or a physical test should take priority.

#### Surface Condition and Contact

Roughness, flatness, and cleanliness set the effective gap. Machine-ground parts approach the rated condition. Hot-rolled plate with mill scale, painted parts, oily parts, and warped or curved parts introduce local gaps, so only part of the pole area is in effective contact. For curved parts, use shaped pole faces or flexible pole shoes.

#### Tangential (Shear) Loading

Magnets resist sliding by friction between pole and workpiece, so the shear capacity is approximately:

$$F_{shear} \approx \mu_s F_{normal}$$

where $\mu_s$ is the static friction coefficient. [Inference] For dry steel on steel, values around 0.1–0.3 are common, and oil or coolant lowers it. A magnet with 560 N of normal holding force therefore may only resist something like 55–170 N of side force. When a robot accelerates a payload sideways, shear is often the limiting condition rather than normal force.

### Worked Example

**Example**

The following Python function implements the first-order model and sweeps the air gap for the gripper described above.

```python
import math

MU0 = 4 * math.pi * 1e-7  # vacuum permeability (H/m)

def holding_force(ni, gap, a_total, l_fe=0.10, mu_r=1000.0, b_sat=1.6):
    """Return (flux density in T, force in N) for a pot electromagnet.

    ni      : ampere-turns (A)
    gap     : effective air gap per pole (m)
    a_total : total pole area, both poles (m^2)
    l_fe    : iron path length (m)
    mu_r    : relative permeability of the iron
    b_sat   : saturation flux density clamp (T)
    """
    g_eff = gap + l_fe / (2 * mu_r)
    b = min(MU0 * ni / (2 * g_eff), b_sat)
    return b, b**2 * a_total / (2 * MU0)

for g_mm in [0.02, 0.05, 0.1, 0.2, 0.5, 1.0, 2.0]:
    b, f = holding_force(ni=200, gap=g_mm * 1e-3, a_total=20e-4)
    print(f"{g_mm:5.2f} mm  B={b:5.3f} T  F={f:7.1f} N  ({f / 9.80665:6.1f} kgf)")
```

**Output**



```
 0.02 mm  B=1.600 T  F= 2037.2 N  ( 207.7 kgf)
 0.05 mm  B=1.257 T  F= 1256.6 N  ( 128.1 kgf)
 0.10 mm  B=0.838 T  F=  558.5 N  (  57.0 kgf)
 0.20 mm  B=0.503 T  F=  201.1 N  (  20.5 kgf)
 0.50 mm  B=0.228 T  F=   41.5 N  (   4.2 kgf)
 1.00 mm  B=0.120 T  F=   11.4 N  (   1.2 kgf)
 2.00 mm  B=0.061 T  F=    3.0 N  (   0.3 kgf)
```

The model ignores leakage flux, fringing, workpiece reluctance, and local saturation. Treat the numbers as trends and first estimates, not as guarantees. Real measured force depends on the specific construction, and a physical pull test is the validating step.

### Release and Residual Magnetism

Soft iron retains some flux after current stops (remanence, characterized by coercivity $H_c$), so a part can stick or require a measurable pull-off force. Remedies include:

- Choosing low-coercivity core material (e.g., low-carbon iron or soft magnetic alloys) and avoiding hardened cores.
- Leaving a thin non-magnetic shim or slight air gap in the pole face, which reduces residual force at the cost of some peak force.
- Applying a **demagnetizing pulse train**: a decaying, alternating-polarity current sequence, or a single short reverse pulse, to bring the core back toward zero flux.
- Ensuring the workpiece itself is not left permanently magnetized, which matters for downstream welding, machining, and swarf contamination.

### Drive Electronics and Control

**Time constant.** The coil is an inductor, so current rises with $\tau = L/R$. Inductance increases as the gap closes ($L \propto N^2/\mathcal{R}_{total}$), so pickup is slower with a closed gap than with an open one.

**Turn-off protection.** Interrupting inductor current causes a voltage spike $V = L\,di/dt$. Use a flyback diode, a TVS, or a diode in series with a Zener clamp. The Zener raises the clamp voltage and dissipates energy faster, which shortens release time. A plain diode gives the slowest release.

**Pull-in and hold strategy.** Force needed to attract a part across a gap is higher than force needed to hold it at contact, because contact gap is smaller. A common approach is a high-current pull-in phase, then a reduced hold current via PWM. This cuts heating but must be validated against the actual residual gap, and the hold level should still include margin for disturbance.

**Constant-current drive.** Regulating current with a PWM current controller removes the force dependence on coil temperature and supply droop. It makes force far more repeatable than a fixed-voltage supply.

**Presence sensing.** The coil can also act as a sensor. Because inductance rises as the gap closes, measuring current rise time or inductance indicates whether a ferrous part is seated. Hall-effect sensors or proximity sensors on the pole face are alternatives.

### Safety and Failure Modes

- **Power loss drops the load.** An electromagnet holds nothing without current. Use a UPS or battery backup, a holding capacitor for controlled put-down, an interlock that prevents release while the robot is moving, and consider electropermanent or permanent-magnet hybrids where a dropped load is hazardous.
- **Overheating.** Continuous operation at overdrive raises coil temperature, degrades insulation, and reduces force. Use thermal sensing and duty-cycle limits.
- **Partial pickup.** A load that is tilted, partly overhanging, or lifted by only part of the pole area has reduced capacity.
- **Multiple-sheet pickup.** Sheet handling can pick up two sheets when flux penetrates the stack. Adjust pole pitch and force, or add sheet separation (fanning magnets, air knives).
- **Residual magnetism and contamination.** Ferrous swarf or chips adhere to the pole face and open the gap.
- **Inertial and shear loading.** Account for acceleration of the payload and the friction-limited shear capacity.
- **Safety factors.** Apply derating and a safety factor on the minimum expected force. [Inference] Values of 2:1 or more are common in robotic handling, with higher factors for overhead lifting or personnel risk. Follow the lifting and machinery safety standards applicable to the installation.

### Selection and Derating Checklist

1. Define the payload mass, geometry, material, thickness, and surface condition.
2. Define motion: acceleration, direction, and maximum shear load, using $F_{shear} \approx \mu_s F_{normal}$.
3. Estimate the worst-case effective gap (coatings, scale, roughness, tilt).
4. Take the minimum supply voltage and maximum coil temperature, or specify constant-current drive.
5. Read the manufacturer's force-versus-gap and force-versus-thickness curves instead of using only the nominal catalog value.
6. Apply material derating and a safety factor to the normal and shear forces.
7. Confirm base and workpiece thickness against saturation limits.
8. Decide release method (demagnetizing pulse or shim) and flyback protection.
9. Add failure-safe behavior for power loss and presence detection.
10. Validate with a physical pull test on the actual parts, at operating temperature.

### Common Pitfalls

- Using the catalog rating for any part regardless of thickness or surface.
- Ignoring paint, scale, and burrs as air gap.
- Sizing for cold-coil, nominal-voltage force.
- Assuming normal holding force equals sideways holding force.
- Adding current to a saturated circuit instead of increasing pole area or thickness.
- Omitting a flyback or clamp network, which stresses switching devices.
- Leaving residual magnetism unaddressed, causing sticking at release.

**Conclusion**

Electromagnet gripper holding force is set by the magnetic circuit, not by the coil alone. Force rises with the square of ampere-turns and falls roughly with the inverse square of the effective air gap until saturation caps it. Saturation can occur in the pole, the cup base, or the workpiece itself, so thin parts, poor surfaces, hot coils, and low supply voltage can each remove most of the rated capacity. Robust designs combine a realistic worst-case gap, thermal and voltage derating, shear-aware safety factors, well-damped release, and failure-safe behavior, then confirm the result with a physical pull test.

**Related Topics**

- Electropermanent magnet grippers (switchable permanent magnet holding)
- Permanent-magnet grippers and mechanical switching
- Magnetic circuit design and finite-element (FEA) force analysis
- Magnetic materials: soft iron, silicon steel, saturation, and hysteresis
- Demagnetization methods and residual-flux control
- Sheet-metal handling: de-stacking, fanning, and double-pick prevention
- Vacuum and noncontact (Bernoulli, electroadhesion) grippers
- Constant-current driver design, flyback protection, and thermal modeling of coils
- Gripper safety standards and risk assessment for robotic handling