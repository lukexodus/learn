## Bernoulli grippers


### Introduction and Scope

A **Bernoulli gripper** (also called a Bernoulli chuck, Bernoulli wand, or noncontact gripper) holds a flat workpiece without touching the surface that faces it. Compressed air leaves the gripper face and flows radially outward through a thin gap between the face and the workpiece. This flow creates a region of reduced pressure that pulls the workpiece toward the gripper. At the same time, the air film repels the workpiece if it gets too close. The result is a stable gap of a few tenths of a millimeter. The workpiece hovers below the face and does not touch it.

The technology targets workpieces where contact with the active surface is unacceptable or undesirable:

- Silicon wafers and solar cells (active or textured surfaces)
- Thin glass and display panels
- Coated foils and battery electrode sheets
- Thin films, foils, and delicate sheets
- Parts with sensitive coatings or contamination requirements

A Bernoulli gripper needs no seal, no vacuum source, and no ferromagnetic workpiece. It does need a continuous compressed-air supply, a workpiece that is flat and light relative to the lift force, and a way to hold the workpiece laterally, because the air film has almost no friction.

**Key Points**

- The lift comes from radial air flow in a narrow gap. The name "Bernoulli" refers to the inertial part of the effect, but viscous losses and jet effects also shape the pressure field.
- The gripper is self-stabilizing in the normal direction. At small gaps the air film repels the part, and at moderate gaps the flow pulls it in. A stable equilibrium gap exists between these regimes.
- Lift force falls off quickly with gap beyond the force peak, so the capture range (how far the workpiece can be and still be lifted) is short.
- Lateral retention is not provided by the air film. Edge stops, guide pins, or friction elements are required.
- Holding exists only while air flows. Loss of air supply releases the load immediately.
- Continuous air consumption, noise, and air quality (dryness, filtration) are significant design and operating considerations.
- Real forces and gaps depend strongly on geometry, supply pressure, and workpiece condition. Screening models are useful for scaling, but measurement on the actual workpiece is required.

### Operating Principle

#### Radial flow in the gap

Air enters through a central orifice or an annular nozzle, turns, and flows radially outward in the gap of height $h$ between the gripper face (radius $R$) and the workpiece. For a volumetric flow $Q$ through an inlet of radius $r_i$, the mean radial velocity at radius $r$ is

$$v(r) = \frac{Q}{2\pi r h}$$

As the flow moves outward, the cross-sectional area $2\pi r h$ grows, so the velocity falls. The pressure at the rim is ambient. Two effects shape the pressure inside:

- **Inertial (Bernoulli-like) effect:** because the flow decelerates as it moves outward, pressure rises with radius. Pressure inside the rim is therefore below ambient, which produces suction.
- **Viscous effect:** friction in the thin gap drives a pressure drop in the direction of flow, so pressure is above ambient near the inlet. This effect grows rapidly as the gap shrinks (it scales approximately as $1/h^3$) and produces repulsion at small gaps.

#### Pressure distribution

For laminar, incompressible, quasi-steady radial flow between parallel disks, with the inertial term treated as uniform-velocity flow, the gauge pressure for $r_i \le r \le R$ is

$$p(r) - p_a = \frac{6\mu Q}{\pi h^3}\ln\frac{R}{r} - \frac{\rho Q^2}{8\pi^2 h^2}\left(\frac{1}{r^2} - \frac{1}{R^2}\right)$$

The first term is the viscous (repulsive) contribution and the second is the inertial (suction) contribution. A profile factor of order unity (6/5 for a parabolic profile) multiplies the inertial term in a more careful treatment and is omitted here.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="760" height="410" font-family="Arial, Helvetica, sans-serif" font-size="12">

<rect width="760" height="410" fill="`#ffffff`" />

<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="`#222222`">Bernoulli gripper: radial flow and pressure profile (svg_diagram)</text>

<rect x="190" y="70" width="380" height="50" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="370" y="70" width="20" height="50" fill="`#ffffff`" stroke="`#333333`" />

<line x1="380" y1="38" x2="380" y2="112" stroke="`#2c6fbb`" stroke-width="3" marker-end="url(#bgb)" />

<text x="400" y="52" fill="`#2c6fbb`">Compressed air supply</text>

<text x="212" y="100" fill="`#222222`">Gripper face</text>

<rect x="150" y="150" width="460" height="12" fill="`#d5d9de`" stroke="`#333333`" />

<text x="380" y="180" text-anchor="middle" fill="`#222222`">Workpiece (hovers, no contact)</text>

<line x1="362" y1="135" x2="172" y2="135" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#bga)" />

<line x1="398" y1="135" x2="588" y2="135" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#bga)" />

<text x="612" y="139" fill="`#222222`">gap h (exaggerated)</text>

<text x="150" y="232" font-weight="bold" fill="`#222222`">Gauge pressure on the workpiece</text>

<line x1="150" y1="300" x2="610" y2="300" stroke="`#333333`" stroke-width="1.5" />

<text x="614" y="304" fill="`#222222`">ambient</text>

<path d="M 190 300 C 215 345 270 362 325 350 C 350 344 365 310 380 262 C 395 310 410 344 435 350 C 490 362 545 345 570 300" fill="none" stroke="`#8e44ad`" stroke-width="2.5" />

<text x="380" y="252" text-anchor="middle" fill="`#222222`">Overpressure under the supply orifice and near the inlet</text>

<text x="380" y="392" text-anchor="middle" fill="`#222222`">Suction region (pressure below ambient) between inlet and rim</text>

<text x="190" y="320" text-anchor="middle" fill="`#444444`">rim</text>

<text x="570" y="320" text-anchor="middle" fill="`#444444`">rim</text>

<text x="380" y="320" text-anchor="middle" fill="`#444444`">axis</text>

<text x="380" y="406" text-anchor="middle" fill="`#444444`">Red: radial airflow. Blue: supply. Purple: schematic pressure profile, not to scale.</text>

</svg>

#### Why the name is imprecise

Textbook Bernoulli's equation describes inviscid flow, and the gripper operates in a regime where viscosity matters. The correct picture combines three contributions:

| Contribution | Pressure effect | Scaling |
| --- | --- | --- |
| Inertial deceleration of radial flow | Suction (below ambient) | Increases with $Q^2$ and as gap decreases ($\propto 1/h^2$) |
| Viscous drag in the gap | Overpressure (above ambient) | Increases with $Q$ and rises sharply at small gaps ($\propto 1/h^3$) |
| Jet impingement under the inlet | Local overpressure on the inner region | Depends on nozzle design and standoff |

The viscous overpressure at small gaps is what keeps the workpiece from touching the face. Without it, the workpiece would be pulled into contact.

#### Force-gap characteristic and stability

Integrating the pressure over the annulus $r_i \le r \le R$ (ignoring the jet impingement region $r < r_i$) gives a lift force of the form

$$F(h) = \frac{a}{h^2} - \frac{b}{h^3}$$

where $a$ is the inertial (suction) coefficient and $b$ is the viscous (repulsive) coefficient. Three characteristic gaps follow:

$$h_0 = \frac{b}{a}, \qquad h^* = \frac{3b}{2a} = 1.5\,h_0, \qquad F_{max} = \frac{4a^3}{27b^2}$$

- For $h < h_0$ the net force is repulsive (air-bearing behavior).
- For $h_0 < h < h^*$ the force rises with gap, so $dF/dh > 0$. This is the **stable branch**. If the workpiece sags away from the face, the suction increases and pulls it back. If it moves closer, the viscous overpressure grows and pushes it away.
- At $h = h^*$ the force peaks at $F_{max}$.
- For $h > h^*$ the force falls with gap, so $dF/dh < 0$. This is the **unstable branch**. A workpiece that drifts outward loses lift and falls.

For a given weight $W < F_{max}$ there are two equilibrium gaps: a stable one with $h_0 < h < h^*$, and an unstable one at larger gap that sets the **capture limit**. A workpiece must be within the capture limit when the air is turned on, or it will not lift.

A consequence is that the operating gap barely changes with load. All loads from zero up to $F_{max}$ are carried at gaps between $h_0$ and $h^*$, a band that is typically a fraction of a millimeter wide.

### Quantitative Screening Model

The following closed-form results come from integrating the pressure expression above over $r_i \le r \le R$ at constant $Q$:

$$a = \frac{\rho Q^2}{8\pi^2}\, I_2, \qquad b = \frac{6\mu Q}{\pi}\, I_1$$



$$I_1 = \frac{\pi}{2}\left[R^2 - r_i^2 - 2 r_i^2 \ln\frac{R}{r_i}\right], \qquad I_2 = 2\pi\ln\frac{R}{r_i} - \pi\left(1 - \frac{r_i^2}{R^2}\right)$$

The axial stiffness on the stable branch is

$$k = \frac{dF}{dh} = -\frac{2a}{h^3} + \frac{3b}{h^4}$$

Notes on the model:

- $I_2$ depends only on the ratio $R/r_i$, while $I_1$ scales with $R^2$. Enlarging the face at fixed flow therefore shifts the force peak to larger gaps and lowers it.
- For a workpiece smaller than the gripper face, replace $R$ with the workpiece radius.
- The model assumes constant volumetric flow, which is reasonable when a choked restrictor upstream sets the flow and the gap flow area $2\pi r_i h$ is larger than the restrictor area.
- Validity checks are the gap Reynolds number $Re_h = \rho Q/(2\pi r \mu)$, which is independent of $h$, and the modified Reynolds number $Re^* = Re_h\, h/r$. The lubrication assumptions require $Re^* \lesssim 1$. Real grippers often exceed this near the inlet, so the model is a scaling aid and not a design-quality predictor [Inference].
- The inlet velocity should stay well below sonic (roughly Mach 0.3) for the incompressible assumption. Commercial devices often exceed this, and compressibility and turbulence then matter.
- The jet impingement force on the region $r < r_i$ is omitted. It acts to push the workpiece away and lowers the net lift.

**Example**

The following script evaluates the screening model for a 40 mm radius face with a 12 mm radius inlet at 120 L/min, lifting a 10 g part (for example, a thin crystalline silicon solar cell). It also sizes the choked restrictor that would set the flow at 5 bar gauge. All parameters are illustrative, and results vary with real geometry and supply conditions.

```python
import math

RHO, MU = 1.2, 1.8e-5            # air density (kg/m^3), dynamic viscosity (Pa.s)
G = 9.81

def geometry_integrals(r_i, R):
    ln_ratio = math.log(R / r_i)
    i1 = 0.5 * math.pi * (R**2 - r_i**2 - 2 * r_i**2 * ln_ratio)
    i2 = 2 * math.pi * ln_ratio - math.pi * (1 - (r_i / R) ** 2)
    return i1, i2

def model_constants(Q, r_i, R):
    i1, i2 = geometry_integrals(r_i, R)
    a = RHO * Q**2 * i2 / (8 * math.pi**2)   # inertial (suction) term, N*m^2
    b = 6 * MU * Q * i1 / math.pi            # viscous (repulsive) term, N*m^3
    return a, b

def lift_force(h, a, b):
    return a / h**2 - b / h**3

def stiffness(h, a, b):
    return -2 * a / h**3 + 3 * b / h**4      # dF/dh, positive on the stable branch

def solve_gap(weight, a, b, lo, hi, stable):
    """Bisection for F(h) = weight. Stable branch: F rises with h. Unstable branch: F falls with h."""
    for _ in range(100):
        mid = 0.5 * (lo + hi)
        if (lift_force(mid, a, b) < weight) == stable:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)

def choked_restrictor_diameter(mdot, p0_abs, T0=293.15, cd=0.8, gamma=1.4, r_air=287.0):
    flux = math.sqrt(gamma / (r_air * T0)) * (2 / (gamma + 1)) ** ((gamma + 1) / (2 * (gamma - 1)))
    area = mdot / (cd * p0_abs * flux)
    return math.sqrt(4 * area / math.pi), area

def row(label, text):
    print(f"{label:<28}: {text}")

r_i, R, Q = 12e-3, 40e-3, 2.0e-3      # inlet radius, face radius, flow (120 L/min free air)
m, a_z = 0.010, 3.0                   # payload (kg), vertical acceleration (m/s^2)
a, b = model_constants(Q, r_i, R)
h0, h_star = b / a, 1.5 * b / a
f_max = 4 * a**3 / (27 * b**2)

print(f"{'h (mm)':>8} {'F (N)':>8}")
for h_mm in (0.30, 0.40, 0.50, 0.60, 0.70, 1.00, 2.00):
    print(f"{h_mm:8.2f} {lift_force(h_mm * 1e-3, a, b):8.2f}")
print()

weight = m * G
h_stable = solve_gap(weight, a, b, h0, h_star, stable=True)
h_capture = solve_gap(weight, a, b, h_star, 10e-3, stable=False)
re_in = RHO * Q / (2 * math.pi * r_i * MU)
re_rim = RHO * Q / (2 * math.pi * R * MU)
v_in = Q / (2 * math.pi * r_i * h_stable)
f_dyn = m * (G + a_z)
d_r, a_r = choked_restrictor_diameter(RHO * Q, 5e5 + 101325)
curtain = 2 * math.pi * r_i * h_stable

row("Re_h at inlet / rim", f"{re_in:.0f} / {re_rim:.0f}")
row("Re* at inlet, stable gap", f"{re_in * h_stable / r_i:.0f}")
row("Zero-force gap h0", f"{h0 * 1e3:.3f} mm (net repulsion below this gap)")
row("Peak lift force", f"{f_max:.2f} N at h = {h_star * 1e3:.3f} mm")
row(f"Stable gap, {m * 1e3:.0f} g payload", f"{h_stable * 1e3:.3f} mm")
row("Capture limit (unstable)", f"{h_capture * 1e3:.2f} mm")
row("Stiffness at stable gap", f"{stiffness(h_stable, a, b) / 1e3:.2f} N/mm")
row("Inlet velocity, stable gap", f"{v_in:.0f} m/s")
row("Dynamic load m(g+a)", f"{f_dyn:.3f} N, SF on peak = {f_max / f_dyn:.2f}")
row("Restrictor at 5 bar g", f"{d_r * 1e3:.2f} mm effective diameter for {Q * 6e4:.0f} L/min")
row("Curtain/restrictor area", f"{curtain / a_r:.1f} at the stable gap")
```

**Output**

```text
  h (mm)    F (N)
    0.30    -1.26
    0.40    -0.08
    0.50     0.19
    0.60     0.24
    0.70     0.23
    1.00     0.17
    2.00     0.06

Re_h at inlet / rim         : 1768 / 531
Re* at inlet, stable gap    : 66
Zero-force gap h0           : 0.419 mm (net repulsion below this gap)
Peak lift force             : 0.24 N at h = 0.628 mm
Stable gap, 10 g payload    : 0.450 mm
Capture limit (unstable)    : 1.44 mm
Stiffness at stable gap     : 2.49 N/mm
Inlet velocity, stable gap  : 59 m/s
Dynamic load m(g+a)         : 0.128 N, SF on peak = 1.89
Restrictor at 5 bar g       : 1.64 mm effective diameter for 120 L/min
Curtain/restrictor area     : 16.1 at the stable gap
```

Interpretation of the example:

- The force is repulsive at 0.30 mm and 0.40 mm, positive and rising from about 0.42 mm, peaks near 0.63 mm, then decays.
- The 10 g workpiece sits at a stable gap of about 0.45 mm. A load anywhere from zero to the peak would be carried in the narrow band between 0.42 mm and 0.63 mm.
- The workpiece must be within about 1.4 mm of the face when the air is switched on, or it will not lift.
- $Re^*$ of order tens at the inlet exceeds the lubrication limit, so the model is a qualitative scaling guide. Commercial grippers of similar size are reported to achieve larger forces than this model predicts, which reflects effects not captured here (compressibility, turbulence, nozzle shaping) [Inference].
- The restrictor sizing assumes the upstream restriction is choked at 5 bar gauge. The gap curtain area is much larger than the restrictor area, so the constant-flow assumption is consistent for this case.

### Gripper Architectures

| Architecture | Air path | Characteristics | Typical use |
| --- | --- | --- | --- |
| Central orifice (single hole) | Air exits a central bore and spreads radially | Simplest. Strong jet impingement at the center can reduce net lift or dish flexible parts | General small parts |
| Annular slit or ring nozzle | Air exits through a ring at mid-radius | More uniform pressure field, less impingement, better for thin flexible parts | Wafers, glass, foils |
| Multi-orifice array | Several inlets spread across the face | Distributes flow, tolerates larger face area | Large panels, wide faces |
| Conical or deflected nozzle | Nozzle angled outward to turn flow radially | Reduces direct impingement, increases radial velocity | Higher lift per flow |
| Coanda-guided nozzle | Jet attaches to a curved surface and follows it outward | Promotes radial attachment of the jet [Inference: benefit depends on geometry] | Compact designs |
| Vortex (cyclone) type | Tangential nozzles create swirl in a cavity, with a low-pressure core | Can work at larger gaps than simple radial types [Inference]. Swirl can spin the part, so centering pins are needed | Larger standoff applications |
| Wafer-type wand with edge pins | Bernoulli face plus retaining pins at the part edge | Noncontact on the active side, edge contact only | Semiconductor and photovoltaic wafer handling |
| Hybrid Bernoulli and vacuum | Bernoulli region combined with vacuum or contact pads | Adds positive hold or lateral friction | Applications needing orientation freedom |

Commercial devices are available from several vendors. Verify force, flow, and gap data from the manufacturer for the exact model.

### Key Design Parameters

| Parameter | Effect | Design guidance |
| --- | --- | --- |
| Face radius $R$ | Sets area and, with $b \propto R^2$, shifts the gap band | Match to part size. Larger faces need more flow for the same peak force |
| Inlet radius $r_i$ and ratio $R/r_i$ | Sets inlet velocity and the suction/repulsion balance | Larger $r_i$ lowers inlet velocity but narrows the suction annulus |
| Volumetric flow $Q$ | Inertial lift grows with $Q^2$, viscous repulsion with $Q$ | Tune the restrictor and supply pressure for the part weight |
| Supply pressure | Sets restrictor flow when choked | 4 to 6 bar gauge is common. Regulate for repeatable flow |
| Face flatness and roughness | Gap uniformity | Flatness should be a small fraction of the operating gap (often cited as under 10 to 20 percent) [Inference] |
| Edge radius and chamfer at the rim | Exit losses, pressure near the rim | Smooth rounded edges reduce flow disturbance |
| Standoff or gap-setting pins | Minimum gap and part protection | Use soft, non-marking materials for sensitive parts |
| Lateral guide pins or stops | Lateral retention | Place outside the part perimeter with chamfered lead-ins and slight clearance |
| Face material | Cleanliness, wear, ESD | Anodized aluminum, stainless steel, PEEK, or ESD-safe polymers |
| Number of grippers | Load sharing and tilt stability | At least three for large flat panels, positioned to balance the center of mass |

**Representative specifications** (vendor-dependent, treat as starting points only):

| Quantity | Typical range |
| --- | --- |
| Supply pressure | About 3 to 6 bar gauge |
| Free-air consumption per gripper | Tens to a few hundred L/min |
| Operating gap | About 0.1 to 1 mm for simple radial types (larger for vortex types) |
| Lift force per gripper | Fractions of a newton to tens of newtons, strongly dependent on size and flow |
| Workpiece thickness | Wafers and foils down to a few hundred micrometers or less |

### Workpiece Considerations

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Mass and areal density | Must stay within $F_{max}$ with margin | Add grippers or raise flow. Lightweight, thin parts suit the technology best |
| Flatness and bow | Warped parts vary the local gap, which changes pressure and can cause part rocking or contact | Use multiple grippers, flatten with edge guides, or choose a larger gap design |
| Flexibility | Thin foils can dish, flutter, or touch the face | Use ring-nozzle or distributed-inlet designs. Reduce flow if flutter occurs |
| Porosity or perforations | Air passes through, which reduces the pressure difference | Test on actual material. Consider vacuum or other methods |
| Surface roughness | Alters viscous resistance and flow uniformity | Characterize on actual material |
| Size relative to the face | A part smaller than the face lowers effective $R$ | Match face size to part size |
| Temperature | Expanding air cools the part, and temperature differences warp thin parts | Use dry air. Check thermal effects on wafers and glass |
| Electrostatic charge | Airflow can generate or move static charge | Use ionizers and ESD-safe materials for sensitive devices |
| Particles and contamination | Airflow can disturb particles on the surface | Filter the supply air at the point of use. Verify with particle counts |

### Pneumatic System Design

#### Components

| Component | Purpose |
| --- | --- |
| Filter and dryer (point-of-use) | Remove particles, oil, and moisture. Class selection follows the process, for example per ISO 8573-1 |
| Pressure regulator | Sets repeatable supply pressure |
| Flow restrictor or orifice | Sets and limits flow, ideally choked |
| Solenoid valve | Fast on/off of the gripper supply |
| Pressure sensor (downstream of the restrictor) | Presence detection and supply supervision |
| Check valve and reservoir | Ride-through of short supply interruptions (see Safety) |
| Muffler or shroud | Noise and exhaust management where applicable |

#### Flow and restrictor sizing

For a choked restrictor, the mass flow is

$$\dot{m} = C_d\, A\, p_0 \sqrt{\frac{\gamma}{R_{air} T_0}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

where $p_0$ is the absolute supply pressure, $T_0$ is the supply temperature, and $C_d$ is the discharge coefficient. Flow is choked when the downstream-to-upstream pressure ratio is below about 0.53 for air. The restrictor then fixes the flow nearly independent of the gap, which supports the constant-flow assumption used above.

#### Energy and noise

- Compressed air is expensive to generate. As an order-of-magnitude figure, producing 1 m³/min of free air takes several kilowatts at typical compressor efficiencies [Inference]. A 120 L/min gripper therefore draws on the order of a kilowatt of compressor power while it is running.
- Switch the air off as soon as the part is placed. Where possible, reduce flow when a lightly loaded part is held, since lift force falls steeply with flow.
- Radial discharge and the high-velocity gap flow are noisy. Levels vary with design and flow, and may approach regulatory action levels (commonly 80 to 85 dB(A) in many jurisdictions). Measure in the real cell.

### Lateral Retention and Gap Setting

The air film has almost no friction, so a hovering workpiece slides freely under any lateral force. Practical consequences:

- **Edge stops and guide pins:** these take all lateral loads. The reaction force at the stops is $F_{stop} = m\,a_{lat}$. Use soft materials (PEEK, acetal) with chamfered lead-ins, and allow slight clearance so the part is not wedged.
- **Orientation:** face-down horizontal mounting is the natural orientation. Side or inverted tilted mounting adds a weight component along the face that the pins must carry.
- **Vortex designs:** swirling flow can spin or drive the part against pins, so centering features are important [Inference].
- **Weak self-centering:** some symmetric designs show a mild tendency to recenter a displaced part, but it should not be relied on for lateral holding [Inference].
- **Friction add-ons:** soft pads or low-contact friction elements on the edge can supplement the pins, but they compromise the fully noncontact principle.
- **Standoff pins on the face:** these set the minimum gap, protect the part during air-off events, and provide a defined resting position.

### Selection and Sizing Procedure

1. Define the workpiece: material, mass, thickness, size, bow, porosity, surface sensitivity, and contamination limits.
2. Confirm that a noncontact method is justified and that a Bernoulli type is appropriate (see the flowchart).
3. Choose the architecture (single orifice, ring nozzle, vortex, wafer wand) and the number of grippers.
4. Estimate force and gap using manufacturer data. Use the screening model above only for scaling.
5. Check the load case, using $F_{max}$ with a safety factor:

$$N\,F_{max} \ge SF \cdot m\,(g + a_z)$$

where $N$ is the number of grippers sharing the load equally. The safety factor is set by the risk assessment and application, and a value above 1.5 to 2 is a common starting point [Inference].

6. Design lateral guides, standoff pins, and placement of the grippers relative to the center of mass.
7. Size the supply (regulator, restrictor, valve, filter) and plan the sensing and interlocks.
8. Validate on the actual workpiece across its tolerance range.

```mermaid
flowchart TD
    A["Is contact with the active surface acceptable?"] -->|Yes| B["Vacuum cups, soft or other contact grippers"]
    A -->|No| C["Is the workpiece flat and light enough for airflow lift?"]
    C -->|Yes| D["Can lateral guides or edge stops be provided?"]
    C -->|No| G["Consider edge-contact handling, or acoustic levitation for very small light parts"]
    D -->|Yes| E["Bernoulli or vortex gripper"]
    D -->|No| F["Add edge pins, or use a hybrid with limited edge contact"]
    E --> H["Check air consumption, noise, particles and loss-of-air behavior"]
    F --> H
```

### Comparison with Other Gripping Methods

| Method | Contact with active surface | Lift mechanism | Lateral retention | Continuous energy use | Notes |
| --- | --- | --- | --- | --- | --- |
| Bernoulli gripper | None on the facing surface | Radial airflow in the gap | None (needs guides) | Compressed air | Suits thin, flat, light parts. Tolerates mild bow |
| Vortex gripper | None | Swirling flow with a low-pressure core | None (needs guides) | Compressed air | Larger gaps possible [Inference] |
| Vacuum cup | Yes | Pressure difference across a seal | Friction at the seal | Vacuum generation (ejector or pump) | Strong and mature, may mark sensitive surfaces |
| Magnetic gripper | Contact with ferrous parts | Magnetic flux | Friction | None for permanent, switching energy for EPM | Ferromagnetic parts only |
| Electroadhesion | Contact | Electrostatic attraction | Friction | Low electrical power | Works on many materials, sensitive to surface and humidity |
| Acoustic levitation | None | Standing ultrasonic waves | Some lateral trapping | Electrical | Very small, light objects, low force |
| Edge gripper | Edge only | Mechanical clamping | Clamping | Depends on actuator | Needs accessible, robust edges |

### Sensing and Control

#### Presence and state detection

| Method | What it confirms | Limitation |
| --- | --- | --- |
| Plenum back-pressure (air gauging) | The part is within the capture range and flow is restricted | Needs calibration, sensitive to supply variations |
| Supply pressure switch | Supply is available | Does not prove the part is held |
| Optical or capacitive proximity sensor | Part is present near the face | Does not prove lift or holding quality |
| Flow sensor | Flow within the expected window | Does not prove the part is present |
| Load or payload estimate | Expected mass is carried | Indirect, dynamic noise |

Combining supply pressure with an independent presence or mass check gives better coverage than any one sensor.

#### Suggested I/O map

| Signal | Direction (from PLC/robot) | Meaning |
| --- | --- | --- |
| AIR_ON | Output | Opens the supply valve |
| SUPPLY_OK | Input | Supply pressure in range |
| PLENUM_KPA | Input (analog) | Pressure downstream of the restrictor |
| PART_PRESENT | Input | Independent presence sensor |
| FAULT | Input | Supply, sensor, or consistency fault |
| SAFE_TO_RELEASE | Output (safety logic) | Part is over a support in the release envelope |

```mermaid
sequenceDiagram
    participant PLC
    participant Robot
    participant Valve as Supply Valve
    participant Sensor as Plenum Pressure Sensor
    PLC->>Robot: Move to standoff above part
    Robot-->>PLC: In position within capture range
    PLC->>Valve: Open
    Valve-->>Sensor: Airflow starts, plenum pressure changes
    Sensor-->>PLC: Pressure inside presence window
    PLC->>Robot: Slow lift, low acceleration transfer
    Sensor-->>PLC: Continuous window monitoring
    PLC->>Robot: Move to place pose over support
    PLC->>Valve: Close
    Sensor-->>PLC: Pressure returns to baseline
    PLC->>Robot: Retract
```

**Example**

An illustrative pick-and-place supervisor in Python. Window values, timeouts, and names are placeholders that must be calibrated on hardware, and behavior varies with the gripper and supply. Safety-rated functions belong in a safety PLC or safety-rated hardware, not general-purpose code.

```python
import time

class BernoulliGripper:
    def __init__(self, io, robot, window_kpa=(12.0, 30.0), settle_s=0.15, timeout_s=1.0):
        self.io, self.robot = io, robot
        self.p_lo, self.p_hi = window_kpa     # plenum pressure window with a captured part
        self.settle_s, self.timeout_s = settle_s, timeout_s

    def captured(self):
        p = self.io.read_analog("PLENUM_KPA")
        return (self.io.read("SUPPLY_OK")
                and self.p_lo <= p <= self.p_hi
                and self.io.read("PART_PRESENT"))

    def pick(self, pose):
        self.robot.move_to(pose.standoff)            # within the capture range of the part
        self.io.write("AIR_ON", True)
        t0 = time.monotonic()
        while not self.captured():
            if time.monotonic() - t0 > self.timeout_s:
                self.io.write("AIR_ON", False)
                raise RuntimeError("capture failed")
            time.sleep(0.005)
        time.sleep(self.settle_s)
        self.robot.move_linear(pose.lift, speed=0.05)  # slow lift, low acceleration

    def transfer(self, pose):
        # The motion is aborted and held if the captured state is lost mid-transfer.
        ok = self.robot.move_linear_monitored(pose.above, speed=0.20,
                                              abort_if=lambda: not self.captured())
        if not ok:
            self.robot.controlled_stop()
            raise RuntimeError("capture lost during transfer")

    def place(self, pose):
        self.robot.move_linear(pose.support, speed=0.05)  # lower onto a support before release
        self.io.write("AIR_ON", False)
        time.sleep(0.1)
        self.robot.move_linear(pose.above, speed=0.10)
```

Notes:

- Release is simply switching the air off, so the part must be over a support or within a short drop that the part can tolerate.
- Slow lift and low acceleration keep the dynamic load $m(g + a_z)$ well inside $F_{max}$.
- The robot must handle the case where a part is not captured, rather than moving with an empty gripper.

### Safety, Standards, and Handling

#### Loss of air supply

A Bernoulli gripper holds only while air flows, so loss of supply drops the load. Causes include compressor failure, regulator or valve failure, hose rupture, a closed valve from a fault or an emergency-stop circuit, and clogged filters or restrictors.

- Do not carry loads over personnel on a Bernoulli hold alone.
- Use a **check valve and local reservoir** to ride through short interruptions so the robot can complete a controlled stop and set-down. An isothermal estimate of the reservoir volume is

$$V_{res} = \frac{Q\, t_{hold}\, p_{atm}}{p_1 - p_{min}}$$

where $p_1$ is the initial reservoir pressure, $p_{min}$ is the lowest pressure that still gives acceptable lift, and both are absolute. For example, a flow of 120 L/min free air ($2\times10^{-3}\ \text{m}^3/\text{s}$), a 2 s hold, $p_1 = 6$ bar and $p_{min} = 4$ bar absolute gives $V_{res} \approx 2.0 \times 10^{-3}\ \text{m}^3$, or about 2 L. Real sizing must use the gripper's measured force against supply pressure, because force falls quickly as flow declines.

- Monitor supply pressure and trigger a **controlled stop** (not an uncontrolled power cut) when pressure falls below a threshold.
- Add mechanical retention where a drop is hazardous: edge guides that also act as a catch, a cradle, a tether, or a catch tray.
- Limit carry height and speed to reduce drop energy, since $E = m g h$.

#### Other hazards

- **Noise:** measure sound levels and provide hearing protection or enclosures where needed.
- **Compressed air safety:** follow general pneumatic safety requirements (ISO 4414) for hoses, fittings, and exhaust.
- **Air quality and cleanliness:** specify air quality classes (ISO 8573-1) and cleanroom requirements (ISO 14644-1) for the process. Particle counts near the gripper should be verified.
- **ESD:** air ionization and ESD-safe materials for static-sensitive devices.
- **Robot and cell safety:** ISO 10218-1 and -2 apply to the robot and cell. A risk assessment (ISO 12100) and, where relevant, ISO 13849-1 performance levels apply to presence or pressure monitoring used as a safety function.
- **Sharp edges:** thin glass and wafers can have sharp edges. Handle and guard accordingly.

Which standards apply depends on the application and jurisdiction. Check the current edition of each.

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Part does not lift | Capture range exceeded, low flow, clogged restrictor, supply pressure too low | Approach closer, verify regulator setting and flow, clean or replace filter and restrictor |
| Part touches the face | Flow too low, load above $F_{max}$, bowed part, supply dip | Increase flow, add grippers, flatten the part, check supply stability |
| Part drops during motion | Dynamic load above margin, supply dip, lateral loading at the stops | Reduce acceleration, add reservoir, add guides, increase safety factor |
| Part slides sideways | No lateral retention, swirl-induced drive, acceleration | Add edge stops or pins, reduce lateral acceleration, use centering features |
| Part flutters or vibrates | Flexible thin part, pneumatic instability in the air film, excess flow | Reduce flow, use ring or distributed inlets, reduce dead volume between restrictor and gap [Inference] |
| Part dishes or deforms | Local overpressure at the inlet on flexible parts | Use annular or multi-orifice inlets, reduce jet impingement |
| Lift varies part to part | Bow, thickness, surface variation, porosity | Characterize variation, adjust margins, calibrate presence windows |
| Surface contamination or particles | Unfiltered air, disturbed dust, shedding of face or pins | Use point-of-use filtration, clean the face, check materials |
| Excess air consumption | Oversized restrictor, air left on between cycles | Resize restrictor, close the valve promptly, lower the flow when lightly loaded |
| Thermal shock or condensation on the part | Cold expanding air, humid supply | Use dry air, check part temperature limits, consider air heating |
| Pressure window false alarms | Supply drift, sensor drift, part variation | Recalibrate windows, add a second sensing principle |

### Testing and Validation

- **Force-gap curve:** measure lift force against gap with a load cell and a precision stage, at several supply pressures, using a representative workpiece. Compare with the screening model to see where it fails.
- **Flow versus pressure:** record air consumption across supply pressures and gaps.
- **Capture range test:** determine the largest standoff at which parts of worst-case mass lift reliably.
- **Lateral and acceleration test:** run representative motion profiles with parts of minimum and maximum mass, and check slip, stop loading, and drop events.
- **Worst-case parts:** include the heaviest, most bowed, thinnest, and roughest workpieces, and parts at the limits of the size tolerance.
- **Supply-interruption test:** cut the air at several points in the cycle with a restrained load and record the time to release, and confirm that the reservoir and controlled-stop logic perform as designed.
- **Particle and cleanliness test:** measure particle counts near the gripper and on the workpiece before and after handling.
- **Thermal check:** measure workpiece temperature change after handling.
- **Noise measurement:** record sound levels at operator positions.
- **Endurance:** cycle the valve, restrictor, and guides, and track drift in force, pressure window, and wear.

### Applications

- **Semiconductor and photovoltaic wafer handling:** noncontact lifting of wafers and solar cells using wand-type grippers with edge retention.
- **Thin glass and display panels:** handling panels and cover glass where surface contact causes marks or particles.
- **Battery electrode and foil sheets:** lifting coated electrode sheets without touching the coating.
- **Thin film and foil handling:** transfer of flexible sheets where distributed, gentle pressure is needed.
- **Printed electronics and delicate coated parts:** avoiding contact with printed or coated faces.
- **Sheet handling in packaging and stacking:** lifting thin sheets from stacks, often combined with separation methods [Inference].
- **Combined with other grippers:** a Bernoulli face for the sensitive side plus edge or vacuum support elsewhere.

### Limitations Summary

- Lift force is small compared with vacuum or mechanical grippers of similar size, so the method suits thin, light parts.
- The capture range is short, and the force falls off beyond the peak, so the standoff at pick-up matters.
- The air film provides no lateral holding, so guides, pins, or friction elements are needed.
- Loss of air supply releases the load at once.
- Continuous air consumption and noise are significant, and consumption costs scale with flow.
- Porous, highly warped, or very flexible parts can lift poorly or unstably.
- Simple analytic models are only qualitative, since real devices operate with compressible, turbulent, and three-dimensional flow. Performance must be verified on the actual part.

**Conclusion**

Bernoulli grippers hold flat, light workpieces by driving radial airflow through a thin gap. The pressure in that gap combines inertial suction with viscous repulsion, which produces a stable operating gap of a fraction of a millimeter that barely changes with load. This allows contact-free handling of wafers, solar cells, glass, and foils. A usable design needs a realistic force margin, a short and controlled approach to the part, lateral guides because the air film has no friction, and a clean, regulated, restricted air supply. Because holding stops when the air stops, safe application requires supply monitoring, reservoir ride-through, mechanical retention where a drop is hazardous, and validation on real parts. Specific forces, gaps, and flows vary with geometry and supply conditions, so manufacturer data and on-site testing are the reference for design.

**Related Topics**

- Vortex (cyclone) grippers and swirl-flow noncontact handling
- Vacuum cups, ejectors, and vacuum gripper sizing
- Coanda-effect nozzles and jet attachment
- Wafer and solar cell end-effector design
- Acoustic levitation and ultrasonic noncontact handling
- Electroadhesion grippers
- Compressed-air treatment, filtration, and consumption optimization
- Pressure and flow sensing for end-effector diagnostics
- CFD modeling of gap flow and gripper design
- Functional safety for end-effectors (ISO 13849-1, ISO 10218)