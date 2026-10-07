## Power and Force Limiting and Contact Force Thresholds


### Overview

**Power and force limiting (PFL)** is a collaborative operation mode in which a robot, its end-effector, and its workpiece are designed, configured, and monitored so that any contact with a person stays below defined limits of force and pressure. Unlike modes that keep people away (safety-rated monitored stop, speed and separation monitoring), PFL accepts that contact can happen, so the safety case rests on *how hard* and *over what area* the contact occurs.

The quantitative basis comes from biomechanical research on the onset of pain. ISO/TS 15066:2016, Annex A, defined limits for quasi-static and transient contact for a body model of 29 specific body areas, with limits for each area derived from pain-onset thresholds in healthy adult test subjects. These requirements are now consolidated into the ISO 10218 series. ISO 10218-2:2025 contains limit values to make sure contact does not cause injury, and one secondary source reports that the body-region data were carried over without changes to the limit values. [Unverified: confirm against the published standard.]

Pain-onset thresholds are not injury thresholds, and PFL limits are not a license for unlimited contact. The assessment must still consider the whole application, including sharp tools, trapping geometry, and workpiece hazards.

**Key Points**

- PFL limits are defined **per body region** and separately for **transient** contact (a dynamic impact the body part can move away from) and **quasi-static** contact (clamping or crushing, where the body part cannot escape).
- Both **force** and **pressure** limits apply. A small contact area (a sharp tool corner) can exceed the pressure limit while the force is acceptable.
- For transient contact, a two-body spring-mass model links permitted force to a maximum relative speed: $v_{rel,max} = F_{max}/\sqrt{k\,\mu}$. The effective mass of the robot, including tool and payload, enters through the reduced mass $\mu$.
- Softer contact surfaces (padding, compliant tools, soft skins) lower the effective stiffness and reduce peak force, but they do not remove the need to measure.
- Detection delay matters: a robot that keeps moving after contact can raise the force quickly, so reaction time, stiffness, and the force-limiting method decide what actually reaches the person.
- Thresholds must be validated by **measurement** at real contact points, with documentation and revalidation after any change to tool, payload, speed, or program.

### Contact Types and Time Dependence

ISO/TS 15066 distinguishes two scenarios. **Transient contact** is a dynamic impact that is either unconstrained or constrained without clamping. **Quasi-static contact** is an impact with clamping, where the body part is pinned between the robot and a fixed object, so force persists. Research on collision phases separates an initial dynamic impact (phase I) from a following force profile (phase II) that depends on whether clamping occurs, and notes that the technical specification itself does not distinguish these sub-phases and only uses the two scenarios above.

Time matters in how the limits are applied. As an example, for the back of the non-dominant hand, the permitted force in one analysis is 280 N during the first 0.5 s of an impact and 140 N after 0.5 s. This follows the pattern that the transient limit is the larger value (commonly about double for force) and the limit drops to the quasi-static value if contact persists. Secondary sources show different numbers for individual regions, so always take values from the standard text rather than from a secondary table.

(svg_diagram) The plot below sketches how a collision can be compared with both limits. The curves are illustrative, not measured.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Transient and Quasi-Static Contact Force Profile (svg_diagram)">
<title>Transient and Quasi-Static Contact Force Profile (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle">Transient and Quasi-Static Contact Force Profile (svg_diagram)</text>
<line x1="80" y1="260" x2="710" y2="260" stroke="#333333" stroke-width="2" />
<line x1="80" y1="260" x2="80" y2="50" stroke="#333333" stroke-width="2" />
<text x="395" y="300" font-family="sans-serif" font-size="12" text-anchor="middle">Time since first contact (s)</text>
<text x="30" y="155" font-family="sans-serif" font-size="12" text-anchor="middle" transform="rotate(-90 30 155)">Contact force (N)</text>
<text x="80" y="276" font-family="sans-serif" font-size="10" text-anchor="middle">0</text>
<text x="390" y="276" font-family="sans-serif" font-size="10" text-anchor="middle">0.5</text>
<text x="700" y="276" font-family="sans-serif" font-size="10" text-anchor="middle">1.0</text>
<text x="72" y="264" font-family="sans-serif" font-size="10" text-anchor="end">0</text>
<text x="72" y="168" font-family="sans-serif" font-size="10" text-anchor="end">140</text>
<text x="72" y="68" font-family="sans-serif" font-size="10" text-anchor="end">280</text>
<line x1="390" y1="50" x2="390" y2="260" stroke="#777777" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="80" y1="64" x2="390" y2="64" stroke="#9d2f2f" stroke-width="2" stroke-dasharray="8,4" />
<text x="235" y="56" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#9d2f2f">Transient limit (illustrative 280 N)</text>
<line x1="390" y1="162" x2="700" y2="162" stroke="#2f4f9d" stroke-width="2" />
<text x="545" y="154" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#2f4f9d">Quasi-static limit (illustrative 140 N)</text>
<polyline points="111,260 154,120 200,180 250,230 300,260 700,260" fill="none" stroke="#2f7d3b" stroke-width="2.5" />
<polyline points="111,260 154,120 200,160 260,186 700,190" fill="none" stroke="#a87a1a" stroke-width="2.5" />
<text x="168" y="112" font-family="sans-serif" font-size="11" text-anchor="start">Peak 200 N</text>
<rect x="430" y="214" width="12" height="3" fill="#2f7d3b" />
<text x="448" y="219" font-family="sans-serif" font-size="11">Free impact (force falls to zero)</text>
<rect x="430" y="234" width="12" height="3" fill="#a87a1a" />
<text x="448" y="239" font-family="sans-serif" font-size="11">Clamping (force persists at about 100 N)</text>
<text x="395" y="320" font-family="sans-serif" font-size="10" text-anchor="middle">Illustrative profile only. After 0.5 s, persistent force is compared with the lower quasi-static limit</text>
</svg>

### Biomechanical Basis of the Thresholds

The standard's data are organized in three linked tables:

| Table | Content | Used for |
| --- | --- | --- |
| Table A.2 | Maximum permissible **pressure and force** for quasi-static and transient contact, for each specific body area | Pass/fail comparison with measured force and pressure |
| Table A.3 | **Effective spring constant** $k$ and **effective mass** $m_H$ of each body region | Inputs to the two-body collision model |
| Table A.4 | **Speed limits** as a function of robot effective mass for each body region | Quick lookup of maximum relative speed |

The effective mass of a body region combines the mass of that region with the effects of the connected body, and spring constants are generally higher where the tissue over bone is thin, [Inference] because a stiffer region reaches the pain threshold at a smaller compression.

As one concrete reference row, a published analysis of the model quotes hands and fingers as having a maximum permissible force of 140 N, an effective spring constant of 75 N/mm, and an effective mass of 0.6 kg. This single row is used in the worked examples below. It is illustrative, and the applicable standard edition gives the authoritative values for every body area, including the pressure limits. Many applications design to avoid head and face contact altogether rather than trying to qualify those regions. [Unverified: confirm how the current edition treats head and face areas.]

### The Two-Body Collision Model

For transient contact, the technical specification (equation A.6) models the body region as a spring with constant $k$ and effective mass $m_H$, striking or struck by a robot with effective mass $m_R$. The reduced mass is

$$\mu = \left(\frac{1}{m_H} + \frac{1}{m_R}\right)^{-1}$$

Equating the kinetic energy of the relative motion to the energy stored in the compressed body region gives

$$\tfrac{1}{2}\,\mu\,v_{rel}^2 = \frac{F^2}{2k}\quad\Rightarrow\quad F_{max} = v_{rel}\sqrt{k\,\mu},\qquad v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

and the energy that the body region may absorb at the force limit is

$$E_{max} = \frac{F_{max}^2}{2k}$$

The model is deliberately simple. It uses a single spring constant for the body, which has been pointed out as a simplified contact model, so measurement remains necessary.

#### Effective robot mass

The technical specification allows approximating the effective robot mass statically as half the total mass of the moving robot parts plus the effective payload:

$$m_R \approx \frac{M}{2} + m_L$$

where $M$ is the total mass of the moving parts of the robot and $m_L$ is the effective payload, which includes the **end-effector and the workpiece**. A more detailed description makes the effective mass depend on robot posture and on the direction of impact. In operational-space notation, for a unit impact direction $\mathbf{u}$,

$$m_{eff}(\mathbf{u}) = \left(\mathbf{u}^{T}\,\Lambda^{-1}(\mathbf{q})\,\mathbf{u}\right)^{-1}$$

where $\Lambda(\mathbf{q})$ is the Cartesian (operational-space) inertia matrix at joint configuration $\mathbf{q}$. Using posture-dependent values avoids over-conservative speed limits in favorable postures and under-conservative ones in unfavorable postures.

#### Pressure and contact area

Force alone is not sufficient. The contact pressure is

$$p = \frac{F}{A}$$

and must stay below the pressure limit for the body area. For a given peak force $F = v\sqrt{k\,\mu}$, the speed allowed by the pressure criterion is

$$v \le \frac{p_{max}\,A}{\sqrt{k\,\mu}}$$

The overall allowed speed is the smaller of the force-based and pressure-based values, and for tools with small contact areas the pressure criterion usually dominates.

### Worked Example: Speed Limits for a Tool

Take a robot with moving mass $M = 18\ \text{kg}$ and an end-effector plus workpiece of $m_L = 3\ \text{kg}$:

$$m_R = \frac{18}{2} + 3 = 12\ \text{kg}$$

For the hand and finger model row ($k = 75{,}000\ \text{N/m}$, $m_H = 0.6\ \text{kg}$):

$$\mu = \left(\frac{1}{0.6} + \frac{1}{12}\right)^{-1} \approx 0.571\ \text{kg},\qquad \sqrt{k\,\mu}\approx 207\ \text{N·s/m}$$

- With $F_{max} = 140\ \text{N}$: $v_{rel,max} \approx 0.68\ \text{m/s}$, and the absorbable energy is $E_{max} = 140^2/(2\times 75000) \approx 0.13\ \text{J}$.
- With $F_{max} = 280\ \text{N}$ (an illustrative transient value): $v_{rel,max} \approx 1.35\ \text{m/s}$ and $E_{max} \approx 0.52\ \text{J}$.

If the tool presents a corner with contact area $A = 0.3\ \text{cm}^2$ and the illustrative pressure limit is $200\ \text{N/cm}^2$, the permitted force is $60\ \text{N}$ and the speed limit falls to about $60/207 \approx 0.29\ \text{m/s}$. With a wide pad of $A = 2\ \text{cm}^2$ the pressure criterion would allow about $1.9\ \text{m/s}$, so the force criterion governs. The tool's contact area alone changes the allowed speed by a factor of more than two in this example.

#### Effect of padding (series compliance)

A compliant pad of stiffness $k_{pad}$ in series with the body region gives an effective stiffness

$$k_{eff} = \left(\frac{1}{k} + \frac{1}{k_{pad}}\right)^{-1}$$

With $k_{pad} = 20\ \text{N/mm}$ and $k = 75\ \text{N/mm}$, $k_{eff} \approx 15.8\ \text{N/mm}$, so at the same speed the model's peak force falls to roughly 46% of the unpadded value, and the speed allowed by the 140 N criterion rises from about 0.68 m/s to about 1.47 m/s. This assumes the pad does not bottom out. Once the pad is fully compressed the stiffness returns toward that of the underlying structure. Pad stiffness is also nonlinear and rate dependent, so the benefit must be measured.

### Calculation Sketch in Python

The following script computes the speed limits above and evaluates a set of measured peak forces against a limit using a mean-plus-$k$-sigma criterion. The numbers are illustrative.

```python
import math
import statistics as st

def reduced_mass(m_h, m_r):
    return 1.0 / (1.0 / m_h + 1.0 / m_r)

def v_max_force(F_lim, k, m_h, m_r):
    return F_lim / math.sqrt(k * reduced_mass(m_h, m_r))

def v_max_pressure(p_lim, area_cm2, k, m_h, m_r):
    return p_lim * area_cm2 / math.sqrt(k * reduced_mass(m_h, m_r))

def series_k(k1, k2):
    return 1.0 / (1.0 / k1 + 1.0 / k2)

def evaluate(name, data, limit, k_sigma=3.0):
    mean = st.mean(data)
    s = st.stdev(data)                        # sample standard deviation
    upper = mean + k_sigma * s
    margin = limit / upper
    print(f"{name}: mean={mean:.1f} N s={s:.2f} N upper={upper:.1f} N "
          f"margin={margin:.2f} -> {'PASS' if margin >= 1.0 else 'FAIL'}")

# Illustrative body-region and robot data.
k, m_h = 75000.0, 0.6                         # N/m, kg
M, m_L = 18.0, 3.0                            # kg
m_r = M / 2.0 + m_L                           # effective robot mass

print(f"v_max (140 N)      = {v_max_force(140.0, k, m_h, m_r):.3f} m/s")
print(f"v_max (280 N)      = {v_max_force(280.0, k, m_h, m_r):.3f} m/s")
print(f"v_max (0.3 cm^2)   = {v_max_pressure(200.0, 0.3, k, m_h, m_r):.3f} m/s")
print(f"v_max (padded)     = {v_max_force(140.0, series_k(k, 20000.0), m_h, m_r):.3f} m/s")

peaks = [82, 91, 77, 88, 95, 84, 79, 90, 86, 93]       # N, transient peaks
sustained = [31, 35, 29, 33, 36, 30, 34, 32, 37, 33]   # N, force after 0.5 s
evaluate("transient peak", peaks, limit=280.0)
evaluate("quasi-static (t>0.5 s)", sustained, limit=140.0)
```

**Output**



```
v_max (140 N)      = 0.676 m/s
v_max (280 N)      = 1.353 m/s
v_max (0.3 cm^2)   = 0.290 m/s
v_max (padded)     = 1.474 m/s
transient peak: mean=86.5 N s=5.99 N upper=104.5 N margin=2.68 -> PASS
quasi-static (t>0.5 s): mean=33.0 N s=2.58 N upper=40.7 N margin=3.44 -> PASS
```

The required margin is a project decision. It should cover measurement uncertainty, variation between robot postures and directions, and the consequence of exceeding the limit. A pass at a single posture does not cover the worst case, so measurements are repeated at the most unfavorable positions and orientations.

### Detection Delay, Stiffness, and Force Growth After Contact

If a robot continues to move after contact until a collision is detected and the robot reacts, the body region compresses further and the force keeps growing. With a total delay $t_d$ before the robot stops advancing, the additional compression is approximately $\Delta x = v\,t_d$, so

$$F_{add} \approx k_s\,v\,t_d$$

where $k_s$ is the effective series stiffness of the body region and the robot or tool structure. For $k_s = 75\ \text{N/mm}$, $v = 0.5\ \text{m/s}$, and $t_d = 20\ \text{ms}$, $\Delta x = 10\ \text{mm}$ and the added force would be about 750 N if nothing else limited it. In practice the robot's own compliance, torque limits, and padding reduce this, but the example shows why detection latency, controller stiffness, and soft tool surfaces matter as much as the nominal speed limit. The same idea explains why transient limits are not met merely by the robot "stopping quickly" if its structure remains rigid.

After the initial impact, the force must fall to a value acceptable as a quasi-static load before the contact persists beyond the transient window. The reaction (stop, retract, or compliant back-off) should be designed so that the force does not remain above the quasi-static limit, especially in clamping geometries.

### Methods of Achieving Power and Force Limiting

| Approach | How it limits contact | Notes for tooling |
| --- | --- | --- |
| Inherently limited design | Low moving mass, limited motor torque, compliant joints or series elastic actuators | Light tools preserve the inherent limits |
| Joint torque or current monitoring | Detects external force by comparing measured and expected torque | Needs accurate payload data, including the tool |
| Speed limiting | Enforces monitored speed, sometimes varying with posture and effective mass | Speed at the tool tip governs, not the flange speed |
| Force and torque sensing at the flange | Measures forces at the tool directly | Sensor mass and stiffness add to the tool |
| Tactile or capacitive skins | Detect proximity or contact over the surface | Add thickness and mass, require maintenance |
| Soft covers and pads | Lower stiffness and spread load | Wear, bottoming-out, and hygiene limits |
| Reaction strategies | Stop, retract, or go compliant after contact | Choice depends on clamping risk |
| Zone and path planning | Keep high-energy motions away from sensitive body regions and shared zones | Combine with other modes where contact is not acceptable |

Whichever method is used, the safety function that enforces speed or force needs an adequate performance level, because a failure in the limiting function removes the protection that the threshold analysis assumed.

### Tooling Considerations for PFL

- **Mass and inertia**: payload, tool, and workpiece add to the effective mass and, through the $M/2 + m_L$ approximation, to the speed limits. The effect diminishes when $m_R \gg m_H$, but heavy tools still increase the energy in a collision.
- **Edge radii and contact geometry**: sharp edges concentrate force into small areas. Use generous radii, flat contact faces, and covers.
- **Compliance**: padding and compliant fingertips reduce the effective stiffness and increase contact area.
- **Gripper clamping**: gripper jaws can create quasi-static contact. Limit gripper force and speed and keep total clamping force (gripper force plus robot pressing force) below the quasi-static limit for the body part that can be trapped.
- **Gaps and entrapment**: avoid gaps that can trap fingers or hands, or make them large enough per minimum crush gap rules.
- **Workpiece**: sharp, hot, or heavy workpieces can be the true hazard, even when the tool is benign.
- **Tool changes**: each tool changes mass, geometry, and stiffness, so the PFL analysis and measurements need repeating.
- **Data accuracy**: wrong payload data corrupt torque-based collision detection and the speed limits derived from effective mass.

### Measurement and Validation

PFL claims are verified by measuring force and pressure at representative contact points with calibrated instruments. An industry summary of the 2025 revision describes the same step: set the robot speed so the combined end-effector and part kinetic energy stays within the thresholds for the body region at risk, then verify with force and pressure measurements. One secondary source recommends selecting the force transducer to match the spring constant of the body region being tested.

A typical validation procedure:

1. **List contact scenarios.** Identify reachable contact points on the tool, workpiece, and arm, the relevant body regions, and whether each contact is transient or can clamp.
2. **Select limits.** Take force, pressure, spring constant, and effective mass for each region from the applicable standard edition.
3. **Choose measurement equipment.** Use a force measuring device with adjustable or matched stiffness, and a pressure measurement method (for example pressure-sensitive film or a sensor array). Verify calibration and estimate the measurement uncertainty.
4. **Define test conditions.** Include maximum programmed speeds, the most unfavorable postures and directions, the heaviest payload, and the actual tool and pads.
5. **Measure transient events.** Record peak force and pressure over repeated impacts and compare with transient limits.
6. **Measure sustained force.** Record force after the transient window (clamping scenarios) and compare with quasi-static limits.
7. **Evaluate with margin.** Apply a statistical criterion such as the mean-plus-$k$-sigma rule shown above, plus allowance for instrument uncertainty.
8. **Adjust the design.** Reduce speed, add compliance, enlarge contact area, change gripper force, or alter the layout, then retest.
9. **Document.** Record the setup, instrument calibration, results, and decisions.
10. **Revalidate** after tool, payload, speed, program, or layout changes, and at defined intervals, because pads wear and parameters drift.

```mermaid
flowchart TD
    A["Identify contact scenarios and body regions"] --> B["Take limits from standard: force, pressure, k, m_H"]
    B --> C["Compute model speed limits with tool and payload"]
    C --> D["Check pressure with real tool contact area"]
    D --> E["Set speed and force limits in safety configuration"]
    E --> F["Measure transient peaks at worst-case postures"]
    F --> G["Measure sustained force for clamping cases"]
    G --> H{"Within limits with margin and uncertainty?"}
    H -- "No" --> I["Reduce speed, add compliance, enlarge area, limit gripper force"]
    I --> C
    H -- "Yes" --> J["Document results and release"]
    J --> K{"Tool, payload, speed, program, or layout changed, or pads worn?"}
    K -- "Yes" --> A
    K -- "No" --> J
```

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating the robot's rated TCP force as the contact force | The real force depends on speed, effective mass, geometry, and body region, not on the rated force alone | Use the collision model and measurements |
| Checking only force and ignoring pressure | Small tool features exceed pressure limits | Evaluate pressure with the real contact area at every contact point |
| Using only the transient limit for clamping geometry | Sustained force can exceed the lower quasi-static limit | Evaluate both and design out clamping where possible |
| Static or default payload data | Wrong effective mass, missed collisions, wrong speed limits | Verify payload, center of gravity, and inertia, including after tool changes |
| Single-posture validation | Effective mass and impact direction vary with posture | Test worst-case postures and use posture-dependent limits |
| Ignoring detection delay and stiffness | Force keeps rising after contact | Include reaction time, compliance, and padding in the analysis and tests |
| Padding assumed to be effective without testing | Bottoming-out or aging removes the benefit | Measure with worn and unworn pads, set replacement intervals |
| Copying limit values from secondary tables | Published secondary tables disagree on some values | Take limits from the applicable standard text |
| Forgetting the workpiece | Sharp or hot workpiece causes injury despite a benign tool | Include the workpiece in the contact analysis |
| No revalidation after changes | Evidence no longer represents the system | Define revalidation triggers and records |

Limit values, body-region definitions, and clause references differ by edition and jurisdiction, so every number in this document is illustrative and must be replaced by data from the standard applicable to the project. Measured behavior also varies with robot model, tool, and conditions.

**Conclusion**

Power and force limiting turns collaborative safety into a quantitative engineering problem: identify the body regions that can be contacted, find the force and pressure limits for transient and quasi-static contact, and show with a physical model and measurement that the robot, tool, and workpiece stay under those limits. The tool is a major variable because it sets effective mass, contact area, stiffness, and clamping force. Light, rounded, compliant, force-limited tooling widens the allowable speed range, while sharp or heavy tooling narrows it or rules PFL out. Because the model is simplified, validation by calibrated measurement, with margin and documented revalidation, is what ultimately supports the claim.

**Related Topics**

- Biomechanical Pain-Onset Thresholds and Body Models
- Effective Mass and Operational-Space Inertia of Manipulators
- Collision Detection Using Joint Torque and Motor Current
- Soft Skins, Padding, and Compliant Covers for Robot Tooling
- Force and Pressure Measurement Devices for Collaborative Validation
- Gripper Force Limiting and Clamping Risk
- Safety-Rated Monitored Speed and Force Functions
- Posture-Dependent Speed Limit Computation
- Speed and Separation Monitoring as a Complement to PFL
- Revalidation Planning and Change Control for Collaborative Cells