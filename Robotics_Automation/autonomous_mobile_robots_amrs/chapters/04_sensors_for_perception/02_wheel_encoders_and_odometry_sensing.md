## Wheel Encoders and Odometry Sensing


### Overview

Wheel encoders are the primary proprioceptive sensor for measuring rotational motion at the wheel or motor shaft, forming the basis for odometry — the dead-reckoning estimation of an Autonomous Mobile Robot's (AMR's) position and orientation by integrating measured wheel rotation over time. This section covers encoder operating principles, the odometry integration mathematics building on the drive kinematics established earlier in this curriculum, and the error sources that limit odometry accuracy.

### Encoder Types and Operating Principles

**Key Points**

- **Incremental (relative) encoders** output a pulse train as the shaft rotates, with pulse count indicating relative angular displacement from an arbitrary starting reference — position must be tracked cumulatively by counting pulses, and absolute position is unknown at power-up until a reference/homing procedure is performed (or is simply defined as zero at startup, common for AMR odometry where only relative motion since startup matters).
- **Absolute encoders** output a unique code (via multiple sensing tracks, e.g., a Gray-coded optical disc, or a magnetic sensor reading a unique field pattern) directly indicating the shaft's absolute angular position within one revolution (single-turn) or across multiple revolutions (multi-turn) — no homing required, since the encoder itself reports the true position immediately upon power-up.
- **Optical encoders**: use a slotted or patterned disc interrupting a light beam between an LED emitter and photodetector, providing high resolution and accuracy but with some sensitivity to dust/contamination that can block the optical path.
- **Magnetic encoders**: sense a rotating magnet's field via Hall-effect or magnetoresistive sensors, offering good robustness to dust/dirt/moisture (no optical path to obstruct) at typically somewhat lower resolution than high-end optical encoders, though the resolution gap has narrowed considerably with modern magnetic encoder ICs.
- **Capacitive encoders**: sense capacitance changes from a patterned rotating element, offering a robust, contamination-tolerant alternative with characteristics broadly similar to magnetic encoders in typical AMR applications.

### Quadrature Encoding

**Key Points**

- Most incremental encoders used in AMR applications output **quadrature** signals: two pulse channels (commonly labeled A and B) offset in phase by 90 electrical degrees, enabling both **direction detection** (determined by which channel leads the other) and **4× resolution multiplication** (by counting all four edge transitions — rising and falling on both channels — per encoder line, rather than only one edge per line).
- A quadrature decoder (implemented in dedicated hardware, e.g., a microcontroller's built-in quadrature decode peripheral, or in software) tracks a cumulative count that increments or decrements depending on detected rotation direction, providing both position (via cumulative count) and, via count-rate over time, velocity.
- **Encoder resolution** is specified in **Counts (or Pulses) Per Revolution (CPR/PPR)** — with quadrature 4× multiplication, a base encoder disc resolution of, e.g., 500 lines produces 2000 counts per revolution at the quadrature decoder output.

### Quadrature Signal Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Quadrature Encoder Signals (svg_diagram)</text>


<text x="60" y="90" font-size="12">A</text>

<path d="M100,70 L100,110 L150,110 L150,70 L200,70 L200,110 L250,110 L250,70 L300,70 L300,110 L350,110 L350,70 L400,70 L400,110 L450,110 L450,70 L500,70 L500,110 L550,110 L550,70" fill="none" stroke="`#1f6feb`" stroke-width="2.5" />



<text x="60" y="170" font-size="12">B</text>

<path d="M125,150 L125,190 L175,190 L175,150 L225,150 L225,190 L275,190 L275,150 L325,150 L325,190 L375,190 L375,150 L425,150 L425,190 L475,190 L475,150 L525,150 L525,190" fill="none" stroke="`#e05d44`" stroke-width="2.5" />

<text x="350" y="240" text-anchor="middle" font-size="11" fill="#555">B lags A by 90° → forward direction; B leads A → reverse direction</text>

<text x="350" y="260" text-anchor="middle" font-size="11" fill="#555">Each of the 4 edge transitions per cycle counted → 4× resolution multiplication</text>

</svg>

### From Wheel Rotation to Odometry: Integration Mathematics

Given encoder-measured wheel angular displacement, the linear distance traveled by a wheel of radius $r$ over a sampling interval is:

$$\Delta s = r \, \Delta\phi = r \times \frac{\Delta\text{counts}}{\text{CPR}} \times 2\pi$$

**For a differential-drive robot**, using left/right wheel distance increments $\Delta s_L, \Delta s_R$ and wheel separation $W$ (per the differential-drive kinematics established earlier in this curriculum):

$$\Delta s = \frac{\Delta s_R + \Delta s_L}{2}, \quad \Delta\theta = \frac{\Delta s_R - \Delta s_L}{W}$$

The robot's pose is then updated incrementally:

$$x_{k+1} = x_k + \Delta s \cos\left(\theta_k + \frac{\Delta\theta}{2}\right)$$



$$y_{k+1} = y_k + \Delta s \sin\left(\theta_k + \frac{\Delta\theta}{2}\right)$$



$$\theta_{k+1} = \theta_k + \Delta\theta$$

**Key Points**

- Using the **midpoint heading** $\theta_k + \Delta\theta/2$ (rather than the heading at the start or end of the interval alone) for the position update is a standard refinement that reduces integration error for a given sampling rate, since it better approximates the true curved path traveled during the interval compared to a simple first-order Euler update using only the interval's starting heading.
- This same integration structure generalizes directly to Ackermann, tricycle, mecanum, and other drive architectures by substituting the appropriate forward-kinematic equations from this curriculum's locomotion chapter in place of the differential-drive equations shown here — the encoder/odometry integration principle (incrementally accumulating small motion estimates into a running pose estimate) is common across all wheeled drive types.

### Worked Example: Odometry Update Calculation

**Example**

Given: differential-drive AMR with wheel radius $r = 0.05\ \text{m}$, wheel separation $W = 0.3\ \text{m}$, encoder resolution (post-quadrature) $\text{CPR} = 2000$. Over one control cycle, left wheel encoder registers $\Delta\text{counts}_L = 40$, right wheel registers $\Delta\text{counts}_R = 60$. Current pose: $x_k = 1.0\ \text{m}$, $y_k = 0.5\ \text{m}$, $\theta_k = 0°$.

Distance traveled per wheel:

$$\Delta s_L = 0.05 \times \frac{40}{2000} \times 2\pi \approx 0.00628\ \text{m}$$



$$\Delta s_R = 0.05 \times \frac{60}{2000} \times 2\pi \approx 0.00942\ \text{m}$$

Chassis motion:

$$\Delta s = \frac{0.00942 + 0.00628}{2} \approx 0.00785\ \text{m}, \quad \Delta\theta = \frac{0.00942 - 0.00628}{0.3} \approx 0.01047\ \text{rad}$$

Updated pose (midpoint heading $\approx 0 + 0.00524\ \text{rad}$, negligibly different from zero here):

$$x_{k+1} \approx 1.0 + 0.00785 \cos(0.00524) \approx 1.00785\ \text{m}$$



$$y_{k+1} \approx 0.5 + 0.00785 \sin(0.00524) \approx 0.50004\ \text{m}$$



$$\theta_{k+1} \approx 0.01047\ \text{rad} \approx 0.6°$$

**Output**

The updated pose reflects a small forward step of roughly 7.85 mm combined with a slight leftward turn of about 0.6°, consistent with the right wheel traveling farther than the left — this incremental update is repeated at the control loop's full sample rate (commonly 50–1000+ Hz) to build up the robot's continuously-tracked odometry pose estimate over an entire mission.

### Odometry Error Sources

**Key Points**

- **Quantization error**: finite encoder resolution means each measured increment carries inherent rounding error, generally negligible at typical AMR encoder resolutions but nontrivial at very low resolution or very low-speed (few counts per control cycle) operation.
- **Wheel slippage**: already covered in depth under this curriculum's traction modeling section — slip directly corrupts the fundamental assumption (pure rolling) underlying the entire odometry integration, and is generally the **dominant** odometry error source in practice for most wheeled AMRs on typical indoor flooring.
- **Wheel diameter/radius uncertainty**: wheel wear, tire pressure changes (for pneumatic wheels), or manufacturing tolerance mean the actual effective rolling radius $r$ used in calculations may not exactly match the true value, introducing a systematic (rather than random) distance-scaling error that accumulates proportionally with distance traveled.
- **Wheel separation/wheelbase calibration error**: an inaccurate $W$ (or $L$ for Ackermann/tricycle configurations) introduces systematic heading-integration error proportional to distance and turning — a common practical source of odometry drift traceable to incomplete or imprecise kinematic calibration rather than any sensor fault.
- **Uneven floor / surface irregularities**: bumps, floor transitions, and minor surface unevenness can introduce brief wheel-ground separation or effective radius variation not captured by a flat-floor kinematic model.

### Odometry Calibration

**Key Points**

- Systematic errors (wheel radius, wheelbase/wheel-separation miscalibration) can be substantially reduced through a dedicated **calibration procedure**: commanding known reference motions (e.g., a fixed-distance straight-line traverse, or a fixed-angle in-place rotation) and comparing the odometry-reported result against ground truth (measured by tape measure, external tracking system, or a more precise reference sensor), then adjusting the kinematic parameters ($r$, $W$) to minimize the discrepancy.
- A widely-referenced systematic calibration approach (the **UMBmark method**, originally developed for differential-drive robots) uses a sequence of square-path traversals in both clockwise and counter-clockwise directions to separate and independently identify wheel-radius-mismatch error from wheelbase-uncertainty error, since these two error sources produce distinguishable, direction-dependent error signatures.
- Calibration addresses **systematic** error effectively but cannot correct **random** error sources (e.g., variable, unpredictable wheel slip) — this is why calibrated odometry remains a dead-reckoning method subject to unbounded drift over sufficient distance, motivating the sensor-fusion approach with exteroceptive sensing introduced earlier in this chapter.

### Odometry Processing Pipeline

```mermaid
flowchart TD
    A[Raw encoder pulses: channels A, B per wheel] --> B[Quadrature decoder: count and direction]
    B --> C[Convert counts to per-wheel linear/angular displacement]
    C --> D[Apply drive kinematics: differential, Ackermann, mecanum, etc.]
    D --> E[Compute chassis delta: displacement and heading change]
    E --> F[Integrate into running pose estimate: x, y, theta]
    F --> G[Odometry pose output]
    G --> H[Input to sensor fusion / state estimator]
    F --> I[Next control cycle: use as basis for next integration step]
```

### Practical Implementation Notes

**Key Points**

- Encoder mounting location matters: **motor-shaft-mounted encoders** (before the gearbox) provide higher effective resolution at the wheel (multiplied by the gear ratio) but measure motor-side rotation, meaning any gearbox backlash or compliance is not reflected in the encoder reading; **wheel-shaft-mounted encoders** (after the gearbox, or directly on the wheel) measure true wheel rotation directly but at correspondingly lower native resolution.
- Encoder sampling rate and interrupt/processing overhead must be adequate for the AMR's maximum operating speed — at high wheel speeds, an inadequate sampling rate risks missing quadrature transitions (leading to undercounting) or overwhelming the processing pipeline with pulse-rate interrupts, both of which directly translate into odometry error separate from any mechanical slip.
- Odometry from wheel encoders remains a foundational and near-universal AMR sensing component even on platforms with sophisticated exteroceptive localization (LiDAR SLAM, visual odometry), since it provides the high-rate, low-latency motion estimate that fills the gaps between lower-rate exteroceptive updates in a fused state estimator.

**Related Topics**

- Proprioceptive vs. exteroceptive sensing
- Wheel slippage and traction modeling
- Forward and inverse kinematic models
- Sensor fusion and state estimation (Kalman/particle filters)
- Inertial Measurement Unit (IMU) sensing and error characteristics
- SLAM (Simultaneous Localization and Mapping) fundamentals