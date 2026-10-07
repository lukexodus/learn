## Force and Torque Sensing


### Overview

Force and torque sensing is the perception capability that allows a robot to measure the mechanical loads acting on it — whether at individual joints, at the wrist/tool interface, or distributed across a contact surface — and is foundational to compliant manipulation, collision detection, and the safety-rated behaviors covered throughout this curriculum's safety and actuation chapters. This item consolidates the sensing technologies and signal-processing techniques underlying force and torque perception, treating it as a perception system in its own right rather than as an incidental property of a specific joint or tool design.

### Sensing Locations in the Kinematic Chain

**Key Points**

- Force and torque information can be acquired at three principal locations along a robot's structure, each with distinct trade-offs: at the joint (measuring torque transmitted through or around the actuator, as covered in torque-controlled joint design), at the wrist (a dedicated 6-axis force/torque sensor between the flange and the end-effector, as covered in end-of-arm tooling), or distributed across a sensorized surface or skin covering the robot's links.
- Joint-level sensing captures the aggregate effect of all forces acting on the arm distal to that joint, requiring inverse dynamics computation to localize and interpret a specific external contact, whereas wrist-level sensing directly measures the net force/torque at a single, well-defined point, simplifying interpretation for tool-tip interactions but providing no information about contacts elsewhere along the arm's links.
- Distributed skin-based sensing is the only approach that can directly localize contact anywhere on the robot's surface without relying on dynamic model inversion, at the cost of significantly higher sensor count, wiring complexity, and calibration burden compared to a small number of discrete joint or wrist sensors.

### Sensing Technologies

#### Strain Gauge-Based Sensors

**Key Points**

- Strain gauges bonded to a precision-machined elastic structure (a flexure) remain the dominant technology for both joint-integrated and wrist-mounted 6-axis force/torque sensors, converting mechanical strain into a proportional change in electrical resistance, typically arranged in Wheatstone bridge configurations to cancel common-mode thermal and bending effects and to improve sensitivity to the specific load component being measured.
- A 6-axis wrist sensor typically uses a cross-beam or similar flexure structure instrumented with multiple strain gauge bridges arranged so that the combination of bridge outputs can be resolved, via a calibration matrix, into the three orthogonal force components and three orthogonal torque components acting at the sensor's reference point.
- Cross-axis coupling — where a load applied purely along one axis produces a small but nonzero signal on other axes due to imperfect flexure geometry or gauge placement — is a key calibration concern for multi-axis strain gauge sensors, typically addressed through a full calibration matrix (rather than treating each axis independently) derived from a controlled multi-axis loading test during manufacturing.

#### Piezoelectric Sensors

**Key Points**

- Piezoelectric materials generate a charge proportional to applied mechanical stress, offering very high bandwidth and stiffness compared to strain-gauge flexures, making them well suited to detecting fast transient events such as impact onset or vibration, though they are fundamentally suited to dynamic (changing) force measurement rather than sustained static load measurement, since the generated charge naturally decays over time under constant load without specialized charge-holding circuitry.
- This dynamic-only characteristic makes piezoelectric sensing a common complement to, rather than a replacement for, strain-gauge-based sensing in applications needing both accurate static force/torque measurement and very fast transient event detection.

#### Capacitive and Optical Sensors

**Key Points**

- Capacitive force sensors measure the change in capacitance between two plates as their separation changes under applied load, offering good sensitivity and relatively simple signal conditioning, and are increasingly used in compact, low-profile force-sensing applications including some tactile/skin sensor implementations.
- Optical force sensing approaches measure the deformation of a compliant, often transparent or semi-transparent structure using embedded light sources and photodetectors (or externally imaged deformation patterns), offering inherent electrical isolation and immunity to electromagnetic interference, a useful property in electrically noisy industrial environments where strain-gauge signal integrity can be a concern.

#### Motor Current-Based Estimation

**Key Points**

- As covered under torque-controlled joint design, motor phase current combined with a dynamic model (including friction and gearbox behavior) can estimate joint torque without a dedicated physical sensor, at the cost of accuracy limitations from unmodeled friction, backlash, and thermal drift in the motor's torque constant.
- This approach effectively repurposes the motor drive's existing current-sensing capability (already present for motor commutation and protection purposes) as a force/torque sensing channel, making it the lowest-incremental-cost option among all approaches discussed here, though generally the least accurate for precise force control applications.

### Signal Processing and Calibration Considerations

**Key Points**

- Raw sensor output must be transformed through a calibration matrix (for multi-axis strain gauge sensors) or a compensation model (for temperature drift, gravity/weight compensation of the tool itself, or motor torque constant variation) before yielding a usable force/torque estimate — an uncalibrated or poorly compensated sensor can introduce systematic bias that is often more problematic for control stability than random measurement noise.
- **Gravity compensation** is a particularly important processing step for wrist-mounted sensors: since the sensor measures the total force/torque at its mounting point, the static weight and center-of-mass offset of any attached tool must be subtracted (as a function of the arm's current orientation) to isolate the actual external contact force from the tool's own gravitational loading — this compensation must be re-calibrated whenever the tool is changed.
- Filtering (typically low-pass filtering of the raw signal) is necessary to reduce sensor and electrical noise, but introduces phase lag that trades against the sensor's effective usable bandwidth for fast control loops — a design tension directly relevant to collision detection response time and to the closed-loop torque control architectures covered in torque-controlled joint design.

$$F_{contact} = F_{measured} - F_{gravity}(\theta, m_{tool}, \mathbf{r}_{cg})$$

where $F_{measured}$ is the raw sensor reading, and $F_{gravity}$ is the computed gravitational load contribution as a function of current arm orientation $\theta$, tool mass $m_{tool}$, and the tool's center-of-mass offset vector $\mathbf{r}_{cg}$.

### Comparative Summary

| Technology | Bandwidth | Static Load Capability | Typical Location | Key Limitation |
| --- | --- | --- | --- | --- |
| Strain gauge | Moderate | Excellent | Joint, wrist | Thermal drift, cross-axis coupling |
| Piezoelectric | Very high | Poor (charge decay) | Wrist, dedicated impact sensors | Not suited to sustained static loads |
| Capacitive | Moderate–High | Good | Compact/skin sensors | Sensitive to environmental humidity/EMI in some designs |
| Optical | Moderate–High | Good | Skin sensors, isolated environments | Higher signal processing complexity |
| Motor current estimation | Depends on control loop | Good (with compensation) | Joint (no added hardware) | Friction/backlash accuracy limits |

### Illustration: Force/Torque Sensing Signal Chain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Force/Torque Sensing Signal Chain (svg_diagram)</text>
<rect x="40" y="120" width="110" height="60" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="95" y="145" text-anchor="middle" font-size="10" fill="white">Flexure +</text>
<text x="95" y="160" text-anchor="middle" font-size="10" fill="white">Strain Gauges</text>
<rect x="190" y="120" width="110" height="60" fill="#9ca3af" stroke="#1f2937" stroke-width="2" />
<text x="245" y="145" text-anchor="middle" font-size="10" fill="black">Wheatstone</text>
<text x="245" y="160" text-anchor="middle" font-size="10" fill="black">Bridge Amp</text>
<rect x="340" y="120" width="110" height="60" fill="#f59e0b" stroke="#1f2937" stroke-width="2" />
<text x="395" y="145" text-anchor="middle" font-size="10" fill="black">Calibration</text>
<text x="395" y="160" text-anchor="middle" font-size="10" fill="black">Matrix (6x6)</text>
<rect x="490" y="120" width="110" height="60" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="545" y="145" text-anchor="middle" font-size="10" fill="white">Gravity Comp</text>
<text x="545" y="160" text-anchor="middle" font-size="10" fill="white">+ Filtering</text>
<path d="M 150 150 L 190 150" stroke="#1f2937" stroke-width="2" marker-end="url(#a16)" />
<path d="M 300 150 L 340 150" stroke="#1f2937" stroke-width="2" marker-end="url(#a16)" />
<path d="M 450 150 L 490 150" stroke="#1f2937" stroke-width="2" marker-end="url(#a16)" />

<text x="95" y="200" text-anchor="middle" font-size="9" fill="black">raw strain (ε)</text>

<text x="245" y="200" text-anchor="middle" font-size="9" fill="black">raw voltages</text>

<text x="395" y="200" text-anchor="middle" font-size="9" fill="black">Fx,Fy,Fz,Tx,Ty,Tz</text>

<text x="545" y="200" text-anchor="middle" font-size="9" fill="black">F_contact</text>

<path d="M 600 150 L 650 150" stroke="#1f2937" stroke-width="2" marker-end="url(#a16)" />
<text x="650" y="145" text-anchor="middle" font-size="9" fill="black">to</text>
<text x="650" y="170" text-anchor="middle" font-size="9" fill="black">control</text>
<text x="650" y="182" text-anchor="middle" font-size="9" fill="black">loop</text>
</svg>

### Sensor Selection and Integration Process

```mermaid
flowchart TD
    A[Define Application Requirement] --> B{Need Contact Localization Across Whole Robot Surface?}
    B -- Yes --> C[Distributed Skin/Tactile Sensing]
    B -- No --> D{Need Fast Transient Impact Detection Only?}
    D -- Yes --> E[Piezoelectric Sensor, Possibly Alongside Strain Gauge]
    D -- No --> F{Precise Static Force at Tool Tip Needed?}
    F -- Yes --> G[Wrist-Mounted 6-Axis Strain Gauge Sensor]
    F -- No --> H{Budget-Constrained, Approximate Torque Sufficient?}
    H -- Yes --> I[Motor Current-Based Estimation]
    H -- No --> J[Joint-Integrated Strain Gauge or Series Elastic Torque Sensing]
    C --> K[Design Calibration and Gravity/Tool Compensation Pipeline]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L[Validate Bandwidth and Noise Against Control Loop Requirements]
```

### Practical Example: Estimating Required Sensor Resolution for a Compliant Insertion Task

Consider a peg-in-hole insertion task requiring detection of a 2 N side-load misalignment force at the tool tip, using a wrist-mounted 6-axis sensor with a rated full-scale force range of 200 N per axis.

Required resolution as a fraction of full scale:

$$\text{Resolution ratio} = \frac{F_{min}}{F_{full-scale}} = \frac{2\ \text{N}}{200\ \text{N}} = 1\%$$

If the sensor's analog-to-digital conversion provides 16-bit resolution across the full-scale range, the raw digital resolution per count is:

$$\Delta F_{count} = \frac{F_{full-scale}}{2^{16}} = \frac{200}{65{,}536} \approx 0.003\ \text{N per count}$$

This gives roughly 650 counts of resolution across the 2 N target signal, suggesting ample raw digitization resolution — meaning in this scenario, achievable measurement accuracy is more likely to be limited by calibration accuracy, cross-axis coupling, and noise floor after filtering than by the sensor's raw digital resolution itself, a common finding when sizing force sensors for fine manipulation tasks. [Inference: this conclusion — that resolution is not the limiting factor — is a reasonable illustrative inference from the specific numbers chosen, not a general claim true of all sensor/task combinations.]

### Trade-offs and Constraints

**Key Points**

- **Sensing location vs. interpretability:** Joint-level sensing requires dynamic model inversion to interpret external contact, wrist-level sensing is simpler to interpret but blind to non-tool contacts, and distributed skin sensing offers the most complete picture at the highest hardware and integration cost — no single location is strictly superior across all applications.
- **Bandwidth vs. static accuracy:** Piezoelectric sensing offers superior transient response but cannot hold a static reading, while strain-gauge sensing offers excellent static accuracy but is comparatively bandwidth-limited by its mechanical flexure and filtering requirements — many demanding applications combine both technologies rather than choosing one exclusively.
- **Calibration burden vs. accuracy:** Achieving high absolute accuracy from any multi-axis force/torque sensor requires a proper cross-axis calibration matrix and ongoing gravity/tool compensation, representing an engineering and maintenance burden that scales with the number of tool changeovers and the required accuracy level.
- **Cost vs. capability:** Motor current-based estimation is essentially free (using existing drive hardware) but offers the lowest accuracy; dedicated wrist or joint sensors add meaningful cost but unlock fine force-controlled manipulation; distributed skin sensing represents the highest cost and complexity tier, justified only when whole-body contact awareness is a genuine application requirement.

### Related Topics / Next Steps

- Torque-Controlled Joint Design (joint-level sensing architectures)
- End-of-Arm Tooling for Collaborative Tasks (wrist F/T sensor integration)
- Power and Force Limiting (PFL) Techniques (sensing as the enabler of PFL compliance)
- Admittance and Impedance Control for Compliant Manipulation
- Tactile and Distributed Skin Sensing for Whole-Body Contact Awareness
- Sensor Fusion Techniques Combining Force/Torque with Vision-Based Perception
- Signal Filtering and Bandwidth Trade-offs in Safety-Critical Control Loops