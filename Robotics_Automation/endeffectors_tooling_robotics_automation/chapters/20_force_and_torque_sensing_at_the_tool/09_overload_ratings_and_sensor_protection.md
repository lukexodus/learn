## Overload Ratings and Sensor Protection

### Overview

An **overload rating** is the manufacturer's specification of how much load a force/torque (F/T) sensor can withstand *beyond its measurement range* without permanent damage or a lasting shift in calibration. **Sensor protection** is the collection of mechanical, electrical, and software measures that keep a sensor's actual loads inside that rating during installation, operation, collisions, and maintenance.

An F/T sensor is built around an elastic flexure whose small, precisely controlled deformation is converted into an electrical signal. The design goal that makes it sensitive (a compliant, strain-concentrating structure) is the same property that makes it fragile. A wrist sensor rated for a few hundred newtons of measurement range can be permanently damaged by a crash that a robot arm shrugs off, since robot arms can produce far larger forces and torques than a sensitive sensor tolerates.

**Key Points**

- Measurement range (full-scale) and overload rating are different specifications. Overload is usually expressed as a multiple of full-scale, and it is specified per axis.
- Overload ratings are typically stated for *single-axis static* loading. Combined loads and dynamic impacts can cause damage below the single-axis figures.
- Torque overload is often the limiting factor at the tool, because a long tool acts as a lever arm that converts modest side force into large bending moment at the sensor.
- Damage may be gradual or invisible: a sensor can appear to work after an overload while carrying a shifted zero, changed sensitivity, or increased crosstalk.
- Protection is layered: design the tool geometry, add mechanical stops or breakaway devices, limit the robot's speed and force, and monitor the signal in software.
- Software monitoring is a supplement to mechanical protection. It reacts only after a load is already present and is limited by sampling rate, latency, and stopping time.

### Specification Vocabulary

| Term | Meaning |
| --- | --- |
| Full-scale range (rated capacity) | The maximum load, per axis, over which the sensor meets its accuracy specification |
| Overload rating | The maximum load, per axis, that can be applied without permanent change in performance, commonly quoted as a percentage or multiple of full-scale |
| Single-axis overload | Overload applied along one axis with other axes near zero |
| Combined loading | Simultaneous loads on several axes; the safe envelope is smaller than the single-axis figures suggest |
| Static overload | A load held for a long time (a sustained crush or lean) |
| Dynamic (impact) overload | A short, high-amplitude load such as a collision, where peak force depends on velocity and stiffness |
| Ultimate (breaking) load | The load at which the structure fails mechanically, well above the overload rating |
| Crosstalk | Signal appearing on one measured axis because of load on another |
| Hysteresis and creep | Small lag and slow drift after loading, which can grow after overload |
| Stiffness | Load per unit deflection, per axis; sets how far the sensor deforms under load |
| Natural frequency | The first structural resonance of the sensor with its mounted tool, which affects bandwidth and impact response |

Manufacturers differ in how they define, test, and present these terms, so read the datasheet's definitions and test conditions rather than assuming.

### Why Overload Occurs

| Cause | Typical mechanism |
| --- | --- |
| Collision or crash | Tool strikes a fixture or part while the robot moves at speed; the peak force is set by speed, stopping distance, and the stiffness of the contact |
| Sustained crushing | The robot pushes against a hard stop or jammed part and the controller keeps increasing effort |
| Tool lever arm | A long tool converts side force $F$ into moment $M = F\,L$ at the sensor |
| Operator abuse | Leaning on the tool, prying, or hitting during hand guiding or setup |
| Mounting and handling | Over-torqued fasteners, dropped sensor, misaligned mounting causing preload |
| Cable strain | Cable tension or a snagged cable applies a force and a torque at the sensor |
| Dynamic payload | High acceleration of a heavy tool adds inertial load: $F = m\,a$ |
| Thermal stress | Differential expansion between sensor, adapter, and tool imposes a preload |
| Vibration and fatigue | Repeated loading near the limit accumulates damage over many cycles |
| Emergency stops | High deceleration at a stop adds a large inertial load on top of the static payload |

### Load Analysis

#### Lever arm effect

A force $F$ applied at distance $L$ from the sensor's measurement origin produces a moment:

$$M = F\,L$$

**Example**

A sensor has a moment overload rating of 100 N·m and the tool tip is 0.25 m from the sensor origin. A lateral force at the tip reaches the moment limit at:

$$F_{max} = \frac{M_{max}}{L} = \frac{100}{0.25} = 400\ \mathrm{N}$$

If the sensor's force rating were higher than this, the moment limit would govern. Longer tools reduce the safe lateral force proportionally, so a 0.5 m tool would halve it to 200 N.

#### Combined loading

Overload ratings are typically single-axis. A conservative screening check sums the normalized loads across axes:

$$\sum_{i=1}^{6} \frac{\lvert w_i \rvert}{w_{i,\,rated}} \le 1$$

where $w_i$ is the applied component and $w_{i,\,rated}$ is that component's rated value. This is a screening heuristic, not a manufacturer-specified envelope. [Inference] It errs on the conservative side for many designs, but the actual combined-load limits depend on the flexure geometry, so consult the manufacturer for combined-loading guidance where available.

#### Dynamic (impact) loads

Consider a mass $m_t$ (the robot's effective mass at the point of contact) moving at speed $v$ and stopping over a distance $d$ against a contact with stiffness $k$. Treating the stop as a spring compression, the kinetic energy is absorbed by the spring:

$$\tfrac{1}{2} m_t v^2 = \tfrac{1}{2} k\,x^2 \quad\Rightarrow\quad x = v\sqrt{\frac{m_t}{k}}, \qquad F_{peak} = k\,x = v\sqrt{k\,m_t}$$

**Example**

An effective moving mass of 20 kg strikes a rigid contact with effective stiffness $k = 10^6\ \mathrm{N/m}$ at $v = 0.25\ \mathrm{m/s}$:

$$F_{peak} = 0.25 \times \sqrt{10^6 \times 20} = 0.25 \times 4472 \approx 1118\ \mathrm{N}$$

**Output**

Peak force is approximately 1.1 kN, which can exceed the overload rating of a sensor with a full scale of a few hundred newtons even at a modest 0.25 m/s. Because $F_{peak}$ scales with $v$ and $\sqrt{k}$, halving the speed halves the peak force, and adding compliance ahead of the sensor (lowering $k$) reduces it by the square root of the stiffness ratio. This lumped model ignores the sensor's own compliance, damping, and the robot's controller response, so real peaks differ. [Inference] Use it for order-of-magnitude screening and confirm with measurement.

#### Effective stiffness in series

When the sensor, adapter, tool, and contact are in series, the effective stiffness is dominated by the softest element:

$$\frac{1}{k_{eff}} = \sum_i \frac{1}{k_i}$$

Inserting a deliberately compliant element (a compliance device or a rubber bumper) lowers $k_{eff}$ and therefore the peak force for a given collision speed.

#### Inertial load from tool acceleration

At acceleration $a$, a tool of mass $m$ contributes a force $m\,a$ at its center of mass and a moment $m\,a\,r$ about the sensor, where $r$ is the perpendicular distance from the sensor axis. During an emergency stop at deceleration $a_{stop}$, add this term to the static gravity load when checking against rated values.

#### Fatigue

Repeated loading near the rated range can cause fatigue in the flexure and bonded joints. Manufacturers may specify cycle life or recommend a working load below full-scale. [Unverified] A common engineering practice is to keep sustained working loads to a fraction of full-scale to preserve calibration, but the appropriate fraction is sensor-specific, so use the manufacturer's guidance.

### Sensor Selection and Sizing

Choose the full-scale range from the *worst credible peak load*, not from the nominal working load.

1. **Estimate working loads.** Include payload weight, process forces, and inertial terms at maximum acceleration.
2. **Estimate abnormal loads.** Include collision scenarios, emergency stops, and the lever-arm moment from the longest tool.
3. **Compare against the ratings.** Check each axis of force and moment against full-scale and overload.
4. **Weigh the sensitivity trade-off.** A higher-range sensor survives larger loads but has coarser resolution for delicate tasks. A lower-range sensor resolves small forces but is easier to overload.
5. **Add protection to close the gap.** If the required resolution demands a sensitive sensor and abnormal loads exceed its overload rating, rely on mechanical protection rather than selecting a range that sacrifices the task.

| Design pressure | Consequence | Typical response |
| --- | --- | --- |
| Need fine force resolution | Low-range sensor, low overload margin | Add mechanical stops or a breakaway coupling; limit robot speed near contact |
| Need robustness to crashes | High-range sensor, coarser resolution | Accept reduced resolution or use a sensor with built-in overload stops |
| Long or heavy tool | High moment at the sensor | Shorten the tool, increase moment rating, or support the tool separately |
| Fast cycle times | High inertial loads | Choose a higher range and check emergency-stop deceleration |

### Protection Strategies

#### Layer 1: Sensor and mounting design

- **Built-in overload stops.** Some sensors include internal hard stops that limit flexure deflection, which raises the effective overload capacity. Check the datasheet for whether stops are present and for which axes.
- **Correct mounting.** Use the specified fasteners, torque values, and locating features. Mount on flat, clean surfaces. Over-tightening or uneven surfaces preload the flexure and reduce the usable range.
- **Tool geometry.** Keep the tool's center of mass close to the sensor and shorten the lever arm.
- **Cable management.** Provide strain relief and route the cable along the robot with slack, so it cannot pull on the sensor.

#### Layer 2: Mechanical protection devices

| Device | Function | Notes |
| --- | --- | --- |
| Collision sensor (breakaway) | Mechanically deflects or disconnects at a set force or moment and triggers a stop signal | Resets or requires replacement; adds length and compliance |
| Compliance device | Absorbs misalignment and limits transmitted force | Reduces stiffness, which affects accuracy of force measurement at the tool |
| Shear pin or fuse coupling | Sacrificial part that fails before the sensor | Simple and inexpensive but must be replaced after use |
| Mechanical hard stops | Limit relative travel of the tool | Must be placed so loads bypass the sensor once travel is exhausted |
| Compliant bumpers and guards | Lower contact stiffness at likely collision points | Reduces $k$ in the impact model |
| Sensor cover or shroud | Protects against impact, chips, coolant, and dust | Must not load the sensor by rubbing on it |

Placing a collision sensor between the F/T sensor and the tool ensures that an excessive load trips the breakaway device before the F/T sensor sees it. The trip threshold must be set *below* the F/T sensor's overload rating, with margin for the device's own tolerance and reset behavior.

#### Layer 3: Robot and controller limits

- **Speed limits near contact.** Since $F_{peak} \propto v$, slow approach speeds are the most effective single control for limiting impact loads.
- **Force and torque limiting.** Use the robot's built-in force or torque limits, where available, to cap the effort the robot can apply.
- **Workspace and zone limits.** Restrict the tool from entering regions with hard obstacles, or reduce speed in those regions.
- **Motion planning margins.** Keep programmed paths away from fixtures, with approach moves that decelerate before contact.
- **Controlled stopping.** Prefer a controlled stop over an abrupt power cut where the application allows, since abrupt stops raise deceleration and inertial load.

#### Layer 4: Software monitoring

Monitor the compensated wrench and react before or as loads approach the rating.

- **Warning threshold** at a fraction of rated capacity (for example 60 to 80 percent) to flag abnormal operation.
- **Protective threshold** at a higher fraction (for example 80 to 90 percent) to stop or retract the robot.
- **Rate-of-change monitoring** to detect fast-rising loads early.
- **Debounce and hysteresis** so that noise does not cause nuisance stops (see below).
- **Event logging** of any excursion above the warning level, including peak values and timestamps, to build a history for maintenance decisions.

The fractions above are illustrative starting points. [Inference] Appropriate values depend on the sensor, the sampling rate, and the robot's stopping performance, so validate them on the target system.

**Latency limits software protection.** The load can keep rising during detection and stopping time $t_d$ and deceleration. If the load rises at rate $\dot{F}$, the additional load accumulated before the robot stops is approximately:

$$\Delta F \approx \dot{F}\,\left(t_d + t_{stop}\right)$$

The protective threshold must therefore sit below the overload rating by at least this margin. In fast collisions with stiff contacts, $\dot{F}$ can be so large that software cannot react in time, which is why mechanical protection is essential.

(svg_diagram) Layered protection

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" aria-label="Layered sensor protection">
<title>Layered Sensor Protection (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Layered Sensor Protection (svg_diagram)</text>
<rect x="40" y="50" width="680" height="290" rx="10" fill="#f6f6f6" stroke="#333" />
<text x="60" y="72" font-family="sans-serif" font-size="12" font-weight="bold">Layer 4: Software monitoring (warning and protective thresholds, logging)</text>
<rect x="70" y="85" width="620" height="240" rx="10" fill="#eef4ff" stroke="#333" />
<text x="90" y="107" font-family="sans-serif" font-size="12" font-weight="bold">Layer 3: Robot limits (speed, force, workspace, controlled stop)</text>
<rect x="100" y="120" width="560" height="190" rx="10" fill="#eefaee" stroke="#333" />
<text x="120" y="142" font-family="sans-serif" font-size="12" font-weight="bold">Layer 2: Mechanical devices (breakaway, compliance, shear pin, bumpers)</text>
<rect x="130" y="155" width="500" height="140" rx="10" fill="#fff8e6" stroke="#333" />
<text x="150" y="177" font-family="sans-serif" font-size="12" font-weight="bold">Layer 1: Sensor and mounting design (overload stops, mounting, tool geometry, cables)</text>
<rect x="300" y="200" width="160" height="70" rx="8" fill="#fdd" stroke="#333" />
<text x="380" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">F/T sensor</text>
<text x="380" y="250" text-anchor="middle" font-family="sans-serif" font-size="11">protected against overload</text>
</svg>

### Overload Response Logic

```mermaid
flowchart TD
    A[Monitor compensated wrench and normalized load] --> B{Load above warning level?}
    B -->|No| A
    B -->|Yes| C[Log event and flag operator]
    C --> D{Load above protective level for n samples?}
    D -->|No| A
    D -->|Yes| E[Stop or retract robot]
    E --> F[Latch fault and record peak values]
    F --> G{Peak exceeded overload rating?}
    G -->|No| H[Operator review, then reset and resume]
    G -->|Yes| I[Quarantine sensor: inspect and recalibrate before use]
    H --> A
```

### Implementation Example

The following Python sketch monitors normalized load per axis, applies a two-level threshold with debounce, tracks peaks, and latches a fault. It is illustrative and needs adaptation to a specific sensor interface and controller. In production it belongs inside the real-time control cycle.

```python
import numpy as np


class OverloadMonitor:
    """Two-level overload monitor for a 6-axis F/T sensor.

    rated: (6,) full-scale per axis [Fx, Fy, Fz, Mx, My, Mz] in N and N*m
    overload: (6,) overload rating per axis, same units and order
    """

    def __init__(self, rated, overload, warn_frac=0.7, prot_frac=0.85,
                 n_prot=2, use_combined=True):
        self.rated = np.asarray(rated, dtype=float)
        self.overload = np.asarray(overload, dtype=float)
        self.warn_frac = warn_frac
        self.prot_frac = prot_frac      # fraction of the OVERLOAD rating
        self.n_prot = n_prot
        self.use_combined = use_combined
        self._cnt = 0
        self.fault = False
        self.peak_norm = np.zeros(6)    # peak per-axis fraction of overload
        self.peak_combined = 0.0
        self.warn_events = 0

    def reset_fault(self):
        """Call only after operator review. Peaks are kept for maintenance."""
        self.fault = False
        self._cnt = 0

    def update(self, w):
        """w: compensated wrench (6,). Returns 'ok', 'warn', or 'stop'."""
        a = np.abs(np.asarray(w, dtype=float))
        frac_overload = a / self.overload           # fraction of overload rating
        combined = float(np.sum(a / self.overload)) # conservative screening sum

        self.peak_norm = np.maximum(self.peak_norm, frac_overload)
        self.peak_combined = max(self.peak_combined, combined)

        worst = float(np.max(frac_overload))
        if self.use_combined:
            worst = max(worst, combined)

        if self.fault:
            return "stop"

        # Warning level is referenced to full-scale, protective to overload
        warn = bool(np.any(a > self.warn_frac * self.rated))
        prot = worst > self.prot_frac

        self._cnt = self._cnt + 1 if prot else 0
        if self._cnt >= self.n_prot:
            self.fault = True
            return "stop"
        if warn:
            self.warn_events += 1
            return "warn"
        return "ok"

    def needs_inspection(self):
        """True if any recorded peak reached the overload rating."""
        return bool(np.max(self.peak_norm) >= 1.0)


def impact_peak_force(v, m_eff, k):
    """Lumped-model peak force for a spring contact: F = v * sqrt(k * m)."""
    return v * np.sqrt(k * m_eff)


def moment_limited_force(m_rating, lever_arm):
    """Largest lateral tip force before the moment rating is reached."""
    return m_rating / lever_arm
```

**Output**

`update` returns `"ok"` during normal operation, `"warn"` when any axis exceeds the warning fraction of full-scale, and `"stop"` once the protective level (a fraction of the overload rating) has been exceeded for `n_prot` consecutive samples. After a stop, the fault stays latched until `reset_fault()` is called, and `needs_inspection()` reports whether any recorded peak reached the overload rating. The combined-load term is a conservative screening sum, so it can trigger earlier than the manufacturer's own limits. Compensation error and the sampling rate also affect what the monitor actually sees, and a peak shorter than the sampling interval can be missed entirely.

### Detecting and Recovering from Overload

An overload event may leave no visible sign. Check for these symptoms after any suspected crash or excursion:

| Indicator | What to check |
| --- | --- |
| Zero offset shift | Compare unloaded readings against the previous baseline in the same pose and orientation |
| Sensitivity change | Apply a known reference load (a calibrated weight) and compare the reading against expected |
| Increased crosstalk | Load one axis and check for spurious signal on others |
| Hysteresis or creep | Load, unload, and check that the reading returns to zero without lag or drift |
| Gravity compensation drift | Re-run payload identification and see whether mass or center-of-mass estimates changed |
| Noise increase | Log the free-space standard deviation and compare against history |
| Visible or mechanical damage | Inspect the flexure area, connector, cable, and mounting surface for cracks, deformation, or loose parts |

**Recovery steps**

1. **Stop and record.** Note the logged peak values, the robot state, and what happened.
2. **Inspect physically.** Look for damage to the sensor, adapter, tool, and cable, and verify fastener torque.
3. **Re-zero and test.** Check the zero baseline and apply a reference load across multiple axes.
4. **Compare against the previous calibration record.** Any measurable shift beyond specification suggests permanent change.
5. **Decide.** Continue if the checks pass, recalibrate or return to the manufacturer if they marginally fail, and replace if the damage is clear. Where a sensor has been overloaded beyond its rating, the manufacturer may recommend recalibration even if checks appear to pass.

A **baseline record** captured when the sensor is new (zero readings in several orientations, response to a reference weight, noise level) makes these comparisons quantitative rather than subjective.

### Installation and Handling Practices

1. **Handle the sensor as a precision instrument.** Do not drop it, strike it, or use it as a lever or step.
2. **Follow the mounting instructions.** Use the specified bolt sizes, torque, and mating surface flatness. Use locating pins where provided.
3. **Do not load the sensor during assembly.** Avoid twisting the tool onto the sensor by hand in a way that applies torque through the flexure. Hold the sensor's fixed side or use a fixture.
4. **Keep contamination out.** Use covers or seals where chips, coolant, or dust are present, and check the sensor's ingress protection (IP) rating against the environment.
5. **Manage temperature.** Allow the sensor to reach thermal equilibrium before critical measurements, and avoid mounting it where a heat source imposes gradients or preload.
6. **Protect cables and connectors.** Provide strain relief, respect the minimum bend radius, and avoid routing across joints without slack.
7. **Transport with protection.** Use the manufacturer's shipping case or protective plate when transporting or storing.
8. **Check the electrical environment.** Follow the manufacturer's grounding and shielding guidance, since noise and ground loops can look like signal problems and lead to misdiagnosis.

### Safety Considerations

Sensor protection is primarily an equipment-protection topic, but overload events can also be hazardous:

- A sensor failure or tool loosening during motion can release a tool or workpiece.
- A protective stop that depends solely on the F/T sensor is not a safety function unless the sensor and its evaluation are specifically designed and certified for that purpose.
- Where human safety depends on force limiting, use safety-rated functions and verify them against the current editions of applicable standards (for example ISO 10218 and ISO/TS 15066) and the application's risk assessment. Standards and requirements change, so check current documents and local regulations.

Ordinary software thresholds, as in the sketch above, protect equipment and process quality. They should not be treated as the only barrier where injury is possible.

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Sensor damaged despite software limit | Fast impact exceeded the rating before software could stop the robot | Add mechanical protection, lower approach speed, add compliance |
| Zero offset shifted after a crash | Permanent flexure deformation | Inspect, re-zero, verify with reference load, recalibrate or replace |
| Frequent nuisance stops | Thresholds too close to normal working loads, or compensation error | Improve payload identification, add debounce, raise thresholds within safe margin |
| Sensor fails at moment limit | Long tool converts modest lateral force into large moment | Shorten the tool, use a higher moment rating, add support |
| Gradual calibration drift over months | Fatigue, repeated near-limit loads, or thermal cycling | Reduce working load fraction, schedule recalibration, review logged excursions |
| Erratic readings, intermittent saturation | Cable strain, loose connector, or contamination | Secure cable, inspect connectors, add cover |
| Low readings on one axis after overload | Damaged strain gauge or bond | Send for evaluation; do not rely on the axis |
| Breakaway device trips at random | Threshold too low or inertial load from acceleration | Recompute loads including acceleration; adjust the trip level within the sensor's rating |
| Sensor overloaded during setup | Handling or hand guiding with excessive force | Train operators, enable force limits during teaching |

### Design Guidelines

1. Size the sensor from the worst credible peak, and check every axis, especially the moment axes with the longest tool.
2. Treat overload rating as a survival limit, not a working range. Keep normal operation well within full-scale.
3. Use mechanical protection whenever abnormal loads can exceed the overload rating faster than software can react.
4. Set the breakaway or protective threshold below the overload rating with margin for tolerance and latency.
5. Reduce speed and add compliance in any zone where collision is possible.
6. Log every warning and protective event, and use the record to schedule inspection.
7. Capture a baseline calibration record at commissioning and re-check it after any overload event and at regular intervals.
8. Re-identify payload parameters after each tool change, since compensation errors both waste margin and mask real loads.
9. Where people are involved, use safety-rated functions, and do not rely on an F/T sensor and ordinary software alone.

**Conclusion**

Overload ratings describe how much abuse an F/T sensor can survive, but they are single-axis, usually static figures that real collisions can exceed, especially through long tool lever arms and stiff impacts. Effective protection layers sensor and mounting design, mechanical breakaway and compliance devices, robot speed and force limits, and software monitoring. Software alone cannot stop the fastest overloads, so mechanical protection carries the main burden. After any excursion, compare against a baseline record, because damage is often invisible and shows up only as a shifted zero or degraded accuracy.

**Related Topics**

- Payload identification and gravity compensation for F/T sensors
- Contact detection and force thresholds
- Collision detection and reaction strategies
- Compliance devices and remote center compliance
- Sensor calibration, zeroing, and drift management
- Structural resonance, filtering, and sensor bandwidth
- Collaborative robot safety standards (ISO 10218, ISO/TS 15066)
- Tool design for lever arm and mass minimization