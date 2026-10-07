## Collision Protection for Welding Torches

### Overview

A welding torch works a few millimeters from fixtures, clamps, and the workpiece, often at high travel speed and in tight joint geometries. One programming error, fixture misplacement, part-dimension variation, or unexpected obstruction can drive the torch into rigid structure. The robot's wrist, the torch neck, the cable assembly, and the **TCP** (Tool Center Point, the reference point at the wire tip or contact-tip end that the robot controller treats as the point it positions) are all at risk.

**Collision protection** is a family of mechanical, pneumatic, magnetic, electrical, and control-based measures. They limit the forces transmitted to the torch and robot during an impact, signal the controller to stop, and let the torch return to a known position so production can resume with minimal recalibration.

Collision protection is primarily **equipment protection**. Unless a device is explicitly designed and validated as a safety function under a risk assessment, it is not a substitute for personnel safeguarding.

### Why Welding Torches Need Dedicated Protection

| Failure mode | Typical cause | Consequence without protection |
| --- | --- | --- |
| Bent or kinked torch neck | Lateral impact on fixture or part | TCP shift, weld defects, torch replacement |
| Wrist or gearbox overload | High-energy impact at full speed | Robot axis damage, long downtime |
| Fractured or crushed consumables | Axial (Z) compression into workpiece | Nozzle, tip, and diffuser replacement, gas leaks |
| Torn cable or conduit liner | Torch jammed while the robot keeps moving | Wire feed faults, water or gas leaks |
| Fixture or part damage | Torch drives into clamp or part | Scrap, fixture re-tooling |
| Undetected TCP shift | Neck bent slightly without stopping | Systematic seam-placement errors, rework |

### Core Terminology

- **Trip threshold (breakaway force or torque):** the load at which the device leaves its seated position and signals a collision. It is usually specified separately for lateral tilt (moment), axial compression (force), and torsion about the torch axis.
- **Overtravel (compliance stroke):** the displacement or angle the device can absorb after tripping before it reaches a hard stop. The robot must stop within this range.
- **Repeatability (re-seating accuracy):** how closely the torch returns to its original position after an event.
- **Reset type:** *auto-reset* devices return to position when the load is removed. *Manual-reset* devices need the operator to reseat them. *Sacrificial* devices (shear pins) need replacement.
- **NC (normally closed) signal loop:** a wiring convention in which the sensor circuit is closed when healthy and opens on collision or wire break, so failures default to a stop.
- **Dress pack:** the set of cables, hoses, and conduit (power cable, wire liner, gas, cooling water, signals) routed along the robot arm to the torch.
- **Tool data:** the mass, center of gravity, and TCP offset stored in the robot controller for the attached tool.

### Position in the Tooling Stack

The collision device sits between the robot wrist flange and the torch, so any impact on the torch, neck, or nozzle loads it before the wrist. An insulating adapter isolates the robot from welding current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img" aria-labelledby="t1">
<title id="t1">Welding Torch Mounting Stack with Collision Sensor (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" stroke="#b0bec5" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#263238">Welding Torch Mounting Stack with Collision Sensor (svg_diagram)</text>
<rect x="100" y="60" width="160" height="36" fill="#9e9e9e" stroke="#37474f" />
<rect x="110" y="96" width="140" height="26" fill="#ffe082" stroke="#37474f" />
<rect x="100" y="122" width="160" height="56" fill="#ffb74d" stroke="#37474f" />
<rect x="125" y="178" width="110" height="28" fill="#90a4ae" stroke="#37474f" />
<path d="M180 206 L180 250 L235 320" stroke="#546e7a" stroke-width="14" fill="none" stroke-linecap="round" stroke-linejoin="round" />
<line x1="235" y1="322" x2="255" y2="350" stroke="#b0bec5" stroke-width="18" stroke-linecap="round" />
<line x1="255" y1="350" x2="262" y2="372" stroke="#263238" stroke-width="2" />
<circle cx="262" cy="374" r="4" fill="#c62828" />
<g stroke="#78909c" stroke-width="1">
<line x1="260" y1="78" x2="325" y2="78" />
<line x1="250" y1="109" x2="325" y2="109" />
<line x1="260" y1="150" x2="325" y2="150" />
<line x1="235" y1="192" x2="325" y2="192" />
<line x1="214" y1="285" x2="325" y2="285" />
<line x1="268" y1="374" x2="325" y2="374" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#263238">
<text x="332" y="82">Robot wrist flange</text>
<text x="332" y="113">Insulating adapter (isolates welding current)</text>
<text x="332" y="154" font-weight="bold">Collision sensor</text>
<text x="332" y="170">breakaway / crash protection</text>
<text x="332" y="196">Torch mount / clamp</text>
<text x="332" y="289">Torch neck</text>
<text x="332" y="378">Wire tip (TCP)</text>
</g>
<line x1="62" y1="340" x2="222" y2="340" stroke="#c62828" stroke-width="3" marker-end="url(#arrF)" />
<text x="62" y="330" font-family="Arial, sans-serif" font-size="13" fill="#c62828">F (lateral impact)</text>
<line x1="45" y1="150" x2="100" y2="150" stroke="#37474f" stroke-dasharray="4 3" />
<line x1="45" y1="152" x2="45" y2="338" stroke="#37474f" marker-start="url(#arrD)" marker-end="url(#arrD)" />
<text x="14" y="250" font-family="Arial, sans-serif" font-size="13" fill="#37474f">L</text>
<rect x="500" y="225" width="285" height="130" fill="#eceff1" stroke="#90a4ae" />
<g font-family="Arial, sans-serif" font-size="13" fill="#263238">
<text x="512" y="247" font-weight="bold">Signals and utilities</text>
<text x="512" y="270">• NC loop to robot crash input</text>
<text x="512" y="290">• Air supply (pneumatic types)</text>
<text x="512" y="310">• Power, wire, gas via dress pack</text>
<text x="512" y="330">• Cable slack for breakaway travel</text>
</g>
</svg>

### Device Types and Operating Principles

#### Spring-Loaded Mechanical (Cone or Ball Seat)

A preloaded spring presses a conical or ball-and-detent interface into a seat. Lateral loads create a moment that tries to tilt the assembly about the seat edge. When the moment exceeds the preload-generated restoring moment, the interface lifts and an internal switch or inductive sensor changes state. Once the load is removed, the spring drives the interface back into the seat.

- Threshold is set by the preload (adjustment screw or spring selection).
- Geometry of the seat determines repeatability.
- Spatter or debris on the seat degrades repeatability and can cause sticking.

#### Pneumatic

Regulated compressed air holds the torch mount against a stop or seat. The trip threshold is proportional to supply pressure, so it can be adjusted with a regulator, or with a proportional valve when different thresholds are needed at different program stages. If air pressure drops, the holding force drops and the torch may sag or trip falsely. If pressure is set too high, the device may not trip before damage occurs.

#### Magnetic

Permanent magnets hold the torch mount on a seat. On impact the mount separates and, after the load is removed, may re-seat by magnetic attraction. The designs are compact and simple. They are sensitive to ferrous spatter and debris on the mating faces. The influence of strong magnets near the arc on arc behavior depends on the design and is best verified per application [Inference].

#### Shear-Pin or Frangible

A sacrificial pin or element fails at a defined load. These devices are simple and inexpensive but one-shot: each trip requires replacement and a full TCP check. They are less common in robotic arc welding than resettable designs.

#### Integrated Breakaway or Clutch Torches

Some torch systems integrate the breakaway mechanism within the torch mounting geometry, which keeps the added tool length small. Reset behavior, thresholds, and sensing vary by manufacturer and model.

#### Electronic and Controller-Based Detection

- **Motor-current or joint-torque monitoring:** the controller estimates expected torque from a dynamic model and flags deviations. No extra hardware or tool length is needed.
- **Force/torque (F/T) sensor at the flange:** measures forces and moments directly. It adds cost and length, and needs gravity and dress-pack compensation.

These methods detect contact but provide **no mechanical compliance**. The torch still absorbs the impact until the robot decelerates. Sensitivity is also reduced by dress-pack drag, high programmed speeds, and model errors in tool data. They are generally used as a complement to a mechanical device, not a replacement.

#### Comparison

| Type | Reset | Threshold adjustment | Typical strengths | Typical limitations |
| --- | --- | --- | --- | --- |
| Spring-loaded | Auto | Preload screw or spring swap | Good repeatability, no utilities | Spatter ingress, spring fatigue |
| Pneumatic | Auto | Regulator pressure | Easily tunable, consistent | Needs air, leaks, sag on pressure loss |
| Magnetic | Auto or manual | Magnet selection | Compact, simple | Debris sensitivity, lower thresholds |
| Shear-pin | Replace | Pin selection | Low cost | One-shot, downtime |
| Controller-based | Software | Software parameters | No added length | No compliance, false trips, limited sensitivity |
| F/T sensor | Software | Software parameters | Direct load measurement | Cost, length, compensation effort |

Specifications, reset behavior, and signal conventions vary by manufacturer and model. Verify against the datasheet.

### Mechanics and Sizing

#### Trip Thresholds

A lateral force $F$ applied at distance $L$ from the device's pivot plane creates a moment at the device:

$$M = F \cdot L$$

The device trips when $M \ge M_{trip}$, so the tip force required to trip it is:

$$F_{trip}(L) = \frac{M_{trip}}{L}$$

A contact near the nozzle (large $L$) trips the device at a lower force than a contact near the torch mount (small $L$). Impacts close to the mount can therefore load the neck more severely before the device responds.

For a simplified preloaded-spring cone seat, with preload force $F_0 = k x_0$ (spring rate $k$, pre-compression $x_0$) acting at effective radius $r$:

$$M_{trip} \approx F_0 \cdot r$$

For a simplified pneumatic design with gauge pressure $p$, effective piston area $A$, and effective lever arm $r$:

$$M_{trip} \approx p \cdot A \cdot r$$

These models neglect friction, seal preload, and spring-rate growth during deflection. The manufacturer's published thresholds and pressure charts take precedence.

#### The Threshold Window

The trip threshold must be high enough to avoid nuisance trips from normal process loads and low enough to protect the weakest component:

$$k_s \cdot M_{load} \le M_{trip} \le \frac{M_{damage}}{k_d}$$

- $M_{load}$ is the maximum expected moment from gravity and acceleration:

$$M_{load} = m \cdot d_{cg} \cdot (g \sin\phi + a_{max})$$

where $m$ is the mass beyond the pivot plane, $d_{cg}$ is the distance from the pivot to the center of gravity, $\phi$ is the torch-axis angle from vertical, and $a_{max}$ is the peak lateral tool acceleration. Adding $g\sin\phi$ and $a_{max}$ is deliberately conservative.

- $M_{damage}$ is the moment at which the neck, mount, or wrist is damaged.
- $k_s$ and $k_d$ are safety factors. Values around 1.5 to 3 are common engineering practice [Inference]; the right values depend on application risk.

**Example**

Given (illustrative values):

- Mass beyond the pivot: $m = 1.8\ \text{kg}$
- CG distance: $d_{cg} = 0.18\ \text{m}$
- Torch horizontal: $\phi = 90^\circ$
- Peak lateral acceleration: $a_{max} = 8\ \text{m/s}^2$
- Torch-tip lever arm: $L = 0.30\ \text{m}$
- Assumed neck damage moment: $M_{damage} = 60\ \text{N·m}$
- Safety factors: $k_s = 2$, $k_d = 2$

$$M_{load} = 1.8 \times 0.18 \times (9.81 + 8) \approx 5.77\ \text{N·m}$$

Lower bound: $2 \times 5.77 \approx 11.5\ \text{N·m}$. Upper bound: $60 / 2 = 30\ \text{N·m}$.

Choosing $M_{trip} = 15\ \text{N·m}$ gives a tip trip force of:

$$F_{trip} = \frac{15}{0.30} = 50\ \text{N}$$

**Conclusion:** a 15 N·m setting sits inside the 11.5 to 30 N·m window.

#### Stopping Distance and Overtravel

After the sensor trips, the robot needs reaction time and deceleration distance to stop. The device must absorb this travel without hitting its hard stops:

$$s_{stop} = v \cdot t_r + \frac{v^2}{2 a_{dec}} \le s_{overtravel}$$

where $v$ is the tool speed toward the obstruction, $t_r$ is the signal-to-stop reaction time, and $a_{dec}$ is the effective deceleration.

**Example**

With $v = 0.5\ \text{m/s}$, $t_r = 0.02\ \text{s}$, $a_{dec} = 5\ \text{m/s}^2$:

$$s_{stop} = 0.5 \times 0.02 + \frac{0.25}{10} = 0.035\ \text{m} = 35\ \text{mm}$$

If the usable overtravel is $s_{overtravel} = 15\ \text{mm}$, solving for the maximum speed gives:

$$v_{max} = -a_{dec} t_r + \sqrt{(a_{dec} t_r)^2 + 2 a_{dec} s_{overtravel}} = -0.1 + \sqrt{0.01 + 0.15} = 0.3\ \text{m/s}$$

**Conclusion:** approach speeds near fixtures and obstructions should be limited to about 300 mm/s in this scenario, or a device with more overtravel selected.

#### Selection Criteria

| Parameter | Consideration |
| --- | --- |
| Torch type and mass | Air- or water-cooled, neck angle, and total mass beyond the pivot set $M_{load}$ |
| Robot payload and wrist limits | The collision device adds mass and length. Check the total tool load against the robot's load diagram |
| Added length | It shifts the TCP farther from the flange and increases wrist moments and access constraints |
| Threshold range and adjustability | Must fit the window between $k_s M_{load}$ and $M_{damage}/k_d$ |
| Overtravel in each axis | Must exceed $s_{stop}$ at the worst-case approach speed |
| Repeatability | Directly impacts TCP recovery, especially with long torches |
| Cable routing | Hollow-wrist pass-through or external dress pack, and slack for breakaway motion |
| Environment | Spatter exposure, radiant heat, dust, available compressed air |
| Electrical isolation | Whether the device includes insulation or needs a separate insulating adapter |
| Tool changer use | Robot-side placement protects all tools. Tool-side placement allows per-torch thresholds |

After installation, update the controller's tool data (mass, center of gravity, TCP offset). Inaccurate load data degrades path accuracy and controller-based collision sensitivity.

### Signal Integration and Control Response

#### Wiring Conventions

- Use an **NC loop** so that a tripped device, a broken wire, or a disconnected connector all produce a stop request.
- Wire the signal to a **dedicated controller input** (collision, external fault, or program-hold input, depending on the robot), because a hardwired path avoids PLC scan latency. A parallel connection to a PLC can provide diagnostics and cell-level logic.
- If the sensor sits on the torch side of the insulating adapter (at weld potential), isolate the signal with a relay or optocoupler, or use a sensor designed for that position.
- Use shielded cable and keep signal wiring separated from weld power cables. High-frequency arc-start noise (for example in TIG) and high welding currents can induce false signals.

#### Response Sequence

On a collision signal, a typical cell response is:

1. Stop robot motion.
2. Drop the arc-enable and wire-feed signals to the power source. Gas post-flow handling follows the power source's configuration.
3. Latch the fault and annunciate it on the HMI.
4. Block automatic restart until the device is reseated, the TCP is verified, and an operator acknowledges.

```mermaid
flowchart TD
    A["Weld path executing"] --> B{"Collision loop opened?"}
    B -- "No" --> A
    B -- "Yes" --> C["Controller stops motion"]
    C --> D["Arc off, wire feed off, gas post-flow"]
    D --> E["Latch fault and annunciate"]
    E --> F["Operator inspects torch, fixture, part"]
    F --> G["Reseat or reset device"]
    G --> H{"TCP check within tolerance?"}
    H -- "Yes" --> I["Resume from defined safe restart point"]
    H -- "Drift, adjustable" --> J["Recalibrate TCP and update tool data"]
    J --> H
    H -- "Damage found" --> K["Replace neck, consumables, or device"]
    K --> J
```

**Example**

The following IEC 61131-3 Structured Text fragment latches a collision event from an NC loop and inhibits welding until the device is reseated and acknowledged. It is a cell-level supplement to, not a replacement for, the robot controller's own crash input.

```iecst
PROGRAM PRG_TorchCollision
VAR_INPUT
    i_LoopHealthy    : BOOL;  // NC loop: TRUE = seated and wiring intact
    i_ResetPB        : BOOL;  // operator acknowledge
END_VAR
VAR_OUTPUT
    q_MotionHold     : BOOL;  // request program hold (backup to hardwired path)
    q_ArcEnable      : BOOL;  // weld power source enable
    q_WireFeedEnable : BOOL;
    q_CollisionFault : BOOL;  // latched fault for HMI
END_VAR
VAR
    tonTrip  : TON;
    rtReset  : R_TRIG;
    bLatched : BOOL;
END_VAR

tonTrip(IN := NOT i_LoopHealthy, PT := T#5MS);
rtReset(CLK := i_ResetPB);

IF tonTrip.Q THEN
    bLatched := TRUE;
END_IF;

// Reset only when physically reseated AND operator acknowledges
IF bLatched AND rtReset.Q AND i_LoopHealthy THEN
    bLatched := FALSE;
END_IF;

q_CollisionFault := bLatched;
q_MotionHold     := bLatched;
q_ArcEnable      := NOT bLatched;
q_WireFeedEnable := NOT bLatched;
```

The debounce time is a trade-off: longer debounce filters vibration but adds response delay. Choose it so that the PLC scan time is shorter than the debounce and the added delay is included in $t_r$.

### Electrical Isolation and the Welding Environment

- **Welding current must return through the work cable, not the robot.** Current flowing through the wrist, bearings, gears, or encoder cabling can pit bearing surfaces and damage electronics. An insulating adapter or flange between the torch and robot prevents this. Some collision devices include insulation, and others need a separate insulator.
- **Verify isolation** after installation and after any crash event. Check the resistance between the torch body and the robot flange using a method and test voltage specified by the manufacturer or site procedure.
- **Avoid bridging the insulation** with metal brackets, conduit clamps, or cable shields.
- **Spatter:** covers, boots, anti-spatter compounds, and purge air protect moving interfaces and seats.
- **Radiant heat:** use heat shields near elastomers, seals, and plastic housings.
- **Coolant:** route water hoses so that a leak does not reach the seat or electrical connectors.
- **Wire touch sensing:** if the cell uses wire or nozzle touch sensing for seam finding, confirm that the collision device and its wiring do not create shunt paths or interfere with the sensing voltage.

### TCP Integrity and Recalibration

Even a device with good repeatability can leave the TCP slightly shifted after re-seating. The tip offset from an angular repeatability error $\varepsilon_\theta$ over torch length $L$ is approximately:

$$\delta_\theta \approx L \cdot \tan(\varepsilon_\theta)$$

Combining with a lateral repeatability error $\varepsilon_{lat}$, assuming the errors are independent:

$$\delta_{TCP} \approx \sqrt{\varepsilon_{lat}^2 + \delta_\theta^2}$$

**Example**

With $L = 0.35\ \text{m}$, $\varepsilon_\theta = 0.1^\circ$ (about $1.745 \times 10^{-3}$ rad), $\varepsilon_{lat} = 0.05\ \text{mm}$:

$$\delta_\theta \approx 0.35 \times 1.745 \times 10^{-3} \approx 0.61\ \text{mm}, \qquad \delta_{TCP} \approx 0.61\ \text{mm}$$

**Conclusion:** the angular term dominates for long torches. Whether 0.6 mm is acceptable depends on joint type, wire diameter, and seam tolerance, so define an application-specific TCP tolerance.

#### Least-Squares TCP Calibration

A common calibration method touches or pivots the tool tip about a fixed point from several orientations. For pose $i$ with flange rotation $R_i$ and flange position $p_i$ in the robot base frame, the fixed point $c$ satisfies:

$$R_i t + p_i = c$$

where $t$ is the unknown TCP offset in the flange frame. Rearranged, each pose gives:

$$\begin{bmatrix} R_i & -I_3 \end{bmatrix} \begin{bmatrix} t \\ c \end{bmatrix} = -p_i$$

Stacking at least three poses with diverse orientations yields an overdetermined linear system solved in the least-squares sense. Poorly varied orientations (for example, rotations about the torch axis only) make the system ill-conditioned.

**Example**

```python
import numpy as np

def calibrate_tcp(R_list, p_list):
    """Pivot calibration: returns TCP offset t (flange frame),
    pivot point c (base frame), per-pose residuals, condition number."""
    A = np.vstack([np.hstack([R, -np.eye(3)]) for R in R_list])
    b = -np.concatenate(p_list)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    t, c = x[:3], x[3:]
    residuals = np.linalg.norm((A @ x - b).reshape(-1, 3), axis=1)
    return t, c, residuals, np.linalg.cond(A)

def classify_tcp_shift(t_ref, t_new, tol_ok=0.3e-3, tol_adjust=1.5e-3):
    """Post-crash decision policy (tolerances are application-specific, in meters)."""
    d = np.linalg.norm(t_new - t_ref)
    if d <= tol_ok:
        return d, "OK: resume production"
    if d <= tol_adjust:
        return d, "ADJUST: update TCP in tool data and re-verify"
    return d, "INSPECT: probable bent neck or worn seat, replace parts"

# --- Self-test with noise-free synthetic data ---
def rot(axis, deg):
    a = np.asarray(axis, float)
    a /= np.linalg.norm(a)
    th = np.radians(deg)
    K = np.array([[0, -a[2], a[1]], [a[2], 0, -a[0]], [-a[1], a[0], 0]])
    return np.eye(3) + np.sin(th) * K + (1 - np.cos(th)) * (K @ K)

t_true = np.array([0.0, 0.0, 0.350])        # m, along torch axis
c_true = np.array([0.800, 0.100, 0.300])    # m, fixed pivot point
R_list = [rot([1,0,0], 30), rot([0,1,0], -25), rot([1,1,0], 40),
          rot([0,1,1], -35), rot([1,0,1], 20)]
p_list = [c_true - R @ t_true for R in R_list]

t_est, c_est, res, cond = calibrate_tcp(R_list, p_list)
print(t_est, c_est, res.max(), cond)
print(classify_tcp_shift(t_true, t_est + np.array([0.0008, 0.0, 0.0])))
```

**Output**

For noise-free data, `t_est` and `c_est` recover `t_true` and `c_true` to within numerical precision, and the residuals are near zero. The final call classifies an injected 0.8 mm shift as "ADJUST" under the example tolerances. With real measurements, residuals reflect touch-up error and robot accuracy, so a large residual indicates a bad measurement set rather than a good calibration.

#### Practical TCP Verification

- Use a fixed reference (a pointer, a bullseye target, or a laser or optical TCP-check device) and compare the tip position from several torch orientations after every collision event and at a defined periodic interval.
- Log the deviation over time. A slowly growing deviation can indicate seat wear or fatigue.
- Check wire stick-out and trim or cut the wire before checking the TCP, since stick-out length directly changes the tip location.

### Installation and Commissioning Procedure

1. **Mechanical fit:** mount the insulating adapter, collision device, and torch to manufacturer torque specifications. Confirm that no metal part bridges the insulation.
2. **Utilities:** connect the signal cable (and air supply with regulator and gauge for pneumatic types). Route the dress pack with enough slack for full breakaway travel in all axes.
3. **Electrical checks:** verify insulation between torch and robot, NC loop continuity, and that the loop opens when the device is manually tilted.
4. **Controller setup:** map the signal to the collision or external-fault input, configure the stop behavior, and update the tool load data and TCP.
5. **Threshold verification:** pull the nozzle laterally with a force gauge at a measured lever arm $L$ and record the trip force. Compare with $F_{trip} = M_{trip}/L$. Repeat in the axial and torsional directions if the device specifies those thresholds.
6. **Stop-response test:** at reduced speed, trigger a controlled trip and confirm that motion stops, the arc and wire feed are disabled, and the fault latches.
7. **Repeatability test:** trip and reseat the device several times, measuring TCP deviation each time, and record the results as a baseline.
8. **Documentation:** record thresholds, pressures, TCP baseline, and test results.

### Programming and Cell-Design Practices

- **Slow down near obstructions.** Use the stopping-distance relationship to set approach speeds that keep $s_{stop}$ within the overtravel.
- **Use safe approach and retract points** away from the fixture, so that recovery moves do not require dragging the torch across the workpiece.
- **Verify paths offline** with a collision-checking simulation that includes the torch, collision device, and dress pack.
- **Design intentional contact operations** (nozzle cleaning, wire cutting, TCP check pins) so they remain within the device's thresholds. Do not bypass the collision sensor to make a routine operation work. If a bypass is ever used, it should be controlled, time-limited, and covered by a risk assessment.
- **Plan restart behavior:** after a crash, resume from a defined safe point, not mid-seam. Inspect the interrupted bead, and plan weld restart overlap to avoid lack of fusion or crater defects.

**Example**

The following vendor-neutral pseudocode shows reduced-speed approach and fault recovery structure:



```
PROC WeldSeam1()
    MoveJ  pSafeAbove,    vFast,     zone50, tTorch   // clear of fixture
    MoveL  pSeamStartOff, vApproach, fine,   tTorch   // reduced speed near clamps
    ArcStart(weldSchedule1)
    MoveL  pSeamEnd,      vWeld,     fine,   tTorch
    ArcEnd()
    MoveL  pRetract,      vApproach, zone10, tTorch
    MoveJ  pSafeAbove,    vFast,     zone50, tTorch
ENDPROC

ON CollisionInputOpen:
    StopMotion()
    ArcOff()
    WireFeedOff()
    SetRecoveryRequired(TRUE)   // blocks auto-restart until TCP check and acknowledge
```

### Maintenance, Inspection, and Troubleshooting

#### Routine Inspection

- **Every shift:** visually inspect the torch neck for bends, the device for spatter buildup, and cables and hoses for wear or tension.
- **Periodically:** run a functional trip test, verify the controller alarm, check the NC loop, and verify the TCP against the reference.
- **Per manufacturer schedule:** measure the trip threshold with a force gauge, replace springs and seals, and check pneumatic regulators, gauges, and fittings for leaks.
- **Logging:** record each collision event with date, program step, and outcome. Repeated events at the same location point to a program or fixture problem.

#### Post-Crash Checklist

1. Make the cell safe and lock out as required.
2. Inspect the torch neck, nozzle, contact tip, diffuser, cables, and liner.
3. Inspect the collision device for debris, damage, or a stuck seat.
4. Verify insulation between torch and robot.
5. Reseat or reset the device and confirm the NC loop closes.
6. Trim the wire, verify the TCP, and run the repeatability check.
7. Inspect the fixture and workpiece for damage or displacement.
8. Run a dry (no-arc) pass at reduced speed before resuming production.

#### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Nuisance trips in normal welding | Threshold too low for dynamic loads, fatigued spring, unstable air pressure, dress-pack drag, electrical noise | Recompute $M_{load}$, raise preload or pressure, re-route the dress pack, improve shielding and separation |
| Device does not trip and neck bends | Threshold too high, seat stuck with spatter, overpressure, contact near the mount | Lower threshold, clean and protect the seat, verify regulator setting, review contact geometry |
| Seam drifts after a trip | TCP shift, bent neck, worn seat | Verify TCP, replace neck or device, re-baseline repeatability |
| Torch sags (pneumatic) | Air loss, leak, blocked supply | Check supply, fittings, and seals |
| Fault stays active after reseating | Debris in seat, misaligned switch, wiring fault | Clean, re-seat, test loop continuity |
| Intermittent faults | Fatigued conductors in the dress pack, corroded connectors | Replace cable, re-terminate, add strain relief |
| Bearing pitting or encoder faults in robot | Stray welding current through the robot | Test and replace insulation, check work-cable return path |
| Porosity after a crash | Damaged nozzle, diffuser, or gas leak | Replace components, check gas path |

### Safety and Standards

- **ISO 10218-1 and ISO 10218-2** cover safety requirements for industrial robots and robot systems. In the United States these are adopted as ANSI/A3 R15.06.
- **ISO/TS 15066** addresses collaborative robot operation. A collaborative welding application still involves a hot, sharp torch, so the risk assessment must address the tool, not only the robot.
- **ISO 13849-1** covers safety-related parts of control systems. A collision sensor is not automatically a safety function. If a risk assessment assigns it a safety role, the circuit needs appropriate architecture and validation.
- **IEC 60204-1** covers electrical equipment of machines, and **IEC 60974-7** covers arc welding torches.
- Collision protection for equipment does not replace guarding, light curtains, or emergency stops for personnel protection.

Applicable requirements depend on jurisdiction, application, and the current edition of each standard. Confirm with the relevant documents and a qualified safety assessor.

### Common Pitfalls

- Sizing the threshold from torch weight alone, ignoring acceleration loads.
- Ignoring the added length and mass of the device in tool data and payload checks.
- Leaving too little cable slack, so the breakaway motion tears the dress pack.
- Running at speeds where the stopping distance exceeds the overtravel.
- Not insulating the torch from the robot.
- Wiring the sensor as normally open, so a broken wire is not detected.
- Resuming production after a trip without a TCP check.
- Permanently bypassing the device to cure nuisance trips instead of fixing the root cause.
- Relying on controller-based detection alone, which offers no mechanical compliance.

**Key Points**

- A collision device absorbs an impact, signals the controller, and lets the torch recover to a known position.
- The trip moment relates to tip force through $F_{trip} = M_{trip}/L$, so contact near the mount produces higher loads before tripping.
- Choose thresholds inside a window: above process loads with a safety factor, below the damage limit of the neck or wrist.
- The robot's stopping distance must fit inside the device's overtravel, which limits approach speed near obstructions.
- Use an NC signal loop wired to a dedicated controller input so wire breaks and trips both stop the cell.
- Electrical isolation between torch and robot is essential to keep welding current out of the robot.
- Angular repeatability errors are amplified by torch length, so verify and recalibrate the TCP after every event.
- Controller-based detection complements, but does not replace, a mechanical device.
- Collision sensors are equipment protection unless validated as part of a safety function.

**Related Topics**

- Torch mounting brackets and adjustable torch necks
- Insulating adapters and stray-current prevention
- Automatic TCP calibration and verification systems
- Robotic torch changers and nozzle cleaning stations
- Wire touch sensing and seam tracking
- Dress pack design and cable management for welding robots
- Hollow-wrist robots and through-arm torch cabling
- Force/torque sensing and collision detection algorithms
- Collaborative robot welding tools and risk assessment
- Preventive maintenance and consumable management for welding cells