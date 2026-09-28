## Ultrasonic Near-Field Acoustic Levitation Gripping


### Physical Principle

Near-field acoustic levitation (NFAL) grippers generate a true non-contact holding force by driving a rigid emitter surface (commonly referred to as a sonotrode) at ultrasonic frequency (typically tens of kHz) in close proximity to a flat workpiece, with a standoff gap on the order of a wavelength or less — the "near field" regime, distinct from far-field standing-wave acoustic levitation used for small free-floating particles. The vibrating emitter surface compresses and rarefies the thin air film trapped in the gap at high frequency. Because the air cannot fully escape or re-enter the gap within each oscillation cycle (viscous squeeze-film effect), the time-averaged pressure in the gap becomes elevated relative to ambient, and this net positive pressure pushes the workpiece away from the emitter — producing levitation/repulsion rather than the suction-based attraction used in Bernoulli grippers.

This distinguishes NFAL from the Bernoulli principle covered under contactless lift generation: Bernoulli grippers create a *low*-pressure region via radial jet flow to *pull* the part toward the gripper face; NFAL grippers create a time-averaged *high*-pressure squeeze-film via vibration to *push* the part away, suspending it at a stable equilibrium gap where the acoustic radiation pressure balances gravity (and any applied preload).

### Key Points

- **Non-contact by design, not incidentally** — the equilibrium gap is a stable operating point (the squeeze-film pressure increases sharply as the gap narrows further, providing a strong restoring force), making NFAL inherently self-stabilizing against small perturbations without active gap-height control.
- **Suitable for delicate and particulate-sensitive substrates** — semiconductor wafers, thin glass, and coated optical components that cannot tolerate physical contact, similar to Bernoulli gripper use cases, but without continuous air jet flow across the part surface (reducing particulate disturbance risk from cross-flow).
- **Material-property-independent** — unlike magnetic (ferrous) or electroadhesive (dielectric-preferring) grippers, the squeeze-film effect depends primarily on the workpiece having a sufficiently flat, rigid surface facing the emitter, not on its electrical or magnetic properties.
- **Requires precise emitter flatness and parallelism** — because the effect depends on a thin, uniform air gap, the emitter (sonotrode) face must be manufactured and maintained flat to a tight tolerance, and the workpiece surface must be reasonably flat and rigid to sustain a uniform gap.
- **No continuous air supply required** — unlike Bernoulli or vacuum grippers, NFAL requires only electrical drive power to the ultrasonic transducer, not a compressed air source, which can simplify integration in cleanroom or particulate-sensitive environments.

### Governing Model

The time-averaged levitation pressure in the near-field squeeze-film regime can be approximated, for small gap oscillation amplitude relative to mean gap height, by a relation of the form:

$$\bar{p} - p_0 \approx \frac{3 \mu \omega}{2 h_0^3} \cdot \xi^2$$

where $\bar{p} - p_0$ is the net levitation pressure above ambient, $\mu$ is the dynamic viscosity of air, $\omega$ is the angular drive frequency, $h_0$ is the mean gap height, and $\xi$ is the vibration amplitude. [Inference: this is a simplified squeeze-film lubrication-theory approximation; the strong inverse-cube dependence on gap height is the qualitatively important result (explaining the self-stabilizing behavior), while precise force prediction for a specific emitter design is typically obtained through finite-element acoustic-structural simulation or empirical characterization rather than this closed form alone.]

The practical design implication is that levitation force is extremely sensitive to gap height ($\propto h_0^{-3}$) and to drive frequency and amplitude, meaning small increases in vibration amplitude or frequency yield disproportionately large increases in achievable lift — but also that manufacturing tolerances on gap uniformity across the emitter face have an outsized effect on lift uniformity.

### Comparison with Related Contactless Principles

| Principle | Force direction | Driving mechanism | Requires compressed air | Gap self-stabilization |
| --- | --- | --- | --- | --- |
| Ultrasonic NFAL | Repulsive (pushes part away) | Squeeze-film pressure from ultrasonic vibration | No | Yes, strong ($\propto h^{-3}$) |
| Bernoulli gripper | Attractive (pulls part toward gripper) | Radial jet, Bernoulli pressure drop | Yes | Weak/moderate, requires careful gap tuning |
| Far-field acoustic levitation | Suspending (standing wave nodes) | Standing acoustic wave, radiation pressure | No | Yes, at wave nodes, but typically for small/lightweight objects rather than flat industrial parts |
| Electroadhesive gripper | Attractive (light contact) | Electrostatic field | No | Not applicable (contact-based) |

### Design and Application Constraints

- **Payload and area scaling**: total levitation force scales with the emitter's active area, so handling larger or heavier flat parts requires proportionally larger emitter surfaces, which introduces its own flatness-tolerance and resonant-mode design challenges for the ultrasonic transducer array.
- **Orientation sensitivity**: NFAL is naturally suited to horizontal, gravity-opposing lift (levitating a part below or above a horizontal emitter); off-axis or lateral holding typically requires combining NFAL with a separate mechanism for lateral position control, since the squeeze-film effect primarily stabilizes the gap dimension, not lateral position.
- **Acoustic/vibration coupling to sensitive parts**: while non-contact, the ultrasonic field can in principle couple energy into resonance-sensitive components (e.g., certain MEMS structures); application to such parts requires verifying that drive frequency does not excite problematic resonances in the workpiece. [Unverified: resonance-coupling risk is highly part-specific and would need case-by-case vibration analysis rather than a general rule.]
- **Emitter wear and resonant tuning drift**: as with any resonant ultrasonic system, transducer performance can drift with temperature and wear, requiring periodic re-tuning or closed-loop frequency control to maintain consistent levitation force.

### Example

A flat-panel display manufacturing line must transport large, thin glass substrates between coating stations without any physical contact to either face, since both surfaces carry functional coatings that cannot tolerate contact marking, and particulate contamination from air jets (as in a Bernoulli approach) is undesirable in the cleanroom environment.

A near-field acoustic levitation transport system uses an array of ultrasonic emitters along the transport path, each driven at its resonant frequency to establish a stable squeeze-film gap beneath the glass substrate. The panel is levitated and can be moved laterally by tilting the emitter array slightly or using a separate low-friction guide mechanism, since the acoustic levitation itself only stabilizes the vertical gap. Because no continuous air jet is required, particulate generation and turbulent disturbance near the coated surface are reduced relative to a Bernoulli-based transport approach.

### Diagram: Near-Field Acoustic Levitation Gap Formation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<title>Near-Field Acoustic Levitation Gap Formation (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<rect x="150" y="40" width="400" height="30" fill="#999" stroke="#333" stroke-width="2" />
<text x="350" y="61" font-size="13" text-anchor="middle" font-family="sans-serif">Ultrasonic Emitter (Sonotrode)</text>
<path d="M 200 70 Q 210 80 200 90 Q 190 100 200 110" stroke="#2266cc" stroke-width="2" fill="none" />
<path d="M 300 70 Q 310 80 300 90 Q 290 100 300 110" stroke="#2266cc" stroke-width="2" fill="none" />
<path d="M 400 70 Q 410 80 400 90 Q 390 100 400 110" stroke="#2266cc" stroke-width="2" fill="none" />
<path d="M 500 70 Q 510 80 500 90 Q 490 100 500 110" stroke="#2266cc" stroke-width="2" fill="none" />
<text x="560" y="90" font-size="11" font-family="sans-serif" fill="#2266cc">Vibration</text>
<rect x="180" y="115" width="340" height="16" fill="#f5e6c8" stroke="#c99a2e" stroke-width="1" />
<text x="560" y="127" font-size="11" font-family="sans-serif">Squeeze-film (h0)</text>
<rect x="150" y="140" width="400" height="26" fill="#8899aa" stroke="#333" stroke-width="2" />
<text x="350" y="158" font-size="13" text-anchor="middle" font-family="sans-serif">Workpiece (e.g. glass substrate)</text>
<path d="M 250 170 L 250 200" stroke="#c0392b" stroke-width="2" marker-end="url(#arrowr)" />
<path d="M 450 170 L 450 200" stroke="#c0392b" stroke-width="2" marker-end="url(#arrowr)" />
<text x="350" y="220" font-size="12" text-anchor="middle" font-family="sans-serif" fill="#c0392b">Net repulsive pressure (levitation force)</text>
<text x="350" y="250" font-size="12" text-anchor="middle" font-family="sans-serif">Equilibrium: acoustic pressure = gravity + preload</text>
</svg>

### Related Topics

- Squeeze-film lubrication theory and its application to ultrasonic bearings
- Far-field standing-wave acoustic levitation for particle and droplet manipulation
- Ultrasonic transducer resonant design and closed-loop frequency tracking
- Comparative particulate contamination risk: NFAL versus Bernoulli non-contact grippers
- Large-area emitter array design for flat-panel and wafer transport systems
- Lateral position control methods for levitated flat substrates