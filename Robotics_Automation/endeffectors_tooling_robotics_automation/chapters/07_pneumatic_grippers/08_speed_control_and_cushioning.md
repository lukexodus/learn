## Speed Control and Cushioning


### Overview

A **pneumatic gripper** is an end-effector that uses compressed air acting on a piston to move its jaws. **Speed control** is the set of methods used to regulate how fast the jaws open and close. **Cushioning** is the set of methods used to decelerate the moving jaws and piston near the end of travel so they do not strike the end stops at full speed.

Uncontrolled jaw motion causes several problems:

- **Part damage:** fast closure can crush, dent, or eject delicate or lightweight parts.
- **Impact wear:** hard collisions at end of stroke fatigue the piston, stops, guides, and linkage.
- **Vibration and noise:** rebound and shock loads disturb the robot and the process.
- **Loss of repeatability:** jaws that bounce at end of stroke settle slowly, and a gripped part can shift.
- **Sensor errors:** shock can disturb magnetic position sensors and cause false switching.

Speed and cushioning must be set together, because a faster jaw needs more deceleration, and slow jaws lengthen cycle time.

**Key Points**

- Jaw speed is set primarily by air flow restriction; grip force is set primarily by pressure.
- Meter-out throttling is the standard method for stable jaw motion.
- Cushioning options include adjustable pneumatic cushions, fixed elastomer bumpers, hydraulic shock absorbers, and external dampers; availability varies by gripper design.
- The energy that must be absorbed grows with the square of jaw speed, so a modest speed reduction gives a large reduction in impact energy.
- Values in this document are illustrative; ratings and behavior vary by manufacturer and model.

```mermaid
flowchart TD
    A[Speed control and cushioning] --> B[Speed control methods]
    A --> C[Cushioning methods]
    A --> D[Tuning and verification]
    B --> B1[Meter-out throttle]
    B --> B2[Meter-in throttle]
    B --> B3[Quick exhaust valve]
    B --> B4[Pressure reduction]
    B --> B5[Proportional flow or pressure valves]
    C --> C1[Adjustable pneumatic cushion]
    C --> C2[Elastomer bumper]
    C --> C3[Hydraulic shock absorber]
    C --> C4[Soft-start and ramped pressure]
    D --> D1[Impact energy check]
    D --> D2[Cycle time measurement]
    D --> D3[Sensor and settle verification]
```

---

### Physics of Jaw Motion

#### Force Balance

For a direct-drive gripper piston, the equation of motion during travel is:

$$m_{eff}\,\ddot{x} = P_1 A_1 - P_2 A_2 - F_f - F_{load}$$

where:

- $m_{eff}$ is the effective moving mass (piston, jaws, fingers, and any part carried with them),
- $x$ is piston displacement,
- $P_1$ is the pressure in the driving chamber and $A_1$ its piston area,
- $P_2$ is the back-pressure in the exhausting chamber and $A_2$ its effective area (reduced by the rod area where relevant),
- $F_f$ is friction, and
- $F_{load}$ is any external load or spring force.

For grippers with wedge, lever, rack-and-pinion, or toggle mechanisms, the piston force is transformed by the linkage, so the effective mass and force at the jaw differ from those at the piston. A first-order simplification refers all quantities to the piston.

#### Steady-State Speed

During the constant-velocity portion of the stroke, acceleration is near zero and speed is governed by how quickly the exhaust chamber can vent. The piston speed is approximately:

$$v = \frac{Q_{out}}{A_2}$$

where $Q_{out}$ is the actual volumetric flow leaving the exhaust chamber at operating conditions. The throttle sets $Q_{out}$, so it sets $v$.

#### Kinetic Energy at End of Stroke

$$E_k = \tfrac{1}{2}\, m_{eff}\, v^2$$

Each gripper size has a maximum permitted impact energy (often given per jaw or per stroke end). Keeping $E_k$ below that limit, with margin, is the central cushioning requirement.

**Example**

A gripper has $m_{eff} = 0.35\ \text{kg}$ (piston, jaws, and fingers). The jaws approach the end stop at $v = 0.5\ \text{m/s}$.

$$E_k = \tfrac{1}{2}\cdot 0.35 \cdot (0.5)^2 = 0.04375\ \text{J}$$

If the speed is doubled to $1.0\ \text{m/s}$:

$$E_k = \tfrac{1}{2}\cdot 0.35 \cdot (1.0)^2 = 0.175\ \text{J}$$

**Output**

Doubling the speed quadruples the impact energy, from about 0.044 J to 0.175 J. If the catalog limit were 0.1 J, the second case would exceed it and would require throttling or added cushioning.

#### Required Stopping Distance and Deceleration

If a cushion decelerates the moving mass uniformly over a distance $d_c$, the average deceleration is:

$$a = \frac{v^2}{2\,d_c}$$

and the average decelerating force is:

$$F_{dec} = m_{eff}\, a = \frac{m_{eff}\, v^2}{2\,d_c}$$

**Example**

Using $m_{eff} = 0.35\ \text{kg}$, $v = 0.5\ \text{m/s}$, and a cushion length $d_c = 5\ \text{mm} = 0.005\ \text{m}$:

$$a = \frac{0.5^2}{2 \cdot 0.005} = 25\ \text{m/s}^2$$



$$F_{dec} = 0.35 \cdot 25 = 8.75\ \text{N}$$

**Output**

An average decelerating force of about 8.75 N acts over the cushion length, which is small compared with a typical piston force of tens to hundreds of newtons. Real cushions have a non-uniform force profile, so peak force differs from the average.

---

### Speed Control Methods

#### Flow Control Valves

Flow control valves restrict air flow to regulate jaw speed.

| Type | Function | Typical Use in Grippers |
| --- | --- | --- |
| Needle valve (bidirectional) | Restricts flow both ways | Simple speed limiting where both directions share one setting |
| One-way flow control (throttle-check) | Restricts flow in one direction, free flow in the other | Standard method: independent speed adjustment per direction |
| Fixed orifice or restrictor | Non-adjustable restriction | Compact, tamper-proof speed setting for series production |
| Pressure-compensated flow control | Holds flow constant despite pressure or load change | Precise, repeatable speed under varying conditions |
| Quick exhaust valve | Vents the chamber directly at the actuator | Faster stroke in one direction |

#### Meter-Out (Exhaust Throttling)

The throttle restricts air leaving the chamber opposite the driving chamber. Back-pressure builds in the exhaust chamber, so the piston moves against an air spring that stabilizes speed against changes in load and friction.

**Advantages**

- Smooth, stable motion with light or variable loads.
- Resists an overrunning load from pulling the jaws faster than intended.
- Well suited to the small, light pistons of grippers.

**Limitations**

- The exhaust chamber must build pressure, so there is a short delay at the start of motion.
- Breakaway (stick-slip) can appear at very low speed settings.

#### Meter-In (Supply Throttling)

The throttle restricts air entering the driving chamber. The pressure behind the piston builds slowly.

**Advantages**

- Simple, and acceptable for small, light, low-friction grippers.
- Useful where back-pressure on the exhaust side would be undesirable.

**Limitations**

- Motion is more sensitive to load and friction; jaws can jerk and stick-slip.
- An overrunning or assisting load can pull the piston ahead of the supply.
- Speed changes with supply pressure.

```mermaid
flowchart LR
    subgraph Meter-Out
    A1[5/2 valve] -->|Free flow via check| B1[Driving chamber]
    C1[Exhausting chamber] -->|Restricted via needle| A1
    end
    subgraph Meter-In
    A2[5/2 valve] -->|Restricted via needle| B2[Driving chamber]
    C2[Exhausting chamber] -->|Free flow via check| A2
    end
```

**Key Points**

- Install throttle-check valves at the actuator ports, not at the valve, so the tubing volume is on the valve side of the restriction and the jaws respond quickly.
- Use a compact **direct-mount (banjo or elbow) flow control** that threads into the gripper port.
- Orient each throttle-check valve according to the manufacturer's marking so that the restriction acts on the intended flow direction.

#### Exhaust Flow Controls on the Valve

A flow control fitted on the valve's exhaust port throttles the exhaust from that port. It is convenient and can reduce component count, but it places the restriction farther from the gripper and does not isolate the tubing volume. It also affects every actuator connected to that exhaust port, so use it only where the valve serves a single gripper.

#### Quick Exhaust Valves

A **quick exhaust valve** at the gripper port vents the chamber directly to atmosphere instead of forcing the air back through the tubing and the directional valve. It speeds up a stroke that would otherwise be slow because of long tubing or small valve exhaust ports.

- Use it on the direction that needs to be fast.
- It removes the back-pressure that meter-out relies on for that direction, so the fast direction has less damping and more impact energy. Pair it with cushioning.
- It can raise the noise level, so add a silencer.

#### Pressure-Based Speed Reduction

Lowering regulator pressure reduces driving force and therefore speed and impact energy. Because it also reduces grip force, it is a poor tool for speed control on its own if the grip force margin is small. It is useful as:

- A **dual-pressure circuit**, with a lower pressure for the approach and closing motion and a higher pressure for clamping.
- A method to reduce the force of the jaws when handling delicate parts.

#### Proportional and Electro-Pneumatic Control

**Proportional flow valves** and **proportional pressure regulators** vary flow or pressure electrically, so the controller can shape the speed profile during the stroke.

- Ramp the pressure or flow at the start and reduce it near the end for a soft landing.
- Store different profiles per part type (recipes).
- Add position feedback for closed-loop or semi-closed-loop operation.

[Inference] Fully closed-loop pneumatic gripper positioning is less common than in electric grippers because of air compressibility and friction; many systems use open-loop profiles with position switches for verification.

#### Soft-Start and Ramped Pressure

A **soft-start valve** brings system pressure up gradually on power-up, so the gripper does not slam open or closed when the circuit is first pressurized. This is particularly relevant after emergency stop recovery when chambers may be exhausted.

---

### Setting Speed: A Worked Example

**Scenario**

A gripper with an exhausting chamber effective area $A_2 = 3.0 \times 10^{-4}\ \text{m}^2$ needs a closing stroke of 12 mm per jaw (piston stroke assumed equal for a direct-drive design). The target closing time is 0.08 s, with a soft landing.

**Step 1: Required average speed**

$$v_{avg} = \frac{0.012}{0.08} = 0.15\ \text{m/s}$$

**Step 2: Required exhaust flow**

$$Q_{out} = v \cdot A_2 = 0.15 \cdot 3.0 \times 10^{-4} = 4.5 \times 10^{-5}\ \text{m}^3/\text{s} = 2.7\ \text{L/min}$$

This is the actual volumetric flow at chamber pressure conditions. Converted to free air at gauge pressure $P_2$ of about 0.1 MPa in the exhaust chamber, the standard flow is roughly $2.7 \cdot \frac{0.2}{0.1} \approx 5.4\ \text{L/min}$ (free air) [Inference: assumes ideal-gas behavior and a steady exhaust pressure].

**Step 3: Choose the throttle**

Pick a small needle throttle whose adjustable range covers a few L/min at the operating pressure. A needle throttle rated for tens of L/min may be too coarse to adjust finely at this low flow; choose a size that puts the desired setting in the middle of the adjustment range.

**Step 4: Impact check**

If the effective mass is 0.25 kg and the jaws reach $v = 0.25\ \text{m/s}$ at end of stroke:

$$E_k = \tfrac{1}{2} \cdot 0.25 \cdot (0.25)^2 = 0.0078\ \text{J}$$

Compare against the gripper's catalog limit for impact energy and confirm that the value is below it with margin.

**Output**

A meter-out throttle setting of a few L/min gives a 0.08 s nominal closing time with about 0.008 J impact energy. Tune on the machine; real closing time includes valve response, tubing fill time, breakaway friction, and a non-constant velocity profile, so measured time is usually longer than the ideal figure.

---

### Cushioning Methods

#### Adjustable Pneumatic Cushions

In a pneumatic cushion, a cushioning plunger on the piston enters a sealed cavity near the end of stroke. The normal exhaust path is closed, so air must escape through an adjustable needle. The trapped air compresses and builds pressure, which decelerates the piston smoothly.

**Characteristics**

- Adjustable with a screw; more restriction gives stronger cushioning but slows the last part of the stroke.
- Effective for high kinetic energy and moderately long cushion lengths.
- Poor cushioning if the adjustment screw is fully open or if the piston speed is very low.
- A built-in check valve lets air enter freely on the return stroke so the piston can accelerate away from the end position.

The pressure build-up in the cushion chamber can be approximated as adiabatic compression:

$$P_c \, V_c^{\gamma} = \text{constant}, \qquad \gamma \approx 1.4$$

As the plunger reduces the cushion volume $V_c$, the pressure $P_c$ rises quickly, providing the decelerating force. The needle valve bleeds off part of that pressure, so the final approach speed is set by the bleed rate.

**Example**

A cushion chamber starts at gauge pressure near zero (absolute 0.1 MPa) with volume $V_1 = 1.0\ \text{cm}^3$. The plunger reduces the volume to $V_2 = 0.6\ \text{cm}^3$, ignoring bleed:

$$P_2 = P_1\left(\frac{V_1}{V_2}\right)^{1.4} = 0.1 \cdot \left(\frac{1.0}{0.6}\right)^{1.4} \approx 0.1 \cdot 2.04 = 0.204\ \text{MPa (absolute)}$$

**Output**

The cushion chamber pressure roughly doubles when its volume is reduced to 60 percent, adding about 0.1 MPa gauge decelerating pressure over the plunger area. Actual behavior depends on bleed rate, heat transfer, and chamber geometry.

#### Elastomer Bumpers (Fixed Cushioning)

A **bumper** is a polyurethane or rubber pad at the end stop. It deforms and stores or dissipates energy.

**Characteristics**

- No adjustment, no air needed.
- Compact and low cost; common on small grippers.
- Lower energy capacity than adjustable pneumatic cushions.
- Elastomer properties change with age, temperature, and wear, so replace as needed.
- Rebound is possible if the elastomer returns much of the absorbed energy; damping composition matters.

#### Hydraulic Shock Absorbers

A **hydraulic shock absorber** (mounted externally as an end stop) uses oil forced through calibrated orifices to convert kinetic energy to heat over a controlled stroke.

**Characteristics**

- High energy capacity, low peak force, and nearly constant deceleration.
- Used on larger grippers, or where large finger mass or speed is involved.
- Adds size and cost, requires proper alignment and mounting.
- Rated for maximum energy per stroke and energy per hour; consult the product catalog.

#### Comparison of Cushioning Methods

| Method | Adjustable | Energy Capacity | Compactness | Typical Application |
| --- | --- | --- | --- | --- |
| Elastomer bumper | No | Low | Very high | Small grippers, light loads |
| Adjustable pneumatic cushion | Yes | Medium | Medium | Medium grippers, general use |
| Hydraulic shock absorber | Sometimes (adjustable types) | High | Lower | Large grippers, heavy fingers, high speed |
| Throttled speed only | Yes | Depends on speed | Not applicable | Light-duty; used with any of the above |
| Soft-landing proportional profile | Programmable | Depends on control | Requires valves and controller | Precise, flexible cells |

**Key Points**

- Cushioning is not a substitute for speed control: it handles the final few millimeters, while throttling handles the whole stroke.
- Combine methods: throttle for overall speed, cushion or bumper for the last stretch of travel.
- The mass that must be decelerated includes finger mass; long or heavy fingers increase energy sharply.

---

### Effect of Fingers, Part Mass, and Geometry

#### Finger Mass and Length

Fingers add to the effective moving mass and, for angular grippers, to the moment of inertia. For rotational motion, the kinetic energy is:

$$E_k = \tfrac{1}{2} J \omega^2$$

where $J$ is the moment of inertia of the jaw and finger about the pivot and $\omega$ is the angular velocity. Doubling finger length roughly quadruples $J$ for a concentrated end mass ($J = m L^2$), so impact energy rises steeply.

**Example**

A finger of mass $m = 0.08\ \text{kg}$ modeled as a point mass at $L = 0.10\ \text{m}$ from the pivot, with angular speed $\omega = 5\ \text{rad/s}$:

$$J = 0.08 \cdot 0.10^2 = 8.0 \times 10^{-4}\ \text{kg·m}^2$$



$$E_k = \tfrac{1}{2} \cdot 8.0 \times 10^{-4} \cdot 5^2 = 0.01\ \text{J}$$

If the finger length doubles to 0.20 m at the same angular speed, $J$ becomes $3.2 \times 10^{-3}\ \text{kg·m}^2$ and $E_k = 0.04\ \text{J}$.

**Output**

Doubling the finger length raises rotational kinetic energy fourfold at the same angular speed. The fingertip linear speed also doubles. Keep fingers as short and light as the application allows; use aluminum, hollow, or ribbed designs.

#### Part Mass

If the part moves with the jaws (for example, during opening while the part is still being held), its mass adds to $m_{eff}$. When the jaws close onto a stationary part, the impact is between the fingertip and the part, not the piston and end stop. A hard, fast contact can crush or mark the part, so the approach speed at the moment of contact matters as much as the end-stop speed.

#### Stroke Length

For a given target time, a long stroke needs higher average speed, which increases impact energy. Use only as much stroke as the part size range needs (see stroke selection guidance in gripper sizing references).

---

### Cycle Time Versus Cushioning Trade-Off

More cushioning and lower speed raise cycle time. A useful decomposition:

$$t_{cycle} = t_{valve} + t_{fill} + t_{travel} + t_{cushion} + t_{settle}$$

where:

- $t_{valve}$ is the valve switching time,
- $t_{fill}$ is the time to pressurize tubing and chamber,
- $t_{travel}$ is the jaw travel time at cruise speed,
- $t_{cushion}$ is the time spent decelerating in the cushion, and
- $t_{settle}$ is the time for oscillations to die out before the process continues.

**Optimization ideas**

- Shorten tubing and use larger fittings to reduce $t_{fill}$.
- Mount the valve on or near the gripper.
- Increase speed on the cruise portion but ensure cushions handle the additional energy.
- Use a cushion length that fits the energy: too long a cushion needlessly extends $t_{cushion}$.
- Set a sensor-based confirmation instead of a fixed delay, so the controller proceeds as soon as the jaws reach position instead of waiting a worst-case time.

**Example**

A cell has a measured $t_{valve} = 10\ \text{ms}$, $t_{fill} = 15\ \text{ms}$, $t_{travel} = 40\ \text{ms}$, $t_{cushion} = 15\ \text{ms}$, and $t_{settle} = 20\ \text{ms}$:

$$t_{cycle} = 10 + 15 + 40 + 15 + 20 = 100\ \text{ms}$$

**Output**

A 100 ms closing time. Reducing $t_{settle}$ by improving cushioning (less rebound) can save more time than pushing cruise speed higher.

---

### Tuning Procedure

```mermaid
flowchart TD
    A[Start: throttles nearly closed, cushions moderately closed] --> B[Set regulator pressure per grip force need]
    B --> C[Cycle gripper slowly, observe motion]
    C --> D{Jaws move smoothly to both ends?}
    D -- No --> E[Open throttle slightly or check friction and supply]
    E --> C
    D -- Yes --> F[Increase speed in small steps by opening throttles]
    F --> G{Slam or bounce at end of stroke?}
    G -- Yes --> H[Close cushion screw or throttle slightly]
    H --> F
    G -- No --> I{Target cycle time reached?}
    I -- No --> F
    I -- Yes --> J[Lock throttles and cushion screws]
    J --> K[Verify sensors, part handling, and repeat 100 cycles]
```

**Steps**

1. **Start conservatively.** Begin with throttles nearly closed and cushioning screws about half open (or as the manual specifies).
2. **Set pressure.** Adjust the regulator to the required grip pressure, then leave it alone during tuning.
3. **Tune each direction separately.** Open and close speeds are independent with throttle-check valves.
4. **Increase speed gradually.** Open the throttle in small steps while observing the end-of-stroke behavior.
5. **Adjust cushioning.** Turn the cushion adjustment toward more restriction (usually clockwise, but confirm in the manual) until the jaws arrive without audible impact, then back off slightly so that they still reach the end reliably without hanging.
6. **Test with the real part.** Verify that the part is not marked, shifted, or ejected at contact.
7. **Lock the settings.** Use lock nuts or tamper-resistant caps.
8. **Validate.** Run a sustained test (for example 100 to 1,000 cycles), and verify that jaw position sensors switch consistently and the settle time is acceptable.

**Key Points**

- Over-tightened cushions cause jaws to stall before reaching the end position; check that the sensor still confirms end of stroke.
- Adjust after any change in supply pressure, finger mass, or tubing length; these all change the balance.
- Record final throttle and cushion positions (turns from closed) in the setup documentation.

---

### Sensing and Verification

- **Magnetic or Hall-effect position sensors** confirm end positions. Shock at end of stroke can produce brief false signals, so apply a short debounce time in the controller.
- **Analog position sensors or multi-position switches** report intermediate positions and can detect mid-stroke stalls.
- **Stroke time monitoring:** the controller measures the time between command and end-of-stroke signal. A drift in that time signals developing problems such as leakage, a clogged silencer, worn seals, or a drifted throttle.

```python
def check_stroke_time(t_cmd_ms, t_signal_ms, nominal_ms=80, tol_ms=25):
    """Flag drift in gripper stroke time as a maintenance indicator."""
    stroke = t_signal_ms - t_cmd_ms
    if stroke > nominal_ms + tol_ms:
        return "SLOW: check throttle, silencer, air supply, seals"
    if stroke < nominal_ms - tol_ms:
        return "FAST: check throttle setting and cushions"
    return "OK"
```

---

### Speed Control in Special Configurations

#### Angular and Pivoting Grippers

Angular grippers convert piston motion to rotation through a linkage. Tip speed depends on finger length, and the linkage changes the effective force and speed with jaw angle. Cushioning is often by built-in stops or elastomer bumpers; long fingers can exceed the rated energy even at modest piston speed, so check catalog finger-length and mass limits.

#### Rack-and-Pinion Synchronized Grippers

The jaws are coupled so that they move symmetrically. The piston mass plus both jaw masses and the rack and pinion inertia must be considered. Backlash in the rack-and-pinion can cause a small rebound at impact.

#### Long-Stroke and Wide-Opening Grippers

Long jaw travel gives the moving mass more distance to accelerate, so end-of-stroke speed can be high. Adjustable cushions or external shock absorbers are common, and stroke-specific limits for speed apply.

#### Three-Position Grippers

Intermediate positions use a mechanical stop or a second cylinder. Approach speed to the intermediate stop should be controlled to avoid overshoot.

#### Multiple Grippers on One Circuit

If two grippers share a valve and tubing, differences in friction and flow can make one move faster. Use matched throttles, symmetric tubing, or independent valves.

---

### Common Problems and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Jaws slam at end of stroke | Throttles too open, cushion open or absent, high effective mass | Throttle down, adjust cushion, shorten fingers, add bumper or absorber |
| Jaws bounce or rebound | Elastomer too resilient, cushion too weak, insufficient damping | Increase cushioning, use a more damped bumper, reduce speed |
| Jaws stall before end of stroke | Cushion over-tightened, throttle too closed, low pressure | Open cushion slightly, open throttle, check pressure |
| Jerky or stick-slip motion at low speed | Meter-in on light load, high seal friction, dry seals | Use meter-out, check seals and grease, avoid extremely low speeds |
| Slow return stroke | Silencer clogged, exhaust restriction, long tubing | Replace silencer, enlarge exhaust path, add quick exhaust |
| Speed varies from cycle to cycle | Pressure droop, temperature change, contaminated needle valve | Stabilize supply, use pressure-compensated flow control, clean needle |
| Speed changed after maintenance | Throttle or cushion screws moved | Re-tune and lock settings, record turns from closed |
| Part ejects or marks on contact | Approach speed too high at contact | Reduce closing speed, use lower pressure during approach, soften fingertip pads |
| False sensor signal at end of stroke | Shock or vibration | Reduce impact, add debounce, re-position sensor |
| Noise at exhaust | Missing silencer, quick exhaust without muffler | Fit silencer |

---

### Safety Considerations

- **Pinch and crush hazards:** even slow jaws generate high force; provide guarding and consider risk assessments, especially in collaborative applications where ISO 10218 and ISO/TS 15066 may apply. Consult current editions.
- **Do not defeat cushions or bumpers** to gain cycle time; verify that impact energy stays within the catalog limit.
- **Lock adjustments** so operators cannot change speed settings accidentally.
- **Fail-safe behavior:** speed controls do not determine what happens on loss of air or power; design the circuit and gripper for the required safe state. Throttles can also slow the loss of retention force after air loss, but that is not a reliable safety method.
- **Depressurize before adjusting** cushion or throttle screws where the manual requires; stored air can move jaws unexpectedly.
- **Stored energy:** springs in spring-return grippers remain loaded even when the system is unpressurized.

---

### Conceptual Diagram

The raw SVG below illustrates a double-acting gripper cylinder with meter-out throttling and an adjustable pneumatic cushion near the end of stroke.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Meter-Out Speed Control and Pneumatic Cushion (svg_diagram)</title>
<rect x="0" y="0" width="780" height="340" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold">Meter-Out Speed Control and Pneumatic Cushion (svg_diagram)</text>

<rect x="200" y="110" width="360" height="90" fill="#cfd8dc" stroke="#37474f" stroke-width="2" />

<rect x="330" y="112" width="24" height="86" fill="#90caf9" stroke="#37474f" />

<rect x="354" y="145" width="260" height="10" fill="#b0bec5" stroke="#37474f" />

<rect x="306" y="145" width="24" height="10" fill="#ef6c00" stroke="#37474f" />
<text x="318" y="100" text-anchor="middle" fill="#ef6c00">Cushion plunger</text>


<text x="270" y="155" text-anchor="middle">Cap chamber</text>

<text x="470" y="185" text-anchor="middle">Rod chamber (exhausting)</text>


<line x1="240" y1="110" x2="240" y2="60" stroke="#1565c0" stroke-width="3" />
<rect x="215" y="42" width="50" height="22" fill="#c8e6c9" stroke="#37474f" />
<text x="240" y="37" text-anchor="middle">Flow ctrl</text>

<line x1="500" y1="200" x2="500" y2="260" stroke="#c62828" stroke-width="3" />
<rect x="475" y="260" width="50" height="22" fill="#c8e6c9" stroke="#37474f" />
<text x="500" y="300" text-anchor="middle">Meter-out throttle</text>

<rect x="60" y="30" width="90" height="50" fill="#ffe0b2" stroke="#37474f" />
<text x="105" y="60" text-anchor="middle">5/2 valve</text>
<line x1="150" y1="55" x2="215" y2="55" stroke="#37474f" stroke-width="2" />

<line x1="290" y1="110" x2="290" y2="85" stroke="#37474f" stroke-width="2" />
<circle cx="290" cy="80" r="6" fill="#fff9c4" stroke="#37474f" />
<text x="290" y="68" text-anchor="middle">Cushion screw</text>

<text x="390" y="325" text-anchor="middle">Throttle sets cruise speed; plunger and screw set end-of-stroke deceleration</text>

</svg>

---

### Practical Design Checklist

- Determine the effective moving mass, including fingers, and the required stroke and cycle time.
- Calculate impact energy at the intended speed and compare with the catalog's permitted value with margin.
- Use one-way flow controls with meter-out throttling, mounted at the gripper ports.
- Use adjustable cushions, bumpers, or shock absorbers matched to energy; pair with throttling.
- Keep fingers short and light; check finger length and mass limits.
- Shorten tubing and place valves near the gripper to reduce fill time and improve repeatability.
- Add quick exhaust only where needed, and compensate with cushioning and silencers.
- Consider proportional valves or dual-pressure circuits for soft landing and recipe-based control.
- Use position sensing with debounce, and monitor stroke time for early fault detection.
- Lock settings after tuning and document them.
- Validate with real parts through a sustained cycle test and recheck after wear-in.

**Conclusion**

Speed control and cushioning determine how a pneumatic gripper moves, lands, and settles. Flow restriction, ideally meter-out at the gripper ports, sets jaw speed; cushions, bumpers, and shock absorbers remove the kinetic energy that remains at end of stroke. Because kinetic energy rises with the square of speed and finger length has a strong effect on inertia, small changes in speed or finger geometry can move a design from safe to overloaded. Good practice pairs calculation against catalog limits with careful on-machine tuning, sensor-based confirmation, and periodic stroke-time monitoring. All numerical examples in this document are illustrative; energy limits, cushion behavior, and adjustment directions vary by manufacturer and model and must be confirmed from current datasheets and validated by testing.

**Related Topics**

- Pneumatic circuit design: directional valves, regulators, flow controls, and exhaust
- Air preparation: filtration, regulation, lubrication, and drying
- Grip force calculation, friction, and safety factors
- Finger and fingertip design for low mass and part protection
- Proportional pressure and flow valves for programmable grip profiles
- Position sensing, stroke-time monitoring, and gripper diagnostics
- Shock absorber and damper sizing (energy per stroke and per hour)
- Fail-safe, spring-close, and self-locking gripper designs
- Angular, parallel, and long-stroke gripper dynamics
- Electric and servo grippers with programmable velocity and force profiles