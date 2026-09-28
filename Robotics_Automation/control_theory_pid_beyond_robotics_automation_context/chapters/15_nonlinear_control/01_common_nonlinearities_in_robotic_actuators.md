## Common Nonlinearities in Robotic Actuators


### Overview

Robotic actuators — electric motors, hydraulic cylinders, pneumatic actuators, and their associated transmissions (gearboxes, cables, belts) — deviate from the idealized linear input-output relationships assumed in classical and even robust linear control design (see Sensitivity and Complementary Sensitivity Functions, H-infinity Control Fundamentals). These deviations are not minor second-order effects to be dismissed; several of them (friction, backlash, saturation) are dominant limiting factors in achievable precision, stability, and performance for real robotic systems, and understanding their specific mathematical structure is the prerequisite for the nonlinear control and compensation techniques covered in this chapter (describing function analysis, sliding mode control, adaptive/friction compensation).

### 1. Actuator Saturation

**Physical origin**: every real actuator has a finite maximum output — maximum torque/force, maximum velocity, maximum current/voltage supply. A control signal commanding beyond this limit is simply clipped.

**Mathematical model**:

$$u_{sat}(u) = \begin{cases} u_{max} & u > u_{max} \\ u & u_{min} \le u \le u_{max} \\ u_{min} & u < u_{min} \end{cases}$$

**Control implications**: saturation is a memoryless, static nonlinearity but has severe dynamic consequences when combined with integral action — a saturated actuator cannot respond to further increases in a controller's commanded output, but an integrator inside the controller continues accumulating error, causing **integrator windup**: a large, persistent overshoot once the actuator desaturates, because the integrator has wound up to a value far larger than needed. This directly motivates **anti-windup** compensation schemes (back-calculation, conditional integration, or explicit anti-windup structures) as standard practice wherever integral control meets a saturating actuator — which, in practice, is nearly every real robotic joint controller.

Saturation is also the direct physical justification for the actuator-limited bang-bang solutions derived from Pontryagin's Minimum Principle: minimum-time control problems are precisely about optimally exploiting this hard nonlinearity rather than avoiding it.

### 2. Friction

Friction is arguably the most consequential and most difficult-to-model nonlinearity in precision robotic actuation, particularly at low velocity (near zero-crossing), where it directly causes steady-state tracking error, limit cycling, and "stick-slip" motion.

**Standard composite friction model** (combining several distinct physical regimes as a function of relative velocity $v$):

$$F_{friction}(v) = F_c \, \text{sgn}(v) + F_v v + \big(F_s - F_c\big) e^{-(v/v_s)^2} \text{sgn}(v)$$

- **Coulomb friction** ($F_c \, \text{sgn}(v)$): constant-magnitude force opposing motion direction, independent of velocity magnitude — discontinuous at $v=0$.
- **Viscous friction** ($F_v v$): linear in velocity, dominant at higher speeds — this is the *only* component classical linear control design typically accounts for (as a simple linear damping term).
- **Static (stiction) friction** ($F_s$): the force required to *initiate* motion from rest, generally larger than the Coulomb level ($F_s > F_c$), causing a characteristic "breakaway" spike.
- **Stribeck effect** (the exponential term): friction *decreases* as velocity increases from zero through a low-velocity regime before viscous friction dominates — a non-monotonic region that is a common root cause of stick-slip limit cycling in low-speed, high-precision motion.

```mermaid
flowchart LR
    A[v = 0, at rest] -->|force exceeds Fs| B[Breakaway: stiction overcome]
    B --> C[Stribeck regime: friction decreases as v increases]
    C --> D[Viscous regime: friction increases linearly with v]
    D -->|v decreases toward 0| C
```

**Control implications**: friction near $v=0$ causes persistent tracking error at low speed or near reversal points (each direction reversal must re-overcome stiction), and the non-monotonic Stribeck region can produce **limit cycles** — sustained small-amplitude oscillation around a setpoint — under naive PID control, since the controller's corrective action interacts unpredictably with the velocity-dependent friction force sign changes. Friction compensation (model-based feedforward using an identified friction model, or adaptive/robust compensation that does not require an exact model) is a standard and often essential addition to precision robotic joint control.

### 3. Backlash

**Physical origin**: mechanical clearance in gear trains, cable/pulley systems, and other transmission elements means the driving element can move through a small "dead zone" before making contact with (and beginning to move) the driven element — common in geared robotic joints, especially with lower-cost or worn gearboxes.

**Mathematical model** (hysteresis-type, memory-dependent — the output depends on the direction of recent input motion, not just the current input value):

$$y(t) = \begin{cases} u(t) - b/2 & \text{if } \dot u > 0 \text{ and } u(t) - y(t^-) > b \\ u(t) + b/2 & \text{if } \dot u < 0 \text{ and } y(t^-) - u(t) > b \\ y(t^-) & \text{otherwise (within the dead zone)} \end{cases}$$

where $b$ is the total backlash width. Backlash is a **hysteresis nonlinearity**: unlike saturation or friction (both memoryless functions of the current input/velocity), backlash's output depends on the history of input motion — the same input value $u$ can correspond to different outputs $y$ depending on whether $u$ was most recently increasing or decreasing.

**Control implications**: backlash introduces a **phase lag and effective dead zone** around every direction reversal, degrading tracking accuracy and, if not accounted for, potentially causing **limit cycle oscillations** when combined with integral control (the controller repeatedly "chases" the dead zone boundary). Backlash is a major reason many precision robotic joints favor direct-drive or harmonic-drive/cycloidal transmissions (near-zero backlash) over conventional spur/helical gearing, despite the cost premium.

### 4. Dead Zone (Actuator Dead Band)

**Physical origin**: distinct from backlash (a transmission-mechanical effect), dead zone is an actuator-electrical effect — many actuators (particularly valve-driven hydraulic/pneumatic systems, and some motor drive electronics) produce zero output for small-magnitude input commands, only responding once the input exceeds a threshold in either direction.

**Mathematical model**:

$$u_{dz}(u) = \begin{cases} m(u - d_r) & u > d_r \\ 0 & -d_l \le u \le d_r \\ m(u + d_l) & u < -d_l \end{cases}$$

where $d_l, d_r > 0$ define the dead zone half-widths (possibly asymmetric) and $m$ is the slope beyond the dead zone. Dead zone is memoryless (unlike backlash), but shares the practical symptom of degraded low-amplitude tracking and potential limit cycling with small-signal commands.

### 5. Hysteresis (Beyond Backlash)

**Physical origin**: certain actuator technologies exhibit hysteresis intrinsically, independent of mechanical backlash — most notably **piezoelectric actuators** (common in high-precision micro-positioning robotics) and, to a lesser extent, magnetic actuators subject to core hysteresis. The relationship between applied voltage and resulting displacement in a piezo stack follows a characteristic hysteresis loop, typically 10-15% of the actuator's full range as loop width.

**Mathematical modeling approaches**: unlike the simple piecewise-linear backlash model, general hysteresis is often modeled with the **Preisach model** (a weighted superposition of elementary relay/hysteron operators) or the **Bouc-Wen model** (a differential-equation-based hysteresis representation commonly used because it integrates naturally into state-space simulation and control design):

$$\dot{z} = \dot{u}\big(A - \beta |z|^n \, \text{sgn}(\dot u z) - \gamma |z|^n\big)$$

where $z$ is an internal hysteretic state variable and $A, \beta, \gamma, n$ are model parameters fit to the actuator's measured hysteresis loop.

**Control implications**: precision positioning applications using piezoelectric or similar actuators typically require either explicit hysteresis inversion (feedforward compensation using an identified inverse hysteresis model) or a high-gain feedback loop with adequate sensing bandwidth to suppress the hysteresis-induced tracking error directly.

### 6. Time Delay (Transport Delay)

While not a "nonlinearity" in the strict static-map sense, time delay is frequently grouped with actuator nonlinear effects because it similarly resists direct linear-controller compensation and is prevalent in real robotic actuation and sensing chains — communication latency (networked/teleoperated robots), computational delay, and physical transport delay (e.g., in hydraulic/pneumatic systems, where pressure changes propagate at finite speed through fluid lines) all introduce a pure delay term $e^{-s\tau}$ in the transfer function, which is itself a source of model uncertainty (see Sources of Model Uncertainty) and a common cause of degraded phase margin and closed-loop instability if not explicitly accounted for in the design (e.g., via a Smith predictor or delay-robust $H_\infty$/$\mu$ design).

### Comparative Summary Table

| Nonlinearity | Type | Memory (hysteresis)? | Dominant Regime | Primary Symptom |
| --- | --- | --- | --- | --- |
| Saturation | Static, hard limit | No | Large signal / high demand | Integrator windup, overshoot |
| Friction (Coulomb/Stribeck) | Static, velocity-dependent | No (function of $v$ only) | Low velocity, direction reversal | Steady-state error, stick-slip limit cycle |
| Backlash | Hysteresis | Yes | Direction reversal | Dead-zone lag, limit cycling |
| Dead zone | Static, threshold | No | Small-signal commands | Loss of fine control authority |
| Hysteresis (piezo/magnetic) | Hysteresis | Yes | Full operating range | Tracking error proportional to loop width |
| Time delay | Dynamic (not static nonlinearity) | N/A (LTI but non-rational) | All frequencies, worse at high freq | Phase lag, reduced stability margin |

### Effect on Linear Control Design Assumptions

Each of these nonlinearities violates a core assumption of the linear frequency-domain and state-space methods developed elsewhere in this curriculum (Sensitivity and Complementary Sensitivity Functions, $H_\infty$/$\mu$-synthesis, LQR):

- **Superposition fails**: the response to a sum of inputs is not the sum of individual responses, so transfer-function-based analysis (Bode, Nyquist, $S$/$T$ shaping) is only a local/approximate description valid near a specific operating condition, not a global description.
- **Frequency-domain gain/phase becomes amplitude-dependent**: for nonlinearities like saturation, dead zone, and backlash, the *effective* gain and phase at a given frequency depend on the input signal's amplitude — a fact directly exploited by **describing function analysis** (a related, distinct topic), which approximates the nonlinearity's fundamental-harmonic response as an amplitude-dependent quasi-linear gain to enable approximate frequency-domain (Nyquist-like) stability and limit-cycle prediction.
- **Small-signal linearization can miss the dominant behavior**: many of these nonlinearities (friction stiction, dead zone, backlash) are specifically *most* significant in the small-signal, near-equilibrium regime that linearization is designed to approximate — meaning the linearized model can be least accurate exactly where high-precision robotic tasks (fine positioning, low-speed tracking) operate.

### Diagram: Common Actuator Nonlinearity Input-Output Maps (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" font-family="sans-serif">
<text x="380" y="24" font-size="16" font-weight="bold" text-anchor="middle">Actuator Nonlinearity Input-Output Maps (svg_diagram)</text>

<text x="130" y="55" font-size="12" text-anchor="middle" font-weight="bold">Saturation</text>

<line x1="40" y1="150" x2="220" y2="150" stroke="#999" stroke-width="1" />

<line x1="130" y1="70" x2="130" y2="230" stroke="#999" stroke-width="1" />

<path d="M 60 210 L 100 170 L 160 130 L 200 90" fill="none" stroke="`#3b5bdb`" stroke-width="2.5" />

<text x="380" y="55" font-size="12" text-anchor="middle" font-weight="bold">Dead Zone</text>

<line x1="290" y1="150" x2="470" y2="150" stroke="#999" stroke-width="1" />

<line x1="380" y1="70" x2="380" y2="230" stroke="#999" stroke-width="1" />

<path d="M 300 210 L 350 155 L 350 150 L 410 150 L 410 145 L 460 90" fill="none" stroke="`#e8730c`" stroke-width="2.5" />

<text x="630" y="55" font-size="12" text-anchor="middle" font-weight="bold">Backlash (hysteresis)</text>

<line x1="540" y1="150" x2="720" y2="150" stroke="#999" stroke-width="1" />

<line x1="630" y1="70" x2="630" y2="230" stroke="#999" stroke-width="1" />

<path d="M 560 200 L 600 160 L 650 160 L 690 100" fill="none" stroke="`#2f9e44`" stroke-width="2.5" />

<path d="M 690 100 L 650 140 L 600 140 L 560 200" fill="none" stroke="`#2f9e44`" stroke-width="2.5" stroke-dasharray="5,3" />

<text x="130" y="270" font-size="12" text-anchor="middle" font-weight="bold">Coulomb + Viscous Friction</text>

<line x1="40" y1="345" x2="220" y2="345" stroke="#999" stroke-width="1" />

<line x1="130" y1="285" x2="130" y2="405" stroke="#999" stroke-width="1" />

<path d="M 45 300 L 125 335 M 135 355 L 215 390" fill="none" stroke="`#c92a2a`" stroke-width="2.5" />

<line x1="125" y1="335" x2="125" y2="315" stroke="`#c92a2a`" stroke-width="2.5" />

<line x1="135" y1="355" x2="135" y2="375" stroke="`#c92a2a`" stroke-width="2.5" />

<text x="380" y="270" font-size="12" text-anchor="middle" font-weight="bold">Stribeck Curve (F vs v)</text>

<line x1="290" y1="345" x2="470" y2="345" stroke="#999" stroke-width="1" />

<line x1="380" y1="285" x2="380" y2="405" stroke="#999" stroke-width="1" />

<path d="M 385 300 Q 400 330 420 335 Q 450 340 465 320" fill="none" stroke="`#9c36b5`" stroke-width="2.5" />

<text x="630" y="270" font-size="12" text-anchor="middle" font-weight="bold">Piezo Hysteresis Loop</text>

<line x1="540" y1="345" x2="720" y2="345" stroke="#999" stroke-width="1" />

<line x1="630" y1="285" x2="630" y2="405" stroke="#999" stroke-width="1" />

<path d="M 555 380 Q 600 300 690 305" fill="none" stroke="`#0ca678`" stroke-width="2.5" />

<path d="M 555 380 Q 610 360 690 305" fill="none" stroke="`#0ca678`" stroke-width="2.5" stroke-dasharray="5,3" />

</svg>

### Application to Robotics and Automation

- **Precision manipulator joint control**: friction and backlash compensation (model-based feedforward, adaptive friction observers) are standard practice in industrial and collaborative robot arm controllers to achieve sub-encoder-resolution tracking accuracy, particularly for slow, precise motions common in assembly and machining tasks.
- **Micro/nano-positioning stages**: piezoelectric actuator hysteresis compensation (Preisach or Bouc-Wen inverse feedforward, combined with high-bandwidth feedback) is essential in precision robotics applications such as semiconductor wafer handling, scanning probe microscopy stages, and micro-assembly.
- **Legged robot actuation**: gearbox backlash and friction in geared actuators are significant limiting factors in force/impedance-controlled legged robots, motivating the widespread adoption of quasi-direct-drive (low or zero backlash, low-friction) actuator designs in modern legged robot platforms.
- **Hydraulic and pneumatic robotic actuators**: dead zone (in servo valves) and time delay (fluid transport) are dominant nonlinear effects in hydraulically or pneumatically actuated robots (e.g., heavy-payload manipulators, soft robotics), commonly requiring dedicated dead-zone compensation and delay-robust control design.
- **Teleoperation and networked robotics**: time delay, combined with actuator saturation at the remote site, is a well-known combination that can destabilize naive teleoperation control loops, motivating passivity-based and delay-compensated architectures.

### Key Points

- The dominant robotic actuator nonlinearities are saturation, friction (Coulomb/viscous/Stribeck/stiction), backlash, dead zone, and (for certain actuator technologies) intrinsic hysteresis — each with a distinct mathematical structure and distinct control symptom.
- Backlash and intrinsic actuator hysteresis are memory-dependent (history-dependent output), fundamentally distinguishing them from the memoryless static nonlinearities (saturation, friction-as-function-of-velocity, dead zone).
- These nonlinearities are frequently most significant in the low-amplitude, near-equilibrium, or direction-reversal regime — precisely where high-precision robotic tasks operate and where linearization-based analysis is least reliable.
- Saturation combined with integral control causes windup, motivating anti-windup compensation as near-universal practice in real robotic joint controllers.
- These nonlinear effects directly motivate the nonlinear control and compensation techniques (describing function analysis, sliding mode control, adaptive/friction observers) developed elsewhere in this chapter.

**Related Topics**

- Describing Function Analysis for Nonlinear Systems
- Anti-Windup Compensation Schemes
- Adaptive Friction Compensation and Observer-Based Estimation
- Sliding Mode Control for Robust Nonlinear Systems
- Hysteresis Modeling: Preisach and Bouc-Wen Models
- Sources of Model Uncertainty
- Smith Predictor and Delay-Compensated Control