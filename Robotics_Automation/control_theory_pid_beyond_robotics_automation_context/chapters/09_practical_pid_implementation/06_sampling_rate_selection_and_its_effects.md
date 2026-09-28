## Sampling Rate Selection and Its Effects

### Overview

The choice of sample rate (equivalently, sample period $T_s$) is a foundational design decision in any digital PID implementation, directly affecting closed-loop stability margins, achievable performance, derivative/integral computation accuracy, and computational resource requirements. While the discretization mechanics of PID were covered in Discrete-Time PID Implementation, this reference focuses specifically on how to select an appropriate sample rate and the consequences of choosing it too low or unnecessarily too high.

### Why Sample Rate Matters

**Key Points**

- A digital controller only observes and acts on the plant at discrete instants, separated by $T_s$; between samples, the control output is typically held constant (zero-order hold), meaning the controller is effectively "blind" to and unresponsive toward any plant behavior occurring within a sample interval.
- This introduces an inherent, unavoidable **effective delay** into the closed loop, roughly $T_s/2$ on average (from the sample-and-hold process), which directly erodes phase margin (see Stability Margins from Frequency Response) — a slower sample rate contributes more delay, more phase lag at a given frequency, and thus less stability margin for the same continuous-time-equivalent gains.
- Sample rate also directly limits the **maximum usable closed-loop bandwidth**: a control loop generally cannot be made faster (higher bandwidth) than roughly some fraction of the sampling frequency, since faster dynamics cannot be meaningfully observed or corrected within the available sample resolution.

### The Nyquist Sampling Consideration

**Key Points**

- The **Nyquist-Shannon sampling theorem**, from signal processing, establishes that a signal must be sampled at more than twice its highest frequency component to be reconstructed without aliasing — this is a **necessary but far from sufficient** condition for adequate control performance.
- For control purposes, the relevant "signal" is not just the reference/measurement but the entire closed-loop dynamic behavior, including the response to disturbances and the desired closed-loop bandwidth — practical control sample-rate guidelines are therefore considerably more conservative than the bare Nyquist criterion.
- A widely cited practical guideline for control applications is sampling at **10 to 30 times** the desired closed-loop bandwidth (or equivalently, $T_s$ around $1/10$ to $1/30$ of the dominant closed-loop time constant), substantially faster than the Nyquist minimum of 2x [Inference — this range is a commonly cited rule of thumb across digital control textbooks and practical engineering references, not a strict mathematical bound, and the appropriate factor depends on the specific application's margin and performance requirements].

### Effects of Too-Slow Sampling

**Key Points**

- **Reduced stability margin**: as discussed, the effective sample-and-hold delay directly subtracts from phase margin; if $T_s$ is too large relative to the loop's intended crossover frequency, the design's continuous-time stability margins may not survive discretization, potentially resulting in a discretized closed loop that oscillates or is outright unstable despite a stable continuous-time design.
- **Derivative term degradation**: the finite-difference derivative approximation (see Derivative Kick and Filtering the Derivative Term) becomes progressively less accurate as $T_s$ increases relative to the signal's rate of change — a derivative computed from widely-spaced samples poorly represents the true instantaneous slope, particularly for fast-changing signals.
- **Integral term degradation**: similarly, the discrete integral approximation (rectangular or trapezoidal) accumulates more error per step as $T_s$ increases, though this effect is generally less severe than the derivative term's sensitivity, since integration is inherently a smoothing operation while differentiation amplifies rapid changes.
- **Aliasing**: if the plant or sensor signal contains meaningful high-frequency content (e.g., mechanical resonance, electrical noise) above the Nyquist frequency ($1/(2T_s)$), that content can fold back ("alias") into the observed lower-frequency range, potentially appearing as spurious low-frequency disturbance that the controller then erroneously attempts to correct.

### Effects of Unnecessarily Fast Sampling

**Key Points**

- **Computational burden**: higher sample rates require the control loop's computation (sensor read, PID calculation, output write) to complete within a proportionally shorter time window, increasing processor/scheduling load — potentially unnecessary if the plant dynamics do not actually require such fast updates.
- **Increased sensitivity to noise in the derivative term**: at very high sample rates, sample-to-sample differences in a noisy signal can become dominated by noise rather than genuine signal trend, since the true signal changes very little between closely-spaced samples while noise does not — somewhat counterintuitively, faster sampling can *worsen* the signal-to-noise ratio of a naive finite-difference derivative unless filtering is adjusted accordingly.
- **Diminishing returns**: beyond a certain point (well above what the plant dynamics and desired bandwidth actually require), further increasing sample rate provides negligible additional closed-loop performance benefit while continuing to consume computational and communication resources.

```mermaid
flowchart TD
    A["Determine desired closed-loop bandwidth"] --> B["Select Ts as fraction of dominant time constant (~1/10 to 1/30)"]
    B --> C{"Ts too large relative to bandwidth?"}
    C -->|"Yes"| D["Reduced phase margin, derivative/integral inaccuracy, possible aliasing"]
    C -->|"No, appropriate"| E{"Ts unnecessarily small?"}
    E -->|"Yes"| F["Excess computational load, worsened derivative noise sensitivity, diminishing returns"]
    E -->|"No, well-matched"| G["Appropriate balance: adequate margin, accurate derivative/integral, manageable computation"]
```

### Worked Example: Sample Rate Impact on Phase Margin

Consider a control loop with a desired continuous-time crossover frequency $\omega_{gc}=10\,\text{rad/s}$ and a target phase margin of $45°$.

**Example**

The sample-and-hold delay contributes an approximate phase lag of $\Delta\phi\approx-\frac{\omega_{gc}T_s}{2}$ radians (a standard small-delay approximation) at the crossover frequency.

- With $T_s=0.01\,\text{s}$ (sample rate 100 Hz, roughly 100x the crossover frequency of $\approx1.6\,\text{Hz}$): $\Delta\phi\approx-\frac{10\times0.01}{2}=-0.05\,\text{rad}\approx-2.9°$ — a small, generally negligible erosion of the intended 45° margin.
- With $T_s=0.1\,\text{s}$ (sample rate 10 Hz, only about 6x the crossover frequency): $\Delta\phi\approx-\frac{10\times0.1}{2}=-0.5\,\text{rad}\approx-28.6°$ — a substantial erosion, reducing the effective phase margin from the intended 45° down to roughly 16°, likely producing much more oscillatory behavior than the continuous-time design predicted.

**Output**: This illustrates concretely why the "10-30x bandwidth" guideline exists — at 10x bandwidth-equivalent sampling, the margin erosion is already becoming significant (28.6° lost from a 45° budget in this example), motivating the generally more conservative factor of 20-30x when adequate margin preservation matters.

### Multi-Rate Sampling in Cascade Architectures

**Key Points**

- In cascade control structures (inner/outer loop architectures common in robotics — e.g., fast inner current/torque loop, slower outer position loop), different loops typically operate at different sample rates, each matched to that loop's own bandwidth requirements.
- The **inner loop** (fastest dynamics, e.g., current/torque control) requires the highest sample rate, often in the kHz range for typical motor control applications; the **outer loop** (slower dynamics, e.g., position control) can typically run at a proportionally lower rate, since it does not need to react as quickly to remain stable and effective.
- Multi-rate architectures require careful attention to how the inner loop's output feeds into and is used by the outer loop's slower update cycle, to avoid introducing unintended additional effective delay or inconsistency between the rates [Inference — specific multi-rate interfacing considerations depend on the particular architecture and are not identical across all cascade control implementations].

### Practical Selection Procedure

**Procedure**

1. Determine the desired closed-loop bandwidth (or dominant time constant) based on application performance requirements.
2. Apply the practical guideline (10-30x bandwidth, or $T_s$ around $1/10$ to $1/30$ of the dominant time constant) as an initial sample rate estimate.
3. Check the resulting sample rate against the plant's or sensor's own bandwidth limitations — for instance, an encoder's maximum count rate, a communication bus's maximum update frequency, or a sensor's inherent response time may impose a practical ceiling independent of control-theoretic considerations.
4. Verify computational feasibility: ensure the selected processor/architecture can reliably complete the full control loop computation within the chosen $T_s$, with adequate margin for scheduling jitter and other system tasks.
5. If uncertainty remains, simulate or empirically test the discretized design at the candidate sample rate, checking actual achieved stability margins and performance against the continuous-time design intent (connecting to the simulation-based validation workflow in Software and Simulation-Based Tuning Workflows).

### Practical Considerations for Robotics

**Key Points**

- Typical robotic joint control sample rates vary considerably by loop type and application: current/torque loops commonly run at several kHz, velocity loops often in the hundreds of Hz to low kHz range, and outer position loops sometimes at rates from tens of Hz up to comparable rates to the velocity loop, depending on the specific system architecture [Inference — these are general, commonly observed ranges across robotics and motor control literature; exact values vary substantially by specific platform, actuator technology, and application, and no single value is universal].
- **Communication bus limitations**: in networked or distributed robotic control architectures (e.g., commands sent over a fieldbus or EtherCAT-style network to remote actuators), the achievable sample rate may be constrained by the communication protocol's update rate rather than purely by computational capability — this connects to the discussion of loop dead time and delay margin covered elsewhere in this curriculum.
- **Sensor bandwidth as a practical ceiling**: increasing the control sample rate beyond what the sensor itself can meaningfully resolve (e.g., an encoder's inherent resolution/count-rate limit, or a force/torque sensor's internal filtering bandwidth) provides no genuine benefit and may simply sample the same underlying sensor value repeatedly or introduce artifacts from the sensor's own internal processing delay.

**Conclusion**: Sample rate selection sits at the intersection of control-theoretic requirements (preserving intended stability margins and enabling accurate derivative/integral computation) and practical system constraints (computational capability, sensor bandwidth, communication limitations). The widely used guideline of sampling at roughly 10 to 30 times the desired closed-loop bandwidth provides a reasonable starting point for balancing these considerations, but final validation — whether through analytical margin calculation, simulation, or empirical testing — remains important given how significantly an inadequate sample rate can erode a control design's intended performance and stability margins.

**Related Topics**

- Discrete-Time PID Implementation and Discretization Methods
- Stability Margins from Frequency Response (Delay Margin Connection)
- Cascade Control Architectures and Multi-Rate Sampling
- Derivative Kick and Filtering the Derivative Term (Noise-Sampling Interaction)
- Software and Simulation-Based Tuning Workflows (Discretized Design Validation)