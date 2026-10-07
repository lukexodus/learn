## PCB Handling and Connector Insertion


### Overview and Scope

**PCB handling** covers how printed circuit boards, panels, and populated assemblies are picked, supported, transported, oriented, and released without bending damage, electrostatic damage, contamination, or component disturbance. **Connector insertion** covers how a connector, cable, or mating board is brought into registration with a PCB (or another connector) and driven to full engagement. The challenge is combining alignment accuracy, compliance, and force control.

Typical applications:

- Press-fit insertion of compliant-pin connectors and backplane headers
- Through-hole connector and odd-form component insertion before wave or selective soldering
- Board-to-board (mezzanine) and card-edge mating
- Flat flexible cable (FFC) and flexible printed circuit (FPC) insertion into ZIF/LIF connectors
- Wire-to-board and coaxial/RF connector mating in module assembly
- Memory, expansion card, and socket seating in system-level assembly
- Loading and unloading boards for test, conformal coating, depaneling, and soldering

**Key Points**

- A PCB is a thin, anisotropic, often double-side-populated plate. Handle it by its **edges, tooling holes, or dedicated support**, not by the components, unless that contact is validated.
- Insertion success depends on three things: **registration** (vision and fixture accuracy), **compliance** (passive or active), and **force-displacement monitoring** (to confirm the connector seated correctly).
- Large insertion forces must be reacted by a **support nest** under the board. Unsupported bending damages solder joints, ceramic capacitors, and plated through-holes.
- Board **strain** at nearby components is a more useful limit than board stress. Ceramic capacitors and BGA joints crack at strains far below board failure.
- The end-effector is part of the ESD and cleanliness system: grounded, dissipative, and free of contamination transfer.

---

### PCB Characteristics That Drive End-Effector Design

| Property | Typical value | Handling relevance |
| --- | --- | --- |
| Substrate | FR-4 glass-epoxy (also polyimide flex, ceramic, metal-core) | Sets stiffness, thermal limits, and surface condition |
| Thickness | 0.4-3.2 mm; 1.6 mm is common | Bending stiffness scales with $t^3$ |
| Laminate density | ~1.8-1.9 g/cm³ | Bare 1.6 mm board is ~0.3 g/cm² of area |
| In-plane modulus | roughly 15-25 GPa (varies with glass style and copper) | Governs sag between supports |
| Glass transition $T_g$ | ~130-180 °C (grade dependent) | Boards soften and warp near and above $T_g$; handle hot boards carefully |
| In-plane CTE | ~14-17 ppm/K | Close to copper, much higher than silicon |
| Through-thickness CTE | tens of ppm/K below $T_g$, much higher above | Affects plated-hole reliability under thermal and press loads |
| Bow and twist | commonly ≤0.75% for surface-mount boards, ≤1.5% otherwise (IPC-6012 class guidance) | Warped boards will not sit flat on a nest or conveyor |
| Conveyor edge keep-out | commonly ~3-5 mm | No components or critical features in the gripped band |
| Tooling holes | commonly ~3.0-3.2 mm non-plated | Datum features for pin-locating fixtures |
| Fiducials | ~1 mm copper dots with clear surrounding area | Vision registration references |

Values vary by board design, fabricator, and product class. Treat them as typical, and read the board's fabrication drawing for the real limits.

#### Panels vs. Singulated Boards

- **Panels** (several boards tied by tabs or V-score) are stiffer and carry global fiducials and tooling holes, so most assembly steps run on panels.
- **Singulated boards** need handling that tolerates smaller edge margins and a lack of rail features.
- **Depaneling** (routing, V-cut, laser) induces strain. Handle freshly singulated boards with support under the cut region.

#### Mass and Flexure of a Populated Board

A populated board's mass can be several times its bare mass because of connectors, heat sinks, shields, and inductors. The load per unit area changes sag and the required support. A bare 250 × 330 mm, 1.6 mm board weighs about 0.24 kg, while a populated one may exceed 0.5 kg. Local heavy parts (large connectors, transformers) shift the center of mass, so grippers should be placed relative to the actual mass distribution.

---

### Cell Architecture

A PCB handling and connector insertion cell typically includes:

1. **Input/output conveyors or magazines** with lift and pusher mechanisms.
2. **Board transfer robot** (gantry, SCARA, or articulated) with an edge or vacuum gripper.
3. **Registration station:** pin-locating fixture, edge stop, or vision alignment against fiducials.
4. **Insertion robot** with a connector gripper or feeder (tape, tube, tray, or bowl), plus force/torque sensing and compliance.
5. **Support nest or pallet** that reacts the insertion load.
6. **Inspection:** vision for orientation and pin straightness, post-insertion height check, electrical continuity.
7. **Line communication:** machine-to-machine handshake (legacy SMEMA, or IPC-HERMES-9852) and data exchange (IPC-CFX-2591). Confirm current revisions for your line.

```mermaid
flowchart TD
    A["Board arrives on conveyor"] --> B["Clamp and register: tooling pins or fiducials"]
    B --> C["Read board ID (2D code) and load recipe"]
    C --> D["Pick connector from feeder"]
    D --> E["Inspect pins and orientation (up-looking camera)"]
    E --> F{"Pins straight and orientation correct?"}
    F -- "No" --> G["Reject to scrap bin and pick next"]
    G --> D
    F -- "Yes" --> H["Move to insertion pose (vision-corrected)"]
    H --> I["Force-guided insertion or press-fit stroke"]
    I --> J{"Force-displacement within window and fully seated?"}
    J -- "No" --> K["Quarantine board and log fault"]
    J -- "Yes" --> L["Post-insertion check: height, vision, continuity"]
    L --> M["Release board to next process"]
```

---

### PCB Handling End-Effectors

| Gripper type | Contact region | Strengths | Limitations |
| --- | --- | --- | --- |
| Edge gripper (parallel fingers or conveyor-style rails) | Board edge keep-out band | No face contact, tolerates double-side population | Needs clear edge band, sag between rails for large boards |
| Vacuum (soft cups, porous plate) | Flat, component-free face area | Fast, simple, handles bare boards and panels | Needs clear flat area, particles are drawn to the cup, leakage on warped boards, marks on soft solder-mask |
| Tooling-hole pin locator | Tooling holes | Precise datum, very repeatable | Hole wear, requires matching hole layout, risk of tearing the hole edge |
| Pallet or carrier handling | Carrier frame | Protects board, supports populated sides, provides rigid datum | Added mass and cost, carrier thermal behavior |
| Fork or support plate with edge stops | Bottom face (at keep-out regions) | Supports heavy boards | Requires known keep-out zones on the underside |
| Bernoulli / non-contact | None (face attraction) | No face contact | Weak lateral hold, poor with heavy or populated boards |

#### Design Rules

- **Grip only on validated regions:** edge keep-out band, rails, or bare copper-free zones. Verify that grip force does not bend the board or shift components.
- **Match pad material to the process:**
  - Dissipative elastomers or filled polymers for ESD control.
  - Heat-resistant materials (PEEK, polyimide, ceramic) for post-reflow or pallet handling.
  - Avoid silicone-containing materials that can transfer contaminants to solder pads or conformal-coat surfaces.
- **Control clamp force.** For parallel grippers, force $F_g$ with pad friction $\mu$ and two contact surfaces holds a board of mass $m$ against acceleration $a$ if:

$$2\,\mu\,F_g \ge m\,(g + a)\,SF$$

where $SF$ is a safety factor (commonly 2 or higher for unattended equipment). Keep $F_g$ low enough to avoid edge crushing and board bow.

- **Provide presence and mispick sensing.** Use vacuum pressure switches, finger position feedback, or optical sensors.
- **Support long boards.** A board gripped on two edges sags between the rails. Add center support, or reduce the span.

#### ESD and Cleanliness

- Use ESD-protective materials with a controlled resistance range (commonly dissipative, on the order of $10^4$ to below $10^{11}\ \Omega$ by standards such as ANSI/ESD S20.20 and IEC 61340-5-1), and tie the end-effector to ground through the robot frame.
- Limit tribocharging during board separation from pads, with slow release and ionizers where needed.
- Avoid touching contact fingers, pads, and unprotected conductors. Fingerprints and residues increase contact resistance and hurt solderability.
- Plan for particle generation from sliding contact, and keep debris away from connector cavities.

---

### Connector Types and Insertion Requirements

| Connector class | Examples | Insertion character | Typical end-effector and process approach |
| --- | --- | --- | --- |
| Press-fit (compliant-pin) | Backplane headers, high-power terminals | High force (often tens of N per pin, hundreds to thousands of N in total for large parts), force-displacement window | Servo or pneumatic press, rigid support nest, load cell and displacement sensor |
| Through-hole headers/sockets | Pin headers, DIN, D-sub | Low to moderate force, pin straightness critical, lead clinching or soldering follows | Gripper with lead guide, vision for pin position, light compliance |
| Board-to-board (fine pitch) | Mezzanine, stacking connectors (0.4-0.8 mm pitch) | Low force, limited float (often fractions of a millimeter), alignment is the main difficulty | Vision-guided approach, XY float or admittance control, angled lead-in |
| FFC/FPC (ZIF/LIF) | Display, camera, and keyboard flex cables | Near-zero force (ZIF) or modest force (LIF), cable flops, actuator needs closing | Soft or vacuum cable pickup, edge-referenced alignment, dedicated actuator-closing tool |
| Card-edge/expansion | PCIe-style slots, DIMM sockets | Moderate force (often tens of N), latch engagement, gold-finger wiping | Two-sided pushing, force-limited stroke, latch confirmation |
| Wire-to-board housings | Crimped-terminal housings | Low force, polarization and latch click | Compliant gripper, latch detection by force signature |
| RF/coaxial | Board-mount and cable-to-board RF connectors | Small, precise, fragile center pins | Fine vision alignment, low-force insertion, torque tightening if threaded |
| SMT connectors | Placed by pick-and-place before reflow | Nozzle pickup, no insertion force | Vacuum nozzle or pickup cap, flat pickup surface, solder self-alignment helps small offsets |

Forces and tolerances differ widely by manufacturer and product. Use the connector datasheet and the test method in EIA-364-13 (mating and unmating forces) as the source of truth.

---

### Insertion Mechanics

#### Contact Force Model

For a connector with $n$ contacts, each contact spring presses on a lead-in ramp of angle $\alpha$ (measured from the insertion axis) with normal force $N$ perpendicular to the ramp surface. The axial insertion force opposing motion is:

$$F_{\text{ins}} \approx \sum_{i=1}^{n} N_i\left(\sin\alpha + \mu\cos\alpha\right)$$

During the sliding phase on the contact surface (where $\alpha \approx 0$), this reduces to the friction term $F \approx \mu\sum N_i$. The peak force often occurs when the contacts cross the lead-in ramp, followed by a steady friction plateau and sometimes a final snap or latch force.

**Example:** a 100-contact connector with $\mu = 0.3$ and an average normal force of 0.75 N per contact gives a sliding force of about $100 \times 0.3 \times 0.75 = 22.5\ \text{N}$ (illustrative values; real contact forces and friction vary with plating, lubrication, and wear).

#### Peg-in-Hole Geometry and Capture

Treat each pin entering a hole or each plug entering a receptacle as a peg-in-hole problem. With diametral clearance $c$ and engagement depth $l$, a tilted rigid peg can only fit while:

$$\theta_{\max} \approx \frac{c}{l}$$

for small angles. The maximum angular error therefore falls as insertion depth increases, which is why deep insertions with tight clearance need good angular alignment or compliance.

Lateral capture depends on the lead-in chamfer. A lateral offset $e$ is capturable if it is within the chamfer width plus half the clearance:

$$e \le w_c + \frac{c}{2}$$

Practical consequences:

- Large lead-in chamfers (commonly 30-45° half-angle) increase capture range, but they must be designed into the connector or guide.
- Jamming and wedging risk rises with friction and with misaligned insertion force, and falls when the compliance center is near the tip of the part. [Inference: a qualitative summary of classical rigid-body peg-in-hole analysis; exact thresholds depend on geometry.]
- Multi-pin connectors are effectively many pegs at once, so the first pin or the housing guide must capture alignment for all of them.

#### Compliance

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Passive XY float (spring or air) | Low lateral stiffness at the tool | Simple, fast, no sensing needed | Sag or lateral drift when gripper is loaded, may need locking |
| Remote center compliance (RCC) | Compliance center placed near the tip so lateral force produces translation, not rotation | Good for rigid peg-in-hole | Fixed geometry, tool-specific |
| SCARA arm | Inherent compliance in the horizontal plane with high vertical stiffness (the name stands for *Selective Compliance Assembly Robot Arm*) | Natural fit for vertical insertion | Compliance varies with arm pose |
| Active admittance/impedance control | Force sensor drives motion through virtual dynamics | Tunable, can be adapted per connector | Needs good force sensor, tuning, and a stable robot interface |
| Hybrid force/position control | Force control on the insertion axis, position control on the others | Direct control of insertion force | Needs accurate task-frame definition |

A common admittance law, where $\tilde{x} = x - x_d$ is the deviation from the desired pose and $F_d$ is the desired force:

$$M_d\,\ddot{\tilde{x}} + D_d\,\dot{\tilde{x}} + K_d\,\tilde{x} = F_{\text{ext}} - F_d$$

Low $K_d$ in the lateral axes lets the connector self-center. A force-controlled axial axis limits peak load.

#### Press-Fit Insertion

A compliant pin (for example, an eye-of-needle design) deforms elastically inside a plated through-hole to form a gas-tight, solderless contact. Key factors:

- **Hole specification:** finished plated hole diameter and copper thickness (commonly around 25 µm minimum, product dependent) must be inside the connector manufacturer's window. IEC 60352-5 defines the press-in connection requirements and tests.
- **Stroke control:** drive in displacement, monitor force, and stop at the seating shoulder. Overpressing can crack the housing or damage the board.
- **Support:** the board must be supported right under the insertion region, with relief pockets for bottom-side components and pin tails.
- **Speed:** moderate, constant insertion speed gives repeatable force signatures. Very fast strokes can add dynamic force and variation.
- **Force-displacement signature:** a good insertion has a smooth ramp to a plateau, then a steep rise as the shoulder contacts the board. Low force suggests a loose fit (undersized pin or oversized hole). High force suggests an undersized hole, bent pin, or misalignment. [Inference: causes depend on connector and board design.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Press-Fit Connector Insertion with Support Nest, Cross-Section (svg_diagram)</title>
<text x="390" y="18" text-anchor="middle" font-size="14" font-weight="bold">Press-Fit Connector Insertion with Support Nest, Cross-Section (svg_diagram)</text>
<text x="390" y="34" text-anchor="middle" font-size="11" fill="#555">Not to scale</text>
<line x1="390" y1="40" x2="390" y2="68" stroke="#a00" stroke-width="2" marker-end="url(#pa)" />
<text x="402" y="58" font-size="12" fill="#a00">F (press force)</text>
<rect x="340" y="70" width="100" height="30" fill="#dfe8f5" stroke="#333" />
<text x="390" y="90" text-anchor="middle" font-size="11">Press ram</text>
<text x="452" y="88" font-size="11">Servo press, position-controlled stroke</text>
<rect x="340" y="100" width="100" height="26" fill="#f6e7c8" stroke="#333" />
<text x="390" y="117" text-anchor="middle" font-size="11">Load cell</text>
<text x="452" y="117" font-size="11">Records force vs. displacement</text>
<rect x="290" y="126" width="200" height="20" fill="#d9d9d9" stroke="#333" />
<text x="390" y="140" text-anchor="middle" font-size="11">Press tool</text>
<rect x="280" y="146" width="220" height="42" fill="#f3d9d9" stroke="#333" />
<text x="390" y="171" text-anchor="middle" font-size="11">Connector housing</text>
<rect x="100" y="204" width="580" height="14" fill="#7fb77e" stroke="#333" />
<text x="110" y="214" font-size="10">PCB (plated through-holes)</text>
<rect x="100" y="218" width="580" height="70" fill="#c9c9c9" stroke="#333" />
<rect x="270" y="218" width="210" height="40" fill="#ffffff" stroke="#333" />
<text x="375" y="254" text-anchor="middle" font-size="10">pin tail relief</text>
<rect x="140" y="218" width="90" height="30" fill="#ffffff" stroke="#333" />
<rect x="165" y="218" width="40" height="10" fill="#e0a050" stroke="#333" />
<text x="185" y="243" text-anchor="middle" font-size="10">bottom-side part</text>
<rect x="540" y="218" width="90" height="30" fill="#ffffff" stroke="#333" />
<rect x="565" y="218" width="40" height="10" fill="#e0a050" stroke="#333" />
<text x="585" y="243" text-anchor="middle" font-size="10">bottom-side part</text>
<text x="390" y="276" text-anchor="middle" font-size="11">Support nest (relief pockets for pin tails and bottom-side parts)</text>
<rect x="80" y="288" width="620" height="18" fill="#a8a8a8" stroke="#333" />
<text x="390" y="301" text-anchor="middle" font-size="11">Base plate / anvil</text>
<rect x="297" y="188" width="6" height="52" fill="#555" />
<rect x="347" y="188" width="6" height="52" fill="#555" />
<rect x="397" y="188" width="6" height="52" fill="#555" />
<rect x="447" y="188" width="6" height="52" fill="#555" />
<line x1="500" y1="188" x2="528" y2="188" stroke="#333" stroke-width="1" stroke-dasharray="3,2" />
<line x1="500" y1="204" x2="528" y2="204" stroke="#333" stroke-width="1" stroke-dasharray="3,2" />
<line x1="522" y1="189" x2="522" y2="203" stroke="#333" stroke-width="1.2" marker-start="url(#pa)" marker-end="url(#pa)" />
<text x="534" y="199" font-size="11">Remaining stroke</text>
<line x1="112" y1="284" x2="112" y2="224" stroke="#1f5fa8" stroke-width="2" marker-end="url(#pa)" />
<line x1="668" y1="284" x2="668" y2="224" stroke="#1f5fa8" stroke-width="2" marker-end="url(#pa)" />

<text x="390" y="332" text-anchor="middle" font-size="11" fill="#555">Red arrow: press force (down). Blue arrows: support reaction (up).</text>

<text x="390" y="348" text-anchor="middle" font-size="11" fill="#555">Dark bars: compliant pins entering plated holes; tails extend into the relief pocket.</text>

</svg>

#### FFC/FPC Insertion

- The cable has little stiffness, so it must be supported close to its tip during insertion. Use a thin stiffener, a soft finger gripper, or a vacuum pickup on the stiffened tail.
- Contact pad width and pitch set the lateral budget. For a 0.5 mm pitch with a contact pad roughly 0.3 mm wide, the error budget is a small fraction of the pitch. [Inference: exact limits depend on the connector's guide features.]
- **ZIF connectors:** open the actuator, insert to the stop, then close the actuator with a separate tool or a second robot motion. Verify insertion depth by vision or by a witness mark on the cable.
- **LIF/non-ZIF:** insertion force is nonzero and the cable can buckle, so use a guide channel.
- Keep the actuator from being forced. Hinged flip-lock actuators break at the hinge if over-rotated.

#### Board-to-Board and Card-Edge Mating

- **Float:** many board-to-board connectors specify a limited floating range (often fractions of a millimeter in X and Y) so that the two parts self-center. Use this float rather than fighting it with a stiff robot.
- **Parallelism:** angular tilt during mating loads one end of the connector first. Use a flat, self-leveling pusher, and press in the center of the connector footprint.
- **Card-edge:** the leading edge is chamfered, and the gold fingers wipe against contacts. Insert straight along the slot axis and avoid side loads that scratch the plating. For latched sockets, confirm that the latch closed, either by sensing or by position check.

---

### Sensing and Process Monitoring

#### Vision

- **Fiducial registration:** global fiducials give board position, rotation, and scaling. Local fiducials near the connector refine placement. Use at least three global fiducials for panels where scaling and rotation matter.
- **Up-looking camera:** images the connector pins after pickup to measure pickup offset, rotation, bent or missing pins, and pin coplanarity (with structured light or a second view).
- **Eye-in-hand camera:** measures hole pattern position relative to the gripper.
- **Pin-tip detection:** backlighting provides the cleanest silhouette. For reflective or glossy pins, use coaxial or dark-field lighting.
- **Calibration:** the camera-to-tool transform (hand-eye calibration) is a major source of placement error. Recalibrate after tool changes, crashes, or maintenance.

#### Force, Torque, and Displacement

- **Six-axis force/torque sensor** between robot flange and gripper: resolves axial force, lateral forces, and tilt torques that indicate misalignment.
- **Load cell and linear encoder** in a press: produce the force-displacement curve used for pass/fail windows.
- **Signature features:** contact (force step), entry (drop in lateral force), plateau, latch click (sharp force drop), bottoming-out (steep rise).
- **Acoustic or vibration sensing** can supplement force sensing for latch clicks. [Inference: usefulness depends on noise and connector type.]

#### Post-Insertion Verification

| Check | Method | Detects |
| --- | --- | --- |
| Seating height | Laser displacement or vision | Partially seated connector |
| Force-displacement window | Press controller | Loose or tight fit, bent pins |
| Continuity or functional test | Electrical test | Open contacts, shorts |
| Pull or retention test (sampled) | Force gauge | Weak retention |
| Visual orientation check | Camera | Reversed polarity, wrong connector |
| Board strain measurement (qualification) | Strain gauge per IPC/JEDEC-9704 | Excess board bending at sensitive components |

---

### Board Support and Strain

A board supported at two rails sags under its own weight. For a span $L$, thickness $t$, plate modulus $E' = E/(1-\nu^2)$, and areal load $q$ (weight per unit area), the beam-model midspan sag is:

$$\delta = \frac{5}{32}\,\frac{q\,L^{4}}{E'\,t^{3}}$$

The sag scales with $L^4$ and $1/t^3$ (for fixed areal load), so larger boards and thinner laminates deflect far more.

For a smooth bend of deflection $\delta$ over span $L$, the surface strain of a board of thickness $t$ is approximately:

$$\varepsilon \approx \frac{4\,t\,\delta}{L^{2}}$$

For a 1.6 mm board over a 250 mm span, 1 mm of deflection gives roughly 100 microstrain, and 3 mm gives roughly 300. Ceramic capacitors and BGA joints can be sensitive to strain levels of a few hundred microstrain, and the allowable value is component-specific, so confirm limits with the component supplier and measure with a strain gauge test (IPC/JEDEC-9704). [Inference: sensitivity thresholds depend on the component and its orientation to the bending axis.]

Support design:

- Place **support pins or a machined nest** directly beneath the insertion zone and under heavy connector bodies.
- Use **relief pockets** for bottom-side components, and keep support contacts on bare laminate or areas validated for contact.
- **Clamp near the insertion site** to prevent the board from lifting as the pins withdraw or the tool retracts.
- For press-fit, the support should react the full insertion force with minimal board deflection.

---

### Error Budget and Capture Window

Independent position errors combine by root-sum-square (RSS):

$$\sigma_{\text{total}} = \sqrt{\sigma_{\text{robot}}^{2} + \sigma_{\text{fixture}}^{2} + \sigma_{\text{PCB}}^{2} + \sigma_{\text{grip}}^{2} + \sigma_{\text{vision}}^{2}}$$

**Example (illustrative, 1σ values):**

| Contributor | Value (mm) |
| --- | --- |
| Robot repeatability | 0.015 |
| Fixture and board location | 0.030 |
| PCB hole position relative to fiducials | 0.050 |
| Connector pickup offset (after vision correction) | 0.040 |
| Vision measurement | 0.010 |
| **RSS total** | **~0.073** |

Here $\sqrt{0.015^2 + 0.030^2 + 0.050^2 + 0.040^2 + 0.010^2} \approx 0.073\ \text{mm}$, so a $3\sigma$ spread is about 0.22 mm. The total capture window (lead-in chamfer plus compliance float) should exceed this with margin. If it does not, increase compliance, improve the largest contributors (here the PCB hole position and pickup offset), or use active search.

---

### Control Strategies

#### Force-Guided Insertion Sequence

```mermaid
flowchart TD
    A["Move to approach pose above insertion site"] --> B["Descend until contact force threshold"]
    B --> C{"Pins or leads entered lead-in?"}
    C -- "No" --> D["Spiral or raster search under light preload"]
    D --> E{"Search radius exhausted?"}
    E -- "Yes" --> F["Abort, retract, flag alignment fault"]
    E -- "No" --> C
    C -- "Yes" --> G["Switch to compliant mode: low lateral stiffness"]
    G --> H["Advance along axis with force limit"]
    H --> I{"Force within window?"}
    I -- "No" --> J["Stop, retract, log fault"]
    I -- "Yes" --> K{"Target depth reached or latch detected?"}
    K -- "No" --> H
    K -- "Yes" --> L["Hold briefly, release, verify seating"]
```

#### Search Strategies

- **Spiral search:** an Archimedean spiral around the nominal position while holding a light axial preload, stopping when the part drops into the lead-in.
- **Raster or grid search:** useful when the uncertainty is directional.
- **Tilt-and-wiggle:** small angular oscillations that help pins find lead-ins.
- **Vision refinement first:** the best search is the one avoided, so use vision to shrink uncertainty before contact.

---

### Implementation Examples

#### Board Sag, Mass, and Strain Estimator (Python)

```python
RHO = 1850.0          # kg/m^3, representative bare FR-4 laminate density
E = 18.0e9            # Pa, representative in-plane modulus
NU = 0.14
G = 9.81
E_PLATE = E / (1.0 - NU**2)


def board_mass(width_m, length_m, t_m, extra_areal_mass=0.0):
    """Mass in kg. extra_areal_mass (kg/m^2) represents components and hardware."""
    return (RHO * t_m + extra_areal_mass) * width_m * length_m


def sag_between_rails(L, t, extra_areal_mass=0.0):
    """Midspan sag (m) of a board spanning two rails, cylindrical-bending beam model."""
    q = (RHO * t + extra_areal_mass) * G          # N/m^2
    return (5.0 / 32.0) * q * L**4 / (E_PLATE * t**3)


def surface_strain(delta_m, L, t):
    """Approximate surface strain for a smooth bend of deflection delta over span L."""
    return 4.0 * t * delta_m / L**2


if __name__ == "__main__":
    t = 1.6e-3
    print(f"mass (250 x 330 x 1.6 mm, bare): {board_mass(0.25, 0.33, t):.3f} kg")
    for L in (0.15, 0.25, 0.35):
        s0 = sag_between_rails(L, t)
        s1 = sag_between_rails(L, t, extra_areal_mass=4.0)
        print(f"L={L*1e3:5.0f} mm  bare: {s0*1e3:6.3f} mm  populated: {s1*1e3:6.3f} mm")
    for d in (1.0e-3, 3.0e-3):
        eps = surface_strain(d, 0.25, t)
        print(f"surface strain, 250 mm span, 1.6 mm board, {d*1e3:.1f} mm deflection: {eps*1e6:.1f} microstrain")
```

**Output**

```plaintext
mass (250 x 330 x 1.6 mm, bare): 0.244 kg
L=  150 mm  bare:  0.031 mm  populated:  0.072 mm
L=  250 mm  bare:  0.236 mm  populated:  0.554 mm
L=  350 mm  bare:  0.905 mm  populated:  2.129 mm
surface strain, 250 mm span, 1.6 mm board, 1.0 mm deflection: 102.4 microstrain
surface strain, 250 mm span, 1.6 mm board, 3.0 mm deflection: 307.2 microstrain
```

The "populated" case adds 4 kg/m² of component mass. Sag grows rapidly with span (about 16-fold when the span goes from 150 mm to 300 mm), so wide boards need center support during handling. The values depend on the assumed modulus and density, and real boards also have copper-pattern anisotropy, so verify with measurement or finite element analysis.

#### Press-Fit Force-Displacement Window Check (Python)

```python
import numpy as np


def check_press_fit(disp_mm, force_n, env_disp_mm, env_lo_n, env_hi_n,
                    seat_disp_mm, seat_tol_mm=0.1):
    """Compare a force-displacement curve with a pass/fail envelope."""
    disp = np.asarray(disp_mm, dtype=float)
    force = np.asarray(force_n, dtype=float)
    lo = np.interp(disp, env_disp_mm, env_lo_n)
    hi = np.interp(disp, env_disp_mm, env_hi_n)

    low_idx = np.where(force < lo)[0]
    high_idx = np.where(force > hi)[0]
    bad = np.union1d(low_idx, high_idx)
    seated = abs(disp[-1] - seat_disp_mm) <= seat_tol_mm

    if high_idx.size:
        verdict = "FAIL-HIGH"
    elif low_idx.size:
        verdict = "FAIL-LOW"
    elif not seated:
        verdict = "FAIL-SEAT"
    else:
        verdict = "PASS"

    return {
        "verdict": verdict,
        "peak_n": float(force.max()),
        "n_low": int(low_idx.size),
        "n_high": int(high_idx.size),
        "first": f"{disp[bad[0]]:.1f} mm" if bad.size else "none",
    }


if __name__ == "__main__":
    disp = [0.0, 1.0, 2.0, 3.0, 4.0, 4.5]
    env_d = [0.0, 1.0, 4.5]
    env_lo = [0.0, 20.0, 40.0]
    env_hi = [50.0, 100.0, 200.0]

    cases = {
        "nominal":     [0, 45, 70, 75, 80, 150],
        "loose fit":   [0, 12, 18, 22, 25, 60],
        "buckled pin": [0, 60, 130, 190, 220, 230],
    }
    for name, f in cases.items():
        r = check_press_fit(disp, f, env_d, env_lo, env_hi, seat_disp_mm=4.5)
        print(f"{name:<22}{r['verdict']:<11}peak={r['peak_n']:6.1f} N  "
              f"low={r['n_low']}  high={r['n_high']}  first={r['first']}")
```

**Output**

```plaintext
nominal               PASS       peak= 150.0 N  low=0  high=0  first=none
loose fit             FAIL-LOW   peak=  60.0 N  low=4  high=0  first=1.0 mm
buckled pin           FAIL-HIGH  peak= 230.0 N  low=0  high=4  first=2.0 mm
```

The envelope and forces are illustrative and not from a real connector. A production envelope is built from the connector manufacturer's data and a process qualification with measured retention force, and it uses far more than six samples per stroke.

#### Force-Guided Insertion with Spiral Search (Python Interface Sketch)

This sketch assumes a robot object that exposes motion and force-sensing methods. The method names are placeholders, and the Z axis is positive upward.

```python
import math
from dataclasses import dataclass


@dataclass
class InsertParams:
    contact_force_n: float = 2.0       # contact detection threshold
    search_force_n: float = 3.0        # light preload while searching
    search_pitch_mm: float = 0.10
    search_radius_mm: float = 0.60
    entry_drop_mm: float = 0.30        # downward drop that indicates the part entered the lead-in
    insert_speed_mm_s: float = 2.0
    max_force_n: float = 60.0
    max_lateral_force_n: float = 8.0
    target_depth_mm: float = 5.0
    depth_tol_mm: float = 0.15


def spiral_offsets(pitch_mm, radius_mm, arc_mm=0.05):
    """Archimedean spiral offsets (dx, dy) in mm around the nominal point."""
    theta = 0.0
    while True:
        r = pitch_mm * theta / (2.0 * math.pi)
        if r > radius_mm:
            return
        yield r * math.cos(theta), r * math.sin(theta)
        theta += arc_mm / max(r, pitch_mm)


def insert_connector(robot, nominal_xy, p: InsertParams):
    x0, y0 = nominal_xy

    # 1. Approach until the pin tips touch the board or lead-in.
    robot.move_z_until_force(speed_mm_s=5.0, fz_limit_n=p.contact_force_n)
    z_touch = robot.z_mm()

    # 2. Spiral search under light axial preload.
    entered = False
    for dx, dy in spiral_offsets(p.search_pitch_mm, p.search_radius_mm):
        robot.move_xy(x0 + dx, y0 + dy)
        robot.hold_axial_force(p.search_force_n)
        if (z_touch - robot.z_mm()) >= p.entry_drop_mm:
            entered = True
            break
    if not entered:
        robot.retract()
        return "SEARCH_FAIL"

    # 3. Compliant, force-limited insertion: soft lateral axes, controlled axial advance.
    robot.set_lateral_stiffness_low()
    while True:
        depth = z_touch - robot.z_mm()
        fx, fy, fz = robot.force_n()
        if abs(fz) > p.max_force_n or max(abs(fx), abs(fy)) > p.max_lateral_force_n:
            robot.retract()
            return "FORCE_FAULT"
        if depth >= p.target_depth_mm - p.depth_tol_mm:
            break
        robot.advance_z(speed_mm_s=p.insert_speed_mm_s)

    robot.stop()
    return "SEATED" if robot.verify_seating() else "SEAT_FAIL"
```

In a real cell, add settle delays, safe retract paths, watchdog timeouts, latch detection, a per-recipe parameter set, and logging of the full force-displacement trace for each insertion.

---

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Typical countermeasures |
| --- | --- | --- |
| Bent connector pins | Pin-to-hole misalignment, pickup offset, pin damage in feeder | Up-looking pin inspection, larger lead-in, search under low force |
| Connector will not seat (high force) | Undersized holes, bent pin, misalignment, debris | Force window abort, hole and pin inspection, alignment recalibration |
| Connector loose or low retention | Oversized hole, worn tooling, wrong connector variant | Force-displacement lower bound, hole diameter audit, retention sampling |
| Cracked ceramic capacitors or damaged BGA joints near connector | Board bending during insertion | Support nest at insertion zone, strain-gauge qualification, lower insertion speed |
| Lifted pads or cracked plated-hole barrels | Excess pull or press force, board delamination | Force limits, support under the site, check hole plating quality |
| Connector tilted or one end seated | Off-center pusher, uneven support, parallelism error | Center the pusher, self-leveling tool, parallel nest |
| FFC cable folds or misses | Cable lacks stiffness, grip location too far from tip | Stiffener, support within a few mm of tip, guide channel |
| ZIF actuator breaks | Over-rotation or off-axis load on actuator | Dedicated actuator tool, force and travel limits |
| Board slips in gripper | Low pad friction, contamination, acceleration too high | Clean or replace pads, jerk-limited trajectories, edge stops |
| ESD events or latent damage | Tribocharging at release, ungrounded tooling | Dissipative, grounded end-effector, ionizers, slow release |
| Marks or contamination on pads | Handling in contact regions, silicone transfer | Restrict contact to keep-out zones, change pad material |
| Intermittent insertion failures after maintenance | Calibration drift, tool offset changed | Recalibrate hand-eye and tool center point, verify with a gauge board |

---

### Standards and References

- **IPC-6012:** qualification and performance of rigid printed boards (includes bow and twist guidance)
- **IPC-A-610 and J-STD-001:** acceptability of electronic assemblies and soldering requirements
- **IPC/JEDEC-9704:** printed circuit assembly strain gage test guideline
- **IEC 60352-5:** solderless connections, press-in connections
- **EIA-364 series:** electrical connector test procedures, including mating and unmating force (EIA-364-13)
- **ANSI/ESD S20.20 and IEC 61340-5-1:** electrostatic discharge control programs
- **IPC-HERMES-9852, IPC-SMEMA-9851, IPC-CFX-2591:** machine-to-machine and data exchange standards for assembly lines
- **ISO 10218 and ISO/TS 15066:** industrial and collaborative robot safety (for cells with human interaction)

Confirm current revisions and applicable classes with your customer and quality system.

---

### Selection Guide and Design Checklist

| Requirement | Suggested approach |
| --- | --- |
| Heavy, high-force press-fit connectors | Servo press, load cell and displacement sensor, rigid nest under the insertion zone |
| Fine-pitch board-to-board mating | Vision-guided approach, XY float or admittance control, low insertion speed |
| FFC/FPC insertion | Soft or vacuum cable pickup near the tip, guide channel, separate actuator-closing step |
| Through-hole connectors with variable pin position | Up-looking pin inspection, lead-in guide, SCARA or force-compliant arm |
| Large or thin boards | Edge handling with center support, minimal span, low acceleration |
| Mixed-technology boards with bottom-side components | Pallets or nests with relief pockets, edge-only grippers |
| High-mix, frequent changeover | Tool changer, recipe-driven parameters, vision-based calibration routines |

**Design checklist:**

1. Identify validated grip and support regions on the board (edge keep-out, bare laminate, tooling holes).
2. Compute sag and bending strain for the board span and load, and confirm with a strain-gauge test.
3. Define the insertion force budget from the connector datasheet, and size the press, support nest, and force sensor with margin.
4. Build the position error budget (robot, fixture, PCB, pickup, vision) and verify it fits the capture window.
5. Choose compliance (passive float, RCC, SCARA, or admittance control) to match the connector's lead-in and float.
6. Provide pin inspection, orientation checks, and polarity verification before insertion.
7. Monitor force-displacement for every insertion, with defined windows and data logging.
8. Make the end-effector ESD-safe, grounded, and contamination-controlled.
9. Plan for tool wear, recalibration, and requalification after maintenance.

**Conclusion**

PCB handling and connector insertion is a **registration, compliance, and support** problem. The board must be held and supported so it does not bend or slip. The connector must be registered to the board closely enough that lead-ins and compliance can absorb the remaining error. Every insertion should leave a measurable record, ideally a force-displacement trace and a seating check. Strain at nearby components, not board breakage, is usually the true limit on insertion force, so support design and strain qualification matter as much as the robot. Match the architecture to the connector: presses with rigid support for press-fit, compliant vision-guided insertion for fine-pitch mating, and careful cable handling for FFC/FPC.

**Related Topics**

- Press-fit process qualification and hole specification
- Remote center compliance device design
- Admittance and hybrid force/position control for assembly
- Hand-eye calibration and visual servoing for insertion
- Flexible cable and wire harness handling end-effectors
- Odd-form component insertion machines and lead clinching
- Board strain measurement and IPC/JEDEC-9704 test practice
- ESD-safe gripper materials and ionization
- Pallet, carrier, and nest design for populated boards
- Depaneling stress and handling of singulated boards
- SCARA and cobot selection for electronics assembly
- Machine-to-machine communication (IPC-HERMES-9852, IPC-CFX-2591)