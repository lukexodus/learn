## Power and Force Limiting Principles Applied to End-Effector Design


### Overview

**Power and force limiting (PFL)** is one of the collaborative operation modes recognized in robot safety standards. In PFL, physical contact between a robot system and a person is allowed, provided the contact forces, pressures, and energies stay below thresholds intended to prevent injury. The other collaborative modes are safety-rated monitored stop, hand guiding, and speed and separation monitoring.

The end-effector is often the most hazardous part of a collaborative application. It is the part most likely to touch a person, and it adds mass, sharp geometry, pinch points, and clamping force at the end of the arm. A lightweight, low-force robot arm does not make an application collaborative if the gripper, tool, or workpiece can injure someone.

**Key Points**

- PFL compliance is a property of the whole **application** (robot, end-effector, workpiece, layout, speeds, and task), not of the robot alone.
- Two contact types are analyzed: **transient (dynamic) contact**, where the body part can recoil, and **quasi-static (clamping) contact**, where the body part is trapped and loaded for a sustained time.
- Both **force** and **pressure** matter. A small contact area can violate a pressure limit even when the total force is acceptable.
- The end-effector affects PFL through its mass (which lowers allowable speed), its geometry (which sets contact area), its compliance (which shapes peak force), and its actuation (which sets clamping force and closing speed).
- Design follows a hierarchy: eliminate the hazard by design, reduce it with inherently safe design, then add safeguarding and information for use. Limiting force with control software is a later resort.

### Standards and Regulatory Context

| Document | Relevance to PFL End-Effector Design |
| --- | --- |
| ISO 10218-1 and ISO 10218-2 | Industrial robot safety requirements. They define the collaborative operation modes and the robot-system and application requirements. |
| ISO/TS 15066 | Technical specification for collaborative robots that gave the biomechanical limit approach for PFL (body-region force and pressure thresholds, the two-body model). [Unverified] The 2025 revision of ISO 10218 may have integrated or superseded parts of it, so check which edition governs your project. |
| ISO 12100 | General principles for risk assessment and risk reduction (the three-step method: inherently safe design, safeguarding, information for use). |
| ISO 13849-1 and IEC 62061 | Functional safety of control systems. They apply when a safety function such as force limiting or speed limiting is implemented by a control system. |
| ISO 13854 | Minimum gaps to avoid crushing of body parts. |
| ISO 13732-1 | Touch temperatures of hot surfaces (relevant because PFL does not cover thermal hazards). |
| ISO 14118 / ISO 14120 | Prevention of unexpected start-up and guard design, relevant to tools that need guarding. |

Regional regulations (for example, machinery directives and workplace safety rules) and applicable revisions vary. Verify current editions before design freeze. This material is technical education and does not replace a project-specific risk assessment or a qualified safety assessment.

### Contact Physics and Biomechanical Model

#### Contact Categories

| Category | Description | Governing Concern |
| --- | --- | --- |
| Transient contact | Short impact where the body part is free to move away | Peak force and energy transfer |
| Quasi-static contact | Sustained load where the body part is trapped between the robot and a fixed object, or between two robot parts | Sustained force and pressure |
| Unconstrained contact | Body part can retreat from the robot | Usually transient only |
| Constrained contact | Body part is confined (clamping, crushing, pinching, trapping) | Transient impact followed by quasi-static loading |
| Intentional contact | Part of the task (handovers, hand guiding) | Force and pressure during controlled contact |
| Unintentional contact | Accidental collision | Speed and mass at impact |

A single physical event can include both types. For example, a hand may be struck by a moving gripper (transient) and then pinned against a fixture (quasi-static).

#### Force and Pressure Relationship

Pressure at the contact is the force divided by the contact area:

$$p = \frac{F}{A_c}$$

To stay under a pressure limit $p_{lim}$ for a given force, the contact area must satisfy:

$$A_c \ge \frac{F}{p_{lim}}$$

This is why edge radii, pad size, and fingertip geometry matter as much as force. The area that counts is the area that actually loads the tissue, and it depends on local deformation of both the pad and the body. Sharp edges effectively have very small $A_c$, so their pressure is high for almost any force.

#### Body-Region Limits

Body-region limits are usually given as maximum permissible force and pressure per body region, with separate treatment for transient and quasi-static contact. The regions cover areas such as the head, face, neck, back, chest, abdomen, pelvis, upper arms, forearms, hands, fingers, thighs, and lower legs. Thresholds derive from pain-onset studies and are not absolute injury-free guarantees. Take them from the current edition of the applicable standard for the project. The example code below uses placeholder numbers only.

**Key Points**

- Head, face, and neck contact is generally avoided by design or by the application layout, not solved by tuning parameters.
- The most restrictive body region that the application can plausibly contact sets the limit.
- Thresholds are for contact with a **specific geometry**. Sharp, pointed, or cutting geometry is outside what a force or pressure limit can make safe.

#### Two-Body Collision Model

The transient contact model treats the human body region and the robot as two masses connected through an effective spring at the contact:

- $m_H$ is the effective mass of the body region.
- $k$ is the effective spring constant of the body region.
- $m_R$ is the effective mass of the robot as seen at the contact.

The **reduced mass** of the two bodies is:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{m_R}\right)^{-1}$$

The robot's effective mass combines part of the moving arm mass $M$ with the payload $m_L$ (the tool plus any workpiece):

$$m_R = \frac{M}{2} + m_L$$

Kinetic energy of relative motion is absorbed by compressing the effective spring. At the peak force $F_{max}$ the spring stores:

$$E = \frac{1}{2}\mu v_{rel}^2 = \frac{F_{max}^2}{2k}$$

Solving for the maximum permissible relative speed at that force limit:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

The peak contact force for a given speed is:

$$F_{peak} = v_{rel}\sqrt{k\,\mu}$$

The deflection needed to absorb the energy is:

$$x_{max} = \frac{F_{max}}{k}$$

**Key Points**

- Allowed speed falls as the end-effector and payload mass rise, because $\mu$ approaches $m_H$ from below as $m_R$ grows, so a heavier tool raises $\mu$ and reduces $v_{rel,max}$.
- The model is a simplification. It assumes a linear spring, no damping, and a single-point contact. Real contacts involve tissue nonlinearity, clothing, and geometry, so measurement is still required.
- The model gives a conservative-looking first estimate. Do not treat it as a substitute for validation on the built system.

### Two-Body Model Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>Two-Body Contact Model (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Two-Body Contact Model (svg_diagram)</text>
<rect x="40" y="100" width="170" height="90" rx="8" fill="#eaf2ff" stroke="#3b6ea5" stroke-width="2" />
<text x="125" y="135" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot + Tool</text>
<text x="125" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">m_R = M/2 + m_L</text>
<text x="125" y="173" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">velocity v_R</text>
<line x1="210" y1="145" x2="300" y2="145" stroke="#444444" stroke-width="2" />
<line x1="100" y1="80" x2="180" y2="80" stroke="#444444" stroke-width="2" marker-end="url(#arrowheadPFL)" />
<text x="140" y="70" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">v_R</text>
<path d="M300,145 L315,120 L330,170 L345,120 L360,170 L375,120 L390,170 L405,120 L420,145 L470,145" fill="none" stroke="#b58900" stroke-width="3" />
<text x="385" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Effective spring k</text>
<text x="385" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(body region stiffness)</text>
<rect x="470" y="100" width="170" height="90" rx="8" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="555" y="135" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Body Region</text>
<text x="555" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">m_H (effective mass)</text>
<text x="555" y="173" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">velocity v_H</text>
<line x1="640" y1="145" x2="700" y2="145" stroke="#444444" stroke-width="2" />
<rect x="700" y="90" width="30" height="110" fill="#dddddd" stroke="#555555" stroke-width="2" />
<text x="765" y="140" font-family="sans-serif" font-size="12" fill="#111111">Fixed object</text>
<text x="765" y="158" font-family="sans-serif" font-size="11" fill="#111111">(clamping case)</text>
<text x="450" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Reduced mass: 1/mu = 1/m_H + 1/m_R. Peak force: F = v_rel * sqrt(k * mu).</text>
<text x="450" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">With a fixed backstop, transient impact is followed by quasi-static loading.</text>
</svg>

### Applying PFL to the Whole Tool

#### Hazard Sources at the End-Effector

| Hazard Source | How It Injures | Typical PFL-Relevant Question |
| --- | --- | --- |
| Gripper jaw closing | Pinching or crushing fingers between jaws or between a jaw and the workpiece | Is clamping force under the finger and hand limit, and is the gap safe? |
| Gripper jaw and fixture | Crushing between the tool and a table, bin wall, or fixture | Is a quasi-static clamping case possible? |
| Tool mass and payload | Higher impact energy | Is TCP and tool speed limited for the effective mass? |
| Tool corners, edges, and fasteners | Local high pressure, cuts, and bruises | Do edge radii and covers keep contact pressure below limits? |
| Protruding parts (cables, sensors, screws, bolts) | Point contact, snagging | Can these be recessed, covered, or shielded? |
| Workpiece geometry | Sharp parts, burrs, sheet metal edges, hot parts | Is the workpiece itself a hazard that PFL cannot address? |
| Process tools (screwdriver, deburring, welding, dispensing, cutting) | Cutting, burns, ejected material, electrical, or radiation hazards | Requires a process-specific safeguard. Force limiting does not cover these. |
| Tool changer and stand | Crushing at the changer, falling tools | Are locking and release forces safe, and does loss of air or power drop the tool? |
| Cables, hoses, and dress packs | Snagging, entanglement, tripping | Are they routed inside or close to the arm? |
| Rotating tools | Entanglement, high edge speeds | Consider enclosure or speed and torque limits. |

#### Point Speed of Tool Geometry

The end-effector enlarges the arm's swept envelope, and its outer points can move faster than the tool center point (TCP) when the wrist rotates. The velocity at a tool point $\mathbf{r}$ from the flange is:

$$\mathbf{v}_{point} = \mathbf{v}_{flange} + \boldsymbol{\omega}\times\mathbf{r}$$

The speed limit must apply to the fastest point on the tool that a person could contact, not only the TCP. Long tools, wide grippers, and vacuum manifolds have large lever arms, so rotation about the wrist can be the dominant contribution.

#### Payload Data and Force Estimation

Robot controllers that estimate external contact force from joint torque rely on correct payload mass and center of gravity. If the payload is wrong, the estimate has an offset, and collision detection thresholds may trigger late or falsely. Enter the end-effector mass and center of gravity precisely, update them when a workpiece is held, and verify with a measurement.

### Design Levers for the End-Effector

#### 1. Minimize Mass and Moving Mass

Lower $m_L$ increases the allowed speed and lowers impact energy. Options:

- Topology-optimized or hollowed structural parts
- Aluminum, magnesium, or carbon-fiber composite structures where stiffness allows
- Compact actuators, and placing heavy components (valves, controllers) on the arm base or a fixed structure when practical
- Lightweight tool changers and compact dress packs

#### 2. Shape the Contact Geometry

| Feature | Design Guidance |
| --- | --- |
| Edges and corners | Generous radii, chamfers, or rounded covers to increase contact area |
| Protruding hardware | Recess, cover, or shield screw heads, sensors, and connectors |
| Jaw and finger geometry | Wide, rounded gripping surfaces where the process allows |
| Gaps between moving parts | Use gaps that avoid crushing for the affected body parts, or limit force below the threshold for that body part. See ISO 13854 for the minimum gap values. |
| Surface finish | Deburr and remove burrs and sharp machining marks |
| Tool tips | Keep sharp tips retractable, shrouded, or guarded when the process needs them |

Increasing $A_c$ lowers pressure for the same force. Doubling the effective contact area halves pressure.

#### 3. Add Compliance to Shape Peak Force

Padding, foam, elastomer covers, or compliant mounts add a spring in series with the body:

$$\frac{1}{k_{eff}} = \frac{1}{k_{body}} + \frac{1}{k_{pad}}$$

Because $F_{peak} = v_{rel}\sqrt{k_{eff}\mu}$, a lower effective stiffness lowers the peak force at a given speed, but the required stroke grows as $x = F/k_{eff}$. The pad must be thick enough to absorb the energy without bottoming out. Bottoming out returns the stiff contact and can produce a sudden force spike.

[Inference] Padding mainly helps transient contact. In quasi-static clamping, the sustained force is set by the actuator or by the robot, not by pad stiffness, so pads must be combined with actuator force limits. Pad behavior (rate dependence, temperature, aging, compression set) changes with use, so validate with measurements and monitor wear.

#### 4. Limit Actuation Force and Speed

Force- and speed-limiting options for gripping and tooling actuators:

| Method | Description | Strengths | Concerns |
| --- | --- | --- | --- |
| Pneumatic pressure regulation | Regulator sets maximum cylinder pressure | Simple, inherently limited by supply pressure | Regulator adjustment can be tampered with. Loss of pressure may release the workpiece. Add a relief valve and a tamper-resistant setting. |
| Electric current limiting | Motor current sets torque and force | Programmable, quick to change | Software limits alone may not be safety-rated. Transmission friction makes force uncertain. |
| Series elastic or spring-limited drive | A compliant element limits peak force | Inherently limits force, absorbs shock | Adds compliance and reduces stiffness and bandwidth |
| Mechanical slip clutch or force limiter | Slips beyond a set torque | Independent of software | Adjustment drift, wear |
| Self-locking or spring-closed grippers | Hold workpiece without power | Prevent drops on power loss | Trapped body part stays clamped. Needs a manual release path. |
| Speed limiting (jaw closing speed) | Slow approach and closing | Reduces impact energy and gives reaction time | Longer cycle time |
| Stroke limiting | Restrict maximum opening or closing travel | Prevents large finger entry or large closing distance | Reduces part-size range |

A limit is only as trustworthy as the mechanism that enforces it. If the risk assessment relies on the gripper force limit to protect people, treat it as a **safety function** with an appropriate performance level (see ISO 13849-1) and single-fault consideration, or use an inherently limited design such as a mechanical or pressure-limited element.

### Gripper Force Limiting in Detail

#### Grip Force Needed Versus Force Allowed

The gripper must hold the workpiece reliably, but the clamping force must also stay within the limit for body parts that could be caught. A parallel two-finger grasp holding a part of mass $m_o$ against gravity plus acceleration $a$ needs, per finger, a normal force of at least:

$$F_n^{min} = \frac{m_o\,(g + a)}{2\mu_f}$$

where $\mu_f$ is the friction coefficient at the finger-part interface (Coulomb friction: tangential force transmitted without sliding is at most $\mu_f F_n$). With a safety factor $\sigma_f > 1$:

$$F_n^{cmd} = \sigma_f\,\frac{m_o\,(g + a)}{2\mu_f}$$

The **design feasibility condition** for a person's finger or hand is:

$$F_n^{cmd} \le F_{lim,body}\quad\text{and}\quad \frac{F_n^{cmd}}{A_c} \le p_{lim,body}$$

If the required grip force exceeds the body limit, do not raise the limit. Change the design or the application:

- Add friction with a high-$\mu_f$ pad material, or use more gripping surfaces so the load spreads
- Use form-closure features (cradles, shaped fingers) so less clamping force is needed
- Use vacuum, magnetic, or other non-clamping principles
- Reduce acceleration $a$ (slower motion lowers the tangential load)
- Prevent access to the pinch point with guarding, or separate the gripping cycle from human presence (for example, using zone monitoring and reduced-speed approach)
- Use a different workpiece hold-down or fixture strategy

#### Pinch and Clamp Points

| Situation | Design Response |
| --- | --- |
| Gap between jaws is smaller than a finger can enter but can still trap skin | Keep gaps below the small-gap value in ISO 13854 or above the safe-gap value for the body part, and limit force for cases in between |
| Jaws close against a fixture, table, or bin wall | Limit stroke, add compliant end stops, and slow the approach |
| Body part trapped in the closed gripper | Provide a release method (backdriving, manual release valve, brake release) that a person can use without tools when safe |
| Long stroke with high closing speed | Limit jaw speed, or require reduced-speed mode when humans are nearby |
| Unexpected power or air loss | Decide deliberately between holding the workpiece (drop hazard) and releasing (payload fall). Document the choice in the risk assessment. |

#### Power Loss and Trapped Persons

Some grippers close under a spring and hold when power fails. This protects against dropped parts but can keep a person clamped. Include a documented, accessible release procedure (for example, a manual release screw or valve), and consider what happens to the workpiece.

### Safety-Rated Implementation

- **Speed limits** on the TCP and on tool points are typically implemented with the robot's safety-rated controller functions (safe speed monitoring, safe tool orientation, safe zones). Enter tool geometry such as sphere or capsule approximations of the tool into the safety configuration so that the monitored points cover the real tool envelope.
- **Force limits** on the robot are often based on joint-torque monitoring or on safe torque limits. Check what the manufacturer certifies, its performance level and the conditions of use, including the payload settings.
- **Gripper signals** (open, closed, force limit active, part present) may need to be connected to safety inputs if the safety concept depends on them.
- **Configuration integrity:** safety parameters should be protected with a password or checksum, and the configuration should be recorded in the validation report.
- **Tool changes:** every tool change changes mass, geometry, and hazards, so the payload, safety geometry, and the risk assessment must be updated per tool.
- **Software-only limits** in a non-safety-rated controller can fail silently. Do not credit them as risk reduction without an appropriate assessment.

### Design Workflow

```mermaid
flowchart TD
    A[Define Task, Layout, and Human Interaction] --> B[Identify Contact Scenarios: Transient, Quasi-Static, Clamping]
    B --> C[Identify Body Regions That Can Be Contacted]
    C --> D[Select Force and Pressure Limits From the Current Standard]
    D --> E[Estimate Effective Mass and Allowable Speed via Two-Body Model]
    E --> F[Design Tool: Minimize Mass, Round Geometry, Add Compliance]
    F --> G[Limit Actuator Force and Speed, Plan Release Path]
    G --> H{Hazard Left That Force Limiting Cannot Cover?}
    H -- Yes --> I[Add Guarding, Process Safeguards, or Redesign the Task]
    H -- No --> J[Configure Safety Functions and Payload Data]
    I --> J
    J --> K[Measure Force and Pressure on the Built System]
    K --> L{Within Limits With Margin?}
    L -- No --> F
    L -- Yes --> M[Document Results and Residual Risk]
    M --> N[Re-Validate After Any Change to Tool, Payload, Speed, or Layout]
```

### Example: PFL Design Calculator

**Example**

```python
import math
from dataclasses import dataclass


@dataclass
class BodyRegion:
    name: str
    f_quasi_static_N: float      # sustained force limit
    transient_factor: float      # multiplier for transient contact
    p_limit_Pa: float            # pressure limit
    k_N_per_m: float             # effective spring constant of the region
    m_h_kg: float                # effective mass of the region


# PLACEHOLDER values for illustration only.
# Replace with values from the current edition of the applicable standard.
FINGER_HAND = BodyRegion(
    name="hand_finger",
    f_quasi_static_N=140.0,
    transient_factor=2.0,
    p_limit_Pa=2.0e6,
    k_N_per_m=75_000.0,
    m_h_kg=0.6,
)


def reduced_mass(m_h, m_r):
    return 1.0 / (1.0 / m_h + 1.0 / m_r)


def robot_effective_mass(m_moving_arm, m_payload):
    """m_R = M/2 + m_L, where m_L includes the tool and workpiece."""
    return 0.5 * m_moving_arm + m_payload


def series_stiffness(*ks):
    return 1.0 / sum(1.0 / k for k in ks)


def v_rel_max(f_max, k, mu):
    return f_max / math.sqrt(k * mu)


def grip_force_required(m_obj, accel, mu_f, safety_factor=1.5, g=9.81):
    """Per-finger normal force for a two-finger friction grasp."""
    return safety_factor * m_obj * (g + accel) / (2.0 * mu_f)


def check_clamp(f_grip_N, contact_area_m2, region: BodyRegion):
    p = f_grip_N / contact_area_m2
    return {
        "force_ok": f_grip_N <= region.f_quasi_static_N,
        "pressure_Pa": p,
        "pressure_ok": p <= region.p_limit_Pa,
    }


def transient_speed_limit(region: BodyRegion, m_moving_arm, m_payload,
                          pad_stiffness_N_per_m=None):
    m_r = robot_effective_mass(m_moving_arm, m_payload)
    mu = reduced_mass(region.m_h_kg, m_r)
    k = region.k_N_per_m
    if pad_stiffness_N_per_m:
        k = series_stiffness(region.k_N_per_m, pad_stiffness_N_per_m)
    f_max = region.f_quasi_static_N * region.transient_factor
    v = v_rel_max(f_max, k, mu)
    stroke_total = f_max / k
    pad_stroke = f_max / pad_stiffness_N_per_m if pad_stiffness_N_per_m else 0.0
    return {"m_R_kg": m_r, "mu_kg": mu, "v_max_mps": v,
            "energy_J": f_max ** 2 / (2.0 * k),
            "total_deflection_mm": stroke_total * 1e3,
            "pad_deflection_mm": pad_stroke * 1e3}


if __name__ == "__main__":
    region = FINGER_HAND

    # 1) Grip force needed for a 1.5 kg part, 3 m/s^2 acceleration, mu_f = 0.5
    f_req = grip_force_required(1.5, 3.0, 0.5)
    print(f"Required grip force per finger: {f_req:.1f} N")

    # 2) Clamp checks with two different jaw contact areas
    for label, area_cm2 in [("wide pad", 3.0), ("sharp edge", 0.2)]:
        r = check_clamp(60.0, area_cm2 * 1e-4, region)
        print(f"{label}: p = {r['pressure_Pa']/1e6:.2f} MPa, "
              f"force_ok = {r['force_ok']}, pressure_ok = {r['pressure_ok']}")

    # 3) Transient speed limit, bare tool vs padded tool
    for label, kpad in [("bare", None), ("padded", 20_000.0)]:
        r = transient_speed_limit(region, m_moving_arm=18.0,
                                  m_payload=3.0, pad_stiffness_N_per_m=kpad)
        print(f"{label}: m_R = {r['m_R_kg']:.1f} kg, "
              f"v_max = {r['v_max_mps']:.2f} m/s, "
              f"E = {r['energy_J']:.2f} J, "
              f"pad deflection = {r['pad_deflection_mm']:.1f} mm")
```

**Output**

Illustrative results computed from the placeholder parameters above (not standard values, not measured data):

```plaintext
Required grip force per finger: 28.8 N
wide pad: p = 0.20 MPa, force_ok = True, pressure_ok = True
sharp edge: p = 3.00 MPa, force_ok = True, pressure_ok = False
bare: m_R = 12.0 kg, v_max = 1.35 m/s, E = 0.52 J, pad deflection = 0.0 mm
padded: m_R = 12.0 kg, v_max = 2.95 m/s, E = 2.48 J, pad deflection = 14.0 mm
```

Interpretation: the same 60 N jaw force passes with a wide pad and fails the pressure check with a sharp edge, which shows why geometry matters as much as force. In the model, a soft pad allows a higher speed for the same force limit, but it requires a large pad deflection (14 mm here), so the pad must be thick and must not bottom out. The higher speed is also bounded by the robot's own safety-rated speed limit, by other hazards, and by the requirement that the estimate be confirmed by measurement. The model does not capture pad nonlinearity, rate dependence, or geometry, so treat the padded result as [Inference] until measured.

### Validation and Measurement

1. **Identify measurement points.** Choose the locations on the tool where a person could realistically be contacted: gripper jaws, corners, the flange area, cable and connector areas, and workpiece edges.
2. **Choose the measurement device.** Use a force and pressure measurement system whose spring rate can be set to represent the body region, plus pressure-sensitive film or a pressure sensor array for contact pressure. Calibrate the instrument and record the calibration date.
3. **Match the test condition to the scenario.** Measure both transient and quasi-static cases for each contact location, at the speeds, payloads, and poses used in the application. Include the worst case (highest speed, heaviest workpiece, most extended pose).
4. **Repeat.** Take multiple measurements and record the maximum and the spread. Include measurement uncertainty in the pass criteria.
5. **Compare with limits.** Compare peak force, sustained force, and pressure with the limits for the relevant body region, with a defined margin.
6. **Adjust and re-measure.** Iterate on speed, geometry, pads, or force limits until results pass.
7. **Record configuration.** Store speed limits, payload, safety-zone configuration, gripper force setting, and firmware versions with the results.
8. **Re-validate on change.** Repeat the measurements after any change to tool, payload, speed, trajectory, layout, pad material, or software.

Also verify the following beyond force measurements:

- Stop time and stopping distance of the robot with the actual tool and payload
- Gripper behavior on power loss, air loss, and emergency stop
- Release of a trapped test object and the force required to do so
- Detection and reaction of any collision detection function, including false trigger rate

### Documentation

| Item | Content |
| --- | --- |
| Risk assessment | Hazards, contact scenarios, body regions, risk estimation, measures taken, residual risk |
| Design rationale | Mass, geometry, compliance, and actuation decisions and their links to identified risks |
| Calculations | Two-body model inputs and outputs, assumptions, and margins |
| Measurement report | Instrument, calibration, test setup, measured values, uncertainty, pass or fail |
| Safety function specification | Function, required performance level, architecture, and verification |
| Configuration record | Safety parameters, tool data, payload data, checksums |
| Information for use | Warnings, release procedure, maintenance, pad replacement intervals, restrictions of use |
| Change log | Every change and the re-validation performed |

### Common Pitfalls

- **Assuming a cobot is safe by default.** The robot's built-in force limiting does not cover the tool, the workpiece, or the process.
- **Ignoring pressure.** Passing on force alone while a small contact area produces excessive pressure.
- **Using the wrong body region.** Optimizing for the hand while head or neck contact is possible.
- **Forgetting rotational speed of tool corners.** Tool points can move faster than the TCP.
- **Wrong payload data.** Mistakes in mass or center of gravity shift the force estimate and collision detection thresholds.
- **Crediting software limits without safety rating.** A parameter in a standard controller is not a safety function.
- **Padding that bottoms out or ages.** Pads lose compliance with wear, temperature, and compression set.
- **Not designing for release.** Spring-closed or self-locking grippers may trap a person after a stop.
- **Skipping re-validation.** A new workpiece, a faster trajectory, or a swapped fingertip invalidates earlier results.
- **Treating limits as guarantees.** Body-region thresholds are pain-onset based guides. They do not guarantee that no injury will occur.

### Tool Types and PFL Suitability

| Tool Type | Typical PFL Position | Common Mitigation |
| --- | --- | --- |
| Light parallel gripper with soft fingertips | Often achievable with force and speed limits | Limit force, pads, gap control, release path |
| Vacuum gripper | Low clamping hazard, but mass and edge hazards remain | Compliant cups, limited manifold protrusion, weight control |
| Soft or pneumatic gripper | Inherently low force | Verify pressure limit and workpiece hazards |
| Heavy or high-force gripper | Often not achievable in a collaborative configuration | Force reduction, guarding, or non-collaborative operation |
| Screwdriver or nutrunner | Torque and entanglement hazards | Torque limits, shrouding, process guarding |
| Deburring, grinding, or cutting tools | Not PFL-compliant by nature | Enclosure, interlocked guards, or separation |
| Welding or dispensing tools | Thermal, radiation, and material hazards | Process-specific safeguarding |
| Sensors and camera mounts | Mass and protrusion hazards | Recess, cover, and radius edges |

**Conclusion**

Applying power and force limiting to end-effector design means treating the tool as the primary source of contact risk. The design follows the physics of contact: peak force scales with relative speed and the reduced mass of the two bodies, pressure scales inversely with contact area, and sustained clamping is governed by the actuator and by the geometry that allows entrapment. Practical designs minimize tool mass, round every accessible edge, add validated compliance, limit gripper force and closing speed with a mechanism whose reliability matches the risk, provide a release path for trapped persons, and configure safety functions and payload data correctly. Hazards that force limits cannot control, such as cutting, heat, or ejected material, need separate safeguards. Calculations give a starting point, and measurement on the built system with documented, repeatable results and re-validation after any change is what establishes compliance. Applicable limits and requirements depend on the current standards and the specific application, so confirm them in the project's risk assessment.

**Related Topics**

- Speed and separation monitoring and its interaction with end-effector geometry
- Body-region force and pressure thresholds and their biomechanical basis
- Force and pressure measurement devices for collaborative validation
- Compliant and soft gripper design for human-safe grasping
- Variable stiffness and series elastic actuation in grippers
- Safe tool changer design and fail-safe locking
- Functional safety of gripper control (performance levels and architecture)
- Hazard assessment of process tools in collaborative cells
- Hand guiding and enabling devices on end-effectors
- Tactile and proximity skins for collision detection on tools