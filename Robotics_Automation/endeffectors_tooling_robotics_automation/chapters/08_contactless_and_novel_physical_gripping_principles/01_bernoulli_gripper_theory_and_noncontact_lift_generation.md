## Bernoulli Gripper Theory and Non-Contact Lift Generation


### Physical Principle

A Bernoulli gripper generates a holding force without touching the workpiece by exploiting the pressure-velocity relationship in a confined fluid flow. Compressed air is discharged radially outward from a central nozzle through a narrow gap between the gripper face and the workpiece surface. As the air accelerates through this gap, Bernoulli's principle states that the static pressure in the fast-moving radial jet drops below ambient atmospheric pressure. This low-pressure region beneath the gripper, combined with the ambient (atmospheric) pressure pushing on the opposite face of the workpiece, produces a net upward force holding the part against the gripper face without contact.

The governing relation is the incompressible Bernoulli equation along a streamline:

$$p_0 + \frac{1}{2}\rho v_0^2 = p(r) + \frac{1}{2}\rho v(r)^2$$

where $p_0$ and $v_0$ are stagnation pressure and velocity at the nozzle, $p(r)$ and $v(r)$ are the static pressure and velocity at radial distance $r$ from the nozzle center, and $\rho$ is air density. [Inference: real Bernoulli gripper flows are compressible, turbulent, and involve boundary-layer and viscous losses, so this idealized incompressible relation is a first-order design model, not an exact predictor of measured lift.]

### Key Points

- **True non-contact lift** — under stable operation the workpiece floats on a thin air cushion (typically 0.1–1 mm) rather than touching the gripper face, distinguishing this from vacuum cups (which require sealing contact) and from Coandă-effect grippers (a related but distinct radial-flow principle).
- **Self-centering behavior**: the radial pressure gradient tends to center the part under the nozzle, since any lateral offset increases the gap on one side (reducing suction there) and decreases it on the other (increasing suction), producing a restoring effect.
- **No sealing surface required**: unlike vacuum grippers, Bernoulli grippers do not need a continuous, sealable contact perimeter, making them suitable for porous, perforated, or irregular-surface materials (wafers, textiles, thin films, brittle substrates).
- **Continuous air consumption**: because lift depends on continuous jet flow rather than a sealed vacuum, air consumption is ongoing throughout the hold, unlike vacuum-cup systems where a sealed vacuum can be maintained with lower steady-state flow once achieved.

### Design Parameters and Constraints

**Key Points — Primary Design Variables:**

- **Nozzle geometry**: number and angle of peripheral outlet slots/holes controls flow distribution and lift uniformity.
- **Standoff gap ($h$)**: lift force is highly sensitive to gap height; too small a gap risks contact and part damage or flow choking, too large a gap collapses the low-pressure region and lift drops sharply. Most designs operate in a narrow optimal gap band specific to supply pressure and part geometry. [Unverified: optimal gap values are geometry- and pressure-specific and are typically determined empirically or via manufacturer datasheets rather than a universal constant.]
- **Supply pressure and flow rate**: higher supply pressure increases achievable lift but also increases air consumption and noise; there is a practical ceiling set by nozzle choking and part fragility (excessive local velocity can induce vibration or surface damage on delicate substrates).
- **Workpiece mass and surface area**: lift force scales with the low-pressure area under the gripper face, so larger, flatter parts generally achieve proportionally higher total lift for a given pressure differential.
- **Part flatness and rigidity**: warped or highly flexible workpieces can locally increase or collapse the gap non-uniformly, destabilizing the lift; Bernoulli grippers are best suited to rigid or semi-rigid flat parts.

### Comparison with Related Contactless Principles

| Principle | Contact | Mechanism | Typical use case |
| --- | --- | --- | --- |
| Bernoulli gripper | Non-contact (air-gap float) | Radial jet, Bernoulli pressure drop | Silicon wafers, thin glass, delicate PCB substrates |
| Vacuum cup | Sealed contact | Pressure differential via sealed chamber | Sheet metal, boxes, non-porous rigid parts |
| Coandă-effect gripper | Non-contact (air-gap float) | Curved-surface flow attachment, similar pressure-drop effect via a different jet geometry | Similar delicate/porous applications, often higher lift efficiency per unit airflow |
| Electroadhesive gripper | Light contact | Electrostatic attraction | Non-ferrous, dielectric, textured surfaces |
| Magnetic gripper | Contact (or near-contact) | Ferromagnetic flux circuit | Ferrous metal parts |

### Example

A semiconductor handling cell must transfer 300 mm silicon wafers between process stations without touching the polished front surface, since any particulate contact risks yield-affecting defects.

A Bernoulli gripper with a multi-slot radial nozzle array is mounted above the wafer, supplied at a regulated low pressure (tens of kPa gauge, well below industrial pneumatic line pressure, to avoid excessive velocity and particulate disturbance). The standoff gap stabilizes in the sub-millimeter range once flow is established, and the wafer's own weight combined with the negative-pressure region under the gripper provides sufficient net lift without any mechanical contact to the active surface. Because no seal is required, the gripper tolerates the wafer's flat-edge notch and any minor edge chipping without losing significant lift, unlike a vacuum cup which would require a continuous sealing perimeter.

### Diagram: Bernoulli Gripper Flow and Pressure Field (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<title>Bernoulli Gripper Flow and Pressure Field (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" />
<rect x="240" y="30" width="220" height="50" rx="5" fill="#d9d9d9" stroke="#333" stroke-width="2" />
<text x="350" y="60" font-size="15" text-anchor="middle" font-family="sans-serif">Gripper Body / Air Supply</text>
<rect x="270" y="80" width="10" height="30" fill="#666" />
<rect x="420" y="80" width="10" height="30" fill="#666" />
<text x="350" y="100" font-size="11" text-anchor="middle" font-family="sans-serif">Central Nozzle</text>
<path d="M 350 80 L 280 130" stroke="#2266cc" stroke-width="3" marker-end="url(#arrow)" />
<path d="M 350 80 L 420 130" stroke="#2266cc" stroke-width="3" marker-end="url(#arrow)" />
<rect x="180" y="140" width="340" height="14" fill="#f0f0f0" stroke="#999" stroke-width="1" />
<text x="530" y="151" font-size="11" font-family="sans-serif">Air gap (h)</text>
<ellipse cx="350" cy="160" rx="250" ry="14" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="350" y="185" font-size="12" text-anchor="middle" font-family="sans-serif" fill="#c0392b">Low-pressure radial zone (p &lt; p_atm)</text>
<rect x="150" y="200" width="400" height="28" fill="#8899aa" stroke="#333" stroke-width="2" />
<text x="350" y="219" font-size="13" text-anchor="middle" font-family="sans-serif">Workpiece (e.g. wafer)</text>
<path d="M 100 260 L 100 230" stroke="#2d6a2d" stroke-width="3" marker-end="url(#arrowg)" />
<path d="M 600 260 L 600 230" stroke="#2d6a2d" stroke-width="3" marker-end="url(#arrowg)" />
<text x="100" y="278" font-size="11" font-family="sans-serif" fill="#2d6a2d">Atmospheric</text>
<text x="100" y="292" font-size="11" font-family="sans-serif" fill="#2d6a2d">pressure (net lift)</text>
<text x="600" y="278" font-size="11" font-family="sans-serif" fill="#2d6a2d" text-anchor="end">Atmospheric</text>
<text x="600" y="292" font-size="11" font-family="sans-serif" fill="#2d6a2d" text-anchor="end">pressure (net lift)</text>
</svg>

### Related Topics

- Coandă-effect grippers and comparative lift-per-flow efficiency
- Nozzle array design and CFD-based optimization of radial jet geometry
- Non-contact handling constraints for semiconductor wafer transport
- Vacuum cup sealing requirements versus non-contact alternatives
- Standoff gap sensing and closed-loop pressure regulation for stable float height
- Acoustic levitation and near-field ultrasonic gripping as alternative contactless principles