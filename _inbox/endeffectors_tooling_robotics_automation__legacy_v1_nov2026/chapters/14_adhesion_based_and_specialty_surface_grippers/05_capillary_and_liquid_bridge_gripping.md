## Capillary and liquid bridge gripping

### Overview

A **capillary gripper** holds an object with the surface tension of a small amount of liquid placed between the gripper and the part. The liquid forms a **liquid bridge** (a meniscus-bounded liquid column) joining the two surfaces. Because the liquid is wetting and its surface is curved, the bridge creates a sub-ambient internal pressure and a pulling force along the contact line. The part is attracted toward the gripper and is held until the liquid is removed, reduced, or overcome by stronger adhesion at the target.

Capillary forces scale with length ($\sim\gamma L$) while weight scales with volume ($\sim\rho g L^{3}$). Capillary gripping therefore becomes more attractive as parts get smaller, and it dominates handling below about the **capillary length** of the liquid (roughly 2.7 mm for water in air).

Typical applications include:

- Micro-assembly of MEMS, micro-optics, watch components, and micro-spheres (parts of tens of µm up to a few mm)
- Pick-and-place of ultrathin semiconductor dies and flexible thin films that are easily damaged by vacuum or mechanical clamping
- Handling of delicate or soft objects (biological samples, gels, droplets-on-chip, small food items)
- Handling of thin glass, foils, and plates with a squeezed liquid film (wet adhesion)
- Self-aligning placement, where the same capillary force that holds the part also centers it

**Key Points**

- Holding is produced by the Laplace pressure and contact-line tension of a wetting liquid bridge, not by vacuum, mechanical contact, or applied adhesive.
- Force scales approximately with $1/Bo$, where $Bo$ is the Bond number, so the principle works best for small, light parts.
- For parallel surfaces, force increases rapidly as the liquid gap $h$ decreases (approximately $\propto 1/h$), so thin bridges give very strong holding.
- The main engineering difficulty is **release**: the liquid that holds the part must be removed, reduced, or outcompeted at the target.
- Liquid volume, evaporation, humidity, contact angle, and contact-line pinning dominate repeatability.
- Viscous (squeeze-film) forces can exceed the static capillary force during fast lifts, so lift speed is a design parameter.
- All numeric ranges in this reference are indicative and vary by liquid, materials, geometry, and environment.

### Physical Foundations

#### Surface Tension and Wetting

The liquid–vapor surface tension $\gamma$ is the energy per unit area of the liquid surface (equivalently, force per unit length along it). **Young's equation** relates the equilibrium contact angle $\theta$ on an ideal flat solid to the three interfacial tensions:

$$\gamma_{SV} = \gamma_{SL} + \gamma_{LV}\cos\theta$$

A surface is called hydrophilic (wetting) when $\theta < 90^\circ$ and hydrophobic when $\theta > 90^\circ$. A bridge produces an attractive force only when the liquid wets both surfaces reasonably well; the force is proportional to $\cos\theta$ and reverses sign when $\theta > 90^\circ$.

Real surfaces show **contact angle hysteresis**: an advancing angle $\theta_a$ (liquid spreading) larger than the receding angle $\theta_r$ (liquid retreating). Hysteresis pins the contact line, so it stabilizes the bridge during transport, but it also resists release because the receding angle governs liquid withdrawal.

#### Young–Laplace Pressure

Across a curved liquid–vapor interface there is a pressure jump given by the **Young–Laplace equation**, where $r_1$ and $r_2$ are the principal radii of curvature (positive when convex outward):

$$\Delta p = p_{in} - p_{out} = \gamma\left(\frac{1}{r_1} + \frac{1}{r_2}\right)$$

For a thin bridge between two parallel plates, the meniscus is concave in the gap direction ($r_1 \approx -h/(2\cos\theta)$ for equal contact angles) and convex around the bridge circumference ($r_2 \approx R$). The liquid pressure is therefore below ambient, which pulls the plates together.

#### Capillary Length and Bond Number

The **capillary length** is the scale at which surface tension and gravity are comparable:

$$l_c = \sqrt{\frac{\gamma}{\rho g}}$$

The **Bond number** compares weight to capillary force for a part of characteristic length $L$ and density $\rho$:

$$Bo = \frac{\rho g L^{2}}{\gamma}$$

Because $F_{cap} \sim \gamma L$ and $W \sim \rho g L^{3}$:

$$\frac{F_{cap}}{W} \sim \frac{1}{Bo}$$

Capillary gripping is generally comfortable for $Bo \ll 1$ and increasingly difficult as $Bo$ approaches or exceeds 1 [Inference: the exact limit depends on geometry, wetting, and the target safety factor].

### Capillary Force Models

The following are simplified analytical models for early sizing. Real forces depend on liquid volume, contact-line pinning, tilt, and surface roughness and must be validated experimentally.

#### Sphere on a Plane (Contact Limit)

For a sphere of radius $R$ in contact with a flat surface and a small liquid volume, with contact angles $\theta_1$ and $\theta_2$:

$$F_{cap} \approx 2\pi R\gamma\,(\cos\theta_1 + \cos\theta_2)$$

For equal angles this reduces to $4\pi R\gamma\cos\theta$. The force decreases monotonically as the sphere is separated from the plane at constant liquid volume, until the bridge ruptures.

#### Parallel Plates (Pinned Bridge)

For a flat gripper tip of wetted area $A_w$ (equivalent radius $R = \sqrt{A_w/\pi}$) separated from a flat part by gap $h \ll R$, with a pinned contact line and equal contact angles, the pressure-term force is:

$$F_{cap} \approx A_w\,\gamma\left(\frac{2\cos\theta}{h} - \frac{1}{R}\right)$$

For very thin bridges the first term dominates, giving the well-known approximation:

$$F_{cap} \approx \frac{2A_w\gamma\cos\theta}{h}$$

The vertical component of surface tension acting along the contact line adds a smaller term that depends on the meniscus inclination angle; it is usually neglected when $h \ll R$.

[Inference] The model assumes the contact line stays pinned at the tip edge. At fixed liquid volume $V$, the mean gap and wetted area are linked ($V \approx A_w h$), so increasing the gap without adding liquid causes the contact line to retract and the force to fall faster than $1/h$.

#### General Form

The capillary force on the part can be written as the sum of a pressure term and a contact-line tension term:

$$F_{cap} = (p_{out} - p_{in})\,A_w + \gamma\,L_w\sin\phi$$

where $L_w$ is the length of the contact line and $\phi$ is the meniscus inclination angle at the contact line (sign conventions vary between references).

#### Rupture Distance

A bridge of volume $V$ stretches until it breaks. A widely used engineering estimate for equal contact angles $\theta$ (in radians) is:

$$D_{rupt} \approx \left(1 + \frac{\theta}{2}\right)V^{1/3}$$

[Inference] This relation was developed for sphere–sphere and sphere–plane bridges and is used here as an order-of-magnitude estimate for flat tips. It is useful for setting the lift distance at which the bridge detaches.

#### Viscous Squeeze-Film Force

When the gap changes quickly, the liquid must flow in or out of the gap. The **Stefan squeeze-film force** for a Newtonian liquid of viscosity $\mu$ between a circular plate of radius $R$ and a parallel surface, with separation speed $\dot{h}$, is:

$$F_{visc} = \frac{3\pi\mu R^{4}\dot{h}}{2h^{3}}$$

It opposes separation (and approach), grows as $1/h^{3}$, and adds to the static capillary force during a lift. It is the reason slow, controlled lifts are used when picking.

#### Evaporation and Volume Drift

Liquid volume changes over time through evaporation, so the force and the rupture distance drift. Diffusion-limited evaporation of small droplets typically takes from seconds to minutes depending on volume, humidity, temperature, geometry, and liquid volatility [Inference]. Low-volatility liquids (oils, ionic liquids) provide stable volumes; volatile liquids (water, alcohols) provide natural, clean release by drying.

### Operating Principle

A cycle consists of forming a liquid volume at the tip, wetting the part, lifting while the bridge holds the part, placing it at the target, and releasing by one of several methods.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Liquid Bridge Gripping Geometry (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="22" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Liquid Bridge Gripping Geometry (svg_diagram)</text>
<rect x="240" y="60" width="160" height="40" fill="#dfe6ee" stroke="#222222" />
<rect x="312" y="60" width="16" height="40" fill="#cfe8ff" stroke="#222222" />
<text x="410" y="85" font-family="sans-serif" font-size="11" fill="#222222">Gripper tip with feed channel</text>
<path d="M240,100 Q262,130 240,160 L400,160 Q378,130 400,100 Z" fill="#cfe8ff" stroke="#222222" />
<text x="320" y="133" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">p_in &lt; p_out</text>
<rect x="200" y="160" width="240" height="30" fill="#f2d7a0" stroke="#222222" />
<text x="320" y="180" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Part (weight W)</text>
<rect x="170" y="190" width="300" height="14" fill="#cccccc" stroke="#222222" />
<text x="320" y="200" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">Substrate</text>

<text x="222" y="150" font-family="sans-serif" font-size="12" fill="`#222222`">θ</text>

<text x="222" y="116" font-family="sans-serif" font-size="12" fill="`#222222`">θ</text>

<line x1="430" y1="100" x2="430" y2="160" stroke="#222222" />
<line x1="425" y1="100" x2="435" y2="100" stroke="#222222" />
<line x1="425" y1="160" x2="435" y2="160" stroke="#222222" />
<text x="442" y="134" font-family="sans-serif" font-size="12" fill="#222222">h</text>
<line x1="320" y1="225" x2="400" y2="225" stroke="#222222" />
<line x1="320" y1="220" x2="320" y2="230" stroke="#222222" />
<line x1="400" y1="220" x2="400" y2="230" stroke="#222222" />
<text x="360" y="245" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">R (wetted radius)</text>
<line x1="190" y1="158" x2="190" y2="108" stroke="#222222" stroke-width="2" marker-end="url(#arr3)" />
<text x="184" y="98" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">F_cap (attractive)</text>

<text x="320" y="285" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Concave meniscus: curvature 2cosθ/h in the gap direction gives sub-ambient liquid pressure.</text>

<text x="320" y="305" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Pinned bridge, h much smaller than R: F_cap is approximately A·γ·(2cosθ/h − 1/R).</text>

<text x="320" y="325" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Release: change θ, reduce volume, or raise adhesion on the target side.</text>

</svg>

#### Pick-and-Place Cycle

```mermaid
flowchart TD
    A["Align tip over part"] --> B["Form droplet at tip: dose or condense"]
    B --> C["Approach slowly and contact the part"]
    C --> D["Wetting dwell: bridge forms and self-centers"]
    D --> E["Lift at limited speed"]
    E --> F{"Grip check passed: force or vision?"}
    F -- No --> G["Fault: re-dose, re-place, or discard"]
    F -- Yes --> H["Transport"]
    H --> I["Contact target surface"]
    I --> J["Trigger release: retract liquid, heat, electrowetting, or adhesion contrast"]
    J --> K["Lift tip slowly or peel"]
    K --> L{"Part left on target?"}
    L -- No --> G
    L -- Yes --> M["Clean or dry tip and repeat"]
```

#### Key Cycle Considerations

1. **Alignment**: Center the tip over the part; capillary self-alignment corrects small lateral offsets once the bridge forms.
2. **Liquid formation**: Dose a calibrated volume or condense one; too little leaves dry patches, too much floods the part sides.
3. **Contact**: Approach slowly and keep the tip parallel to the part; the first contact should wet the entire interface.
4. **Wetting dwell**: Allow a short pause for the meniscus to settle before lifting.
5. **Lift**: Limit lift speed so the viscous force stays well below the static capillary force.
6. **Release**: Use a deliberate release strategy; passive release without one is unreliable.

### Gripper Architectures

#### Main Components

- **Tip**: a flat, ring-shaped, or shaped contact surface; sharp edges pin the contact line, and the surface may be hydrophilic, patterned, or coated.
- **Liquid supply**: a micro-dispenser, syringe, pressure-driven reservoir, or hollow tip channel; for condensation designs, a Peltier cooler and a humidity-controlled environment.
- **Volume control**: a pressure/vacuum regulator, piezoelectric dispenser, or syringe pump with nanoliter resolution.
- **Positioning stage**: a micro-manipulator or precision robot with vertical compliance.
- **Sensing**: a micro-force sensor (µN resolution), a vision system, and optionally a capacitive or optical contact detector.
- **Environment control**: humidity and temperature management, local enclosure, and cleaning/wiping station.

```mermaid
flowchart LR
    A["Liquid reservoir"] --> B["Pump / pressure regulator"]
    B --> C["Dispenser or hollow tip"]
    C --> D["Droplet / liquid bridge"]
    D --> E["Part"]
    F["Vision and micro-force sensing"] --> G["Controller"]
    G --> B
    G --> H["Positioning stage"]
    G --> I["Optional heater / electrowetting drive"]
    I --> D
```

#### Common Variants

| Variant | Description | Typical Use |
| --- | --- | --- |
| Dispensed-droplet gripper | A droplet is deposited on a solid tip before contact | Micro-assembly of small rigid parts |
| Hollow-tip capillary gripper | A liquid column is fed through the tip; volume is adjusted by pressure or aspiration | Controlled pick and release by liquid retraction |
| Condensation gripper | A Peltier-cooled tip forms liquid by condensing ambient humidity | Dispenser-free, small-volume picking |
| Electrowetting gripper | A voltage changes the contact angle of the liquid on a dielectric-coated tip | Active release and tuning of grip strength |
| Textured wet-adhesion pad | A patterned pad supports a thin liquid film for larger areas | Thin plates and films, tree-frog-inspired designs |
| Liquid-film plate holder | A squeezed film between carrier and thin substrate | Thin glass, wafers, and foils |
| Freezing hybrid | The liquid bridge is frozen for a stronger hold | See cryogenic and freeze grippers |

**Condensation designs**: The tip is cooled below the dew point of the ambient air. For example, at about 23 °C and 50 % relative humidity, the dew point is roughly 12 °C. Droplet volume grows with cooling time and temperature difference, and evaporates on heating, which provides a built-in release.

**Electrowetting**: With a dielectric layer of thickness $d_d$ and permittivity $\varepsilon_r$, the contact angle under voltage $V$ follows the Young–Lippmann relation:

$$\cos\theta(V) = \cos\theta_0 + \frac{\varepsilon_0\varepsilon_r}{2\gamma d_d}V^{2}$$

Raising the voltage lowers the contact angle (more wetting), and removing it restores the original angle. Contact angle saturation and hysteresis limit the achievable change.

### Liquid Selection

| Liquid | Surface Tension (mN/m, approx.) | Viscosity | Volatility | Notes |
| --- | --- | --- | --- | --- |
| Water | ~72 | ~1 mPa·s | Moderate | Highest force; hydrophilic parts needed; corrosion and contamination risk |
| Water with surfactant | ~25–45 | ~1 mPa·s | Moderate | Better wetting, lower force; residue possible |
| Isopropanol | ~21 | ~2.4 mPa·s | High | Fast drying, low force; low flash point |
| Ethanol | ~22 | ~1.2 mPa·s | High | Similar to isopropanol |
| Glycerol | ~63 | ~1000+ mPa·s | Very low | Strong viscous adhesion, slow release; hygroscopic |
| Silicone oil (low viscosity) | ~20 | ~5–50 mPa·s | Very low | Stable volume; residue and creeping |
| Ionic liquids | ~30–50 | ~10–100+ mPa·s | Negligible | Very stable bridge; cost; some grades are hygroscopic |
| Fluorinated fluids (HFE-type) | ~14–20 | ~0.5–1 mPa·s | High | Low residue, non-conductive; low force |

Values are approximate for 20–25 °C and should be verified with supplier data.

**Selection guidelines**

- Choose water-based liquids when the highest force is needed and moisture is tolerable.
- Choose volatile organic liquids when residue-free drying is the release mechanism.
- Choose low-volatility oils or ionic liquids when the bridge must persist for long transports, and accept the need for cleaning.
- Check chemical compatibility with the part, tip coating, and downstream processes.

### Surface and Tip Design

- **Wettability contrast**: Make the tip surface strongly wetting for the chosen liquid and, where possible, make the sides of the part or the surroundings less wetting so liquid does not spread beyond the interface.
- **Contact-line pinning**: A sharp tip edge pins the contact line at a defined radius (the Gibbs pinning condition), which stabilizes $A_w$.
- **Tip area**: Choose the wetted tip area smaller than the part's face so the liquid does not wick around the edges [Inference: a tip about 0.3–0.8 times the part dimension is a common starting point, to be tuned experimentally].
- **Flatness and parallelism**: Tilt changes the local gap and can make the part rotate or detach; keep the tip parallel to the part or provide compliance.
- **Roughness**: Roughness enhances wetting for hydrophilic surfaces and pins the contact line, but it increases hysteresis and release difficulty.
- **Surface treatment**: Plasma treatment, self-assembled monolayers, and coatings tune the contact angle; check ageing, because hydrophilic treatments can recover to a higher angle over time.
- **Self-alignment**: The bridge energy is minimized when the part is centered under the tip, so the bridge applies a lateral restoring force. [Inference] Its stiffness scales on the order of $\gamma L/h$, which makes thin bridges stiff and accurate but also sensitive to tilt and volume variation.

### Release Strategies

| Strategy | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Adhesion contrast | The target holds the part more strongly than the tip (hydrophilic pad, pre-dispensed droplet, adhesive dot, rougher surface) | No active actuation | Requires target preparation; not always possible |
| Liquid aspiration | A hollow tip draws liquid back, shrinking the bridge | Precise, repeatable | Needs a hollow tip and pressure control |
| Evaporation / heating | The liquid dries or is heated off | Clean with volatile liquids | Slow; may heat the part |
| Electrowetting | A voltage raises or lowers the contact angle | Fast, electrically controlled | Needs dielectric coating and electronics; limited angle change |
| Shear or peel motion | The tip slides or peels away laterally | Simple | Can displace the part; relies on friction/adhesion of target |
| Pressure pulse | A positive pressure through the hollow tip ejects the part | Fast | May blow the part off position |
| Vibration or ultrasonics | Oscillation breaks the meniscus | Contactless trigger | Risk to fragile parts |

```mermaid
flowchart TD
    S["Part held by liquid bridge"] --> Q1{"Target more adhesive or wettable than the tip contact?"}
    Q1 -- Yes --> R1["Place and lift: adhesion contrast releases the part"]
    Q1 -- No --> Q2{"Hollow tip with liquid control available?"}
    Q2 -- Yes --> R2["Aspirate liquid, then lift slowly"]
    Q2 -- No --> Q3{"Electrowetting or heating available?"}
    Q3 -- Yes --> R3["Raise contact angle or evaporate the liquid"]
    Q3 -- No --> R4["Pre-dispense liquid on the target or use a peel or shear motion"]
```

### Example

The following Python calculation sizes capillary gripping for two parts: a 0.5 mm radius steel ball (sphere–plane contact model) and a 1 mm silicon die (parallel-plate bridge model). It also estimates the rupture distance, the viscous squeeze-film force during lifting, and a simple pick/release adhesion-hierarchy check. The contact angles, substrate adhesion (20 µN), residual gripper force after liquid reduction (15 µN), and target holding force (40 µN) are illustrative assumptions and must be replaced with measured data.

```python
import math

GAMMA = 0.072      # N/m, water-air near 20 C
RHO_W = 998.0      # kg/m^3, water
MU_W = 1.0e-3      # Pa s, water
G = 9.81
UN = 1e6           # N -> uN

def capillary_length(gamma, rho, g=G):
    return math.sqrt(gamma / (rho * g))

def bond_number(rho, length, gamma, g=G):
    return rho * g * length ** 2 / gamma

def sphere_plane_force(radius, gamma, theta1_deg, theta2_deg):
    """Contact-limit capillary force, sphere on plane, small liquid volume."""
    t1, t2 = math.radians(theta1_deg), math.radians(theta2_deg)
    return 2.0 * math.pi * radius * gamma * (math.cos(t1) + math.cos(t2))

def plate_bridge_force(area, gap, gamma, theta_deg):
    """Pressure-term force of a pinned bridge between parallel plates (h << R)."""
    r_eq = math.sqrt(area / math.pi)
    return area * gamma * (2.0 * math.cos(math.radians(theta_deg)) / gap - 1.0 / r_eq)

def rupture_distance(volume_m3, theta_deg):
    return (1.0 + math.radians(theta_deg) / 2.0) * volume_m3 ** (1.0 / 3.0)

def stefan_force(mu, area, gap, speed):
    """Viscous squeeze-film force for a circular plate of equal area."""
    r4 = (area / math.pi) ** 2
    return 3.0 * math.pi * mu * r4 * speed / (2.0 * gap ** 3)

def pick_release_check(w, f_pick, f_sub, f_rel, f_tgt, s_pick=2.0, s_rel=1.5):
    pick_req = s_pick * (w + f_sub)
    rel_req = s_rel * f_rel
    return pick_req, f_pick >= pick_req, rel_req, (f_tgt + w) >= rel_req

print(f"Capillary length (water): {capillary_length(GAMMA, RHO_W) * 1e3:.2f} mm")

# Case A: steel ball
r_ball, rho_steel = 0.5e-3, 7900.0
w_ball = rho_steel * (4.0 / 3.0) * math.pi * r_ball ** 3 * G
f_ball = sphere_plane_force(r_ball, GAMMA, 30.0, 30.0)
print("Steel ball, R = 0.5 mm")
print(f"  Weight: {w_ball * UN:.2f} uN, Bond number: {bond_number(rho_steel, r_ball, GAMMA):.2f}")
print(f"  Sphere-plane contact force: {f_ball * UN:.1f} uN (F/W = {f_ball / w_ball:.2f})")

# Case B: silicon die
side, thick, rho_si = 1.0e-3, 150e-6, 2329.0
area = side * side
w_die = rho_si * area * thick * G
print("Silicon die, 1.0 x 1.0 x 0.15 mm")
print(f"  Weight: {w_die * UN:.2f} uN")
for h_um in (10, 20, 50, 100, 200):
    f = plate_bridge_force(area, h_um * 1e-6, GAMMA, 30.0)
    print(f"  h = {h_um:4d} um: F = {f * 1e3:6.2f} mN, F/W = {f / w_die:6.0f}")

vol = area * 50e-6   # 50 nL dose (1 mm^2 x 50 um)
print(f"  Dose: {vol * 1e12:.0f} nL, rupture distance: {rupture_distance(vol, 30.0) * 1e6:.0f} um")

for v_mm_s in (1.0, 10.0):
    fv = stefan_force(MU_W, area, 50e-6, v_mm_s * 1e-3)
    print(f"  Viscous (Stefan) force at h = 50 um, v = {v_mm_s:4.1f} mm/s: {fv * UN:.2f} uN")

f_pick = plate_bridge_force(area, 50e-6, GAMMA, 30.0)
pick_req, pick_ok, rel_req, rel_ok = pick_release_check(
    w_die, f_pick, f_sub=20e-6, f_rel=15e-6, f_tgt=40e-6)
print(f"  Pick: need {pick_req * UN:.1f} uN, available {f_pick * UN:.1f} uN -> {'OK' if pick_ok else 'FAIL'}")
print(f"  Release: need {rel_req * UN:.1f} uN, target holding {(40e-6 + w_die) * UN:.1f} uN -> {'OK' if rel_ok else 'FAIL'}")
```

**Output**

```text
Capillary length (water): 2.71 mm
Steel ball, R = 0.5 mm
  Weight: 40.58 uN, Bond number: 0.27
  Sphere-plane contact force: 391.8 uN (F/W = 9.66)
Silicon die, 1.0 x 1.0 x 0.15 mm
  Weight: 3.43 uN
  h =   10 um: F =  12.34 mN, F/W =   3602
  h =   20 um: F =   6.11 mN, F/W =   1782
  h =   50 um: F =   2.37 mN, F/W =    691
  h =  100 um: F =   1.12 mN, F/W =    327
  h =  200 um: F =   0.50 mN, F/W =    145
  Dose: 50 nL, rupture distance: 465 um
  Viscous (Stefan) force at h = 50 um, v =  1.0 mm/s: 3.82 uN
  Viscous (Stefan) force at h = 50 um, v = 10.0 mm/s: 38.20 uN
  Pick: need 46.9 uN, available 2366.5 uN -> OK
  Release: need 22.5 uN, target holding 43.4 uN -> OK
```

**Interpretation**

- The 0.5 mm steel ball has a Bond number of about 0.27, and the contact capillary force is roughly ten times its weight, so capillary gripping works but with a modest margin. A larger or denser ball (higher $Bo$) would quickly lose this margin.
- For the die, the ideal pinned-bridge force is hundreds to thousands of times the weight, so holding strength is not the limiting factor. The real constraints are volume control, contact-line pinning, tilt, rupture distance, and release.
- The large pick margin (about 50 times the requirement) also shows why release must be designed deliberately: with the full bridge in place, the target would need an unrealistically strong adhesion. The release check therefore uses an assumed residual gripper force after the liquid has been reduced (for example by aspiration or evaporation).
- The viscous squeeze force at 10 mm/s (about 38 µN) is roughly 11 times the die weight, so lift speed must be limited, particularly for thin gaps ($\propto 1/h^{3}$).
- The 465 µm rupture distance indicates how far the tip can lift before the 50 nL bridge breaks; lifting beyond this without a grip releases the part.

### Control and Integration

#### Process Control Loop

Capillary gripping is a process-controlled operation: liquid volume, approach height, dwell time, lift speed, and environment all affect reliability. Closed-loop control based on force and vision is recommended.

```python
import time

class CapillaryGripper:
    """Simplified pick/release sequence for a hollow-tip capillary gripper."""

    def __init__(self, dose_nl, aspirate_nl, read_force_uN, move_z, vision_ok):
        self.dose_nl = dose_nl              # callable: dispense volume in nL
        self.aspirate_nl = aspirate_nl      # callable: retract volume in nL
        self.read_force_uN = read_force_uN  # callable: current load in uN
        self.move_z = move_z                # callable: move_z(target_um, speed_um_s)
        self.vision_ok = vision_ok          # callable: True if part is centered under tip
        self.state = "IDLE"

    def pick(self, z_contact_um, part_weight_uN, dose_nl=20.0,
             lift_um=2000.0, dwell_s=0.3, lift_speed=500.0, tol=0.3):
        if not self.vision_ok():
            self.state = "ABORT_ALIGNMENT"
            return False
        self.dose_nl(dose_nl)                         # form pendant droplet
        self.move_z(z_contact_um, 200.0)              # slow approach
        time.sleep(dwell_s)                           # wetting dwell
        self.move_z(z_contact_um + lift_um, lift_speed)
        load = self.read_force_uN()
        if abs(load - part_weight_uN) > tol * part_weight_uN:
            self.state = "FAULT_GRIP"
            return False
        self.state = "HOLDING"
        return True

    def place(self, z_target_um, retract_nl=15.0, lift_um=2000.0,
              lift_speed=300.0, residual_uN=1.0):
        self.move_z(z_target_um, 200.0)               # contact the target
        self.aspirate_nl(retract_nl)                  # reduce bridge volume
        self.move_z(z_target_um + lift_um, lift_speed)
        if self.read_force_uN() > residual_uN:        # part still on the tip
            self.state = "FAULT_RELEASE"
            return False
        self.state = "RELEASED"
        return True
```

#### Grip Verification

Several checks are used because a bridge can form without holding the part reliably:

- Compare the measured load at lift with the expected part weight using a micro-force sensor.
- Use machine vision to confirm that the part is centered and tilt-free under the tip.
- Monitor liquid dosing (volume, pressure signature, or image of the droplet) to detect clogs or air bubbles.
- Confirm release by checking that the load returns near zero and that the part remains at the target.

#### Integration Notes

- Use a positioning stage with sub-micrometer to micrometer resolution and a compliant or force-controlled z-axis to avoid crushing the part on contact.
- Control humidity and temperature, since both change evaporation rate, droplet volume, and condensation behavior.
- Provide a tip cleaning, wiping, or drying station to restore the tip surface and remove residue.
- Keep a clean, filtered liquid supply and bubble-free lines for repeatable dosing.

### Applications and Material Suitability

| Part / Material | Suitability | Notes |
| --- | --- | --- |
| Silicon dies and thin wafers | High | Hydrophilic native oxide; check liquid residue and contamination limits |
| Glass micro-parts and lenses | High | Clean hydrophilic surfaces; watch for stains and films |
| Metal micro-parts (steel, brass) | High | Corrosion risk with water; choose a compatible liquid |
| Ceramics | Medium–High | Porous ceramics absorb liquid |
| Polymers (hydrophobic, such as PDMS or PTFE) | Low–Medium | Low wettability reduces force; surface treatment or low-tension liquids may be needed |
| Released MEMS structures | Low | Capillary forces can cause stiction and collapse of compliant microstructures |
| Biological samples and cells | Medium | Needs biocompatible liquid and controlled evaporation |
| Porous or absorbent materials | Low | Liquid wicks away and changes the part |
| Moisture-sensitive or water-reactive parts | Not suitable | Use a non-aqueous liquid or another gripping principle |

### Comparison with Other Surface and Micro-Grippers

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Capillary / liquid bridge | Surface tension and Laplace pressure of a liquid bridge | Strong at small scale; gentle; self-aligning; works on rough or small surfaces | Release is difficult; liquid contamination; evaporation drift; limited at large $Bo$ |
| Vacuum micro-nozzle | Pressure differential | Fast, simple, well understood | Leaks on porous or rough parts; very small parts are hard to hold |
| Electrostatic / electroadhesion | Electrostatic attraction | Fast, clean, dry | Depends on dielectric properties; residual charge; limited force on rough surfaces |
| Van der Waals / gecko-inspired | Dry molecular adhesion | Clean, residue-free | Needs smooth, clean surfaces; sensitive to dust |
| Cryogenic (ice) | Frozen liquid bond | Strong, conformal | Thermal cycle time; moisture exposure |
| Mechanical micro-tweezers | Force closure | Positive grip, strong | Contact damage risk; part geometry required; adhesion-dominated release problems at micro scale |

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Part does not pick up | Too little liquid; poor wetting; tip contaminated; tilt | Increase dose; clean or treat surfaces; level the tip |
| Part will not release | Bridge too strong; target adhesion too weak; contact-line pinning | Aspirate or evaporate liquid; pre-dispense on the target; use electrowetting or a peel motion |
| Part tilts or rotates | Off-center bridge; tilted tip; excess liquid | Recenter; level tip; reduce dose |
| Part drops during transport | Evaporation; acceleration too high; viscous or inertial load | Use a low-volatility liquid; reduce acceleration; refresh volume |
| Liquid spreads over the part | Dose too high; part highly wetting | Reduce dose; add a hydrophobic border or smaller tip |
| Inconsistent force between cycles | Dosing variability; humidity change; surface ageing | Calibrate dosing; control humidity; re-treat or clean surfaces |
| Part sticks to the tip after placement | Residual liquid; part-tip adhesion exceeds target adhesion | Lower residual volume; heat or dry the tip; use a lower-tension liquid |
| Residue or staining | Non-volatile liquid; contamination in liquid | Use filtered, high-purity, volatile liquids; add a cleaning step |
| Stiction in MEMS | Capillary condensation or bridge collapses microstructures | Use dry gripping methods for released MEMS or low-surface-tension liquids [Inference] |

### Contamination and Safety Considerations

- **Contamination**: Residue, ionic contamination, and moisture can affect optical, electronic, and MEMS parts. Qualify the liquid and the cleaning process against the part's cleanliness requirements, and operate in an appropriate cleanroom class (for example per ISO 14644) where needed.
- **Chemical compatibility**: Verify that the liquid does not corrode, swell, or dissolve the part, the tip coating, or the seals of the dosing system.
- **Flammability and exposure**: Volatile organic liquids such as isopropanol have low flash points and need ventilation and ignition-source control; follow the liquid's safety data sheet.
- **Electrical safety**: Electrowetting uses voltages that must be insulated, current-limited, and kept away from liquid leaks.
- **Slip and spill hazards**: Provide drip control and cleaning procedures for dosing lines.
- Perform a risk assessment per ISO 12100 for the cell and the handling process; behavior varies with liquid, materials, and environment.

### Validation Testing

A basic test rig includes a micro-force sensor (µN resolution), a precision z-axis, a dispenser, a goniometer or camera for contact-angle measurement, and an environmental chamber.

**Suggested procedure**

1. Measure advancing and receding contact angles of the liquid on the tip and the part surfaces (for example using a sessile-drop method per the ISO 19403 series or ASTM D7334).
2. Condition samples and record temperature and humidity.
3. Dose a defined liquid volume and bring the tip into contact at a controlled speed.
4. Pull away at a set speed while recording force versus displacement, noting peak force, rupture distance, and failure mode (bridge rupture, part detachment, or contact-line slip).
5. Repeat across factor combinations and compute the mean $\bar{F}$ and standard deviation $\sigma_F$ for a design allowable:

$$F_{allow} = \bar{F} - k\,\sigma_{F}$$

where $k$ is a coverage factor chosen per risk tolerance.

6. Test release with each strategy and measure the residual force and part displacement at the target.
7. Inspect parts for residue, staining, or surface change.

**Design of experiments factors**

| Factor | Levels (example) |
| --- | --- |
| Liquid | Water, isopropanol, silicone oil |
| Dose volume | Low, medium, high |
| Contact gap or approach height | 10, 50, 100 µm |
| Lift speed | 0.1, 1, 10 mm/s |
| Dwell time | 0.1, 0.5, 2 s |
| Relative humidity | 30 %, 50 %, 70 % |
| Part surface | Silicon, glass, polymer |
| Release method | Aspiration, adhesion contrast, electrowetting |

### Advanced Configurations

- **Multi-tip arrays** with individually dosed tips for parallel pick and placement of many small parts.
- **Electrowetting-on-dielectric (EWOD) tips** that continuously tune grip strength and release without moving parts.
- **Patterned wet-adhesion pads** that combine capillary and viscous forces for thin plates and films, inspired by tree-frog toe pads.
- **Hybrid capillary-vacuum tips** where suction removes liquid at release or pre-holds a larger part.
- **Self-assembly and capillary alignment** where the part is placed approximately and the bridge pulls it into registration [Inference: achievable accuracy depends on geometry and liquid control].
- **Freezing hybrids** that freeze the bridge to strengthen the bond for heavier parts.

### Conclusion

Capillary and liquid bridge grippers use the surface tension of a small liquid volume to hold, align, and place parts that are small, light, or delicate. Capillary force scales inversely with the Bond number and, for thin parallel bridges, with the inverse of the gap, so even a few nanoliters of liquid can hold parts with a large margin. The design effort therefore moves from holding strength to process control: liquid selection, volume dosing, contact-line pinning, lift speed, grip verification, and above all a reliable release strategy. Contamination, evaporation, and humidity behavior must be qualified for each application.

**Related Topics**

- Wetting science, contact angle hysteresis, and contact-line pinning
- Electrowetting-on-dielectric for end-effector actuation
- Cryogenic and freeze grippers
- Electroadhesion grippers for flexible sheets
- Gecko-inspired and microstructured dry adhesive grippers
- Micro-force sensing and micro-assembly vision alignment
- Microliter and nanoliter dispensing technologies
- Capillary self-alignment and fluidic self-assembly
- Stiction and capillary condensation in MEMS handling
- Cleanroom handling and contamination control for micro-grippers