## IMU Bias, Drift, and Scale-Factor Error

### Definition and Conceptual Basis

Bias, drift, and scale-factor error are the three fundamental error categories that characterize the accuracy limitations of any IMU sensing element (accelerometer or gyroscope), and correctly distinguishing between them is essential for effective calibration, filter design, and system-level error budgeting. While bias and drift were introduced briefly in the context of gyroscope integration under MEMS Vibratory Gyroscopes and Fiber Optic and Ring Laser Gyroscopes, this item provides the complete, formalized treatment of all three error types, their mathematical characterization, their distinct impact on integrated (position/orientation) versus instantaneous (rate/acceleration) measurements, and the calibration and estimation techniques used to manage them.

### Bias (Zero-Rate/Zero-g Offset)

**Key Points**

- **Bias** is a sensor's non-zero output under a condition where the true measured quantity is genuinely zero — for a gyroscope, this means a non-zero angular-rate reading while the sensor is truly stationary (zero-rate offset); for an accelerometer, this means a non-zero reading along an axis genuinely experiencing zero acceleration (zero-g offset, though in practice accelerometer bias is typically characterized and specified with gravity's constant 1g contribution properly subtracted out via calibration).
- Bias can be decomposed into two distinct components with very different characteristics: a **fixed (turn-on-to-turn-on) bias**, which varies somewhat each time the sensor is powered on but remains largely constant during a single continuous operating session, and an **in-run bias instability**, which slowly wanders even during a single continuous, powered-on operating session (this in-run component is what is more precisely termed "drift," addressed separately below).
- Fixed turn-on bias can be substantially corrected via a straightforward calibration procedure performed at the start of each operating session: holding the sensor stationary for a brief period immediately after power-up and averaging the output to estimate and subtract the current session's bias offset — a standard, widely-used practice in IMU-based robotic systems, though this procedure corrects only the fixed component and does nothing to address in-run bias instability, which continues to develop after the initial calibration period has concluded.

### Drift (In-Run Bias Instability)

**Key Points**

- **Drift**, more formally termed in-run bias instability, refers to the slow, random-walk-like variation in a sensor's bias *during* a single continuous operating session, arising from underlying physical noise processes within the sensor (e.g., flicker/1/f noise in the sensing element or its electronics, per the noise source taxonomy introduced under Noise Sources and Coupling Mechanisms, and thermal effects that continue to evolve even after an initial thermal-equilibrium calibration).
- Unlike the fixed turn-on bias (correctable via a single calibration performed at power-up), in-run bias instability cannot be corrected by a one-time calibration, since its value continues to change unpredictably throughout the operating session — managing its impact instead requires either periodic re-calibration against a known reference (a stationary period, or an external absolute reference via sensor fusion), or explicit estimation of the slowly-varying bias as part of a Kalman filter's state vector (as introduced under Inertial Measurement Unit Architecture), allowing the filter to continuously track and compensate for the wandering bias using periodic correction-sensor updates.
- **Allan variance analysis** is the standard, industry-established technique for characterizing a gyroscope's or accelerometer's complete noise/drift behavior across different averaging time scales, producing a characteristic curve (Allan deviation plotted against averaging time) whose distinct regions reveal the relative contributions of different underlying noise sources (angular random walk dominating at short averaging times, bias instability dominating at intermediate averaging times, and rate random walk or longer-term drift processes dominating at long averaging times) — datasheet specifications such as Angular Random Walk (introduced under MEMS Vibratory Gyroscopes) and bias instability are both directly derived from Allan variance characterization.

### Allan Deviation Curve Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420">
<text x="400" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Allan Deviation Curve: Noise Regions (svg_diagram)</text>
<line x1="90" y1="350" x2="730" y2="350" stroke="#333" stroke-width="2" />
<line x1="90" y1="350" x2="90" y2="60" stroke="#333" stroke-width="2" />
<text x="410" y="385" font-size="13" text-anchor="middle" fill="#333">Averaging Time τ (log scale)</text>
<text x="35" y="210" font-size="13" text-anchor="middle" fill="#333" transform="rotate(-90 35 210)">Allan Deviation σ(τ) (log scale)</text>

<path d="M 120 100 Q 200 200 260 250 Q 340 290 420 285 Q 500 280 600 240 Q 670 210 710 170" stroke="`#3a7bd5`" stroke-width="2.5" fill="none" />

<line x1="120" y1="360" x2="260" y2="360" stroke="#c0392b" stroke-width="1" stroke-dasharray="3,2" />
<text x="190" y="378" font-size="11" text-anchor="middle" fill="#c0392b">Angular Random Walk</text>
<text x="190" y="393" font-size="11" text-anchor="middle" fill="#c0392b">(slope -1/2)</text>
<line x1="340" y1="360" x2="480" y2="360" stroke="#3ab56a" stroke-width="1" stroke-dasharray="3,2" />
<text x="410" y="378" font-size="11" text-anchor="middle" fill="#1a6b3a">Bias Instability</text>
<text x="410" y="393" font-size="11" text-anchor="middle" fill="#1a6b3a">(minimum point, slope ≈ 0)</text>
<line x1="550" y1="360" x2="690" y2="360" stroke="#d58a3a" stroke-width="1" stroke-dasharray="3,2" />
<text x="620" y="378" font-size="11" text-anchor="middle" fill="#8f4d1a">Rate Random Walk</text>
<text x="620" y="393" font-size="11" text-anchor="middle" fill="#8f4d1a">(slope +1/2)</text>
<circle cx="410" cy="285" r="5" fill="#1a6b3a" />
<text x="410" y="270" font-size="10" text-anchor="middle" fill="#1a6b3a">Minimum = bias instability spec</text>
</svg>

### Scale-Factor Error

**Key Points**

- **Scale-factor error** describes a deviation between a sensor's actual sensitivity (output change per unit input change) and its specified/nominal sensitivity, expressed as a percentage or parts-per-million (ppm) error relative to the true input magnitude — unlike bias, which is an additive error present even at zero input, scale-factor error is a *multiplicative* error that grows in absolute magnitude proportionally with the size of the measured quantity itself.
- The general error model combining bias and scale-factor error for a sensor's measured output $y$ versus the true input quantity $x$:

$$y = (1 + \delta_{SF}) \cdot x + b + n(t)$$

where $\delta_{SF}$ is the fractional scale-factor error, $b$ is the bias, and $n(t)$ represents the additional random noise processes (thermal, 1/f, and other sources per Noise Sources and Coupling Mechanisms) superimposed on the deterministic bias and scale-factor terms.

- Scale-factor error is typically calibrated by applying a precisely known reference input across a range of magnitudes (e.g., a precision rotation rate table for gyroscope scale-factor calibration, or precisely known gravitational component orientations for accelerometer scale-factor calibration) and fitting the resulting output-versus-input relationship to solve for $\delta_{SF}$, distinct from the simple stationary-averaging procedure sufficient for basic bias calibration.
- Scale-factor error also frequently exhibits **temperature dependence** (in addition to bias's own temperature dependence, discussed under MEMS Capacitive Accelerometers and MEMS Vibratory Gyroscopes), motivating combined temperature-dependent bias-and-scale-factor calibration procedures (characterizing both error terms across the sensor's full rated operating temperature range) in precision IMU applications.

### Impact on Integrated Quantities: Position and Orientation

**Key Points**

- **Gyroscope bias → orientation drift:** as established under MEMS Vibratory Gyroscopes, a constant gyroscope bias $\omega_{bias}$ integrated over time produces an orientation error growing linearly with time: $\theta_{error}(t) \approx \omega_{bias} \cdot t$.
- **Accelerometer bias → position/velocity drift:** because position is obtained by *double*-integrating acceleration (first to velocity, then to position), a constant accelerometer bias $a_{bias}$ produces a velocity error growing linearly with time and a position error growing *quadratically* with time:

$$v_{error}(t) \approx a_{bias} \cdot t \qquad x_{error}(t) \approx \frac{1}{2} a_{bias} \cdot t^2$$

- This quadratic position-error growth from accelerometer bias (versus the merely linear orientation-error growth from gyroscope bias) is the fundamental reason pure inertial dead-reckoning (integrating accelerometer data twice to obtain position, without any external position correction) is dramatically more error-prone and impractical over any extended duration than orientation-only gyroscope integration — a key, well-documented limitation of accelerometer-based position dead-reckoning that motivates the strong preference, in virtually all practical robotic systems, for deriving position primarily from wheel odometry, GPS, visual odometry, or other direct position-sensing methods rather than from double-integrated accelerometer data alone.

### Example: Quadratic Position Drift from Accelerometer Bias

An accelerometer with a residual (post-calibration) bias of $0.01\,\text{m/s}^2$ (a modest, realistic residual bias for a moderate-quality MEMS accelerometer) is used in an attempt at pure inertial position dead-reckoning, with no external position correction. After just 60 seconds:

$$v_{error} = 0.01\,\text{m/s}^2 \times 60\,\text{s} = 0.6\,\text{m/s}$$



$$x_{error} = \frac{1}{2} \times 0.01\,\text{m/s}^2 \times (60\,\text{s})^2 = \frac{1}{2} \times 0.01 \times 3600 = 18\,\text{m}$$

An 18-meter position error accumulated in just one minute from a seemingly small residual bias directly and quantitatively illustrates why pure double-integration of accelerometer data is fundamentally unsuitable as a standalone position-tracking method over any practically useful duration, reinforcing why position estimation in real robotic systems always incorporates a non-integrating position reference (wheel odometry, GPS, visual/LiDAR localization) per the sensor fusion architecture introduced under Inertial Measurement Unit Architecture.

### Error Propagation Comparison Diagram

```mermaid
flowchart TD
    A[Gyroscope Bias<br/>constant ω_bias] --> B[Single Integration]
    B --> C[Orientation Error<br/>grows linearly: ω_bias × t]

    D[Accelerometer Bias<br/>constant a_bias] --> E[First Integration]
    E --> F[Velocity Error<br/>grows linearly: a_bias × t]
    F --> G[Second Integration]
    G --> H[Position Error<br/>grows quadratically: 0.5 × a_bias × t²]
```

### Calibration and Mitigation Strategies Summary

**Key Points**

- **Fixed turn-on bias:** corrected via a brief stationary-averaging calibration performed at the start of each operating session.
- **In-run bias instability (drift):** managed via periodic re-calibration against an external reference, or explicitly estimated as part of a Kalman filter's state vector (per Inertial Measurement Unit Architecture), rather than corrected by any single one-time calibration.
- **Scale-factor error:** corrected via a dedicated calibration procedure using a precisely known reference input magnitude, distinct from and requiring more elaborate equipment than simple bias calibration.
- **Temperature-dependent variation** of both bias and scale-factor error is addressed via factory or field temperature-characterization procedures, with on-chip temperature sensing (per MEMS Capacitive Accelerometers) enabling real-time compensation using pre-characterized correction coefficients.
- [Inference] In well-engineered robotic IMU integration practice, the specific combination of calibration procedures applied (session-start bias calibration, periodic in-run re-calibration, factory scale-factor and temperature characterization) is generally scaled to the precision and autonomous-duration requirements of the specific application, with simple session-start bias correction alone often being adequate for short-duration, frequently-corrected consumer/hobbyist robotic applications, while precision navigation-grade systems require the complete suite of characterization and continuous in-filter estimation techniques — this reflects general systems-engineering practice rather than a fixed universal requirement, since the appropriate level of calibration rigor depends on the specific accuracy and duration requirements of the application.

**Related Topics**

- Allan variance analysis methodology and datasheet noise specifications
- Kalman filter state augmentation for in-run bias estimation
- Gyroscope and accelerometer factory calibration procedures
- Wheel odometry and GPS/visual position correction as alternatives to accelerometer double-integration
- Temperature compensation techniques for MEMS inertial sensors
- Sensor fusion architecture for combining drift-prone and drift-free position/orientation references