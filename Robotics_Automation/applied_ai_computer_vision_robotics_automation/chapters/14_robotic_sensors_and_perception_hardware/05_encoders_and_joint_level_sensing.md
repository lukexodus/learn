## Encoders and Joint-Level Sensing


### Overview

Encoders and joint-level sensors provide a robot with direct measurement of its own mechanical state at each actuated joint — position, and often velocity — forming the most fundamental layer of proprioceptive feedback in a robotic system. Unlike IMUs (which measure inertial motion of a body segment) or force/torque sensors (which measure contact interaction), joint-level encoders measure the internal kinematic configuration of the robot itself: how far a joint has rotated or translated, which is the raw input required for forward kinematics, closed-loop position/velocity control, and calibration of the robot's overall pose.

### Core Encoder Types

**1. Incremental (Relative) Encoders**

Measure relative changes in position by generating a train of pulses as the shaft rotates, without providing an absolute position reference. Common implementations use a rotating disk with alternating transparent/opaque segments and an optical emitter/detector pair (optical incremental encoder), or magnetic pole patterns with a magnetic sensor (magnetic incremental encoder).

- **Quadrature encoding**: uses two output channels (A and B) offset in phase by 90 degrees, allowing both direction of rotation (determined by which channel leads the other) and finer effective resolution (by counting both rising and falling edges of both channels) to be derived from the same physical encoder disk.
- **Key limitation**: because only relative motion is measured, the encoder has no knowledge of absolute position at power-up; the system must perform a homing/calibration routine (moving to a known reference position, often using a dedicated index pulse or physical limit switch) before absolute position tracking is meaningful.

**2. Absolute Encoders**

Provide a unique, distinguishable output value for every distinct position within their measurement range, so that the true absolute position is known immediately upon power-up without requiring a homing routine.

- **Single-turn absolute encoders**: report a unique position within a single full rotation (0-360 degrees).
- **Multi-turn absolute encoders**: additionally track the number of complete revolutions (often via a secondary internal gear train and counter, or a separate magnetic/battery-backed counting mechanism), providing absolute position across multiple full rotations — relevant for joints with more than one full turn of range or for tracking cumulative rotation in continuously rotating joints.
- Common implementations include optical encoders using a specially patterned disk (e.g., Gray code patterns, which change only one bit at a time between adjacent positions to minimize transition-reading errors) and magnetic absolute encoders using a magnet and a Hall-effect or magnetoresistive sensor array to directly read angular position.

**3. Resolvers**

An older but still-used electromechanical technology that measures angular position via the amplitude and phase relationship of AC signals induced in stator windings by a rotating rotor winding. Resolvers are inherently robust to high temperatures, vibration, and electrical noise (since the signal encoding is analog and doesn't rely on discrete optical/magnetic pattern reading), making them common in demanding industrial and some outdoor robotics/vehicle applications despite requiring more complex signal-conditioning electronics to convert their analog output into a digital position value.

### Comparison of Encoder Types

| Encoder Type | Absolute Position at Power-Up | Typical Technology | Homing Required | Common Use Case |
| --- | --- | --- | --- | --- |
| Incremental (optical) | No | Optical disk + emitter/detector | Yes | Cost-sensitive applications, velocity-focused control |
| Incremental (magnetic) | No | Magnetic pole pattern + sensor | Yes | Harsh environments (dust/moisture tolerant vs. optical) |
| Single-turn absolute | Yes, within one rotation | Optical (Gray code) or magnetic (Hall-effect array) | No | Joints with limited rotation range |
| Multi-turn absolute | Yes, across multiple rotations | Optical/magnetic + turn-counting mechanism | No | Continuously rotating or multi-turn joints |
| Resolver | Yes (single-turn, typically) | Electromagnetic (AC induction) | No (for single-turn) | High-vibration, high-temperature, electrically noisy environments |

### Joint-Level Sensing Signal Path (Mermaid)

```mermaid
flowchart TD
    A[Joint Rotates/Translates] --> B{Encoder Type}
    B -->|Incremental| C[Optical or Magnetic Pulse Generation]
    C --> D[Quadrature Pulse Counting: A/B channels]
    D --> E{Absolute reference established?}
    E -->|No, just powered on| F[Perform Homing Routine: index pulse or limit switch]
    F --> G[Relative Position Now Meaningful]
    E -->|Yes, already homed| G

    B -->|Absolute| H[Read Unique Position Code: optical Gray code or magnetic Hall array]
    H --> I[Absolute Position Available Immediately]

    B -->|Resolver| J[AC Signal Induced in Stator Windings]
    J --> K[Signal Conditioning: amplitude/phase to digital position]

    G --> L[Position/Velocity Feedback to Joint Controller]
    I --> L
    K --> L
    L --> M[Forward Kinematics + Closed-Loop Control]
```

### Quadrature Encoder Signal Pattern (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Quadrature Encoder Channels A and B (svg_diagram)</text>

<text x="60" y="80" font-size="12">Channel A</text>

<path d="M 100 90 L 100 60 L 150 60 L 150 90 L 200 90 L 200 60 L 250 60 L 250 90 L 300 90 L 300 60 L 350 60 L 350 90 L 400 90 L 400 60 L 450 60 L 450 90 L 500 90 L 500 60 L 550 60 L 550 90 L 600 90 L 600 60 L 650 60 L 650 90 L 700 90" fill="none" stroke="blue" stroke-width="2" />

<text x="60" y="160" font-size="12">Channel B</text>

<path d="M 100 170 L 100 170 L 125 170 L 125 140 L 175 140 L 175 170 L 225 170 L 225 140 L 275 140 L 275 170 L 325 170 L 325 140 L 375 140 L 375 170 L 425 170 L 425 140 L 475 140 L 475 170 L 525 170 L 525 140 L 575 140 L 575 170 L 625 170 L 625 140 L 675 140 L 675 170" fill="none" stroke="green" stroke-width="2" />

<text x="400" y="220" text-anchor="middle" font-size="11">B leads A by 90° phase offset → direction of rotation is determined</text>

<text x="400" y="240" text-anchor="middle" font-size="11">by which channel's transition occurs first</text>

<line x1="100" y1="260" x2="700" y2="260" stroke="black" stroke-width="1" />
<text x="400" y="280" text-anchor="middle" font-size="11">Counting all four edges (rising/falling on both A and B)</text>
<text x="400" y="295" text-anchor="middle" font-size="11">yields 4x the base resolution of a single channel alone</text>
</svg>

### Resolution, Accuracy, and Related Specifications

- **Resolution**: the smallest distinguishable increment of position the encoder can report, commonly specified in counts per revolution (CPR) for incremental encoders or bits of resolution (e.g., 12-bit = 4096 distinguishable positions per rotation) for absolute encoders.
- **Accuracy**: distinct from resolution — accuracy describes how close the reported position is to the true physical position, which can be limited by manufacturing tolerances, disk/pattern imperfections, or electrical noise, independent of how finely the encoder can, in principle, distinguish positions.
- **Sampling/update rate**: how frequently position readings are available to the control system, which directly bounds the maximum control loop frequency achievable for closed-loop position or velocity control at that joint.
- **Velocity derivation**: joint velocity is commonly derived by differentiating successive position readings over time (numerical differentiation) rather than being directly measured by most position encoders, meaning velocity estimate quality is affected by position measurement noise and the chosen differentiation/filtering approach, unless a dedicated tachometer or velocity-sensing element is present.

### Key Points

- **The fundamental distinction between incremental and absolute encoders is about power-up behavior, not measurement precision** — an incremental encoder can, in principle, be just as precise as an absolute encoder of comparable quality, but it requires an explicit homing procedure before its position readings correspond to a known physical reference, whereas an absolute encoder provides immediately meaningful position data from the moment power is applied, which is operationally significant for any robot that cannot or should not perform a homing motion on every startup (e.g., safety-critical applications, or joints where uncontrolled homing motion could cause a collision).
- **Quadrature encoding's direction-sensing capability, not just its resolution multiplication, is essential for closed-loop control**: without the phase-offset second channel, a simple pulse-counting encoder cannot distinguish clockwise from counter-clockwise rotation, which would make accurate position tracking impossible for any joint that can move in both directions — a near-universal requirement for robotic joints.
- **Velocity estimated via numerical differentiation of position amplifies measurement noise**, since differentiation is inherently a noise-amplifying operation; practical joint velocity estimation therefore commonly incorporates filtering (e.g., a low-pass filter) or model-based estimation (e.g., incorporating differentiated position into a broader state estimator) rather than using raw differenced position values directly, especially at high control-loop update rates where the time interval between samples is small and amplifies the effect of any position-reading noise.
- **Environmental robustness varies meaningfully by encoder technology and should be matched to deployment conditions**: optical encoders can be susceptible to performance degradation from dust, moisture, or oil contamination obscuring the optical path, while magnetic encoders are generally more tolerant of such contamination but can be susceptible to interference from nearby strong magnetic fields or ferrous materials; resolvers are notably robust to both contamination and electrical/thermal extremes but at the cost of more complex supporting signal-conditioning electronics. [Inference: the specific relative robustness ranking can vary by particular product implementation and specific environmental stressor, so datasheet verification for the specific target environment is advisable rather than relying on general technology-category assumptions alone.]

### Example: Quadrature Decoding and Position Tracking

```python
def decode_quadrature(prev_state, curr_state, position, counts_per_rev):
    """
    prev_state, curr_state: tuples (A, B) of binary channel readings (0 or 1)
    position: current accumulated position count
    Returns updated position and whether an invalid/skipped transition was detected.
    """
    # Standard quadrature state transition table mapping (prev_AB, curr_AB) to direction (+1, -1, or 0/invalid)
    transition_table = {
        ((0, 0), (0, 1)): +1, ((0, 1), (1, 1)): +1,
        ((1, 1), (1, 0)): +1, ((1, 0), (0, 0)): +1,
        ((0, 0), (1, 0)): -1, ((1, 0), (1, 1)): -1,
        ((1, 1), (0, 1)): -1, ((0, 1), (0, 0)): -1,
    }

    direction = transition_table.get((prev_state, curr_state), 0)  # 0 = no change or invalid transition
    new_position = position + direction

    invalid_transition = (prev_state != curr_state) and (direction == 0)
    return new_position, invalid_transition

def position_to_angle(position, counts_per_rev):
    return (position / counts_per_rev) * 360.0

# Example usage: simulate a short sequence of quadrature transitions
counts_per_rev = 4096  # e.g., a 1024 CPR encoder counted on all 4 edges
position = 0
sequence = [(0,0), (0,1), (1,1), (1,0), (0,0), (0,1)]

for i in range(1, len(sequence)):
    position, invalid = decode_quadrature(sequence[i-1], sequence[i], position, counts_per_rev)
    angle = position_to_angle(position, counts_per_rev)
    print(f"Step {i}: state={sequence[i]}, position={position}, angle={angle:.4f} deg, invalid={invalid}")
```

**Output**:



```
Step 1: state=(0, 1), position=1, angle=0.0879 deg, invalid=False
Step 2: state=(1, 1), position=2, angle=0.1758 deg, invalid=False
Step 3: state=(1, 0), position=3, angle=0.2637 deg, invalid=False
Step 4: state=(0, 0), position=4, angle=0.3516 deg, invalid=False
Step 5: state=(0, 1), position=5, angle=0.4395 deg, invalid=False
```

### Practical Considerations for Robotics Deployment

- **Homing routine design directly affects operational safety and startup time**: for robots using incremental encoders, the homing sequence must be designed to avoid collisions during the initial reference-finding motion, which can be a nontrivial constraint in cluttered or safety-sensitive environments; absolute encoders eliminate this specific operational concern entirely, which is often a deciding factor for joints in confined or safety-critical robotic systems despite absolute encoders' typically higher unit cost.
- **Encoder resolution should be matched to the required end-effector precision through the joint's kinematic chain**: a given angular encoder resolution at a proximal joint translates to a correspondingly larger positional uncertainty at a distal end-effector, scaled by the relevant link lengths and any gear reduction; encoder specification should account for this full kinematic amplification rather than being selected based on joint-level resolution figures in isolation.
- **Combined use with other proprioceptive sensors**: encoder-derived joint position and velocity are commonly fused with IMU data (discussed elsewhere in this chapter) in whole-body state estimation for legged or highly dynamic robots, since encoders alone provide only the robot's internal joint configuration and not its overall body orientation or motion relative to the external world — the two proprioceptive modalities address different, complementary aspects of the robot's internal and inertial state.
- **Gear backlash and mechanical compliance between the encoder and the actual output can introduce a discrepancy between encoder-reported position and true end-effector position**: if an encoder is mounted on the motor shaft rather than directly on the final joint output (common in gear-reduced systems for cost/space reasons), backlash or elastic deformation in the gear train means the encoder reading does not perfectly reflect the true output position, which is a relevant accuracy limitation distinct from the encoder's own intrinsic resolution/accuracy specifications. [Inference: the practical significance of this discrepancy depends on the specific gear train's backlash characteristics and the precision requirements of the application, and is a general mechanical-systems consideration rather than a claim about any specific named product.]

### Next Steps

- Homing and calibration routine design for incremental encoder-based robotic joints
- Kinematic error propagation from joint encoder resolution to end-effector accuracy
- Sensor fusion of joint encoders with IMU data for whole-body robot state estimation
- Gear backlash compensation and dual-encoder (motor-side and output-side) sensing architectures
- Velocity and acceleration estimation techniques from noisy position encoder data