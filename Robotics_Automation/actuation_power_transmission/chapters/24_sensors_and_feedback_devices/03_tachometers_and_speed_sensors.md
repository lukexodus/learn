## Tachometers and Speed Sensors


### Definition and Role

Tachometers and speed sensors are devices that measure the rotational (or linear) speed of a shaft or moving element, providing the velocity feedback required for closed-loop speed control, overspeed protection, and diagnostic monitoring in rotating machinery and motion control systems. While position sensors such as encoders and resolvers can derive velocity by differentiating position over time, dedicated speed sensors provide direct velocity measurement, often with better noise characteristics and lower latency for control-loop purposes than differentiated position data.

### Analog Tachometers (DC and AC Tachogenerators)

**DC Tachogenerator**

- A small permanent-magnet DC generator mechanically coupled to the shaft being measured, producing an output voltage directly proportional to rotational speed:

$$V_{out} = K_t \cdot \omega$$

Where $K_t$ is the tachometer's voltage constant (volts per unit angular velocity) and $\omega$ is shaft angular velocity.

- Provides a simple, continuous analog voltage signal usable directly by analog speed control circuitry without additional signal processing, historically a mainstay of DC motor drive speed feedback before digital control became dominant.
- Subject to brush wear (in brushed designs), commutator ripple affecting signal smoothness at low speed, and voltage constant drift with temperature and brush wear over its service life.

**AC Tachogenerator**

- Produces an AC output signal whose frequency is proportional to shaft speed (similar in principle to a small alternator); speed is derived either from the output frequency (frequency-to-voltage conversion) or, in some designs, from the output amplitude of a small permanent-magnet AC generator.
- Frequency-based AC tachometer output offers an advantage over DC amplitude-based measurement in that frequency is generally less susceptible to signal degradation from cable resistance or connector contact variation than a DC voltage amplitude signal.

### Digital (Pulse-Based) Speed Sensors

**Magnetic Pickup (Variable Reluctance) Sensors**

- A passive sensor using a permanent magnet and coil positioned near a rotating ferrous gear or toothed wheel; as each gear tooth passes the sensor, it alters the magnetic flux through the coil, inducing a voltage pulse.
- Output pulse amplitude and frequency both increase with rotational speed, and notably, the sensor generates essentially no output at zero speed, meaning variable reluctance sensors cannot reliably indicate very low speeds or a stopped condition — a key limitation compared to active sensor types.
- Rugged, passive (requiring no external power), and widely used for engine crankshaft/camshaft speed sensing and industrial gearbox speed monitoring due to simplicity and durability.

**Hall-Effect Speed Sensors**

- An active sensor using a Hall-effect element to detect the passage of magnetic poles (from a multi-pole magnetic ring) or ferrous gear teeth (in combination with a bias magnet), producing a digital pulse output with consistent amplitude regardless of speed, including reliable operation down to and including zero speed (a static Hall sensor can indicate whether a tooth is currently present, unlike a variable-reluctance sensor).
- Requires an external power supply (being an active semiconductor device) but provides more consistent, speed-independent signal amplitude and better low-speed performance than variable reluctance sensors, making it the preferred choice for applications requiring accurate low-speed or stall detection (e.g., ABS wheel speed sensing, where accurate near-zero-speed detection is safety-critical).

**Optical Speed Sensors**

- Use a slotted or reflective disk with an LED/photodetector pair, functioning essentially as a simplified single-channel incremental encoder dedicated to speed (rather than position) measurement; offer high accuracy but share the contamination sensitivity characteristic of optical encoders generally.

**Incremental/Absolute Encoder-Derived Speed**

- Where a position encoder is already present in a system (for position feedback), velocity can be derived computationally by measuring elapsed time between successive pulse edges (period measurement, favored for accurate low-speed measurement) or by counting pulses within a fixed time window (frequency measurement, favored for accurate high-speed measurement, since period measurement's relative precision degrades at very high pulse rates due to timer resolution limits).

### Speed Measurement Signal Processing Approaches

**Frequency (Pulse-Counting) Method**

- Counts the number of sensor pulses occurring within a fixed sampling time window, then computes speed from the count and known pulses-per-revolution value.
- Provides good relative accuracy at higher speeds (many pulses counted per sample window) but poor resolution and increased latency at low speeds, since fewer pulses occur within any given sample window — extending the sample window improves low-speed resolution at the cost of increased measurement latency (a fundamental trade-off in fixed-window frequency-based speed measurement).

**Period (Time-Interval) Method**

- Measures the elapsed time between consecutive sensor pulses (or a fixed number of pulses) using a high-resolution timer/counter, then computes speed as the inverse of the measured period.
- Provides excellent resolution and low latency at low speeds (since the interval between pulses is directly and precisely measured) but requires progressively higher timer resolution to maintain accuracy as speed increases and the pulse interval shrinks.

**Combined (Adaptive) Methods**

- Many modern digital drive and motion controller implementations dynamically switch between, or blend, frequency and period measurement approaches depending on the current speed range, to maintain good accuracy and acceptable latency across the full operating speed range of the application — [Inference] this adaptive approach is common in commercial servo drive and industrial motor controller firmware, though the specific switching thresholds and blending algorithm are implementation-specific to each manufacturer's product.

### Applications

- **Motor Speed Control Loops**: Tachogenerators and pulse-based speed sensors provide the velocity feedback signal for the inner (velocity) control loop in cascaded position/velocity/current servo control architectures.
- **Engine and Powertrain Speed Sensing**: Magnetic pickup and Hall-effect sensors monitor crankshaft and camshaft speed for engine control unit (ECU) timing and diagnostic purposes, and transmission/wheel speed for shift control and anti-lock braking systems.
- **Overspeed Protection Systems**: Dedicated, often redundant, speed sensors trigger emergency shutdown or braking in turbines, centrifuges, and other high-speed rotating equipment where exceeding a maximum safe rotational speed poses a catastrophic failure risk.
- **Conveyor and Process Line Speed Synchronization**: Speed sensors on multiple conveyor or process axes allow a control system to maintain synchronized line speed across sequential process stations.
- **Wind Turbine Rotor Speed Monitoring**: Speed sensing feeds both the turbine's pitch/yaw control system (for power optimization) and its overspeed protection safety system.

### Example

An anti-lock braking system (ABS) uses a Hall-effect wheel speed sensor reading a multi-pole magnetic ring mounted on the wheel hub, specifically chosen over a variable reluctance sensor because ABS control requires accurate speed information down to very low vehicle speeds (including near-stall conditions during hard braking), a regime where a passive variable reluctance sensor's output amplitude would become too small and speed-dependent to reliably detect. The ABS control module processes the Hall sensor's digital pulse output using a period-measurement method to achieve the low-speed resolution and low latency necessary for effective wheel-slip detection during an emergency stop.

### Speed Sensor Selection Logic

```mermaid
flowchart TD
    A[Speed Measurement Requirement] --> B{Low-Speed / Near-Zero Accuracy Critical?}
    B -->|Yes| C[Hall-Effect Sensor]
    B -->|No, ruggedness/simplicity priority| D[Variable Reluctance Sensor]
    A --> E{Analog Continuous Signal Preferred?}
    E -->|Yes| F[DC or AC Tachogenerator]
    E -->|No, digital pulse acceptable| G[Pulse-Based Digital Sensor]
    G --> H{Operating Speed Range}
    H -->|Low Speed| I[Period Measurement Method]
    H -->|High Speed| J[Frequency Measurement Method]
    H -->|Wide Range| K[Adaptive Combined Method]
```

### Key Points

- Analog tachogenerators (DC and AC) produce a continuous voltage or frequency signal proportional to speed, historically central to analog motor speed control loops.
- Variable reluctance sensors are passive, rugged, and simple but produce no usable signal at very low or zero speed; Hall-effect sensors are active but provide consistent, speed-independent amplitude including reliable low-speed and stall detection.
- Frequency (pulse-counting) measurement favors high-speed accuracy, while period (time-interval) measurement favors low-speed accuracy and latency; adaptive methods combine both across a wide operating range.
- Speed sensor selection is driven heavily by required accuracy at low/zero speed, environmental ruggedness needs, and whether an analog or digital output interface best fits the control system.
- Dedicated speed sensors remain widely used even in systems with position encoders present, since direct velocity measurement can offer better noise and latency characteristics than differentiated position data for certain control-loop requirements.

**Related Topics**

- Incremental and absolute encoder technologies and velocity derivation from position data
- Servo motor cascaded position/velocity/current control loop architecture
- Anti-lock braking system (ABS) and traction control sensor integration
- Overspeed protection systems for turbines and high-speed rotating equipment
- Resolver-based position and velocity feedback
- Signal conditioning and noise filtering for rotational speed measurement