## Speed, Acceleration, and Dynamic Response


### Overview

Speed, acceleration, and dynamic response characterize how quickly and smoothly an actuator can move a load through a required motion, and how faithfully it can follow a commanded motion profile under control. While force/torque sizing (covered under torque and force sizing calculations) establishes whether an actuator *can* move a load at all, dynamic response analysis establishes whether it can do so at the *required speed, within the required time, and with acceptable overshoot, settling behavior, and repeatability*.

### Speed in Fluid Power Actuators

#### Governing Relationship

For a pneumatic or hydraulic cylinder, average velocity is governed by the volumetric flow rate delivered to the actuator divided by the piston's effective area:

$$v = \frac{Q}{A}$$

Where $v$ is piston velocity, $Q$ is volumetric flow rate reaching the actuator, and $A$ is the effective piston area on the pressurized side.

**Key Points**

- Increasing bore diameter (area) for a fixed flow rate *decreases* achievable speed, since the same volume of air/fluid fills a larger cross-section more slowly for a given linear travel.
- Speed is therefore not set directly by system pressure; pressure determines available force, while flow rate (as limited by valve $C_v$, line sizing, and flow control valve settings) determines speed.
- In practice, achievable cylinder speed is also constrained by the compressibility of air (pneumatic systems) and by the valve and flow-control restriction sizing selected during circuit design, as covered under flow and pressure regulation topics.

#### Pneumatic-Specific Speed Limitations

Because air is compressible, pneumatic cylinder motion is not a simple, instantaneous translation of commanded flow into velocity. The air column between the valve and the piston must first pressurize before net force (and thus acceleration) develops, introducing a response lag not present to the same degree in (much less compressible) hydraulic systems.

[Inference] The magnitude of this compressibility-related lag depends on the trapped air volume, line length, valve response time, and target pressure, so a specific response time figure cannot be stated as a general constant and should be evaluated for the specific circuit layout in question, including via manufacturer sizing software where precision is required.

### Acceleration and Motion Profiles

#### Trapezoidal Velocity Profile

The most common basic motion profile consists of three phases: constant acceleration, constant (cruise) velocity, and constant deceleration.

```mermaid
flowchart LR
    A["Phase 1: Acceleration
(ramp velocity 0 → v_max)"] --> B["Phase 2: Constant Velocity
(cruise at v_max)"]
    B --> C["Phase 3: Deceleration
(ramp velocity v_max → 0)"]
```

For this profile, peak acceleration relates to cruise velocity and the time allotted for the acceleration phase:

$$a = \frac{v_{max}}{t_{accel}}$$

And the distance covered during acceleration:

$$d_{accel} = \frac{1}{2} \times v_{max} \times t_{accel}$$

#### S-Curve (Jerk-Limited) Profile

An S-curve profile adds a controlled rate of change of acceleration (jerk) at the start and end of each acceleration/deceleration ramp, rounding the transitions rather than applying a step change in acceleration.

| Aspect | Trapezoidal Profile | S-Curve Profile |
| --- | --- | --- |
| Acceleration transition | Instantaneous (step change) | Gradual (ramped, jerk-limited) |
| Mechanical stress on load/structure | Higher, due to sudden acceleration onset | Lower, reduces shock loading and vibration excitation |
| Achievable cycle time for a given peak acceleration | Slightly faster (less time "wasted" ramping acceleration itself) | Slightly slower for the same peak acceleration limit |
| Typical use case | Simple pneumatic cylinders, less sensitive mechanical loads | Precision electric servo systems, fragile payloads, structures sensitive to vibration/resonance excitation |

**Key Points**

- Jerk (the derivative of acceleration with respect to time) is the parameter directly responsible for exciting mechanical resonances and inducing wear/fatigue at load-bearing joints and mounts; limiting jerk is a standard technique in precision motion control to reduce vibration and improve positioning settling time.
- Pneumatic cylinders inherently exhibit some natural "softening" of acceleration transitions due to air compressibility and valve/line dynamics, which produces a profile that is not a perfect step-change trapezoid in practice even without deliberate jerk limiting, though this is a byproduct of system physics rather than a deliberately engineered/controlled jerk-limiting feature.

### Dynamic Response Characteristics

#### Response Time

The interval between a command signal being issued (e.g., a solenoid energizing) and the actuator beginning to move, or reaching a specified fraction of final velocity/position. Composed of several sequential delays:

$$t_{response} = t_{valve\ switching} + t_{pressure\ buildup} + t_{mechanical\ breakaway} + t_{acceleration\ to\ target}$$

| Delay Component | Description |
| --- | --- |
| Valve switching time | Time for the DCV spool/poppet to physically shift once commanded (electrical/pneumatic pilot signal delay plus mechanical travel time) |
| Pressure buildup time | Time for air/fluid to pressurize the actuator chamber and connecting lines to a level sufficient to overcome static friction and load resistance |
| Mechanical breakaway | Time/force needed to overcome static friction (stiction) before motion begins, which is generally higher than the friction encountered once motion is underway |
| Acceleration to target | Time for the actuator to reach commanded velocity or position once motion has begun |

#### Overshoot, Settling Time, and Repeatability

For actuators under closed-loop position or force control (most relevant to servo-pneumatic and electric systems, less applicable to simple open-loop bang-bang pneumatic cylinders):

- **Overshoot**: the amount by which the actuator's position/velocity exceeds the final target value before settling, typically expressed as a percentage of the commanded step change.
- **Settling time**: the time required for the response to remain within a specified tolerance band (e.g., ±2% or ±5%) of the final target value after the initial transient.
- **Repeatability**: the variation in final stopping position across multiple identical cycles, distinct from absolute accuracy (how close the average stopping position is to the intended target).

**Key Points**

- Simple open-loop pneumatic cylinders (moving end-to-end between mechanical or cushioned stops) generally do not exhibit "overshoot" in the closed-loop control sense, since final position is set by a physical hard stop or cushion rather than a servo-controlled setpoint; however, impact velocity at the stop and any resulting mechanical rebound are directly analogous dynamic response concerns.
- Cylinder cushioning (adjustable pneumatic deceleration at the end of stroke) is the standard mechanism for managing high-velocity impact in open-loop pneumatic systems, reducing shock loading, noise, and long-term wear at the end caps.
- Closed-loop servo-pneumatic or electric systems can achieve intermediate-position stopping and true overshoot/settling-time behavior, at higher cost and control complexity than simple two-position pneumatic cylinders.

### Diagram: Trapezoidal vs. S-Curve Acceleration Comparison (svg_diagram)

<ns0:svg xmlns:ns0="[http://www.w3.org/2000/svg" viewBox="0 0 640 300">](http://www.w3.org/2000/svg%22%3E)

<ns0:title>Trapezoidal vs. S-Curve Velocity and Acceleration Profiles (svg_diagram)</ns0:title>
<ns0:rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<ns0:text x="320" y="22" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Trapezoidal vs. S-Curve Motion Profiles (svg_diagram)</ns0:text>



<ns0:line x1="50" y1="260" x2="600" y2="260" stroke="#000" stroke-width="1.5" />

<ns0:line x1="50" y1="260" x2="50" y2="40" stroke="#000" stroke-width="1.5" />

<ns0:text x="300" y="285" font-size="11" font-family="Arial">Time</ns0:text>

<ns0:text x="15" y="150" font-size="11" font-family="Arial" transform="rotate(-90 15 150)">Velocity</ns0:text>



<ns0:polyline points="50,220 150,100 350,100 450,220" fill="none" stroke="#1a56db" stroke-width="2.5" />

<ns0:text x="150" y="90" font-size="10" fill="#1a56db" font-family="Arial">Trapezoidal (sharp transitions)</ns0:text>



<ns0:path d="M50,220 C90,220 120,100 150,100 L350,100 C380,100 410,220 450,220" fill="none" stroke="#d64545" stroke-width="2.5" stroke-dasharray="5,3" />

<ns0:text x="380" y="235" font-size="10" fill="#d64545" font-family="Arial">S-Curve (jerk-limited, rounded)</ns0:text>



<ns0:line x1="150" y1="260" x2="150" y2="100" stroke="#999" stroke-dasharray="2,2" />

<ns0:line x1="350" y1="260" x2="350" y2="100" stroke="#999" stroke-dasharray="2,2" />

<ns0:text x="70" y="245" font-size="9" font-family="Arial">Accel</ns0:text>

<ns0:text x="230" y="245" font-size="9" font-family="Arial">Cruise</ns0:text>

<ns0:text x="380" y="245" font-size="9" font-family="Arial">Decel</ns0:text>

</ns0:svg>

### Actuator Technology Comparison for Dynamic Response

| Technology | Typical Response Characteristics |
| --- | --- |
| Pneumatic cylinder (open-loop, standard) | Fast breakaway once pressurized, but response is affected by air compressibility; positioning limited to end-stops or mechanical/cushioned stops unless servo-pneumatic control is added |
| Hydraulic cylinder | Very stiff response due to fluid's low compressibility, capable of precise intermediate positioning under closed-loop control, high force at high speed |
| Electric servo actuator | Highly repeatable, precise closed-loop position/velocity/torque control, programmable motion profiles (including S-curve) natively supported by most modern servo drives |
| Stepper-driven actuator | Good open-loop positioning repeatability at moderate speed, but prone to lost steps/stall under sudden load spikes or excessive acceleration demand without closed-loop feedback |

[Inference] Relative response speed rankings among these technologies depend heavily on specific system sizing (valve/amplifier bandwidth, actuator inertia, controller tuning), so general technology-level statements should be treated as typical tendencies rather than fixed performance guarantees for any specific implementation.

### Worked Example: Required Acceleration from a Motion Specification

**Example**

A pick-and-place task requires a pneumatic cylinder to move 200 mm, reaching a cruise velocity of 0.5 m/s, with acceleration and deceleration phases each limited to 0.1 seconds (trapezoidal profile).

Peak acceleration:

$$a = \frac{v_{max}}{t_{accel}} = \frac{0.5}{0.1} = 5 \text{ m/s}^2$$

Distance covered during acceleration and deceleration phases combined:

$$d_{accel+decel} = 2 \times \left(\frac{1}{2} \times 0.5 \times 0.1\right) = 0.05 \text{ m} = 50 \text{ mm}$$

Remaining distance at constant cruise velocity:

$$d_{cruise} = 200 - 50 = 150 \text{ mm}, \quad t_{cruise} = \frac{0.150}{0.5} = 0.3 \text{ s}$$

Total cycle time for this stroke: $0.1 + 0.3 + 0.1 = 0.5$ seconds. This acceleration value (5 m/s²) then feeds directly into the inertial force term ($F = m \times a$) used in the actuator's force sizing calculation, linking dynamic response requirements directly back to force/torque sizing.

**Related Topics**

- Torque and Force Sizing Calculations
- Load and Duty Cycle Analysis
- Cylinder Cushioning and End-of-Stroke Deceleration
- Servo-Pneumatic Control Systems
- Motion Controller Trajectory Generation (Trapezoidal and S-Curve Algorithms)
- Compressibility Effects and Pneumatic System Response Lag