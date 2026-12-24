## Load and Duty Cycle Analysis


### Overview

Load and duty cycle analysis is the process of characterizing the mechanical demands placed on an actuator over time, in order to select a device (pneumatic, hydraulic, or electric) that can deliver the required force/torque and speed reliably across its expected operating life without overheating, overstressing internal components, or exceeding its rated performance envelope. Two related but distinct questions are addressed: how much load must be moved (load analysis), and how often/how continuously the actuator must work (duty cycle analysis).

### Load Analysis

#### Load Types

| Load Type | Description | Example |
| --- | --- | --- |
| Static load | Constant force/torque with no motion, or force required to simply hold position | Clamping, holding a suspended weight |
| Dynamic load | Force required to accelerate, move, and decelerate a mass | Moving a part from one position to another |
| Overrunning (negative) load | Load that acts in the same direction as motion, tending to accelerate the actuator rather than resist it | A vertical actuator lowering a weight under gravity |
| Resistive (positive) load | Load that opposes the direction of motion | Pushing against friction, spring pre-load, or fluid pressure |
| Impact/shock load | Brief, high-magnitude force from sudden contact or stoppage | End-of-stroke impact against a hard stop without cushioning |

#### Total Force/Torque Requirement

For a linear actuator, the total force requirement is the sum of all resistive components plus the force needed to accelerate the load mass:

$$F_{total} = F_{static} + F_{friction} + (m \times a) + F_{safety margin}$$

Where $m$ is the moved mass, $a$ is the required acceleration, and $F_{safety margin}$ is an application-appropriate design margin.

For rotary actuators, the equivalent torque relationship uses moment of inertia:

$$T_{total} = T_{static} + T_{friction} + (J \times \alpha) + T_{safety margin}$$

Where $J$ is the mass moment of inertia of the rotating load and $\alpha$ is angular acceleration.

**Key Points**

- Static and friction loads are generally straightforward to measure or calculate from the physical system geometry and known friction coefficients.
- Acceleration-related (inertial) force/torque is often the most commonly underestimated component, particularly in high-speed, short-stroke applications where acceleration values are large even though the mass itself may be modest.
- [Inference] The appropriate safety margin percentage varies by industry, application criticality, and internal engineering standards; there is no single universally mandated value, so a specific number should be drawn from the relevant design standard, actuator manufacturer's sizing guidance, or established internal practice for the application in question.

#### Load Diagrams (Motion Profile Analysis)

A load or motion profile plots velocity, acceleration, and force/torque against time (or position) across a full stroke or motion cycle, allowing peak and RMS (root-mean-square) load values to be identified rather than relying on a single worst-case number that may not represent the actual thermal/fatigue duty.

```mermaid
flowchart LR
    A["Define Motion Profile
(position vs. time)"] --> B["Derive Velocity Profile
(first derivative)"]
    B --> C["Derive Acceleration Profile
(second derivative)"]
    C --> D["Calculate Force/Torque
at each time step"]
    D --> E["Identify Peak Force/Torque"]
    D --> F["Calculate RMS Force/Torque
over full cycle"]
    E --> G["Compare Peak vs.
Actuator Peak Rating"]
    F --> H["Compare RMS vs.
Actuator Continuous Rating"]
```

**Key Points**

- Peak force/torque must remain below the actuator's maximum instantaneous rating (or, for pneumatic/hydraulic cylinders, below the force available at the supply/system pressure for the bore size in question).
- RMS force/torque (relevant primarily for electromechanical actuators with thermally-limited continuous ratings) must remain below the actuator's continuous-duty rating to avoid thermal overload over repeated cycling; this concept is less directly applicable to pneumatic cylinders, which are not typically thermally limited in the same way, but remains directly relevant to electric motor-driven actuators.

### Duty Cycle Analysis

#### Definition

Duty cycle is the proportion of a repeating time period during which an actuator is actively working (energized, moving, or under load) versus at rest, typically expressed as a percentage:

$$\text{Duty Cycle} (\%) = \frac{t_{on}}{t_{on} + t_{off}} \times 100$$

Where $t_{on}$ is active/working time and $t_{off}$ is rest/idle time within one representative cycle.

#### Duty Cycle Classifications (as commonly applied to motors and actuators, per IEC 60034-1 style duty types)

| Duty Type | Description |
| --- | --- |
| S1 – Continuous duty | Operates at a constant load for a period long enough to reach thermal equilibrium; no rest period |
| S2 – Short-time duty | Operates at constant load for a defined limited time, followed by a rest period sufficient to return to ambient temperature before the next cycle |
| S3 – Intermittent periodic duty | Repeating cycles of load and rest, where rest time is insufficient to reach ambient temperature, but the pattern is regular and repeating |
| S4/S5/S6+ | Further intermittent classifications incorporating starting current effects, electric braking, or continuous operation with intermittent loading — increasingly specific to electric motor applications |

[Inference] The full S1-S9 classification system is defined for electric motors per IEC 60034-1; while the underlying duty-cycle concept (on-time vs. off-time, thermal equilibrium) is broadly transferable to actuator selection generally, the specific S-code system itself is most directly and formally applicable when the actuator in question is (or is driven by) an electric motor, and pneumatic/hydraulic cylinder duty is more commonly described directly in cycles-per-minute and percentage on-time rather than by S-code classification.

#### Practical Duty Cycle Metrics for Pneumatic/Hydraulic Actuators

Since pneumatic and hydraulic cylinders are less commonly thermally limited in the electric-motor sense, duty is typically characterized instead by:

- **Cycles per minute (or per hour)**: raw actuation frequency.
- **Percentage on-time**: proportion of time the actuator is actually in motion or under pressure versus dwelling.
- **Total cycle count over service life**: relevant to seal wear, fatigue life of mechanical linkages, and scheduled maintenance intervals.

**Key Points**

- High-cycle-rate pneumatic applications place increased wear demands on dynamic seals (piston seals, rod seals) and on the directional control valve's spool/seals, since each cycle represents a full wear event regardless of thermal loading.
- Compressed air consumption scales directly with cycle rate and cylinder bore/stroke (swept volume per cycle), which becomes a significant factor in overall system energy cost and required compressor/receiver sizing at high duty cycles.
- For hydraulic and electric actuators, sustained high duty cycle can raise fluid or motor winding temperature respectively, which is where the S1-S9 style continuous/intermittent thermal classification becomes directly relevant.

### Combined Load-Duty Cycle Actuator Selection Process

```mermaid
flowchart TD
    A["Characterize the Load:
mass, friction, orientation,
overrunning vs. resistive"] --> B["Define the Motion Profile:
stroke, speed, acceleration,
dwell times"]
    B --> C["Calculate Peak and RMS
Force/Torque Requirements"]
    C --> D["Define the Duty Cycle:
cycles/min, on-time %,
total expected lifetime cycles"]
    D --> E["Compare Requirements Against
Candidate Actuator Technology
(pneumatic / hydraulic / electric)"]
    E --> F{"Peak within rating?
Duty within thermal/wear limits?"}
    F -->|No| G["Re-select actuator size/type
or revise motion profile"]
    F -->|Yes| H["Proceed to Detailed Sizing
(bore, stroke, gearing, etc.)"]
    G --> C
```

### Diagram: Motion Profile and Force Timing Relationship (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<title>Motion Profile: Velocity and Force vs. Time (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Motion Profile Force Timing (svg_diagram)</text>

<line x1="60" y1="270" x2="600" y2="270" stroke="#000" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#000" stroke-width="1.5" />
<text x="300" y="300" font-size="11" font-family="Arial">Time</text>
<text x="20" y="160" font-size="11" font-family="Arial" transform="rotate(-90 20 160)">Value</text>

<polyline points="60,220 150,140 350,140 440,220" fill="none" stroke="#1a56db" stroke-width="2.5" />
<text x="150" y="130" font-size="10" fill="#1a56db" font-family="Arial">Velocity (accel-const-decel)</text>

<polyline points="60,220 100,80 150,140 350,140 400,80 440,220" fill="none" stroke="#d64545" stroke-width="2.5" stroke-dasharray="4,2" />
<text x="90" y="70" font-size="10" fill="#d64545" font-family="Arial">Peak Force (accel)</text>
<text x="380" y="70" font-size="10" fill="#d64545" font-family="Arial">Peak Force (decel)</text>

<line x1="440" y1="270" x2="560" y2="270" stroke="#666" stroke-width="2.5" />
<text x="460" y="290" font-size="10" fill="#666" font-family="Arial">Dwell (t_off)</text>


<text x="60" y="240" font-size="9" font-family="Arial">t=0</text>

<line x1="440" y1="50" x2="440" y2="270" stroke="#999" stroke-dasharray="2,2" />

<text x="200" y="240" font-size="9" font-family="Arial">Active (t_on)</text>

</svg>

### Worked Example: Duty Cycle Calculation

**Example**

A pneumatic cylinder extends in 0.8 seconds, dwells for 1.2 seconds, retracts in 0.6 seconds, then dwells for 1.4 seconds before repeating.

- Total cycle time: $0.8 + 1.2 + 0.6 + 1.4 = 4.0$ seconds
- Active (moving) time: $0.8 + 0.6 = 1.4$ seconds
- Duty cycle (motion-based): $\frac{1.4}{4.0} \times 100 = 35\%$
- Cycle rate: $\frac{60}{4.0} = 15$ cycles/minute

This 15 cycles/minute rate, sustained continuously, would then be checked against the cylinder and valve manufacturer's rated maximum cycling frequency and expected seal service life at that rate, since sustained high-frequency cycling is a primary driver of scheduled maintenance intervals for pneumatic actuators.

### Selection Impact Summary by Actuator Technology

| Technology | Primary Load/Duty Sensitivity |
| --- | --- |
| Pneumatic cylinder | Cycle count (seal wear), air consumption scaling with cycle rate and bore, less thermally limited |
| Hydraulic cylinder | Similar cycle-wear pattern to pneumatic, plus fluid heating under sustained high-duty/high-pressure operation |
| Electric (servo/stepper) actuator | RMS torque/current relative to continuous rating, motor winding thermal limits, duty classified per S1-S9 style ratings |

**Related Topics**

- Cylinder Force and Speed Calculations
- Actuator Technology Comparison (Pneumatic vs. Hydraulic vs. Electric)
- Seal Wear and Maintenance Scheduling for Fluid Power Actuators
- Motor Sizing and Thermal Class Ratings (IEC 60034)
- Motion Profile Design (Trapezoidal and S-Curve Profiles)
- Compressed Air System Sizing for Cyclic Demand