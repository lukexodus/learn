## Encoder and Resolver Feedback Processing

### Overview

Encoders and resolvers convert mechanical position/motion into electrical signals that a control system can interpret, forming the sensing backbone of any closed-loop motor or servo control system. This section covers sensor types, signal decoding techniques, and practical processing considerations for extracting reliable position and velocity information.

### Encoder Types

**Incremental Encoders**

Produce pulses as the shaft rotates, indicating relative motion rather than absolute position.

- Typically output two channels (A and B) in quadrature (90° electrical phase offset), enabling both direction detection and finer effective resolution
- Often include a third "index" or "Z" channel producing one pulse per revolution, useful for homing/reference positioning
- Position must be tracked by counting pulses from a known reference; power loss erases position knowledge unless a homing routine is re-run

**Absolute Encoders**

Output a unique code corresponding to each distinct shaft position, retaining position information even through power cycles.

- **Single-turn absolute**: Unique code within one revolution
- **Multi-turn absolute**: Combines single-turn position with a separate turn counter (often via a gear train or battery-backed counter) to track position across multiple revolutions
- Common encoding schemes include Gray code (where only one bit changes between adjacent positions, reducing transition-related read errors) and binary

**Optical vs. Magnetic Encoders**

| Aspect | Optical | Magnetic |
| --- | --- | --- |
| Sensing principle | Light through/reflected off a patterned disk | Magnetic field sensing (Hall effect or magnetoresistive) of a magnetized disk |
| Resolution | Generally higher achievable resolution | Moderate, though improving with modern ICs |
| Environmental robustness | Sensitive to dust, oil, moisture | More robust to contamination |
| Cost | Higher for high resolution | Generally lower |

[Unverified] These are general tendencies; specific product resolution and robustness specifications vary significantly by manufacturer and should be verified against individual datasheets.

### Resolvers

A resolver is an electromechanical transducer, essentially a rotary transformer, that outputs absolute angular position as analog sine and cosine signals.

**Operating Principle:**

- An excitation signal (typically a sine wave in the low kHz range) is applied to the resolver's rotor winding
- Two stator windings, positioned 90° apart, pick up signals modulated by the resolver's shaft angle: 



  $$V_{sin} = V_{exc}\sin(\theta)$$



  $$V_{cos} = V_{exc}\cos(\theta)$$
- The shaft angle can be recovered as $\theta = \arctan(V_{sin}/V_{cos})$

**Key Points:**

- Resolvers are inherently absolute (within one mechanical revolution) and analog, requiring a dedicated resolver-to-digital converter (RDC) IC or equivalent processing to extract a usable digital angle
- Highly robust to temperature extremes, vibration, and contamination compared to optical encoders, making them common in aerospace, automotive, and industrial motor applications
- [Unverified] Typical accuracy figures vary by specific resolver design and RDC pairing; claims of specific arc-minute accuracy should be verified against the particular component's datasheet rather than assumed generically

```mermaid
flowchart LR
    A[Excitation Signal - Rotor] --> B[Resolver Rotary Transformer]
    B --> C[Sin Output - Stator Winding 1]
    B --> D[Cos Output - Stator Winding 2]
    C --> E[Resolver-to-Digital Converter]
    D --> E
    E --> F[Digital Angle Output]
```

### Quadrature Decoding

Incremental encoders with A/B channels encode both position increments and direction through the phase relationship between the two channels.

```mermaid
stateDiagram-v2
    [*] --> S00
    S00 --> S01: CW edge
    S01 --> S11: CW edge
    S11 --> S10: CW edge
    S10 --> S00: CW edge
    S00 --> S10: CCW edge
    S10 --> S11: CCW edge
    S11 --> S01: CCW edge
    S01 --> S00: CCW edge
```

**Key Points:**

- If channel A leads channel B, the shaft is rotating in one direction; if B leads A, the opposite direction — this phase relationship is how direction is determined without a separate direction signal
- **4x decoding**: By detecting all four edge transitions (rising and falling on both A and B) per encoder line, effective resolution is quadrupled compared to counting only one channel's rising edges
- Many microcontrollers include dedicated hardware quadrature decoder peripherals (often called "encoder mode" timers), offloading this task from software polling and avoiding missed edges at high speed

### Velocity Estimation from Position Feedback

Since encoders directly measure position (or position increments), velocity must typically be derived, introducing tradeoffs:

**Simple Differentiation**

$$\omega \approx \frac{\theta(t) - \theta(t-\Delta t)}{\Delta t}$$

- Simple but noise-sensitive, especially at low speed where few counts occur per sample interval, leading to quantization-driven velocity estimate jitter

**Time-Between-Pulses Method**

Instead of counting pulses per fixed time interval, measure the time elapsed between consecutive encoder pulses.

- Provides much better velocity resolution at low speed compared to pulse-counting methods
- Degrades in usefulness at high speed, where pulse periods become very short and timer resolution/noise become limiting factors
- Some implementations dynamically switch between (or blend) pulse-counting and pulse-timing methods depending on speed range

**Filtering Approaches**

- Low-pass filtering (or a state estimator such as a Kalman filter) is commonly applied to raw velocity estimates to reduce noise, at the cost of introducing some lag
- [Inference] The appropriate filter bandwidth is generally a compromise between noise rejection and control loop responsiveness, tuned based on the specific application's requirements rather than a fixed universal value

```mermaid
flowchart TD
    A[Raw Encoder Pulses] --> B{Velocity Estimation Method}
    B -->|High Speed| C[Fixed-Interval Pulse Counting]
    B -->|Low Speed| D[Time-Between-Pulses Measurement]
    C --> E[Low-Pass Filter / State Estimator]
    D --> E
    E --> F[Filtered Velocity Estimate]
```

### Encoder Interfacing Considerations

**Differential Signaling (RS-422/RS-485 style)**

- Many industrial encoders output differential signals (A+/A-, B+/B-) rather than single-ended, improving noise immunity over long cable runs common in industrial settings
- Requires a differential line receiver IC on the controller side to convert back to single-ended logic levels

**Index/Z Pulse Homing**

- Since incremental encoders lack absolute position knowledge at power-up, systems often perform a homing routine: moving to a known reference position (a limit switch, or the encoder's index pulse) before normal operation begins
- Some systems combine a coarse absolute sensor (e.g., a single-turn Hall sensor) with a fine incremental encoder to avoid requiring a homing move

### Absolute Encoder Communication Protocols

Higher-resolution absolute encoders often communicate via serial digital protocols rather than parallel binary outputs:

| Protocol | Notes |
| --- | --- |
| SSI (Synchronous Serial Interface) | Simple clock/data serial protocol, common in industrial absolute encoders |
| BiSS | Open-source successor concept to SSI, supports bidirectional communication |
| EnDat | Bidirectional protocol supporting position data plus additional parameters (e.g., temperature, diagnostics) |

[Unverified] Specific feature sets, bit timing, and electrical specifications vary by protocol version and manufacturer implementation; details should be verified against the specific encoder's datasheet and protocol specification.

### Practical Example: Quadrature Decoding and Velocity Estimation

**Example:**

```c
// Simplified quadrature decoding with hardware timer support (conceptual)
volatile int32_t encoder_count = 0;
volatile int32_t last_count = 0;

// Hardware encoder timer peripheral auto-updates encoder_count based on A/B edges

void control_loop_tick(float dt) {
    int32_t current_count = encoder_count;
    int32_t delta_counts = current_count - last_count;
    last_count = current_count;

    float position_rad = current_count * COUNTS_TO_RADIANS;
    float velocity_rad_s = (delta_counts * COUNTS_TO_RADIANS) / dt;

    // Optional low-pass filter on velocity estimate
    static float filtered_velocity = 0.0f;
    const float alpha = 0.2f;  // filter coefficient
    filtered_velocity = alpha * velocity_rad_s + (1.0f - alpha) * filtered_velocity;

    // Use position_rad and filtered_velocity in downstream control loops
}
```

[Unverified] This snippet illustrates general decoding and filtering structure; specific hardware timer configuration, overflow handling for the encoder count register, and appropriate filter coefficient selection depend on the specific microcontroller platform and application dynamics.

### Common Pitfalls

- **Missed edges at high speed**: Software-polled quadrature decoding can miss transitions at high shaft speeds; hardware quadrature decoder peripherals are strongly preferred when available
- **Ignoring homing requirements**: Assuming an incremental encoder retains absolute position through a power cycle leads to incorrect position control after restart
- **Naive differentiation for velocity**: Simple frame-to-frame position differentiation without filtering produces excessively noisy velocity estimates, particularly at low speed
- **Electrical noise on single-ended signals**: Long unshielded cable runs with single-ended encoder outputs are prone to noise-induced miscounts; differential signaling or proper shielding mitigates this
- **Resolver excitation frequency mismatch**: Using an RDC IC not matched to the resolver's designed excitation frequency can degrade accuracy

### Related Topics

- Hardware quadrature decoder timer peripherals (microcontroller-specific)
- Kalman filtering for combined position/velocity state estimation
- Resolver-to-digital converter (RDC) IC selection and configuration
- Homing routines and reference positioning strategies
- Serial absolute encoder protocols (SSI, BiSS, EnDat) implementation
- Sensor fusion combining encoder feedback with IMU or other sensing modalities