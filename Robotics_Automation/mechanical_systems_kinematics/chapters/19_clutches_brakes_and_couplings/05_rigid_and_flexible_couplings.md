## Rigid and flexible couplings


### Overview and Function

A coupling permanently (or semi-permanently) connects two shaft ends to transmit torque and rotational motion, in contrast to a clutch, which permits controlled engagement/disengagement between two independently rotating members. Couplings are broadly divided into **rigid couplings**, which provide a solid, zero-flexibility connection assuming near-perfect shaft alignment, and **flexible couplings**, which incorporate a compliant element to accommodate misalignment, absorb shock, and/or dampen torsional vibration between the connected shafts.

### Rigid Couplings

**Function and requirement:** rigid couplings are used where the two shafts are precisely aligned (or can be aligned during installation) and no relative motion between shaft ends is desired or tolerated. Because a rigid coupling transmits torque, bending moment, and any residual misalignment stress directly and without compliance, **precise shaft alignment is a prerequisite**, not an option — even small angular or parallel misalignment in a rigid coupling installation induces reaction forces and cyclic bending stress in both shafts and bearings that a flexible coupling would otherwise absorb.

**Common rigid coupling types:**

- **Sleeve (muff) coupling:** a single hollow cylindrical sleeve fits over both abutting shaft ends and is secured with a key and/or set screws, or shrink-fit. Torque is transmitted through the key(s) and the friction/interference fit of the sleeve. Simple and low-cost, but requires axial shaft movement during assembly (sliding one shaft into the sleeve) and offers no adjustment for misalignment.
- **Clamp (split-muff) coupling:** similar to the sleeve coupling but split axially into two halves, bolted together around the shaft ends — avoiding the need for axial shaft insertion, making installation and removal easier without disturbing the axial position of connected machinery. Torque is transmitted through the clamping friction between the coupling halves and the shaft (sized via a friction-torque capacity check) plus, typically, a key.
- **Flange coupling:** each shaft end carries a flange (either integral/forged or keyed on), and the two flanges are bolted together face-to-face. This is the most common rigid coupling for medium-to-large industrial power transmission because it offers high torque capacity, straightforward disassembly (unbolt the flange faces), and can be designed with a protruding/recessed spigot register to maintain precise concentric alignment between the two flange halves.

**Flange coupling torque capacity (bolted joint, shear through bolts):**

$$T = n_b \cdot \tau_{\text{allow}} \cdot A_b \cdot r_b$$

where $n_b$ is the number of bolts, $\tau_{\text{allow}}$ is the allowable shear stress of the bolt material, $A_b$ is the bolt cross-sectional area, and $r_b$ is the bolt circle radius (the radius at which the bolts are positioned). This is a straightforward shear-torque relation: total torque capacity is the sum of the shear force each bolt can carry, multiplied by its moment arm from the shaft axis.

**Worked example:** A flange coupling has $n_b = 6$ bolts of diameter $12\text{ mm}$ ($A_b = \pi(0.006)^2 = 1.131 \times 10^{-4}\text{ m}^2$), positioned on a bolt circle radius $r_b = 90\text{ mm}$, with allowable bolt shear stress $\tau_{\text{allow}} = 40\text{ MPa}$.

$$T = 6 \times (40 \times 10^6) \times (1.131 \times 10^{-4}) \times (0.090)$$



$$T = 6 \times 40 \times 10^6 \times 1.131 \times 10^{-4} \times 0.090 \approx 2{,}443\text{ N·m}$$

[Unverified] This calculation assumes uniform shear load distribution among all bolts, which is a standard simplifying design assumption; in practice, manufacturing tolerance in bolt-hole clearance can cause uneven load sharing, and a design margin (or, alternatively, a spigot/register fit that carries some torque via friction independent of the bolts) is typically included to account for this in real installations.

### Flexible Couplings

**Function:** flexible couplings accommodate some combination of **angular misalignment** (shaft axes intersect at an angle), **parallel (offset) misalignment** (shaft axes are parallel but not collinear), and **axial misalignment/float** (shaft ends move slightly closer/farther apart, e.g., due to thermal expansion), while still transmitting torque. Many flexible coupling designs also provide some degree of **shock absorption** and **torsional vibration damping**, protecting connected machinery (motors, gearboxes, pumps) from transient torque spikes and resonance.

**Common flexible coupling types:**

- **Elastomeric (rubber/polymer) couplings** (jaw-type, tire-type, disc-with-rubber-insert): torque is transmitted through a compliant rubber or polymer element compressed or sheared between two rigid hubs. The elastomer's flexibility accommodates misalignment and absorbs shock/vibration, at the cost of some torsional windup (angular lag between input and output under load) and eventual elastomer fatigue/wear requiring periodic replacement.
- **Gear couplings:** two hubs with external gear teeth mesh with internal gear teeth in a surrounding sleeve; the gear tooth profile (typically crowned) permits a small angular misalignment while teeth remain in mesh, transmitting high torque with relatively low compliance compared to elastomeric types. Common in high-torque industrial drives (rolling mills, large pumps).
- **Chain couplings:** a double-strand roller chain wraps around two sprockets, one keyed to each shaft, enclosed in a housing (often grease-packed). Similar torque capacity and misalignment tolerance philosophy to gear couplings, generally simpler and lower cost.
- **Disc (metallic diaphragm) couplings:** thin metal discs (single or stacked packs) flex to accommodate misalignment while transmitting torque through the disc material in shear/bending; used where elastomer degradation (from heat, chemical exposure, or ozone) is a concern, or where zero-backlash torsional stiffness is required (common in precision servo and high-speed turbomachinery applications).
- **Universal joints (Hooke's/Cardan joint):** used specifically for larger **angular** misalignment (up to roughly 30°–45° depending on design) between two shafts, at the cost of introducing a well-known **non-constant angular velocity ratio** between input and output shafts when used singly — the output shaft speed fluctuates twice per revolution even under constant input speed, a characteristic that must be compensated (e.g., via paired joints in a driveshaft, phased to cancel the fluctuation) in applications like automotive drivelines.

**Universal joint velocity ratio (single joint, misalignment angle $\beta$):**

$$\frac{\omega_{\text{out}}}{\omega_{\text{in}}} = \frac{\cos\beta}{1 - \sin^2\beta\cos^2\theta_{\text{in}}}$$

where $\theta_{\text{in}}$ is the instantaneous input shaft rotation angle. [Inference] This equation shows the output/input ratio oscillates around 1.0 as $\theta_{\text{in}}$ sweeps through a full revolution, with the amplitude of oscillation increasing with misalignment angle $\beta$ — the standard justification for pairing two universal joints with their yokes phased correctly (typically requiring the two joint angles to be equal and the intermediate shaft's yokes aligned in a specific plane) to restore a constant velocity ratio at the final output shaft, a design detail specified precisely in automotive and industrial driveline standards rather than derivable from this single-joint equation alone.

### Misalignment Tolerance Comparison

| Coupling Type | Angular Misalignment | Parallel Misalignment | Axial Float | Torsional Stiffness |
| --- | --- | --- | --- | --- |
| Rigid (flange/sleeve/clamp) | None (must be aligned) | None | None | Very high (rigid) |
| Elastomeric (jaw/tire) | Moderate (a few degrees) | Small | Some | Low–moderate (compliant) |
| Gear coupling | Small–moderate | Small (via double-engagement design) | Some | High |
| Chain coupling | Small | Small | Some | Moderate |
| Disc (diaphragm) coupling | Small | Small–moderate (multiple disc packs) | Some | High, near-zero backlash |
| Universal joint (single) | Large (up to ~30–45°) | Not primary function | Minimal | High, but non-constant velocity |

[Unverified] Specific numeric misalignment tolerance values vary substantially by manufacturer, coupling size, and speed rating, so these are qualitative comparative rankings rather than universal specification values; actual allowable misalignment for a specific coupling model should be taken from the manufacturer's rated specification sheet.

### Selection Criteria Summary

Selection between rigid and flexible coupling types, and among flexible sub-types, is generally driven by:

1. **Expected/achievable alignment precision** during installation and over the machine's operating life (thermal growth, foundation settling).
2. **Required torsional stiffness** — precision motion control and high-speed turbomachinery favor stiff couplings (rigid, gear, or disc) to avoid unwanted torsional compliance/lag; general industrial drives can tolerate the compliance of elastomeric designs.
3. **Shock and vibration environment** — reciprocating or impact-loaded drives benefit from elastomeric damping; smooth, continuous drives may not need it.
4. **Torque capacity and size/cost constraints** for the given power and speed rating.
5. **Maintenance philosophy** — elastomeric elements require periodic inspection/replacement; gear couplings require periodic lubrication; disc couplings are largely maintenance-free but costlier.

### Illustration — Rigid Flange Coupling vs. Flexible Elastomeric Coupling

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Rigid vs. Flexible Coupling (svg_diagram)</text>

<g>
<text x="160" y="55" text-anchor="middle" font-size="13" font-weight="bold">Rigid Flange Coupling</text>
<rect x="60" y="140" width="70" height="24" fill="#90a4ae" stroke="#333" />
<circle cx="160" cy="152" r="45" fill="#cfd8dc" stroke="#333" stroke-width="2" />
<line x1="160" y1="152" x2="160" y2="152" stroke="#333" />
<circle cx="145" cy="130" r="4" fill="#333" />
<circle cx="175" cy="130" r="4" fill="#333" />
<circle cx="145" cy="174" r="4" fill="#333" />
<circle cx="175" cy="174" r="4" fill="#333" />
<rect x="190" y="140" width="70" height="24" fill="#90a4ae" stroke="#333" />
<text x="160" y="220" text-anchor="middle" font-size="11">Bolted flanges, no compliance</text>
</g>

<g>
<text x="480" y="55" text-anchor="middle" font-size="13" font-weight="bold">Flexible (Elastomeric) Coupling</text>
<rect x="380" y="140" width="60" height="24" fill="#90a4ae" stroke="#333" />
<g transform="translate(440,152) rotate(0)">
<path d="M0,-20 L8,-10 L4,0 L8,10 L0,20 L-8,10 L-4,0 L-8,-10 Z" fill="#ffcc80" stroke="#a84300" stroke-width="2" />
</g>
<ellipse cx="480" cy="152" r="18" fill="#a84300" opacity="0.4" />
<g transform="translate(520,152) rotate(0)">
<path d="M0,-20 L8,-10 L4,0 L8,10 L0,20 L-8,10 L-4,0 L-8,-10 Z" fill="#ffcc80" stroke="#a84300" stroke-width="2" />
</g>
<rect x="540" y="140" width="60" height="24" fill="#90a4ae" stroke="#333" />
<text x="480" y="220" text-anchor="middle" font-size="11">Elastomer insert absorbs misalignment/shock</text>
</g>
</svg>

### Coupling Selection Flow

```mermaid
flowchart TD
    A[Assess achievable shaft alignment precision] --> B{Alignment can be held precise over service life?}
    B -->|Yes| C[Select rigid coupling: sleeve, clamp, or flange]
    B -->|No, some misalignment expected| D{Misalignment type and magnitude}
    D -->|Large angular, e.g., driveline| E[Universal joint, paired for constant velocity]
    D -->|Small angular/parallel, general drive| F{High torsional stiffness required?}
    F -->|Yes| G[Gear or disc diaphragm coupling]
    F -->|No, shock absorption desired| H[Elastomeric jaw/tire coupling]
    C --> I[Verify bolt/key shear torque capacity]
    E --> J[Verify joint angle rating and phasing]
    G --> J
    H --> J
```

**Related Topics**

- Flange coupling bolt shear and key design calculations
- Universal joint (Cardan/Hooke's) velocity ratio and constant-velocity joint pairing
- Torsional vibration and shaft critical speed analysis
- Keyway and spline shaft-to-hub torque transmission design
- Elastomer fatigue life and replacement interval estimation
- Shaft alignment methods (dial indicator, laser alignment) for coupling installation