## Tracked and Hybrid Locomotion Systems


### Overview

Tracked locomotion replaces discrete wheels with a continuous flexible band (the track) wrapped around two or more sprockets/idlers, distributing the robot's weight over a much larger ground-contact area than wheels. Hybrid locomotion systems combine tracks, wheels, and/or legs within a single platform to capture complementary advantages — typically trading some efficiency on smooth terrain for markedly better performance on loose, soft, uneven, or obstacle-laden ground. Both are common in Autonomous Mobile Robot (AMR) applications such as outdoor inspection, search-and-rescue, agriculture, and military/defense platforms.

### Tracked Locomotion Fundamentals

**Key Points**

- A track system consists of a continuous belt (rubber, rubber-reinforced with steel/fabric, or steel-linked segments) driven by a **drive sprocket**, supported by **idler wheels/rollers**, and tensioned around the chassis perimeter.
- The extended ground-contact **footprint** (versus a wheel's near-point contact) substantially reduces ground pressure (force per unit area), which is the primary reason tracked vehicles perform well on soft, muddy, sandy, or snow-covered terrain where wheels would sink or lose traction.
- Tracks provide inherently higher traction/climbing ability on loose or irregular terrain and can straddle gaps or small obstacles that would stop a comparably sized wheeled robot.
- The trade-offs are **higher friction losses during turning** (skid-steering, described below), generally **lower top speed**, **higher power consumption**, and greater **mechanical wear** on the track and drive components compared to wheels.

### Skid-Steer Kinematics for Tracked Vehicles

Most tracked AMRs steer via **skid-steering**: the left and right track assemblies are driven at independently controlled (and potentially opposite-sign) speeds, and turning is achieved by the resulting speed differential — there is no separate steering mechanism as in wheeled Ackermann systems.

This is kinematically identical in structure to differential-drive wheeled robots, with track linear speed substituting for wheel linear speed. Given left and right track speeds $v_L, v_R$ and track separation (distance between track centerlines) $W$:

$$v = \frac{v_R + v_L}{2}$$



$$\omega = \frac{v_R - v_L}{W}$$

where $v$ is the chassis forward speed and $\omega$ is the chassis yaw rate.

**Key Points**

- Unlike wheeled differential drive, tracked skid-steering involves **substantial lateral scrubbing/slip** along the entire ground-contact length of each track during any turn, since the track cannot pivot to align with the instantaneous turning radius the way a steerable wheel can.
- This scrubbing significantly increases turning resistance and energy consumption, and introduces a **non-negligible, terrain-dependent discrepancy** between the commanded kinematic model above and actual achieved motion — actual turning behavior depends heavily on ground friction coefficient, track-to-ground contact pressure distribution, and vehicle loading.
- Because of this discrepancy, pure kinematic dead-reckoning odometry for tracked skid-steer robots is markedly less accurate than for wheeled differential-drive robots, and AMR implementations commonly rely more heavily on exteroceptive sensors (IMU, LiDAR scan-matching, visual odometry) rather than track-encoder-based dead reckoning alone. [Inference: the degree of odometry error is terrain- and design-dependent rather than a fixed universal constant]

### Track Ground-Pressure Model

A simplified estimate of average ground pressure $P$ under a track compares total weight $F_g$ distributed over the track's ground-contact area:

$$P = \frac{F_g}{2 \cdot L_{\text{track}} \cdot w_{\text{track}}}$$

where $L_{\text{track}}$ is the ground-contact length of one track, $w_{\text{track}}$ is track width, and the factor of 2 accounts for two tracks (left/right). This is compared against a wheeled vehicle of equivalent weight, where ground-contact area per wheel is far smaller, yielding substantially higher localized ground pressure and correspondingly worse performance on soft substrates.

### System Diagram: Skid-Steer Track Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Tracked Skid-Steer Layout (svg_diagram)</text>
<rect x="250" y="120" width="200" height="100" rx="8" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="350" y="175" text-anchor="middle" font-size="13">Chassis</text>

<rect x="150" y="100" width="60" height="140" rx="30" fill="#1f6feb" />
<text x="180" y="90" text-anchor="middle" font-size="12">Left track (v_L)</text>

<rect x="490" y="100" width="60" height="140" rx="30" fill="#1f6feb" />
<text x="520" y="90" text-anchor="middle" font-size="12">Right track (v_R)</text>

<circle cx="180" cy="115" r="12" fill="#333" />
<circle cx="180" cy="225" r="12" fill="#333" />
<circle cx="520" cy="115" r="12" fill="#333" />
<circle cx="520" cy="225" r="12" fill="#333" />
<line x1="210" y1="170" x2="490" y2="170" stroke="#999" stroke-width="2" stroke-dasharray="4,4" />
<text x="350" y="255" text-anchor="middle" font-size="12">W (track separation)</text>

<text x="350" y="300" text-anchor="middle" font-size="11" fill="#555">Turning achieved via v_L ≠ v_R (no separate steering mechanism)</text>

</svg>

### Worked Example: Skid-Steer Turning

**Example**

Given: track separation $W = 0.6\ \text{m}$, left track speed $v_L = 0.8\ \text{m/s}$, right track speed $v_R = 0.4\ \text{m/s}$.

$$v = \frac{0.4 + 0.8}{2} = 0.6\ \text{m/s}$$



$$\omega = \frac{0.4 - 0.8}{0.6} = -0.667\ \text{rad/s}$$

**Output**

The chassis moves forward at 0.6 m/s while yawing at $-0.667\ \text{rad/s}$ (turning toward the slower/right side) — this is the *nominal kinematic* prediction; actual yaw rate achieved on real terrain will typically be attenuated relative to this ideal value due to track scrubbing, with the discrepancy growing on higher-friction surfaces.

### Hybrid Locomotion Systems

Hybrid designs combine two or more locomotion modalities (wheels, tracks, legs) to adaptively select the best mode for current terrain, or to blend properties continuously.

**Common hybrid architectures:**

**Wheel-on-leg / whegs (wheel-legs)**

- Rotating leg-like spokes with curved "toes" act as wheels at low obstacle density and as legs when negotiating stairs or large obstacles, by allowing individual spoke tips to catch on obstacle edges during rotation.
- **Key Points**: Mechanically simpler than fully articulated legs (no per-leg joint control needed in the simplest whegs designs, since each wheg is driven by one rotary actuator), but with reduced adaptability compared to fully articulated legged systems.

**Transformable wheel-track systems**

- Track segments that can retract to expose wheels for smooth terrain (extending track drive efficiency benefits only when needed), or wheels mounted on a track-like flipper arm that can pivot to climb stairs and then rotate flat for normal wheeled rolling.
- **Key Points**: Adds actuators and mechanical complexity for the transformation mechanism itself, and often adds a state-detection/mode-switching control layer to decide when to transform.

**Quadrupedal-wheeled ("wheeled-leg") hybrids**

- Legs terminate in a driven wheel rather than a passive foot; the robot can walk (lift-and-place legs) over rough terrain or roll (keep all wheels on the ground, drive them directly) on smooth terrain, sometimes blending both modes simultaneously.
- **Key Points**: Represents one of the more capable and increasingly common hybrid designs in current-generation AMR/quadruped research and commercial platforms, offering high efficiency on flat ground (via rolling) plus obstacle-crossing capability (via stepping) without needing a full mechanical mode-transformation event.

**Flipper-augmented tracked robots**

- Tracked chassis with additional actuated "flipper" tracks/arms at the front (and sometimes rear) that can pivot to climb stairs, cross gaps, or right the robot after a rollover.
- **Key Points**: Common in search-and-rescue and explosive ordnance disposal (EOD) AMRs (e.g., platforms in the PackBot/Talon lineage), where the flippers provide crucial obstacle-negotiation capability beyond what a flat tracked base alone could achieve.

### Mode-Switching Control Architecture

```mermaid
flowchart TD
    A[Terrain/obstacle sensing: LiDAR, cameras, IMU] --> B[Terrain classifier]
    B --> C{Terrain type}
    C -->|Smooth, flat| D[Rolling mode: wheel/track drive only]
    C -->|Rough, stepped, loose| E[Stepping or flipper-assisted mode]
    C -->|Mixed| F[Blended mode: partial leg lift + rolling]
    D --> G[Low-level actuator commands]
    E --> G
    F --> G
    G --> H[Locomotion hardware: wheels, tracks, legs]
    H --> I[Proprioceptive + exteroceptive feedback]
    I --> B
```

### Comparison Table

| Property | Tracked | Wheeled (general) | Legged | Hybrid |
| --- | --- | --- | --- | --- |
| Ground pressure | Low (large contact area) | Higher (point/line contact) | Variable (discrete footholds) | Variable by mode |
| Soft/loose terrain performance | High | Low–moderate | High (with proper foot design) | High (mode-dependent) |
| Turning energy cost | High (scrubbing losses) | Low (if steerable) | Moderate | Moderate–high |
| Top speed (flat ground) | Low–moderate | High | Low–moderate | Moderate (mode-dependent) |
| Mechanical/control complexity | Moderate | Low | High | Highest |
| Odometry accuracy from proprioception alone | Low | High (differential/Ackermann) | Low–moderate | Variable |

### Practical AMR Design Considerations

**Key Points**

- Track and hybrid systems are typically selected when the deployment environment is known in advance to include soft ground, stairs, rubble, or significant terrain variability that would be prohibitive for a purely wheeled AMR — the added mechanical/control complexity is a deliberate trade against mission capability.
- For indoor, structured, flat-floor AMR applications (the majority of warehouse/logistics deployments), tracked and hybrid systems are generally unnecessary and disadvantageous versus simpler wheeled drives, due to higher cost, higher power draw, and lower achievable speed.
- Track tension maintenance and wear monitoring are recurring maintenance requirements not present in wheeled systems, and should be factored into total cost of ownership and uptime planning for tracked AMR fleets.

**Related Topics**

- Differential drive kinematics
- Legged locomotion fundamentals
- Terrain classification and perception for locomotion mode selection
- Odometry and sensor fusion for skid-steer platforms
- Search-and-rescue AMR platform design
- Actuator and drivetrain selection for high-torque tracked systems