## Linear Actuator Sizing and Duty Cycle


### Overview

Linear actuator sizing is the systematic process of selecting a motor, transmission mechanism (lead screw, ball screw, belt, rack and pinion, or linear motor), and mechanical components such that the actuator can reliably deliver the required force, speed, and positioning accuracy over its intended operating life. Duty cycle analysis — quantifying how much of the actuator's rated capacity is consumed over a repeating motion profile — is the central discipline linking application requirements to component selection and thermal/mechanical life expectations.

### Load Analysis

**Key Points**

- **Static load**: forces present when the actuator is at rest or moving at constant velocity, including the weight of the load (resolved along the axis of motion for inclined or vertical axes), friction in guides and bearings, and any external process force (cutting force, clamping force, etc.)
- **Dynamic (inertial) load**: additional force required to accelerate or decelerate the moving mass, calculated as $F_{inertial} = m \times a$, where $m$ is total moving mass (load plus carriage, screw/belt effective mass contribution, and reflected motor/coupling inertia) and $a$ is the required acceleration
- **Total peak force** is the sum of static and dynamic components at the worst-case instant in the motion profile, typically during the acceleration phase of a move carrying the heaviest payload against the most unfavorable orientation (e.g., vertical lift against gravity)

$$F_{total} = F_{friction} + F_{gravity} + F_{process} + m \times a$$

### Motion Profile Characterization

**Key Points**

- Most linear actuator moves follow a **trapezoidal velocity profile**: an acceleration ramp, a constant-velocity (cruise) segment, and a deceleration ramp, though very short moves may never reach cruise velocity and instead follow a **triangular profile**
- Key motion profile parameters: travel distance $d$, maximum velocity $v_{max}$, acceleration $a$, and move time $t_{move}$, related for a trapezoidal profile by:

$$d = v_{max}\left(t_{move} - \frac{v_{max}}{a}\right)$$

- Root-mean-square (RMS) torque or force over the full motion profile (including any dwell/idle time between moves) is the key figure of merit for continuous thermal sizing, since instantaneous peak requirements may substantially exceed what a motor can sustain continuously without overheating

$$F_{RMS} = \sqrt{\frac{F_1^2 t_1 + F_2^2 t_2 + \cdots + F_n^2 t_n}{t_{cycle}}}$$

where each $F_i$ and $t_i$ pair represents a distinct force and duration segment of the full cycle (including dwell time at zero or holding force), and $t_{cycle}$ is the total cycle period.

### Duty Cycle Definition and Application

**Key Points**

- **Duty cycle** is most commonly expressed as the ratio of "on time" (actively moving or under load) to total cycle time, expressed as a percentage: $DC = \frac{t_{on}}{t_{cycle}} \times 100\%$
- Motor and actuator continuous ratings (continuous force/torque, continuous current) assume 100% duty cycle at rated ambient temperature; when the actual application duty cycle is lower, some motors/actuators can tolerate proportionally higher peak force during the "on" portion without exceeding thermal limits, subject to the manufacturer's specific duty-cycle-derating curve
- **Intermittent duty ratings** (e.g., S2, S3 classifications common in motor nameplate standards) specify a rated output valid only for a bounded time period or a bounded duty cycle percentage, beyond which thermal limits would be exceeded
- RMS force/torque calculated over the full cycle (including idle/dwell segments) should remain at or below the actuator's continuous rating; peak force during any single segment should remain at or below the actuator's peak (intermittent) rating

[Inference: manufacturer duty-cycle derating curves vary significantly by thermal design, ambient cooling conditions, and mounting (heat-sinking to a metal structure vs. free-standing), so actual permissible duty cycle for a specific installation should be verified against the specific component's thermal datasheet and application notes rather than assumed from generic duty-cycle formulas alone.]

### Sizing Workflow

```mermaid
flowchart TD
    A[Define application requirements: load, travel, speed, accuracy, cycle time] --> B[Characterize motion profile: trapezoidal/triangular, accel, cruise, decel]
    B --> C[Calculate peak force/torque at worst-case orientation and load]
    C --> D[Calculate RMS force/torque over full duty cycle including dwell]
    D --> E[Select transmission mechanism: lead screw / ball screw / belt / rack-pinion / linear motor]
    E --> F[Select motor: peak torque >= peak requirement, continuous torque >= RMS requirement]
    F --> G[Verify mechanical limits: critical speed, buckling, gear/belt tooth strength]
    G --> H{All checks pass?}
    H -->|No| E
    H -->|Yes| I[Finalize: bearing life, thermal margin, safety factor]
```

- **Iterative process**: initial transmission mechanism or motor selection frequently fails a downstream check (critical speed, thermal RMS limit, or mechanical strength), requiring the designer to revisit an earlier step — sizing is rarely a single linear pass
- **Safety factors**: it is standard practice to apply a safety margin (commonly in the range of 1.25–2x, though this varies significantly by industry, application criticality, and applicable standards) to peak force/torque requirements to account for uncertainties in friction estimation, load variation, and manufacturing tolerances. [Inference: the appropriate safety factor is application- and risk-dependent, and safety-critical or regulated applications (e.g., aerospace, medical) typically follow mandated design margins from applicable standards rather than generic engineering rules of thumb.]

### Reflected Inertia and Inertia Matching

**Key Points**

- Moving mass and load inertia, when driven through a transmission mechanism, are "reflected" back to the motor shaft scaled by the square of the mechanism's reduction ratio; for a lead screw, this reflected inertia is:

$$J_{reflected} = m \times \left(\frac{L}{2\pi}\right)^2$$

where $m$ is total linear moving mass and $L$ is the screw lead

- **Inertia ratio** (reflected load inertia divided by motor rotor inertia) is a key servo tuning parameter; commonly cited guidance suggests keeping this ratio below approximately 10:1 for straightforward servo tuning, though well-tuned systems with advanced control algorithms can operate acceptably at higher ratios [Unverified: specific acceptable inertia ratio thresholds vary by servo drive manufacturer, control algorithm sophistication, and required dynamic performance, so this figure should be treated as general guidance rather than a hard engineering limit]
- Excessive inertia mismatch (very high reflected-to-rotor inertia ratio) can make a servo system difficult to tune, leading to overshoot, oscillation, or reduced achievable bandwidth

### Mechanical Life and Bearing Considerations

- **Screw/rail bearing life (L10)**: for ball screws, roller screws, and linear guide bearings, life is typically calculated using the basic dynamic load rating and applied equivalent load per the $L = (C/F)^p \times 10^6$ relation (with exponent $p$ = 3 for ball-type rolling elements, $p$ ≈ 10/3 for roller-type elements per common rolling-element life theory), converted to expected operating hours or travel distance given the known duty cycle and average speed
- **Belt fatigue life**: expressed in total cycles or travel distance, influenced by pulley diameter, tension, and load, as covered under belt-driven actuator design
- **Environmental and duty-cycle interaction**: high ambient temperature, contamination, or misalignment can accelerate wear beyond theoretical calculated life, so calculated figures represent a baseline under controlled/ideal conditions

### Sizing Checklist Summary

| Check | Governing Parameter | Failure Mode if Undersized |
| --- | --- | --- |
| Peak force/torque | Instantaneous max in motion profile | Stall, lost steps, drive fault |
| RMS force/torque (thermal) | Full cycle including dwell | Overheating, thermal shutdown, insulation damage |
| Critical speed (screws) | Unsupported length, end fixity | Resonance, catastrophic vibration |
| Buckling (screws, compression) | Unsupported length, end fixity | Shaft buckling under compressive load |
| Bearing/screw fatigue life | Dynamic load rating vs. applied load | Premature wear, backlash growth, failure |
| Inertia ratio | Reflected load inertia vs. rotor inertia | Poor servo tuning, oscillation |

### Applications Context

Sizing methodology applies uniformly across actuator types covered in this chapter (lead screw, ball screw, roller screw, rack and pinion, belt-driven, linear motor, and voice coil actuators), though the specific governing failure modes differ by mechanism: screw-based systems are frequently critical-speed or buckling limited at long travel, belt systems are typically compliance/fatigue limited, rack and pinion systems are gear-tooth-strength limited, and linear motors/voice coils are almost exclusively thermally (RMS current) limited since there is no mechanical transmission to fail.

### Design Considerations

- **Ambient and mounting thermal conditions**: continuous force/torque ratings assume a specified ambient temperature and often a specified mounting condition (e.g., bolted to a defined heat-sink mass); actual installation conditions that differ from the rating basis require derating
- **Duty cycle estimation accuracy**: real-world duty cycles are often underestimated during initial sizing (unaccounted dwell interruptions, unplanned re-cycling, or higher-than-expected throughput demands later in a product's life); sizing with margin against the initially estimated duty cycle is common practice
- **Standards and classifications**: motor intermittent duty classifications (S1 continuous, S2 short-time, S3 intermittent periodic, etc.) provide a standardized framework for specifying and comparing duty ratings across manufacturers [Unverified: the specific standard framework in use may vary by region/industry and the exact classification a given motor is rated under should be confirmed from its nameplate or datasheet]

**Next Steps**

- Servo Motor Selection and Torque-Speed Curves
- Stepper Motor Torque-Speed Characteristics and Step Loss
- Linear Guide Rail Load and Life Calculations
- Thermal Modeling of Electromechanical Actuators
- Motion Profile Optimization (S-Curve vs. Trapezoidal)
- Safety Factors and Design Margins in Mechanical Actuation