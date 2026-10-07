## Self-Piercing Rivet and Flow-Drill Screw Tooling


### Scope and Positioning

Self-piercing riveting (SPR) and flow-drill screwing (FDS) are mechanical joining processes. Both are common for multi-material lightweight structures (aluminium, high-strength steel, castings, extrusions) where resistance spot welding is impractical. In robotics, the end-effector for either process is a heavy, force-intensive tool carried by a robot or fixed in a station. It combines a setting or driving unit, a stiff reaction structure, a consumable feed system, sensors, and a control interface.

- **Self-piercing rivet (SPR):** A semi-tubular rivet is pressed by a punch through the top sheet(s) and flares inside the bottom sheet without perforating it. A die on the opposite side shapes the flare. This is a two-sided access process.
- **Flow-drill screw (FDS):** A screw with a conical tip spins at high speed under axial load. The friction heat softens the workpiece, the screw displaces material into a bushing (collar), forms a thread, and is then tightened. This is a one-sided access process.

Numeric values below (forces, speeds, dimensions, intervals) are indicative, typical-range figures. Actual values depend on supplier, material grade, coating, stack geometry, and tool design, so validate them against supplier data and joint trials.

**Key Points**

- SPR needs access to both sides of the joint (punch side and die side). FDS needs access to one side only.
- SPR tooling is dominated by force and frame stiffness. FDS tooling is dominated by spindle speed, axial force control, and torque and angle monitoring.
- Both processes depend on a hold-down (nose) to close sheet gaps, because gaps degrade joint quality.
- Quality is monitored through process signatures (force-displacement for SPR, speed/force/torque/depth for FDS) plus periodic destructive testing.

---

### Self-Piercing Riveting (SPR)

#### Joint Formation Mechanism

An SPR setting cycle has four mechanical stages:

1. **Clamp:** The nose (hold-down) presses the sheet stack against the die, closing gaps and fixing position.
2. **Pierce:** The punch drives the rivet through the punch-side sheet(s). The rivet shears out a slug, which is retained inside the hollow rivet shank.
3. **Flare:** The rivet legs penetrate the die-side sheet and are spread outward by the die cavity, creating an undercut (interlock). The die-side sheet deforms into the cavity but must not be perforated.
4. **Retract:** The punch and nose withdraw, leaving a flush (countersunk) or slightly proud head and a closed button on the die side.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 290" width="800" height="290" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="800" height="290" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">SPR Joint Formation Sequence (svg_diagram)</text>
<g>
<rect x="30" y="177" width="130" height="40" fill="#555" />
<path d="M62 177 Q95 215 128 177 Z" fill="#f4f4f4" />
<rect x="10" y="153" width="170" height="12" fill="#bdbdbd" stroke="#666" />
<rect x="10" y="165" width="170" height="12" fill="#7fb3d5" stroke="#666" />
<rect x="40" y="95" width="28" height="58" fill="#888" />
<rect x="122" y="95" width="28" height="58" fill="#888" />
<rect x="78" y="50" width="34" height="50" fill="#444" />
<rect x="76" y="100" width="38" height="6" fill="#c0392b" />
<rect x="79" y="106" width="8" height="44" fill="#c0392b" />
<rect x="103" y="106" width="8" height="44" fill="#c0392b" />
<text x="95" y="240" text-anchor="middle" font-weight="bold">1. Clamp</text>
<text x="95" y="256" text-anchor="middle" font-size="11">nose closes sheet gap</text>
</g>
<g transform="translate(200,0)">
<rect x="30" y="177" width="130" height="40" fill="#555" />
<path d="M62 177 Q95 215 128 177 Z" fill="#f4f4f4" />
<rect x="10" y="153" width="170" height="12" fill="#bdbdbd" stroke="#666" />
<rect x="10" y="165" width="170" height="12" fill="#7fb3d5" stroke="#666" />
<rect x="40" y="95" width="28" height="58" fill="#888" />
<rect x="122" y="95" width="28" height="58" fill="#888" />
<rect x="78" y="80" width="34" height="50" fill="#444" />
<rect x="76" y="130" width="38" height="6" fill="#c0392b" />
<rect x="87" y="158" width="16" height="12" fill="#9a9a9a" />
<rect x="79" y="136" width="8" height="40" fill="#c0392b" />
<rect x="103" y="136" width="8" height="40" fill="#c0392b" />
<text x="95" y="240" text-anchor="middle" font-weight="bold">2. Pierce</text>
<text x="95" y="256" text-anchor="middle" font-size="11">rivet shears top sheet</text>
</g>
<g transform="translate(400,0)">
<rect x="30" y="177" width="130" height="40" fill="#555" />
<path d="M62 177 Q95 215 128 177 Z" fill="#f4f4f4" />
<path d="M62 171 Q95 207 128 171" stroke="#7fb3d5" stroke-width="12" fill="none" />
<rect x="10" y="165" width="52" height="12" fill="#7fb3d5" stroke="#666" />
<rect x="128" y="165" width="52" height="12" fill="#7fb3d5" stroke="#666" />
<rect x="10" y="153" width="170" height="12" fill="#bdbdbd" stroke="#666" />
<rect x="40" y="95" width="28" height="58" fill="#888" />
<rect x="122" y="95" width="28" height="58" fill="#888" />
<rect x="78" y="100" width="34" height="47" fill="#444" />
<rect x="76" y="147" width="38" height="6" fill="#c0392b" />
<path d="M83 153 L83 170 Q76 176 68 176" stroke="#c0392b" stroke-width="7" fill="none" />
<path d="M107 153 L107 170 Q114 176 122 176" stroke="#c0392b" stroke-width="7" fill="none" />
<text x="95" y="240" text-anchor="middle" font-weight="bold">3. Flare</text>
<text x="95" y="256" text-anchor="middle" font-size="11">legs spread in bottom sheet</text>
</g>
<g transform="translate(600,0)">
<rect x="30" y="177" width="130" height="40" fill="#555" />
<path d="M62 177 Q95 215 128 177 Z" fill="#f4f4f4" />
<path d="M62 171 Q95 207 128 171" stroke="#7fb3d5" stroke-width="12" fill="none" />
<rect x="10" y="165" width="52" height="12" fill="#7fb3d5" stroke="#666" />
<rect x="128" y="165" width="52" height="12" fill="#7fb3d5" stroke="#666" />
<rect x="10" y="153" width="170" height="12" fill="#bdbdbd" stroke="#666" />
<rect x="76" y="147" width="38" height="6" fill="#c0392b" />
<path d="M83 153 L83 170 Q76 176 68 176" stroke="#c0392b" stroke-width="7" fill="none" />
<path d="M107 153 L107 170 Q114 176 122 176" stroke="#c0392b" stroke-width="7" fill="none" />
<text x="95" y="240" text-anchor="middle" font-weight="bold">4. Retract</text>
<text x="95" y="256" text-anchor="middle" font-size="11">flush head, closed button</text>
</g>
<rect x="150" y="270" width="10" height="10" fill="#c0392b" /><text x="165" y="279" font-size="11">rivet</text>
<rect x="225" y="270" width="10" height="10" fill="#bdbdbd" stroke="#666" /><text x="240" y="279" font-size="11">top sheet</text>
<rect x="320" y="270" width="10" height="10" fill="#7fb3d5" /><text x="335" y="279" font-size="11">bottom (die-side) sheet</text>
<rect x="475" y="270" width="10" height="10" fill="#555" /><text x="490" y="279" font-size="11">punch / nose / die</text>
</svg>

#### Rivet Anatomy and Selection

An SPR rivet is a hardened, coated, semi-tubular steel fastener. Selection is driven by the stack, not by load alone.

| Attribute | Typical options | Selection driver |
| --- | --- | --- |
| Shank diameter | About 3 to 5.5 mm | Joint strength vs. flange width and die size |
| Length | About 3 to 11 mm in catalog steps | Total stack thickness plus an interlock allowance |
| Hardness class | Supplier-specific classes (soft to hard) | Strength of the materials to be pierced, and ductility of the die-side sheet |
| Head style | Countersunk (flush), pan or flat head | Surface flushness, aesthetics, clearance for later assembly |
| Coating | Zinc-based or zinc-tin type, supplier-specific | Galvanic and corrosion behaviour, friction in the die |

**Length rule of thumb:** target length $L_r \approx t_{stack} + \Delta$, where $\Delta$ is roughly 1.0 to 2.5 mm depending on materials, and the nearest catalog length is chosen. A rivet that is too short gives poor interlock. One that is too long risks perforating the die-side sheet. Adhesive layers add to $t_{stack}$ and must be included.

**Stacking rule:** Place the harder, thicker, or higher-strength sheet on the punch side. Place the more ductile sheet on the die side, because it must deform into the die cavity without cracking.

#### Die Selection

The die is a replaceable insert that controls how the die-side sheet flows and how the rivet legs flare.

- **Geometry parameters:** inner diameter, cavity depth, edge profile, and presence of a central pip. These are typically on the order of 8 to 12 mm diameter and 1 to 3 mm depth, but vary by supplier.
- **Deeper or larger cavities** allow longer rivets and thicker stacks but need more die-side ductility and a wider flange.
- **Flat or shallow dies** suit thin or less ductile die-side sheets.
- **Wear mechanism:** Repeated loading rounds the die edges and cavity and causes cracking. Worn dies produce inconsistent interlock and eventually rivet or sheet defects.

#### Setting Tool (Setter) Architectures

| Architecture | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Hydro-pneumatic | Compressed air drives an oil intensifier that moves the punch cylinder | Compact, high force, robust | Force controlled via pressure, limited velocity shaping, oil maintenance |
| Servo-electric | Servo motor with ball or roller screw drives the punch | Programmable velocity and force profiles, repeatable stroke, energy efficient, good data | Heavier drive train, screw wear, higher cost |
| Hydraulic (external power pack) | Hydraulic cylinder fed by a pump unit | High force | Plumbing and power-pack footprint, leakage risk |

For a servo-electric setter, the screw torque needed for punch force $F$ is:

$$T = \frac{F\,p}{2\pi\,\eta}$$

where $p$ is screw lead and $\eta$ is screw efficiency. For example, $F = 60$ kN, $p = 10$ mm, $\eta = 0.9$ gives $T \approx 106$ N·m at the screw. A 3:1 reduction needs about 35 N·m at the motor, ignoring gearbox losses.

The mechanical work of a setting stroke is approximately:

$$W \approx \int F\,ds \approx F_{avg}\,s$$

For an average force of 30 kN over a 7 mm stroke, $W \approx 210$ J. This sizes the drive and the thermal load of the setter.

#### C-Frame Design and Stiffness

The C-frame (also called C-yoke) is the reaction structure that carries the punch force around the workpiece to the die. It sets reach, access, tool mass, and measurement accuracy.

- **Throat depth and gap** define which flanges can be reached.
- **Stiffness** $k_{frame}$ (kN/mm) determines how much the jaws open under load. Excess opening misaligns the punch and die and distorts the stroke measurement.
- **Stroke compensation:** the measured punch stroke includes frame deflection:

$$s_{true} = s_{meas} - \frac{F}{k_{frame}}$$

- **Mass vs. stiffness:** Larger frames are stiffer but heavier, which reduces robot payload margin and dynamic performance. Frames are often optimized with topology optimization and high-strength steel or cast construction.
- **Interference:** Frame geometry must clear fixtures, flange geometry, and neighbouring parts. Multiple frame shapes (C, deep-throat, offset) are often used in one body-in-white line.
- **Robot loading:** The setting reaction force is internal to the C-frame, so the robot mainly carries tool weight and moments, but frame bending and robot compliance still affect die and punch alignment.

#### Rivet Feed Systems

- **Strip/belt feed:** Rivets are carried in a tape or strip and cut from the feed into the setter. This is simple, compact, and good for robot-mounted use. Strip-reel changes and splicing need planned downtime.
- **Bulk feed with blown delivery:** A bowl or hopper with a sorter delivers single rivets through a feed hose to the nose. It suits a fixed station or a robot with a long supply path, and needs a separator and rivet-presence detection.
- **Multi-rivet selection:** Cells that need multiple rivet lengths use multiple feeders, a selector mechanism, or tool changers carrying different setter heads.
- **Sensors:** rivet-present, rivet-position at nose, strip tension, and misfeed/double-feed detection.

#### Process Monitoring (Force-Displacement Signature)

The setter records punch force and stroke during every cycle. A typical signature has a low clamp phase, a rising pierce phase, a plateau/rise during flaring, and a steep final rise as the head seats and material compacts. Deviations from the tolerance envelope indicate missing rivets, wrong rivet or die, material out of spec, thickness errors, or worn tooling.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="800" height="340" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Force-Displacement Signature of an SPR Setting Cycle (svg_diagram)</text>
<line x1="70" y1="290" x2="760" y2="290" stroke="#000" stroke-width="1.5" />
<line x1="70" y1="290" x2="70" y2="45" stroke="#000" stroke-width="1.5" />
<text x="415" y="332" text-anchor="middle">Punch stroke s (mm)</text>
<text x="22" y="170" text-anchor="middle" transform="rotate(-90 22 170)">Setting force F (kN)</text>
<line x1="160" y1="45" x2="160" y2="290" stroke="#999" stroke-dasharray="4 4" />
<line x1="340" y1="45" x2="340" y2="290" stroke="#999" stroke-dasharray="4 4" />
<line x1="560" y1="45" x2="560" y2="290" stroke="#999" stroke-dasharray="4 4" />
<line x1="612" y1="45" x2="612" y2="290" stroke="#999" stroke-dasharray="4 4" />
<path d="M70 285 L130 280 L160 225 L330 205 L420 175 L520 150 L560 140 L600 60 L612 58 L640 285" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="6 4" transform="translate(0,-14)" />
<path d="M70 285 L130 280 L160 225 L330 205 L420 175 L520 150 L560 140 L600 60 L612 58 L640 285" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="6 4" transform="translate(0,14)" />
<path d="M70 285 L130 280 L160 225 L330 205 L420 175 L520 150 L560 140 L600 60 L612 58 L640 285" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="115" y="62" text-anchor="middle" font-size="11">Clamp</text>
<text x="250" y="62" text-anchor="middle" font-size="11">Pierce</text>
<text x="450" y="62" text-anchor="middle" font-size="11">Flare</text>
<text x="586" y="40" text-anchor="middle" font-size="11">Head set</text>
<text x="690" y="62" text-anchor="middle" font-size="11">Retract</text>
<line x1="500" y1="300" x2="540" y2="300" stroke="#c0392b" stroke-width="3" /><text x="546" y="304" font-size="11">measured curve</text>
<line x1="640" y1="300" x2="680" y2="300" stroke="#999" stroke-width="1.5" stroke-dasharray="6 4" /><text x="686" y="304" font-size="11">tolerance band</text>
</svg>

#### Joint Quality Criteria

Quality is judged on cross-sections (metallography) and on non-destructive geometry checks:

| Characteristic | Meaning | Typical acceptance idea |
| --- | --- | --- |
| Head height | Position of head relative to the top surface | Flush to slightly proud/recessed within a small tolerance (fraction of a mm) |
| Interlock (undercut) | Radial overlap of flared rivet leg with die-side material | Minimum value from supplier or OEM specification (often several tenths of a mm) |
| Residual bottom thickness | Remaining die-side sheet beneath the rivet tail | Must stay above a minimum so the sheet is not perforated |
| Rivet tail condition | Legs flared symmetrically, no cracks | Visual and sectional check |
| Gap between sheets | Residual gap after setting | Minimal and within limit |

Mechanical testing uses specimen-based shear, peel, and cross-tension tests. ISO 12996 specifies specimen dimensions and procedure for tensile-shear testing of mechanical joints. German DVS/EFB guideline series cover mechanical joining processes in detail. Corrosion behaviour is often assessed with cyclic corrosion tests such as VDA 233-102.

#### Joint Design Rules

Typical guidance (always confirm against the specific tool and die):

- **Flange width:** The flange must accommodate the die, nose, and frame with a margin. Common minimums are on the order of 15 to 20 mm [Unverified: depends on tooling].
- **Edge distance and pitch:** Rivets need minimum distance to edges and to each other. If violated, bulging, edge cracking, and distortion occur.
- **Access:** Verify punch-side nose clearance and die-side die clearance, including the C-frame envelope.
- **Stack orientation:** Apply the stacking rule (harder and thicker punch-side, ductile die-side).
- **Adhesive hybrid joints:** Rivet through uncured structural adhesive adds stiffness and seals the joint, but the adhesive layer affects rivet length selection and can contaminate the die. Adhesive squeeze-out management matters.

#### Material-Specific Considerations

- **Aluminium alloys:** Generally well suited. Cast and high-strength alloys with low ductility on the die side can crack, and may need larger dies, shallower interlock targets, or pre-heating [Unverified: application-specific].
- **Advanced and ultra-high-strength steels:** Very hard punch-side material needs harder rivets and higher force. Very hard material on the die side is often not feasible with SPR.
- **Magnesium and brittle materials:** Cracking risk is high. Alternative processes or heating may be used.
- **Dissimilar metals:** Steel rivets in aluminium produce a galvanic couple. Coatings, sealants, and adhesives mitigate corrosion. Behaviour varies with environment.
- **Coated sheets:** Zinc and other coatings affect friction and can shed debris into the die.

---

### Flow-Drill Screwing (FDS)

#### Mechanism and Process Phases

FDS combines friction-based hole forming, extrusion of a collar, thread forming, and screw tightening in one continuous operation. No pre-drilled hole is typically required on the die side, and no swarf (chips) is produced, because the material is displaced rather than cut.

```mermaid
flowchart TD
    A["Screw delivered to nose via feed hose"] --> B["Touchdown and nose clamp-down"]
    B --> C["Phase 1: High-speed penetration with rising axial force"]
    C --> D["Phase 2: Collar forming as material flows up and down"]
    D --> E["Phase 3: Thread forming at reduced speed"]
    E --> F["Phase 4: Run-down until head seats"]
    F --> G["Phase 5: Tightening to target torque"]
    G --> H{"Torque, angle, depth within window?"}
    H -->|Yes| I["Release screw, retract spindle, log OK"]
    H -->|No| J["Flag NOK, quarantine part, rework path"]
```

**Indicative parameter table** (screw size, material, and supplier dependent):

| Phase | Spindle speed | Axial force | Purpose | Monitored signals |
| --- | --- | --- | --- | --- |
| Touchdown / clamp | Low | Nose force applied | Close gap, locate | Z position, nose force |
| Penetration | About 3,000 to 7,000 rpm | Ramps to roughly 1 to 3 kN | Frictional heating, softening, piercing | Speed, force, Z, time |
| Collar forming | High to medium | Sustained | Form bushing around screw tip | Z depth, force |
| Thread forming | About 500 to 1,500 rpm | Reduced | Roll thread in collar | Torque, Z |
| Run-down | Low (hundreds of rpm) | Light | Advance screw to head seating | Torque, angle |
| Tightening | Slow | Minimal | Reach preload torque | Torque, angle, stop condition |

Treat all numbers above as [Unverified] starting points that must be established through trials for each screw, material, and stack.

#### Screw Geometry

- **Tip:** A conical, hardened point that generates friction heat and flow.
- **Thread-forming section:** Rolls internal threads into the extruded collar (profile varies by supplier).
- **Shank and head:** The head provides drive (e.g., Torx-type recess) and bearing surface. Flange heads and washer heads spread clamping load. Countersunk heads exist for flush surfaces.
- **Material and coating:** Hardened steel with corrosion-protective coatings, often zinc-flake or similar systems.
- **Variants:** Screws for a clearance hole in the upper sheet (reducing contact and allowing thicker upper parts), and different lengths and diameters (commonly M4 to M6, larger for heavy-duty).

#### Tooling Architecture

An FDS end-effector typically includes:

- **High-speed spindle or motor:** Provides wide speed range and torque control, often with an angle encoder and torque transducer.
- **Axial feed unit:** Pneumatic or servo-driven slide that applies and controls axial force and measures depth. Force control during penetration is critical to avoid overheating or stalling.
- **Nose and hold-down:** Clamps the upper part to the lower to minimize gaps. It guides the screw and often includes a screw retention mechanism.
- **Screw feed system:** A screw feeder or bowl with a separator delivers single screws through a hose with compressed air to the nose, where a mouthpiece or fingers hold the screw until the bit engages.
- **Bit and bit holder:** Wear item with a defined replacement interval.
- **Mounting interface:** Quick-change or tool changer for robot use, with compensation to absorb small positional errors.
- **Sensors:** screw presence, nose position, Z-depth, torque, speed, and axial force.

Because FDS needs access to one side only, it can join closed sections and cast or extruded parts where a die cannot be placed. The reaction force on the robot is axial (pushing against the workpiece), so fixture or part support must carry the load [Inference: support requirements depend on part stiffness].

#### Torque and Preload

The achieved clamp load from a given tightening torque is estimated by:

$$F_v = \frac{T}{K\,d}$$

where $T$ is torque, $d$ is nominal thread diameter, and $K$ is the nut factor (commonly about 0.14 to 0.22, depending on friction and coating). For example, $T = 7$ N·m, $d = 5$ mm, $K = 0.16$ gives $F_v \approx 8.75$ kN.

In thread-forming joints in extruded collars, the safe tightening window is bounded by thread stripping. A practical approach uses a strip-to-target torque margin established in testing (commonly a margin well above 1) and monitors torque-angle curves for the characteristic seating signature.

#### Joint Design Rules

- **Thickness limits:** Stack thickness and lower-part thickness must support a sufficient collar and thread engagement. A guideline is at least several full thread turns engaged [Unverified: confirm per screw type].
- **Gap control:** Sheet gaps reduce collar quality and thread engagement. Use nose clamp force and fixture design to control gaps.
- **Perpendicularity:** Spindle axis should be close to the surface normal. Tilt causes uneven collar formation and screw wobble.
- **Edge distance and spacing:** Ensure sufficient material around the hole for collar formation.
- **Heat sensitivity:** Heat input can affect nearby adhesive, sealant, coating, or heat-treated material [Inference: effect size depends on process time and materials].
- **Disassembly:** FDS joints can in principle be released and re-screwed, but repeated use may degrade the formed thread. Service strategy must be defined with the supplier.

#### Materials and Coating Effects

- Works across aluminium, steel, and combinations, with parameter sets specific to each.
- Zinc and other coatings on the workpiece can vaporize or smear at the hot interface, changing friction behaviour.
- Galvanic corrosion between a steel screw and an aluminium part must be managed by coating and sealing, as with SPR.

---

### Process Comparison

| Attribute | SPR | FDS | Clinching | Resistance spot welding | Blind rivet |
| --- | --- | --- | --- | --- | --- |
| Access | Two-sided | One-sided | Two-sided | Two-sided (typically) | One-sided |
| Consumable | Rivet | Screw | None | Electrodes (wear) | Rivet |
| Pre-drilled hole | No | No (typically) | No | No | Yes |
| Heat input | Minimal | Local friction heat | Minimal | High | Minimal |
| Dissimilar materials | Good | Good | Limited by ductility | Difficult (Al-steel) | Good |
| Tooling mass | High (C-frame) | Medium | Medium-high | Medium-high | Low |
| Typical cycle per joint | Seconds (about 3 to 6 including positioning) | Seconds (about 3 to 7) | Seconds | Seconds | Seconds |
| Typical joint disassembly | Destructive | Possible (limited) | Destructive | Destructive | Destructive |

Cycle values are [Unverified] general ranges and depend strongly on robot motion and cell layout.

```mermaid
flowchart TD
    S{"Access to both sides of the flange?"}
    S -->|Yes| D{"Die-side material ductile enough to flare the rivet?"}
    S -->|No| O{"Lower part thick enough for collar and thread engagement?"}
    D -->|Yes| SPR["Self-piercing rivet"]
    D -->|No| ALT1["Consider FDS, clinching, or other process"]
    O -->|Yes| FDS["Flow-drill screw"]
    O -->|No| ALT2["Consider blind rivet or other one-sided process"]
```

This decision flow is a first-pass heuristic. Final selection requires joint trials, strength and corrosion testing, and cost evaluation.

---

### Robot Cell Integration

#### System Architecture

```mermaid
flowchart LR
    subgraph Cell["Joining Cell"]
        R["Industrial robot"] --> TC["Tool changer or flange"]
        TC --> EE["End-effector: setter or FDS unit"]
        EE --> NZ["Nose and hold-down"]
        FD["Feeder: strip, bowl, or hose"] --> EE
        FX["Fixture and part"] --- EE
    end
    PLC["Cell PLC"] <-->|"Fieldbus"| R
    PLC <-->|"Fieldbus"| CTL["Process controller"]
    CTL <--> EE
    CTL --> DB["Process data logging and MES traceability"]
```

#### Integration Points

- **Handshake signals:** job number (rivet/screw type, parameter set), start, in-position, process complete, OK/NOK, error code, ready.
- **Tool mounting:** Heavy C-frames (often tens to over a hundred kg) require robots with sufficient payload and moment capacity. Calculate tool center of gravity and inertia for the robot.
- **Compensation:** A floating or compliance unit at the tool, or a servo-driven nose-approach axis, absorbs positional error between robot, die, and part.
- **Positioning accuracy:** Alignment between punch and die (SPR) and perpendicularity and TCP accuracy (FDS) directly affect quality. Calibrate TCP and verify die-punch alignment regularly.
- **Dress pack:** Manage hoses (feed, hydraulic, pneumatic), cables, and cooling to avoid snagging and fatigue.
- **Data and traceability:** Store per-joint curves, parameters, tool counts, and part IDs for quality records.
- **Fixture design:** Fixtures must hold parts rigidly against nose force (SPR, FDS) and axial thrust (FDS), and provide die access for SPR.

#### Safety

Cells follow robot safety standards such as ISO 10218-1 and ISO 10218-2, with safety functions designed per ISO 13849-1. Hazards include pinch points between nose, punch, and die, high stored energy in hydraulic or pneumatic systems, hot surfaces after FDS, flying fasteners during blown feed, and noise during setting. Hazard assessment must cover the specific tool and cell, and applicable regional machinery regulations apply.

---

### Practical Example: Selection and Signature Check

The following Python sketch shows rivet length selection, frame deflection compensation, and a simple force-displacement window check. The thresholds are illustrative only, not production values.

**Example**

```python
CATALOG_MM = [3.5, 4.0, 5.0, 6.0, 7.0, 8.0]  # hypothetical rivet lengths

ENVELOPE = [  # (stroke_mm, F_min_kN, F_max_kN) illustrative window
    (2.0,  8.0, 16.0),
    (4.0, 14.0, 26.0),
    (6.0, 22.0, 38.0),
    (7.0, 38.0, 46.0),
]

def select_rivet_length(t_stack_mm, offset_mm=1.5):
    target = t_stack_mm + offset_mm
    chosen = min(l for l in CATALOG_MM if l >= target)
    return target, chosen

def compensate_stroke(s_meas_mm, force_kN, k_kN_per_mm):
    return s_meas_mm - force_kN / k_kN_per_mm

def check_curve(points):
    lines = []
    for (s, f), (_, lo, hi) in zip(points, ENVELOPE):
        ok = lo <= f <= hi
        lines.append(
            f"s={s:.1f} mm  F={f:.1f} kN  window=[{lo:.0f}, {hi:.0f}] kN  "
            f"{'PASS' if ok else 'FAIL'}"
        )
    return lines

if __name__ == "__main__":
    target, chosen = select_rivet_length(1.5 + 2.0)
    print(f"Target {target:.1f} mm -> catalog {chosen:.1f} mm")
    print(f"True stroke: {compensate_stroke(9.0, 40.0, 20.0):.1f} mm")
    print("Run A")
    for line in check_curve([(2.0, 12.1), (4.0, 20.3), (6.0, 29.8), (7.0, 41.5)]):
        print(line)
    print("Run B")
    for line in check_curve([(2.0, 12.1), (4.0, 20.3), (6.0, 29.8), (7.0, 47.2)]):
        print(line)
```

**Output**

```text
Target 5.0 mm -> catalog 5.0 mm
True stroke: 7.0 mm
Run A
s=2.0 mm  F=12.1 kN  window=[8, 16] kN  PASS
s=4.0 mm  F=20.3 kN  window=[14, 26] kN  PASS
s=6.0 mm  F=29.8 kN  window=[22, 38] kN  PASS
s=7.0 mm  F=41.5 kN  window=[38, 46] kN  PASS
Run B
s=2.0 mm  F=12.1 kN  window=[8, 16] kN  PASS
s=4.0 mm  F=20.3 kN  window=[14, 26] kN  PASS
s=6.0 mm  F=29.8 kN  window=[22, 38] kN  PASS
s=7.0 mm  F=47.2 kN  window=[38, 46] kN  FAIL
```

A job record for an FDS station might look like this (illustrative values):

```yaml
job: FDS_M5_AL_STEEL_01
screw: {type: M5x25_flange, coating: zinc_flake}
phases:
  penetration: {rpm: 5500, axial_force_N: 2000, max_time_s: 1.5}
  thread_forming: {rpm: 1000, axial_force_N: 600}
  run_down: {rpm: 400}
  tighten: {rpm: 150, target_torque_Nm: 7.0, torque_window_Nm: [6.0, 8.0]}
limits:
  depth_mm: [24.0, 26.5]
  max_cycle_time_s: 6.0
on_nok: {retry: false, stop_cell: false, log: true}
```

---

### Failure Modes and Diagnostics

| Process | Symptom | Likely causes | Typical countermeasure |
| --- | --- | --- | --- |
| SPR | Rivet tail perforates die-side sheet | Rivet too long, force too high, die too deep | Shorter rivet, reduce force, check die selection |
| SPR | Insufficient interlock | Rivet too short or too hard, die too shallow, low force | Longer or softer rivet, adjust die, verify force |
| SPR | Cracks in die-side sheet | Low ductility, die too aggressive, cold material | Different die, preheat, alternative process |
| SPR | Head too proud or too sunk | Wrong force, stack thickness error, wrong rivet length | Verify stack, adjust setting parameters |
| SPR | Rivet buckles or splits | Hard material, worn die or punch, misalignment | Harder rivet, replace tooling, realign |
| SPR | Missing or double rivet | Feed fault, sensor failure | Check feeder, sensors, strip splice |
| SPR | Tilted or off-centre joint | Frame deflection, robot error, nose misalignment | Check stiffness, TCP, die-punch alignment |
| FDS | Screw stalls or does not penetrate | Low speed or force, insufficient heating, wrong screw | Adjust speed/force ramp, check screw type |
| FDS | Weak or stripped thread | Over-torque, thin collar, gap between sheets | Reduce torque, improve clamp, verify thickness |
| FDS | Screw fracture | Excess torque, defective screw, misalignment | Torque window, check perpendicularity and lot |
| FDS | Poor collar or burrs | Wrong parameters, tilted spindle, coating effects | Tune phases, correct alignment |
| FDS | Screw not presented | Feed jam, separator fault | Clean feeder, check hose and air |

---

### Maintenance and Lifecycle

| Item | Wear mechanism | Typical practice |
| --- | --- | --- |
| Die (SPR) | Edge rounding, cracking, sheet debris | Count-based replacement and visual inspection [Unverified: intervals vary widely] |
| Punch (SPR) | Mushrooming, scoring | Periodic inspection and replacement |
| Nose (SPR/FDS) | Wear, damage | Inspect for wear, clean |
| C-frame | Fatigue, loosening | Inspect welds and bolts, check alignment |
| Hydraulic or pneumatic unit | Seal wear, leaks | Check fluid level, seals, filters |
| Screw drive (servo setter) | Lubrication, backlash | Lubricate, check backlash and encoder |
| FDS bit | Wear, rounding | Count-based replacement |
| Feeder | Jams, wear in separator | Clean, inspect |
| Sensors and load cells | Drift | Calibrate against a reference |

Count-based tool-life tracking and trend analysis on the force-displacement signature or torque-angle curve can support predictive maintenance. Behaviour varies with tool design and application.

---

### Commissioning and Validation Workflow

1. Define joint requirements (strength, stiffness, corrosion, appearance, disassembly, cycle time).
2. Select process (SPR or FDS) using access, materials, and stack considerations.
3. Choose rivet/die or screw/parameter family with the supplier and run coupon trials.
4. Section and test coupons (geometry, shear, peel, cross-tension, corrosion if required).
5. Define the process window and monitoring envelopes from the measured signatures.
6. Select tooling (setter or FDS unit, C-frame, feeder, nose) and verify reach and clearance by simulation.
7. Integrate with the robot (payload, TCP, dress pack, signals) and commission with real parts.
8. Run capability studies and validate with production-intent parts.
9. Establish maintenance, tool-life limits, audit sectioning frequency, and traceability.

**Conclusion**

SPR and FDS tooling convert a joining process into a controlled, monitorable robot operation. SPR depends on a stiff C-frame, a precise setter, and correct rivet and die pairing, and its quality is assessed through the force-displacement signature and sectioning. FDS depends on a high-speed spindle with controlled axial force, a reliable screw feed, and torque and angle monitoring, and its main advantage is one-sided access. In both cases, success depends on the whole system: material stack, joint design, tool stiffness, robot accuracy, feed reliability, and disciplined maintenance and data monitoring.

**Related Topics**

- Clinching and clinch-rivet tooling for ductile sheet joining
- Blind rivet and rivet-nut setting end-effectors
- Screwdriving end-effectors: torque and angle control, feed systems
- Resistance spot welding guns and electrode maintenance
- Adhesive dispensing combined with mechanical joining (hybrid joints)
- Tool changers, compliance units, and payload analysis for heavy end-effectors
- Process monitoring, signature analysis, and inline quality inspection
- Galvanic corrosion mitigation in multi-material joints
- Fixture design for force-intensive joining

**Next Steps**

- Build a coupon test plan for a specific material stack and compare SPR and FDS candidates.
- Model C-frame stiffness and robot payload margin for a candidate setter.
- Define a data schema for per-joint traceability and signature storage.