## Sample Tube and Vial Handling


### Scope and Definitions

Sample tube and vial handling covers the end-effectors, fixtures, motion strategies, sensing, and software used to grip, transport, orient, identify, open, close, and place cylindrical sample containers. Typical containers are blood collection tubes, conical centrifuge tubes, microcentrifuge tubes, cryovials, autosampler vials, headspace vials, and scintillation vials. Typical sites are clinical pre-analytical lines, liquid-handling workstations, biobank stores, chromatography autosamplers, and pharmaceutical synthesis and dispensing cells.

The core problem is to apply enough holding force to prevent slip under acceleration, but not so much that thin-walled polymer or glass deforms, cracks, or ejects its contents. This must work across tube types, fill levels, wet or frosted surfaces, and label variation, while avoiding cross-contamination and preserving sample integrity.

**Key Points**

- Containers are lightweight (about 1 g to 100 g) but fragile, liquid-filled, and frequently labeled, so grip height and pad geometry are constrained by labels, caps, and rack pitch.
- Grip force is set by a friction budget bounded above by a crush or deformation limit that must be validated empirically for each tube type.
- Liquid slosh limits allowable acceleration and motion profiles; input shaping or jerk-limited profiles reduce spillage, foaming, and splash.
- Closure handling (screw, snap, stopper, crimp, pierceable) is a separate subsystem from pick-and-place and needs its own torque, force, and containment design.
- Identification (barcode, vision, geometry) and verification (grip width, force, presence) are part of the handling cycle, not afterthoughts.

### Labware Taxonomy and Geometry

Dimensions are nominal and vary by manufacturer, lot, and tooling; verify against supplier drawings and measured samples before fixing finger geometry.

| Container Class | Nominal OD × Length (mm) | Typical Closure | Handling Notes |
| --- | --- | --- | --- |
| Blood collection tubes | 13×75, 13×100, 16×100 | Rubber stopper, shielded plastic cap | Side-applied barcode labels; stopper may be wet or contaminated; vacuum tubes can aerosolize on opening |
| Conical centrifuge tube, 15 mL | ~17 × ~120 | Screw cap | Conical bottom; usually carried in racks or carriers with tapered seats |
| Conical centrifuge tube, 50 mL | ~30 × ~115 | Screw cap | Heaviest common tube (about 60 to 70 g full); slosh-prone |
| Microcentrifuge tube, 1.5 / 2.0 mL | ~10.8 × ~39–41 | Snap, flip-top | Flip lid interferes with finger access; small mass but easily crushed |
| PCR tube, 0.2 mL (singles, strips) | ~6.5 × ~20–23 | Flat or domed cap, cap strips | Thin wall; usually handled in strips or plates rather than singly |
| Cryovial, 1–5 mL | ~12.5 × ~40–95 (volume dependent) | Internal or external thread | Brittle at cryogenic temperature; frost on surfaces reduces friction |
| 2D-barcoded storage tube, 0.5–1.4 mL | ~8–9 OD | Screw, push-in | 96-format rack at 9 mm pitch; code read through the rack bottom |
| Chromatography autosampler vial, 1.5–2 mL | 12 × 32 | Screw (e.g., 8–425), snap or crimp (11 mm) | Glass; low mass; septa pierced by injector |
| Headspace vial, 10 / 20 mL | 22.5 × 46 / 22.5 × 75.5 | 20 mm crimp | Requires crimper or decrimper tooling; internal pressure possible |
| Scintillation vial, 20 mL | ~28 × ~61 | Screw cap | Larger diameter; common in radiochemistry |

**Rack and Footprint Standards**

ANSI/SLAS 1-2004 defines the microplate footprint of 127.76 mm × 85.48 mm. Many tube racks use this footprint with 8×12 (9 mm pitch) or 16×24 (4.5 mm pitch) positions so they interface with standard decks, stackers, and plate hotels. Larger tubes use racks with custom footprints or are carried individually in pucks or carriers. Pitch constrains the gap available for fingers: the finger thickness plus clearance must fit within $p - d_{tube}$, where $p$ is the center-to-center pitch and $d_{tube}$ the tube outer diameter.

### Handling Task Taxonomy

1. **Pick and place:** rack to rack, rack to carrier, carrier to instrument, or input to output.
2. **Re-racking and sorting:** consolidating or sorting by test, priority, destination, or destination temperature.
3. **Identification:** barcode (1D on the side, 2D on the bottom), RFID on racks or pucks, vision-based type and cap-color classification.
4. **Closure handling:** decapping, recapping, stopper removal, crimping and decrimping, foil piercing.
5. **Centrifuge loading and unloading:** balanced placement into buckets or swing rotors.
6. **Liquid transfer support:** presenting open tubes for aspiration; level and clot detection assistance.
7. **Mixing:** inversion, vortexing, roller mixing handled by gripper or dedicated device.
8. **Cold-chain operations:** picking from -20 °C, -80 °C, or vapor-phase liquid-nitrogen storage.
9. **Weighing and dispensing:** tared vial handling for gravimetric powder or liquid dosing.

### Gripper Architectures

| Architecture | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Parallel two-finger | Linear guideways, pneumatic or electric actuation | Simple, strong, well supported; easy to fit V-grooves or soft pads | Needs side clearance; centering depends on symmetric drive |
| Self-centering multi-finger (3-finger concentric) | Three radially driven fingers | Good axial centering on round tubes | Needs wide access around the tube; poor in dense racks |
| Angular / pivoting jaw | Rotary jaw pivots | Compact; fast | Contact point shifts with diameter; less repeatable centering |
| Compliant fin-ray or soft finger | Elastomeric or 3D-printed compliant structure | Adapts to diameter variation; gentle | Lower force capacity; hysteresis; wear |
| Tube-top / lip gripper | Fingers grip the cap or upper rim | Works in dense, narrow-pitch racks | Cap-condition dependent; risk of cap loosening |
| Pin-lift picker | Pins push tube up from below through the rack, then a gripper or fingers capture it | Works at 9 mm and 4.5 mm pitch; common in high-density storage [Inference: specific mechanisms vary by vendor] | Requires open-bottom racks and a lower-access station |
| Vacuum cup on cap | Suction on flat cap tops | No lateral clearance needed | Only for flat, clean, sealed caps; leak or contamination sensitive |
| Multi-channel gripper head | 4 to 8 grippers on a pitch-matched gantry | High throughput for row-wise operations | Pitch mismatch with non-standard tubes; complexity |

**Actuation Choices**

- **Pneumatic:** fast, inexpensive, force set by regulator; poor position feedback unless sensors are added; force is not easily programmable per tube type.
- **Electric servo or stepper:** programmable force and width with encoder feedback, which enables tube-type identification by measured width and slip detection; usually costlier and heavier.
- **Hybrid (electric with force sensing):** force-controlled closing with finger-position readout; favored for mixed-labware systems.

### Finger and Pad Design

The illustration shows a parallel gripper holding a tube below its cap, with elastomer pads on rigid fingers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 360" width="620" height="360" role="img">
<title>Parallel Gripper Holding Sample Tube (svg_diagram)</title>
<rect width="620" height="360" fill="#ffffff" />
<text x="310" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Parallel Gripper Holding Sample Tube (svg_diagram)</text>
<rect x="120" y="35" width="280" height="40" fill="#b0bec5" stroke="#455a64" />
<text x="260" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Gripper body / guideways</text>
<rect x="140" y="75" width="60" height="125" fill="#cfd8dc" stroke="#455a64" />
<rect x="320" y="75" width="60" height="125" fill="#cfd8dc" stroke="#455a64" />
<rect x="200" y="140" width="15" height="45" fill="#78909c" stroke="#37474f" />
<rect x="305" y="140" width="15" height="45" fill="#78909c" stroke="#37474f" />
<rect x="213" y="100" width="94" height="32" rx="4" fill="#ef9a9a" stroke="#b71c1c" />
<path d="M215 132 L305 132 L305 285 Q305 315 260 315 Q215 315 215 285 Z" fill="#e3f2fd" stroke="#1565c0" />
<path d="M217 235 L303 235 L303 285 Q303 313 260 313 Q217 313 217 285 Z" fill="#90caf9" />
<line x1="165" y1="162" x2="198" y2="162" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="355" y1="162" x2="322" y2="162" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<text x="172" y="155" font-family="sans-serif" font-size="12" fill="#c0392b">Fn</text>
<text x="330" y="155" font-family="sans-serif" font-size="12" fill="#c0392b">Fn</text>
<line x1="207" y1="183" x2="207" y2="145" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrGreen)" />
<line x1="313" y1="183" x2="313" y2="145" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrGreen)" />
<line x1="260" y1="322" x2="260" y2="346" stroke="#222222" stroke-width="2" marker-end="url(#arrBlack)" />
<text x="272" y="340" font-family="sans-serif" font-size="12" fill="#222222">m(g + a)</text>
<text x="8" y="118" font-family="sans-serif" font-size="12" fill="#222222">Finger (PEEK/Al)</text>
<line x1="112" y1="114" x2="142" y2="114" stroke="#222222" />
<text x="125" y="262" font-family="sans-serif" font-size="12" fill="#222222">Liquid</text>
<line x1="170" y1="258" x2="240" y2="258" stroke="#222222" />
<text x="400" y="118" font-family="sans-serif" font-size="12" fill="#222222">Cap (screw or snap)</text>
<line x1="308" y1="116" x2="395" y2="114" stroke="#222222" />
<text x="400" y="182" font-family="sans-serif" font-size="12" fill="#222222">Elastomer pad</text>
<line x1="320" y1="178" x2="395" y2="178" stroke="#222222" />
<text x="400" y="250" font-family="sans-serif" font-size="12" fill="#222222">Tube body (PP / PET / glass)</text>
<line x1="305" y1="250" x2="395" y2="246" stroke="#222222" />
<line x1="10" y1="288" x2="40" y2="288" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<text x="48" y="292" font-family="sans-serif" font-size="12" fill="#222222">Fn: normal grip force per pad</text>
<line x1="10" y1="308" x2="40" y2="308" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrGreen)" />
<text x="48" y="312" font-family="sans-serif" font-size="12" fill="#222222">Ff = μFn: friction per pad</text>
<line x1="10" y1="328" x2="40" y2="328" stroke="#222222" stroke-width="2" marker-end="url(#arrBlack)" />
<text x="48" y="332" font-family="sans-serif" font-size="12" fill="#222222">Inertial plus gravity load</text>
</svg>

**Finger Material Selection**

| Material | Use | Considerations |
| --- | --- | --- |
| Aluminum (anodized) | Finger structure | Light, stiff; needs a compliant pad at the contact |
| PEEK, POM (acetal) | Finger structure or pad | Chemically resistant; low particulate; moderate friction |
| 316L stainless steel | Autoclavable or washable fingers | Heavy; hard contact surface marks soft tubes |
| Silicone, TPE, polyurethane pads | Contact surface | High friction on dry polypropylene; wear and tackiness vary; check for extractables and particulate |
| PTFE or low-friction coatings | Anti-stick for sticky samples | Friction drops; compensate with higher force or geometry |

Friction coefficients depend strongly on tube material, moisture, frost, and pad durometer; measure them for the specific pad and tube pair [Inference: values around 0.4 to 0.8 are typical for dry elastomer on polypropylene, but this must be measured].

**Geometry Guidelines**

- **Contact height:** grip on the cylindrical body, below the cap and above or clear of the barcode label. Do not clamp across a label edge, because the edge creates a stress concentration and unpredictable friction.
- **V-groove or concave pads:** a V-groove of half-angle $\alpha$ amplifies friction by about $1/\sin\alpha$ for a given jaw force and self-centers the tube. A larger included angle gives less amplification but better tolerance to diameter variation.
- **Finger thickness:** must clear adjacent tubes: $t_{finger} + 2c < p - d_{tube}$, where $c$ is the approach clearance. If this fails in dense racks, use top-grip fingers or pin-lift pickers.
- **Chamfers and lead-ins:** include on finger tips and rack holes so that position error does not cause tube collision.
- **Finger length:** minimize overhang to avoid deflection and vibration; long thin fingers for deep racks need stiffness checks.
- **Wipe-clean surfaces:** avoid blind holes and crevices where sample can pool.

### Grip Mechanics and Force Calculations

**Friction Grip Condition**

For a two-pad friction grip, the required normal force per pad is

$$F_n \ge \frac{SF \cdot m\,(g + a)}{n\,\mu}$$

where $SF$ is the safety factor (typically 2 or greater for liquid-filled tubes), $m$ is the total mass, $g$ is gravitational acceleration, $a$ is the peak acceleration in the vertical direction (for horizontal acceleration, use the vector magnitude), $n$ is the number of friction contacts (2 for two pads), and $\mu$ is the friction coefficient.

For a V-groove contact with half-angle $\alpha$, the available friction per jaw force $F$ is approximately

$$F_f \approx \frac{\mu F}{\sin\alpha}$$

**Worked Example (illustrative values)**

A 50 mL conical tube filled to 50 mL has $m \approx 0.064$ kg; take $a = 5$ m/s², $\mu = 0.6$, $SF = 2$, $n = 2$:

$$F_n = \frac{2 \times 0.064 \times (9.81 + 5)}{2 \times 0.6} \approx 1.58\ \text{N}$$

The result must be checked against the tube's crush or deformation limit. Thin-walled tubes can deform at forces not far above this value, so confirm experimentally. If the required force exceeds the safe limit, increase $\mu$ (pad material), add a V-groove, reduce $a$, or change the grip location.

**Dynamic and Impulse Loads**

- Acceleration at start and stop dominates; add the load from sudden stops (collisions, E-stop). Gripper finger spring-back or soft pads add compliance that reduces peak force.
- **Rotational loads:** during decapping, torque is reacted through friction at the grip, so the grip must resist $T_{cap}$ as well as weight. Required friction torque with a pad radius $r_g$ (tube radius at contact) is approximately $T \le n\,\mu\,F_n\,r_g$ [Inference: assumes line or small-area contact at the tube surface].
- **Force control:** electric grippers should close in position mode until contact, then switch to force mode; avoid velocity-driven impact on glass.

### Motion Planning for Liquid-Filled Containers

Liquid slosh produces spillage, foaming, aerosols, hemolysis (in whole blood), and unwanted contact with the cap. Handling trajectories should be designed around slosh dynamics.

**First Slosh Mode (cylindrical approximation)**

$$\omega_1^2 = \frac{g\,\xi_{11}}{R}\tanh\!\left(\xi_{11}\frac{h}{R}\right), \quad \xi_{11}\approx 1.841$$

where $R$ is the inner radius, $h$ is the fill height, and $f_1 = \omega_1/2\pi$. For $R = 13.5$ mm and $h = 30$ mm, $f_1 \approx 5.8$ Hz [Inference: conical sections, surface tension, and meniscus effects shift the real value].

**Zero-Vibration (ZV) Input Shaper**

A ZV shaper splits a motion command into two impulses to cancel residual slosh:

$$A_1 = \frac{1}{1+K},\quad A_2 = \frac{K}{1+K},\quad K = \exp\!\left(\frac{-\zeta\pi}{\sqrt{1-\zeta^2}}\right),\quad \Delta t = \frac{\pi}{\omega_d},\quad \omega_d = \omega_1\sqrt{1-\zeta^2}$$

For $\zeta = 0.02$ and $f_1 = 5.82$ Hz: $\Delta t \approx 85.9$ ms, $A_1 \approx 0.516$, $A_2 \approx 0.484$. Damping ratio varies with fluid, fill, and tube wall; measure it by video or an accelerometer on the gripper.

**Practical Rules**

- Use jerk-limited (S-curve) profiles; limit peak acceleration and jerk for open or partially filled tubes.
- Keep tubes upright; avoid tilting except during intentional mixing or draining.
- Reduce speed at the final approach and release; avoid hard stops that rebound the grip.
- Avoid motion frequency content near the slosh frequency of common fill levels.
- Closed tubes tolerate higher acceleration than open ones; use profile sets keyed to the tube's open or closed status.

### Tube Identification, Orientation, and Presentation

**Identification Methods**

| Method | Detail | Notes |
| --- | --- | --- |
| 1D barcode (e.g., Code 128, Code 39, Codabar, ITF) | Side label; tube must be rotated to expose it | Spin the tube with rollers or the gripper's rotary axis while scanning; curved-surface distortion limits narrow bars |
| 2D barcode (Data Matrix) | On tube bottom or cap top | Read through the rack bottom with a flatbed or camera scanner; bulk scan of 96 positions in one pass |
| RFID | Rack, puck, or tube cap | Needs reader proximity and metal-free surroundings; reduces misidentification at rack level |
| Vision | Cap color, tube height, label presence, liquid level | Needs controlled lighting; classification models need validation data per tube library |
| Geometry sensing | Gripper stroke (diameter), Z-touch (height), light curtain | Fast and robust for tube-type check; cannot distinguish same-geometry tubes |

CLSI AUTO02 covers barcodes for specimen container identification in laboratory automation (check the current revision and applicability) [Unverified: revision status].

**Orientation**

- Rotate to align barcodes using the gripper's rotary axis or a roller-based spinner station, plus a reader at a fixed angle.
- Use vision for flip-cap orientation when opening is required.
- Use puck carriers (a seat with a known orientation and datum height) to decouple the gripper from tube-length variation.

**Presentation**

Tube height varies even within a type, so the Z pick height should be computed from rim or cap-top height, not from the rack surface, when different tube lengths share a rack. For mixed racks, query a labware database (see the software example) and measure the actual top by a touch probe or camera when accuracy matters.

### Closure Handling

| Closure | Method | Key Parameters |
| --- | --- | --- |
| Screw cap (internal or external thread) | Hold tube (rack clamp or body gripper), rotate cap with a cap gripper, lift in sync with thread lead | Breakaway torque, running torque, seating torque, axial force, turn count |
| Snap cap / flip-top | Lift tab with a hook or wedge; push to close | Peak lift force; tab geometry variation; risk of splash on release |
| Rubber stopper (vacuum tubes) | Twist-and-pull or pull with axial gripper; some designs use shielded caps | Pull force; internal pressure; aerosol containment |
| Cap strips and cap mats (96-format) | Press or pull strip with multi-finger or plate gripper | Alignment across 8 or 12 caps; wet-seal force |
| Crimp cap (aluminum with septum) | Dedicated crimper or decrimper | Crimp force and height; headspace pressure safety; sharp edges |
| Pierceable septum / foil | Piercing needle or probe | Needle coring; contamination of septum; wear |
| Heat seal foil | Heat sealer at a separate station | Temperature, dwell, pressure; not a gripper task |

**Screw Cap Kinematics**

For a thread of lead $p$ (axial advance per revolution), the cap must be lifted at

$$v_z = \frac{p\,\omega}{2\pi}$$

while it is rotated at angular speed $\omega$. Fixed-Z unscrewing without compliance loads the thread flanks, can strip the cap, and generates particles. The number of turns to disengage is $N = L_e / p$, where $L_e$ is the thread engagement length. Typical lead values are a few millimeters per turn [Inference: depends on cap standard and vendor; verify by measurement].

**Decapping Sequence**

1. Verify tube presence, type, and cap type (width check, vision).
2. Clamp the tube body (anti-rotation) with sufficient friction torque, or seat it in a keyed carrier.
3. Close the cap gripper on the cap (high friction, knurled or elastomer pads).
4. Rotate in the unscrewing direction while commanding $v_z$ per the equation above, with a light axial compliance to avoid binding.
5. Monitor torque versus angle. A breakaway peak followed by a lower running torque is normal; an unusually high or missing peak, or too few turns, flags a fault.
6. Lift the cap clear, present the open tube for the downstream operation, and place the cap in a holding fixture or retain it in the gripper, so that it is returned to the correct tube.
7. For recapping, reverse the sequence with a torque limit and a turn-count check. Add a slight axial preload and a lead-in rotation (counter-rotate until thread start clicks, then tighten) to avoid cross-threading [Inference: common practice; implementation varies by device].

**Torque-Angle Signature Checks**

| Observation | Possible Cause |
| --- | --- |
| Breakaway torque above limit | Overtightened cap; sticky residue; wrong cap type |
| No breakaway peak, immediate low torque | Cap already loose or missing; gripper slip |
| Running torque spikes mid-turn | Cross-thread, contamination, debris |
| Turns fewer than expected | Wrong cap type or partial slip |
| Seating torque not reached on recap | Cap not engaged or stripped |

Cap torque values vary widely by closure design and vendor, and no single value is applicable across tube types; establish limits from measured distributions for each cap type.

### Rack, Carrier, and Deck Interfaces

**Datum Strategy**

- Define a single datum (rack corner or a locating pin pair) and compute well positions from nominal pitch, with per-rack calibration offsets.
- Puck-based lines place each tube in a single-tube carrier with a repeatable seat, so the robot picks from a known pose.
- Use kinematic location (V-groove plus flat, or three-point seat) for repeatable rack placement.

**Tolerance Budget**

Contributions to positioning error include robot repeatability, deck-to-rack datum error, rack hole clearance, tube tilt in the hole, tube tolerance, and gripper finger centering error. The worst-case stack is $\delta_{wc} = \sum |\delta_i|$ and the statistical (RSS) stack is

$$\delta_{rss} = \sqrt{\sum \delta_i^2}$$

Design chamfer capture ranges and finger clearance for $\delta_{wc}$ on critical (collision-prone) interfaces, and use RSS only where failure consequences are low and the contributors are independent.

**Rack Seating Detection**

Detect an unseated tube before the gripper approaches (height scan by light curtain, camera, or probe) because a protruding tube is a collision hazard in dense racks.

### Centrifuge Loading and Balancing

Relative centrifugal force is

$$\text{RCF} = 1.118\times10^{-5}\, r\, N^2$$

with $r$ in cm and $N$ in rpm. An unbalanced rotor produces a rotating force

$$F = \Delta m\, r\, \omega^2$$

so the mass difference $\Delta m$ between opposing positions must stay within the manufacturer's limit (often specified in grams per bucket pair; check the rotor manual).

**Automation Requirements**

- Weigh tubes (or estimate mass from fill level and tube type) and pair them across the rotor, or add balance tubes.
- Place by position map; confirm bucket and adapter match the tube type.
- Verify the cap is closed and the tube is seated in the bucket before closing the lid.
- Handle bucket-adapter positions with a gripper design that clears the rotor cavity.
- After the run, unload gently; sedimented samples (blood separator gel, pelleted cells) are disturbed by acceleration spikes, so use reduced-acceleration profiles for post-spin transport.

### Cryogenic and Temperature-Sensitive Handling

**Challenges**

- Polymers and elastomers stiffen and may embrittle at low temperature; pad friction and compliance change.
- Frost and ice on tubes reduce friction and may bind to the pad.
- Exposure outside the cold zone causes sample warming that can compromise integrity. Minimize out-of-cold time per pick.
- Thermal contraction alters tube and rack fit; fixtures may need cold-specific tolerance.
- Frozen samples in cryovials can crack when thermally shocked or if internal liquid expands.

**Lumped Thermal Model (rough estimate)**

For a small object with low Biot number ($Bi = hL/k \ll 0.1$), the sample temperature follows

$$T(t) = T_\infty + (T_0 - T_\infty)\,e^{-t/\tau}, \qquad \tau = \frac{\rho V c_p}{h A}$$

For a 1.8 mL aqueous cryovial in still air with $h \approx 10$ W/(m²·K), $A \approx 1.7\times10^{-3}$ m², $\rho \approx 1000$ kg/m³, and $c_p \approx 1700$ J/(kg·K), $\tau \approx 180$ s, and the sample would rise about 20 K from -80 °C in roughly 40 s at 22 °C ambient [Inference: ignores the tube wall, rack thermal mass, radiation, and forced convection; validate with thermocouples].

**Design Practices**

- Pick tubes individually and return the rack to the cold zone, rather than removing whole racks.
- Use cold-rated, low-outgassing lubricants and cables; heated or dry-gas-purged enclosures reduce frost.
- Use electric grippers with force control, since pneumatic performance changes with cold and moisture.
- Log time-out-of-cold per tube in the sample record.

### Sensing, Verification, and Error Recovery

**Grip Verification**

Closed finger position and force give a direct measurement of what is held:

| Reading | Interpretation |
| --- | --- |
| Width near the open limit | No tube (missed pick) |
| Width within tolerance of nominal OD | Correct tube |
| Width greater than nominal OD | Wrong tube type or tube tilted in the grip |
| Width less than nominal OD | Crushed tube, deformed tube, or smaller tube type |
| Force or width changes during lift | Slip |

Additional sensing options: through-beam or reflective sensors at the fingers, capacitive sensing for liquid level or tube presence, inline weighing, gripper-mounted cameras, and torque-angle monitoring during closure operations.

**Grip State Machine**

```mermaid
stateDiagram-v2
    [*] --> Approach
    Approach --> Close : at pick pose
    Close --> Measure : force reached
    Measure --> Lift : width within tolerance
    Measure --> Retry : width out of tolerance
    Retry --> Approach : attempts remaining
    Retry --> Fault : attempts exhausted
    Lift --> Verify : lifted by Z
    Verify --> Transport : width and force stable
    Verify --> Fault : slip detected
    Transport --> [*]
```

**Recovery Rules**

- A failed pick should retry with a small positional offset only if the failure mode is consistent with misalignment; otherwise escalate.
- Never retry blindly after a suspected crush or spill; flag the tube and the location for operator review.
- Record every fault with tube ID, rack position, measured width, force, and torque trace for later analysis.

### System Architectures

**Representative Pre-Analytical Workflow**

```mermaid
flowchart LR
    A[Input Rack Intake] --> B[Barcode and Presence Scan]
    B --> C{Tube Type Match}
    C -- Yes --> D[Centrifuge Load and Balance]
    C -- No --> X[Reject Lane]
    D --> E[Decap]
    E --> F[Aliquot or Analyze]
    F --> G[Recap or Seal]
    G --> H[Sort and Archive]
```

**Platform Types**

- **Track-based total laboratory automation:** single-tube pucks on conveyors, with pick-and-place modules (gantry, SCARA, or six-axis) at sorters, centrifuge interfaces, decappers, and archives.
- **Liquid-handling workstation with a gripper arm:** the gripper moves tubes and plates around the deck; tube grippers are often finger sets sized per labware type.
- **Cobot cell:** a collaborative arm with a small parallel gripper tending instruments and racks. Fitting finger tips per tube type and adding vision or force sensing for verification is common. Collaborative operation still requires a risk assessment of the whole cell (tool, payload, sharp or breakable items).
- **Biobank store:** automated freezer with a tube picker and rack handler; pick cycle optimized for time-out-of-cold.
- **Chromatography and synthesis cells:** vial grippers move 2 mL to 20 mL vials among trays, injectors, balances, heating blocks, and capping stations.

### Contamination Control, Biosafety, and Cleaning

- **Aerosols:** opening tubes, particularly vacuum-collection tubes, can create aerosols. Use enclosures with HEPA filtration or directed airflow, and design decapping stations to contain and extract aerosol.
- **Contact surfaces:** fingers touch tube exteriors; if tube exteriors are contaminated, fingers can carry sample between tubes. Use cleanable materials, wipe or UV stations, and, where needed, disposable finger covers.
- **Avoid rim contact:** never grip where the gripper may touch an open rim or the inside of a cap.
- **Drip and spill management:** drip trays, spill sensors, and cleanable decks; define a recovery procedure for glass breakage.
- **Cleaning and disinfection compatibility:** pad and finger materials must tolerate the disinfectants used (alcohol, bleach solutions, peroxide); verify material compatibility and wear.
- **Static:** low-humidity environments may charge plastic tubes; consider ionizers if tubes cling to fingers or racks.
- **Sharps and glass:** guard against shard hazards; detect and flag breakage before further handling.

### Standards and Regulatory Context

| Standard | Relevance |
| --- | --- |
| ANSI/SLAS 1-2004 through 4-2004 | Microplate footprint, height, bottom outside flange, and well positions; basis for rack and deck interfaces |
| CLSI AUTO series | Laboratory automation: specimen container and carrier, barcodes, communication, operational requirements [Unverified: current revision numbers and status] |
| IEC 61010-1 and IEC 61010-2-101 | Electrical equipment safety for laboratory use and for in vitro diagnostic equipment |
| ISO 13485 | Quality management for medical device organizations |
| ISO 15189 | Quality and competence of medical laboratories |
| ISO 10218-1 / ISO 10218-2 | Industrial robot and robot-system safety; collaborative operation requirements are covered by ISO/TS 15066 and, in newer editions, integrated into ISO 10218 [Unverified: confirm edition applicable to the project] |
| ISO 20387 | General requirements for biobanking |
| ISO 8362 series | Glass injection vial dimensions and requirements [Unverified: part applicability for a given vial] |

Regulatory requirements depend on jurisdiction, intended use, and whether the system is a regulated IVD or a research instrument; consult regulatory affairs for the specific product.

### Software Example: Tube Definitions, Force Planning, Shaping, and Grip Classification

The following sketch is illustrative; gripper and robot APIs, units, and behavior differ by vendor and must be adapted and validated on the target hardware.

```python
import math
from dataclasses import dataclass

G = 9.81

@dataclass(frozen=True)
class TubeSpec:
    name: str
    od_mm: float
    od_tol_mm: float
    length_mm: float
    empty_mass_g: float
    max_fill_ml: float
    max_grip_force_n: float   # validated crush limit, not a datasheet constant
    inner_radius_mm: float

def total_mass_kg(spec: TubeSpec, fill_ml: float, density_g_ml: float = 1.0) -> float:
    return (spec.empty_mass_g + fill_ml * density_g_ml) / 1000.0

def required_grip_force_n(mass_kg, accel_ms2, mu, safety_factor=2.0, contacts=2):
    return safety_factor * mass_kg * (G + accel_ms2) / (contacts * mu)

def slosh_f1_hz(inner_radius_mm: float, fill_height_mm: float) -> float:
    xi = 1.841
    r = inner_radius_mm / 1000.0
    h = fill_height_mm / 1000.0
    w1 = math.sqrt(G * xi / r * math.tanh(xi * h / r))
    return w1 / (2 * math.pi)

def zv_shaper(f_hz: float, zeta: float):
    w1 = 2 * math.pi * f_hz
    wd = w1 * math.sqrt(1 - zeta**2)
    k = math.exp(-zeta * math.pi / math.sqrt(1 - zeta**2))
    a1 = 1 / (1 + k)
    a2 = k / (1 + k)
    return a1, a2, math.pi / wd   # amplitudes, delay (s)

def classify_grip(width_mm, spec: TubeSpec, open_width_mm, band=2.0):
    if width_mm >= open_width_mm - 0.5:
        return "NO_TUBE"
    delta = width_mm - spec.od_mm
    if abs(delta) <= band * spec.od_tol_mm:
        return "OK"
    return "WRONG_TYPE" if delta > 0 else "CRUSH_OR_WRONG_TYPE"

def check_unscrew(samples, breakaway_max_nm, running_max_nm, expected_deg, deg_tol):
    """samples: list of (angle_deg, torque_nm) from the cap-rotation axis."""
    if not samples:
        return ["NO_DATA"]
    faults = []
    first = [t for a, t in samples if a <= 90]
    rest = sorted(t for a, t in samples if a > 90)
    total_deg = samples[-1][0] - samples[0][0]
    if first and max(first) > breakaway_max_nm:
        faults.append("BREAKAWAY_HIGH")
    if rest and rest[len(rest) // 2] > running_max_nm:
        faults.append("RUNNING_HIGH")
    if abs(total_deg - expected_deg) > deg_tol:
        faults.append("TURN_COUNT_MISMATCH")
    return faults or ["OK"]

conical_50 = TubeSpec("conical_50ml", 30.0, 0.4, 115.0, 14.0, 50.0, 40.0, 13.5)

m = total_mass_kg(conical_50, 50.0)
print(f"required_grip_force_n = {required_grip_force_n(m, 5.0, 0.6):.2f} N")
f1 = slosh_f1_hz(conical_50.inner_radius_mm, 30.0)
print(f"slosh_f1_hz = {f1:.2f}")
a1, a2, dt = zv_shaper(f1, 0.02)
print(f"zv_shaper = delay {dt*1000:.1f} ms, A1 {a1:.3f}, A2 {a2:.3f}")
for w in (30.2, 39.8, 33.1, 26.0):
    print(f"classify_grip({w}) = {classify_grip(w, conical_50, 40.0)}")
```

**Output**

```text
required_grip_force_n = 1.58 N
slosh_f1_hz = 5.82
zv_shaper = delay 85.9 ms, A1 0.516, A2 0.484
classify_grip(30.2) = OK
classify_grip(39.8) = NO_TUBE
classify_grip(33.1) = WRONG_TYPE
classify_grip(26.0) = CRUSH_OR_WRONG_TYPE
```

Tube masses, crush limits, friction coefficients, and damping ratios in the example are illustrative placeholders; replace them with measured values.

### Performance Metrics and Validation

| Metric | Definition | Notes |
| --- | --- | --- |
| Pick success rate | Successful picks / attempts | Target set by application; report with confidence bounds |
| Drop rate | Drops per million handling cycles | Count partial slips as well as full drops |
| Identification error rate | Misread or misassigned IDs per million | Must be driven to near zero; verify with independent checks |
| Positional repeatability | Std. dev. of pick and place pose | Measure at the rack interface, not only at the robot flange |
| Grip force repeatability | Std. dev. of closing force at the setpoint | Check across temperature and wear |
| Decap torque capability | $C_{pk}$ against the torque limits | Compute per cap type |
| Throughput | Tubes per hour | $\text{TPH} = \dfrac{3600}{t_{cycle}}\, n_{ch}\,\eta$ with $n_{ch}$ channels and efficiency $\eta$ |
| Time-out-of-cold | Seconds per tube above the storage temperature | Critical for cryogenic work |

Process capability for a torque or force measurement against limits is

$$C_{pk} = \min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

**Validation Practices**

- Test each tube type at minimum, nominal, and maximum fill, and with dry, wet, and frosted surfaces.
- Include worst-case labels (thick, wrinkled, partially peeled) and tube tolerance extremes.
- Run endurance tests for pad wear and torque drift; define pad replacement intervals from data.
- Challenge the error-detection logic with deliberate faults (empty positions, wrong tube types, cross-threaded caps, missing caps).
- Document lot-to-lot variation of tubes and caps; supplier changes can invalidate grip and torque settings.

### Common Failure Modes

| Failure | Typical Cause | Mitigation |
| --- | --- | --- |
| Tube slips during transport | Low friction (wet, frost, label), insufficient force, excessive acceleration | Higher-friction pad, V-groove, force control, gentler profile |
| Tube crushed or cracked | Excessive force, rigid contact, cold brittleness | Validated force limit, compliant pad, force-controlled closing |
| Cap cross-threaded on recap | No lead-in, misalignment, no torque monitoring | Counter-rotation lead-in, axial compliance, torque-angle check |
| Cap lost or dropped | Cap gripper slip, poor cap fixture | Knurled or elastomer pad, cap-present sensing |
| Barcode unreadable | Label curvature, wrong orientation, smudge | Spin-and-scan, multiple reads, rejection lane |
| Tube misidentified | Same-geometry tubes, scan error | Redundant ID (rack RFID plus tube barcode), reconciliation |
| Collision in dense rack | Tube protruding, positional error | Height scan before approach, chamfers, tolerance budget |
| Spill or splash | Slosh, hard stop, open tube moved | Shaped trajectories, reduced speed for open tubes, drip trays |
| Gripper contamination | Wet tube exteriors, drips | Cleanable fingers, wipe stations, disposable covers |
| Frost buildup on fingers | Cold-store operation | Dry-gas purge, heated fingers or dwell, periodic defrost |

### Design Checklist

1. Enumerate every tube and vial type, closure, label scheme, and fill range in scope; measure real samples.
2. Choose the grip location (body, cap, rim, from below) from rack pitch, label placement, and closure requirements.
3. Select the actuator (pneumatic or electric) based on the need for programmable force and width feedback.
4. Specify pad material and geometry; measure $\mu$ for each tube and surface condition; determine the crush limit.
5. Compute the force budget with a safety factor; verify against the crush limit with margin.
6. Define motion profiles for closed, open, and cold samples; shape for slosh.
7. Add identification, presence, and width verification to every pick.
8. Design closure handling with torque-angle monitoring and containment.
9. Define datum, tolerance budget, and chamfer capture ranges for racks and carriers.
10. Plan cleaning, biosafety, and maintenance intervals (pad replacement, calibration).
11. Validate with worst-case conditions and fault injection; document results and acceptance criteria.

**Conclusion**

Reliable sample tube and vial handling comes from treating the container, the gripper, the motion profile, and the verification logic as one system. Force is bounded by friction on one side and by container fragility on the other, so finger materials, contact geometry, and measured limits matter more than gripper size. Liquid dynamics and closure mechanics add constraints that a plain pick-and-place design ignores. Width and force feedback, identification, and torque-angle monitoring convert silent failures into detectable events. Validation against real labware tolerances, surface conditions, and fault cases is what separates a demonstration cell from a production system.

**Related Topics**

- Compliant and soft gripper design for fragile labware
- Force and tactile sensing for tube grasp verification
- Barcode and 2D code reading on curved and frosted surfaces
- Decapper and recapper mechanism design and aerosol containment
- Centrifuge interface and rotor balancing automation
- Microplate and labware handling (plate grippers, lid handlers)
- Cryogenic automation and sample-store design
- Liquid-handler deck design and labware calibration
- Vision-based tube classification and cap detection
- Collaborative robot safety in laboratory cells
- Laboratory information system (LIS) integration and sample tracking
- Sterile and cleanroom end-effector materials and cleaning validation