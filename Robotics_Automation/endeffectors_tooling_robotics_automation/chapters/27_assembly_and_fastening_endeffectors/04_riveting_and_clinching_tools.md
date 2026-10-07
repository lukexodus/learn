## Riveting and Clinching Tools


### Overview

Riveting and clinching are mechanical joining processes that fasten sheet or profile materials without adhesives, heat, or consumable fillers beyond the rivet itself. In robotic assembly, both are delivered by dedicated **end-effectors** that combine a force-generating actuator, a tooling set (punch, die, nose piece, or setting head), a consumable feed (for riveting), and sensors for process monitoring.

- **Riveting** forms a permanent joint using a separate fastener (the rivet) that is deformed or inserted to clamp the joined parts.
- **Clinching** (mechanical clinching, press joining) forms a joint by locally deforming the sheet material itself into an interlocking button, so no consumable is required.

**Key Points**

- Both processes are cold-forming joins that tolerate coated, galvanized, and dissimilar-material stacks better than welding.
- Riveting end-effectors are consumable-driven (feeding and supply logistics matter). Clinching end-effectors are consumable-free but need tight punch-to-die alignment.
- Most high-force tools use a **C-frame** (or C-clamp) geometry, so frame stiffness and deflection are central design constraints.
- Quality is verified indirectly through **force-displacement** (or force-stroke) monitoring, plus geometric checks of the finished joint.

---

### Process Taxonomy

| Family | Process | Consumable | Access | Typical Use |
| --- | --- | --- | --- | --- |
| Riveting | Blind (pull / "pop") riveting | Blind rivet with mandrel | One-sided | Enclosures, light structures, aerospace secondary structure |
| Riveting | Self-piercing riveting (SPR) | Semi-tubular or solid punch rivet | Two-sided (C-frame) | Automotive body-in-white, aluminium-intensive structures |
| Riveting | Solid rivet (squeeze / impact) | Solid-shank rivet | Typically two-sided | Aerospace primary structure, high-load joints |
| Riveting | Orbital / radial riveting | Pre-formed rivet or integral stud | Two-sided | Hinges, brake assemblies, precision components |
| Riveting | Blind rivet nut / stud setting | Threaded insert or stud | One-sided | Creating threaded attachment points in thin sheet |
| Clinching | Round (tox-style) clinching | None | Two-sided | Appliance panels, HVAC, automotive closures |
| Clinching | Rectangular / leaf (cutting-type) clinching | None | Two-sided | Joints where shear-through-cut forms the interlock |

---

### Riveting Tools

#### Blind (Pull-Type) Rivet End-Effectors

A **blind rivet** is a tubular rivet with a central mandrel (stem). The tool grips the mandrel and pulls it back through the rivet body. The mandrel head upsets the blind-side tail of the rivet body, clamping the stack. At a predetermined tensile load the mandrel fractures at its breakneck and the tail of the mandrel is ejected or collected.

**Main subassemblies:**

1. **Actuator.** Pneumatic-hydraulic intensifier, servo-electric ball screw, or hydraulic cylinder to produce the pull force.
2. **Jaw assembly (collet jaws).** Spring-loaded segmented jaws that grip and release the mandrel.
3. **Nose piece (anvil).** Interchangeable component matched to rivet diameter. It seats against the rivet head and reacts the pull load.
4. **Mandrel collection.** Vacuum or collector bottle that captures broken mandrel stems (important for FOD control).
5. **Rivet feeder.** A bowl or blow-feed system that delivers rivets through a flexible tube to the nose piece, usually using compressed air.
6. **Sensors.** Rivet presence, mandrel-break detection (stroke or load drop), nose-piece contact, and pull force/stroke monitoring.

**Representative cycle:**

1. The robot positions the nose piece normal to the surface at the pre-drilled hole.
2. The feeder blows a rivet to the nose piece, and the rivet-present sensor confirms.
3. The robot inserts the rivet shank into the hole (or the tool approaches at a controlled stroke).
4. The actuator pulls the mandrel, upsetting the tail and clamping the sheets.
5. The mandrel breaks, and the load drop is detected.
6. The jaws release, the mandrel stem is evacuated, and the robot retracts.

```mermaid
flowchart TD
    A[Robot moves to pre-drilled hole] --> B[Feeder delivers rivet to nose piece]
    B --> C{Rivet present sensor}
    C -- No --> B2[Retry feed / raise alarm]
    C -- Yes --> D[Insert rivet shank into hole]
    D --> E[Actuator pulls mandrel]
    E --> F{Mandrel break detected?}
    F -- No, timeout --> G[Fault: incomplete set]
    F -- Yes --> H[Release jaws and evacuate mandrel stem]
    H --> I[Retract and signal cycle complete]
```

**Design considerations:**

- **Grip range.** Each rivet has a minimum and maximum stack thickness. Stacks outside that range produce loose rivets or insufficient tail formation.
- **Hole tolerance.** Drilled hole diameter is typically a small clearance above the rivet body diameter. Check the rivet manufacturer's datasheet for exact limits.
- **Edge distance and pitch.** Common design guidance is an edge distance of at least about $2d$ and a pitch of at least about $3d$, where $d$ is the rivet body diameter. Confirm against the applicable standard or customer specification.
- **Reaction force.** The tool experiences a reaction force equal to the pull force, which the robot wrist and tool flange must carry without excess deflection.

#### Self-Piercing Riveting (SPR) End-Effectors

In **SPR**, a semi-tubular rivet is driven by a punch through the top sheet(s) and flares radially into the bottom sheet under the influence of a die, **without piercing the bottom sheet** completely. This forms a mechanical interlock without pre-drilling.

**Main subassemblies:**

1. **C-frame.** A rigid structure that holds the setting unit on one arm and the die on the other, reacting the setting force internally so the robot does not carry it.
2. **Setting unit (punch cylinder).** Hydraulic, servo-electric, or pneumatic-hydraulic. Representative setting forces fall in the tens of kilonewtons range, depending on rivet and stack. Verify against supplier data.
3. **Die.** Interchangeable, with a profile selected according to stack thickness and material combination. Die geometry controls how far the rivet flares.
4. **Blank holder / nose.** Clamps the stack before and during setting to prevent sheet separation and distortion.
5. **Rivet feed.** Rivets are commonly supplied on a **tape or belt strip** and fed by a stepping mechanism to the setting position, or delivered by a blow-feed tube.
6. **Monitoring.** Force-displacement signature, rivet presence, and head-height measurement.

**Joint geometry metrics:**

- **Head height** ($h_h$). The rivet head's position relative to the top sheet surface (flush, proud, or sunk).
- **Interlock** ($t_u$). The amount the rivet tail flares into the bottom sheet, creating the undercut.
- **Remaining bottom thickness** ($t_b$). The residual material under the rivet tail. If too thin, the bottom sheet may crack.

**Example. Selecting parameters for a stack:**

| Item | Value |
| --- | --- |
| Top sheet | 1.5 mm aluminium alloy |
| Bottom sheet | 2.0 mm aluminium alloy |
| Rivet | Semi-tubular, length chosen for total stack plus allowance |
| Die | Matched depth/profile for stack |
| Monitoring window | Force-stroke envelope with upper and lower bands |

These are illustrative; the rivet and die are chosen from the supplier's selection chart for the exact materials and thicknesses.

#### Solid Rivet and Orbital/Radial Riveting

- **Solid rivet squeeze/impact tools** drive or press a pre-inserted rivet to form a second head (the "bucktail"). End-effectors for aerospace may combine drilling, countersinking, sealant application, rivet insertion, and upset in one multifunction head.
- **Orbital and radial riveting** use a rocking or rotating forming die that contacts the rivet tip along a small-angle orbit while the axial force is applied. Because forming is progressive, the required axial force is substantially lower than in a single-stroke squeeze, and the process is gentler on delicate or brittle parts. [Inference] The reduction in force depends on orbit angle, die geometry, and material, so quantitative comparisons should be validated for each application.

---

### Clinching Tools

#### Principle

**Clinching** uses a punch and die to locally plastically deform the stack into a button-shaped interlock. The punch pushes the sheets into the die cavity. The material flows radially and forms an undercut between the top and bottom sheets, and the joint is held mechanically.

**Stages of the process:**

1. **Positioning and clamping.** The stack is held between the stripper (blank holder) and die.
2. **Penetration (drawing).** The punch draws the stack into the die cavity.
3. **Upsetting / flow.** Material is squeezed laterally, forming the undercut.
4. **Dwell / release.** The punch retracts and the stripper holds the sheet while the punch withdraws.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img" aria-label="Clinching process stages">
<title>Clinching Stages (svg_diagram)</title>
<rect x="0" y="0" width="640" height="260" fill="white" />
<text x="320" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Clinching Stages (svg_diagram)</text>

<g transform="translate(20,40)">
<text x="50" y="14" text-anchor="middle" font-family="sans-serif" font-size="11">1. Clamp</text>
<rect x="35" y="22" width="30" height="40" fill="#bbb" stroke="black" />
<text x="50" y="45" text-anchor="middle" font-family="sans-serif" font-size="9">Punch</text>
<rect x="0" y="70" width="100" height="8" fill="#6a9fd8" stroke="black" />
<rect x="0" y="78" width="100" height="8" fill="#e0a060" stroke="black" />
<rect x="30" y="92" width="40" height="40" fill="#999" stroke="black" />
<text x="50" y="116" text-anchor="middle" font-family="sans-serif" font-size="9">Die</text>
</g>

<g transform="translate(180,40)">
<text x="50" y="14" text-anchor="middle" font-family="sans-serif" font-size="11">2. Draw</text>
<rect x="35" y="40" width="30" height="40" fill="#bbb" stroke="black" />
<path d="M0,86 L35,86 L35,96 L65,96 L65,86 L100,86 L100,94 L65,104 L35,104 L0,94 Z" fill="#6a9fd8" stroke="black" />
<path d="M0,94 L35,104 L65,104 L100,94 L100,102 L70,112 L30,112 L0,102 Z" fill="#e0a060" stroke="black" />
<rect x="30" y="116" width="40" height="30" fill="#999" stroke="black" />
</g>

<g transform="translate(340,40)">
<text x="50" y="14" text-anchor="middle" font-family="sans-serif" font-size="11">3. Upset</text>
<rect x="35" y="60" width="30" height="40" fill="#bbb" stroke="black" />
<path d="M0,90 L30,90 L30,110 L70,110 L70,90 L100,90 L100,98 L78,102 L78,118 L22,118 L22,102 L0,98 Z" fill="#6a9fd8" stroke="black" />
<path d="M0,98 L22,102 L22,118 L78,118 L78,102 L100,98 L100,106 L84,110 L84,124 L16,124 L16,110 L0,106 Z" fill="#e0a060" stroke="black" />
<rect x="25" y="128" width="50" height="22" fill="#999" stroke="black" />
</g>

<g transform="translate(500,40)">
<text x="50" y="14" text-anchor="middle" font-family="sans-serif" font-size="11">4. Release</text>
<rect x="35" y="22" width="30" height="40" fill="#bbb" stroke="black" stroke-dasharray="3,2" />
<path d="M0,90 L30,90 L30,110 L70,110 L70,90 L100,90 L100,98 L78,102 L78,118 L22,118 L22,102 L0,98 Z" fill="#6a9fd8" stroke="black" />
<path d="M0,98 L22,102 L22,118 L78,118 L78,102 L100,98 L100,106 L84,110 L84,124 L16,124 L16,110 L0,106 Z" fill="#e0a060" stroke="black" />
<text x="50" y="165" text-anchor="middle" font-family="sans-serif" font-size="9">Interlock formed</text>
</g>
</svg>

The diagram is schematic and not to scale.

#### Tooling Variants

| Variant | Die Type | Characteristic |
| --- | --- | --- |
| **Fixed (solid) die** | One-piece die with a fixed cavity | Simple, rigid, lower cost. Can have a high release force for the button and so is suited to thin or ductile sheets. |
| **Split (moveable-segment) die** | Segments that spread radially during upset | Larger undercut possible, easier part release, suited to thicker or less ductile materials. Needs maintenance of the segments and springs. |
| **Cutting-type (rectangular) clinch** | Punch and die with shearing edges | Partial cut and fold formation. Used where a shear interlock is acceptable. |

#### Clinch Joint Geometry

The standard quality parameters are:

- **Neck thickness** ($t_n$). Remaining thickness of the top sheet in the neck region. Too thin leads to neck fracture under tensile load.
- **Undercut / interlock** ($t_u$). Lateral overlap between the top-sheet button and the bottom sheet. Governs pull-out (cross-tension) strength.
- **Bottom thickness** ($X$). Residual thickness at the button base.

Quality criteria are commonly specified as minimum values of $t_n$ and $t_u$ and a target range for $X$. Exact limits depend on materials and the customer standard.

#### Clinching End-Effector Architecture

1. **C-frame.** Typically steel or high-modulus construction to limit deflection under the full forming load, which is carried by the frame.
2. **Drive.** Pneumatic-hydraulic intensifier, hydraulic, or servo-electric. Servo-electric drives enable programmable force-stroke profiles and direct measurement.
3. **Punch-stripper assembly.** Spring- or force-controlled stripper that holds sheets during punch withdrawal.
4. **Die holder.** Allows quick die change and fine alignment adjustment.
5. **Sensors.** Load cell or pressure transducer, linear position encoder, sheet-presence sensor, and optionally die-wear detection.

---

### Mechanics and Sizing

#### Joint Strength Estimation

For a shear-loaded rivet group, a first-order estimate of joint capacity is

$$F_{joint} = \eta \, N \, F_{s}$$

where $N$ is the number of fasteners, $F_s$ is the single-fastener shear strength from the supplier datasheet, and $\eta \le 1$ is a load-sharing factor accounting for non-uniform load distribution.

Single-fastener shear capacity from material properties is approximately

$$F_s = \tau_u A_s$$

where $\tau_u$ is the ultimate shear strength of the rivet material and $A_s$ is the effective shear area.

**Example.** A joint uses $N = 6$ blind rivets with a datasheet shear strength of $F_s = 1.8\ \text{kN}$ each and an assumed load-sharing factor $\eta = 0.85$:

$$F_{joint} = 0.85 \times 6 \times 1.8\ \text{kN} = 9.18\ \text{kN}$$

**Output:** approximately $9.2\ \text{kN}$ joint shear capacity before applying a design safety factor. This is a simplified estimate. Sheet bearing and tear-out failure modes can govern, so each must also be checked.

#### Forming Energy

The work done during setting is the area under the force-displacement curve:

$$W = \int_{0}^{s_{max}} F(s)\, ds$$

Comparing $W$ against a reference value is a common signature check, since a missing sheet, wrong sheet thickness, or worn die shifts the curve.

#### C-Frame Deflection

For a C-frame treated as a simple elastic structure with stiffness $k_c$, the gap opening under load $F$ is

$$\delta = \frac{F}{k_c}$$

Excess $\delta$ misaligns punch and die and degrades joint geometry. Design targets keep $\delta$ small relative to the required alignment tolerance. [Inference] Real frames have non-linear stiffness behaviour (joint slack, bolted interfaces), so the effective $k_c$ should be measured on the actual tool.

---

### Robot Integration

**Key Points**

- **Payload and inertia.** SPR and clinch C-frames are heavy. The robot's rated payload, wrist torque, and moment of inertia must cover the full assembly including cables, feeder tube, and any tool changer.
- **Internal reaction.** C-frames react the forming force internally, so the robot only carries weight and dynamic loads. Blind-rivet tools react the pull force across the nose piece, which can load the robot wrist directly.
- **TCP calibration.** The tool center point must be accurate to the rivet or punch axis. A tool-frame error directly causes off-center joints.
- **Normality and approach.** The tool axis should be within a small angular tolerance of the surface normal. Large deviations can cause rivet tilt or asymmetric buttons.
- **Compliance.** Some tools include a floating mount or compliance unit to absorb small positioning errors. For C-frames, die-side clearance and sheet position are typically controlled by fixtures, not by compliance alone.
- **Collision and access.** C-frame throat depth and gap must clear fixtures and part geometry throughout the path.
- **Services.** Hydraulic or pneumatic lines, electrical power, sensor cables, and rivet feed tubes need dress-pack routing that tolerates the robot's full motion range.
- **Tool changers.** Quick-change interfaces allow switching die sets or entire tools, but the interface must carry the force and moment loads and maintain repeatability.

---

### Process Monitoring and Control

Typical signals:

| Signal | Use |
| --- | --- |
| Force vs. stroke curve | Primary quality signature against an envelope |
| Peak force / final stroke | Simple pass/fail limits |
| Rivet-present sensor | Prevent empty cycles |
| Mandrel-break detection | Confirm blind rivet completion |
| Sheet-presence / gap sensor | Confirm stack is in place before forming |
| Cycle time | Detect sticking, air leaks, or slow actuator |

**Example. Envelope check in Python:**

```python
import numpy as np

def check_envelope(stroke, force, lower_curve, upper_curve):
    """
    stroke: 1-D array of positions (mm), monotonically increasing
    force:  1-D array of measured forces (kN), same length as stroke
    lower_curve, upper_curve: callables f(s) -> kN giving envelope bounds
    Returns (ok: bool, first_violation_index: int | None)
    """
    lo = np.array([lower_curve(s) for s in stroke])
    hi = np.array([upper_curve(s) for s in stroke])
    violations = np.where((force < lo) | (force > hi))[0]
    if violations.size == 0:
        return True, None
    return False, int(violations[0])

def forming_energy(stroke, force):
    """Trapezoidal integration of W = integral F ds (kN*mm = J)."""
    return float(np.trapz(force, stroke))
```

**Output:** `check_envelope` returns `(True, None)` if the entire curve lies within the bounds, or `(False, i)` with the index of the first violation. `forming_energy` returns joules when force is in kN and stroke in mm.

**Example. Blind rivet cycle state machine (conceptual):**

```python
from enum import Enum, auto

class State(Enum):
    IDLE = auto()
    FEED = auto()
    INSERT = auto()
    PULL = auto()
    VERIFY = auto()
    RELEASE = auto()
    FAULT = auto()

def next_state(state, io):
    if state == State.IDLE and io.cycle_start:
        return State.FEED
    if state == State.FEED:
        return State.INSERT if io.rivet_present else (State.FAULT if io.feed_timeout else State.FEED)
    if state == State.INSERT and io.in_position:
        return State.PULL
    if state == State.PULL:
        if io.mandrel_break:
            return State.VERIFY
        if io.pull_timeout or io.force_over_limit:
            return State.FAULT
        return State.PULL
    if state == State.VERIFY:
        return State.RELEASE if io.force_stroke_ok else State.FAULT
    if state == State.RELEASE and io.jaws_open:
        return State.IDLE
    return state
```

Behavior depends on the controller, I/O latency, and sensor design, so this is a structural pattern and not a drop-in implementation.

---

### Selection Guide

| Criterion | Blind Rivet | SPR | Clinching | Solid / Orbital Rivet |
| --- | --- | --- | --- | --- |
| Access | One side | Two sides | Two sides | Usually two sides |
| Pre-drilled hole | Required | Not required | Not required | Required |
| Consumable | Yes | Yes | No | Yes |
| Dissimilar materials | Good | Very good | Good (ductile top sheet preferred) | Good |
| Joint strength | Moderate | High | Moderate | Highest |
| Tool mass / size | Light to moderate | Heavy (C-frame) | Moderate to heavy (C-frame) | Varies |
| Typical sectors | Enclosures, general assembly | Automotive body | Appliances, HVAC | Aerospace, precision parts |

These are general trends. Individual applications vary with material grade, thickness, coating, and the specified joint standard.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Blind rivet loose or hollow | Stack outside grip range, oversized hole, worn jaws | Check grip range, verify hole size, replace jaws |
| Mandrel does not break | Insufficient pull force, worn jaws slipping, wrong rivet | Check pressure/servo limit, replace jaws, verify rivet spec |
| Mandrel stem jams in tool | Collector full or vacuum failure | Clear collector, check vacuum line |
| Feed jam or missing rivet | Tube kinks, contamination, bowl wear | Inspect tubing, clean feeder, check blow pressure |
| SPR head too proud | Insufficient force or wrong rivet/die combination | Increase force within limits or re-select rivet length/die |
| SPR bottom-sheet crack | Excess force, brittle material, die too shallow | Adjust force, change die depth, review material |
| Clinch neck thin or cracked | Excess punch penetration, brittle or hardened sheet | Reduce stroke, check material ductility |
| Clinch undercut too small | Insufficient force or die wear | Increase force, inspect or replace die |
| Off-center joints | TCP error, fixture shift, frame deflection | Recalibrate TCP, check fixturing, verify frame stiffness |
| Force curve outside envelope | Missing sheet, wrong thickness, wear, hydraulic leakage | Check part presence and stock, inspect tooling and actuator |

---

### Safety and Maintenance

**Key Points**

- **Pinch and crush hazards.** C-frames and clamps generate forces capable of causing serious injury. Guarding, light curtains, and safety-rated interlocks are required per the applicable machine-safety standards.
- **Stored energy.** Hydraulic and pneumatic systems hold residual pressure. Follow lockout/tagout and bleed procedures before maintenance.
- **Ejected parts.** Broken mandrel stems and expelled rivets can be projectiles. Use enclosures and capture systems.
- **Wear items.** Jaws, nose pieces, punches, dies, stripper springs, and feeder components are consumables, and replacement intervals are best set from monitored cycle counts and measured joint quality.
- **Calibration.** Periodically verify load cells, pressure sensors, and position encoders against reference standards.
- **Joint audits.** Section or pull-test sample joints on a defined schedule to confirm that monitoring thresholds remain correlated with real strength.

---

**Conclusion**

Riveting and clinching end-effectors cover a wide range of joining needs. Blind riveting offers one-sided access and low tool mass, SPR delivers high-strength joints in difficult material combinations without pre-drilling, clinching removes the consumable entirely, and solid or orbital riveting serves the highest-load and precision applications. Successful robotic deployment depends on matching the process to the materials and access, designing for frame stiffness and TCP accuracy, supplying consumables reliably, and using force-displacement monitoring to verify every joint.

**Related Topics**

- Self-piercing rivet die and rivet selection charts
- Force-displacement signature analysis and statistical process control
- Multi-function aerospace end-effectors (drill, countersink, seal, rivet)
- Rivet nut and stud setting tools
- Flow-drill screwdriving and thread-forming fastening end-effectors
- Hybrid joining (clinch-bonding, rivet-bonding)
- Tool changers and dress-pack design for high-force tools
- Joint destructive testing: shear, cross-tension, and peel methods
- Digital twins and predictive maintenance for joining tools