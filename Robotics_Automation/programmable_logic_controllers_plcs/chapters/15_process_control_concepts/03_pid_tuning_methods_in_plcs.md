## PID Tuning Methods in PLCs


### Overview

PID tuning is the process of selecting values for the proportional, integral, and derivative parameters (commonly expressed as $K_p$, $T_i$, $T_d$ or $K_p$, $K_i$, $K_d$ depending on controller form) so that a control loop meets its performance objectives — adequate speed of response, acceptable overshoot, and stability — for a specific physical process.

A tuned PID controller follows the standard control law introduced under PID control theory:

$$u(t) = K_p \left[ e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d \frac{de(t)}{dt} \right]$$

Tuning methods generally fall into three categories: manual/heuristic tuning, model-based analytical methods (e.g., Ziegler-Nichols, Cohen-Coon), and automated/relay-based auto-tuning built into modern PLC PID function blocks.

### Process Characterization: First-Order-Plus-Dead-Time (FOPDT) Model

Most classical tuning methods rely on approximating the process as a first-order lag plus a transport delay:

$$G(s) = \frac{K}{\tau s + 1} e^{-\theta s}$$

where:

- $K$ = process gain (steady-state output change per unit input change)
- $\tau$ = process time constant
- $\theta$ = dead time (transport delay before the process begins responding)

**Key Points**

- These three parameters are typically extracted from an **open-loop step test**: with the controller in manual mode, a step change is applied to the controller output, and the resulting process variable response is recorded.
- $\theta$ (dead time) is measured as the delay between the step change and the first observable movement of the PV; $\tau$ is the time for the PV to reach approximately 63.2% of its total eventual change after the response begins.
- [Inference] The ratio $\theta/\tau$ is often used as a rough indicator of how difficult a process is to control — a larger ratio generally indicates a process that is harder to control tightly with basic PID and may benefit from more advanced strategies such as a Smith predictor or cascade control.

```mermaid
flowchart LR
    A[Apply Step Change to Output] --> B[Record PV Response]
    B --> C[Identify Dead Time theta]
    C --> D[Identify Time Constant tau]
    D --> E[Identify Process Gain K]
    E --> F[Apply Tuning Correlation]
```

### Ziegler-Nichols Method (Open-Loop / Reaction Curve)

Uses the FOPDT parameters directly from a step test to compute tuning constants via empirical correlations.

| Controller Type | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P only | $\tau / (K\theta)$ | — | — |
| PI | $0.9\,\tau / (K\theta)$ | $3.33\,\theta$ | — |
| PID | $1.2\,\tau / (K\theta)$ | $2\theta$ | $0.5\theta$ |

**Key Points**

- Designed to give a quarter-amplitude decay response (each successive oscillation peak is roughly one-quarter the amplitude of the previous one) — this criterion prioritizes fast response but tends to produce noticeably underdamped, oscillatory behavior.
- [Inference] Because quarter-amplitude decay accepts substantial overshoot as a design tradeoff, Ziegler-Nichols-derived parameters are often considered a useful starting point requiring further manual detuning for processes where overshoot must be minimized.

### Ziegler-Nichols Method (Closed-Loop / Ultimate Gain)

An alternative approach performed with the loop closed:

1. Set $T_i \to \infty$ and $T_d = 0$ (pure proportional control).
2. Gradually increase $K_p$ until the loop begins sustained, constant-amplitude oscillation (neither growing nor decaying). This gain is the **ultimate gain** $K_u$.
3. Measure the oscillation period, the **ultimate period** $P_u$.

| Controller Type | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P only | $0.5\,K_u$ | — | — |
| PI | $0.45\,K_u$ | $P_u / 1.2$ | — |
| PID | $0.6\,K_u$ | $P_u / 2$ | $P_u / 8$ |

**Key Points**

- Requires deliberately inducing sustained oscillation in the live process, which is often undesirable or unsafe in production environments — this is a significant practical limitation of the closed-loop method.
- [Confirmed] Relay auto-tuning (described below) was developed largely to obtain the same ultimate gain/period information without requiring a full sustained-oscillation test on the live process.

### Cohen-Coon Method

Another FOPDT-based correlation, designed to give better performance than Ziegler-Nichols specifically for processes with a high dead-time-to-time-constant ratio ($\theta/\tau$).

$$K_p = \frac{1}{K}\frac{\tau}{\theta}\left(\frac{4}{3} + \frac{\theta}{4\tau}\right)$$

**Key Points**

- [Inference] Cohen-Coon tends to produce more aggressive tuning than Ziegler-Nichols for lag-dominant processes, but can be more prone to oscillation on processes where dead time is proportionally large relative to the time constant, so its suitability is process-dependent.
- Like Ziegler-Nichols, Cohen-Coon parameters are commonly treated as a calculated starting point for further manual refinement rather than a final tuned result.

### Relay Auto-Tuning (Åström-Hägglund Method)

A widely implemented technique in commercial PID function blocks that avoids a full sustained-oscillation test by using a relay (on/off) element temporarily in place of the PID controller.

```mermaid
flowchart LR
    SP[Setpoint] --> S((Sum))
    PV[Process Variable] --> S
    S -.error.-> R[Relay: switches output between two fixed levels]
    R --> Proc[Process]
    Proc --> PV
    R -.oscillation period and amplitude.-> Calc[Compute Ku and Pu]
```

**Key Points**

- The relay forces the output between two fixed levels based on the sign of the error, which drives the process into a small, controlled, bounded oscillation rather than the potentially large-amplitude oscillation risked by manually increasing gain in the classical closed-loop Ziegler-Nichols method.
- From the resulting oscillation amplitude and period, the controller estimates the ultimate gain $K_u$ and ultimate period $P_u$, which are then fed into a tuning correlation (often Ziegler-Nichols or a vendor-proprietary variant) to compute final PID parameters.
- [Confirmed] Many commercial PLC PID function blocks (e.g., Siemens PID_Compact's "Pretuning" and "Fine tuning" modes, Rockwell's Enhanced PID Autotune) implement a form of relay-based or step-response-based auto-tuning, though the exact internal algorithm and safety limiting mechanisms are vendor-specific and proprietary.
- Auto-tuning is generally performed with process safety interlocks active and output limits constrained, since the relay-induced oscillation still causes the process variable to swing around the setpoint during the test.

### Manual Tuning Heuristics

A common iterative, empirical approach used when a formal step test is impractical:

**Key Points**

- Start with $T_i \to \infty$ (no integral action) and $T_d = 0$ (no derivative action); increase $K_p$ incrementally, observing response, until the loop responds quickly with acceptable, small overshoot.
- Introduce integral action by decreasing $T_i$ from a large initial value, watching for the elimination of steady-state offset without introducing excessive oscillation; excessively small $T_i$ tends to induce oscillation or instability.
- Optionally add derivative action by increasing $T_d$ from zero if overshoot and settling time need further improvement, watching carefully for noise amplification.
- [Inference] This heuristic sequence (P, then I, then D) is a commonly taught approach precisely because it isolates the effect of each term incrementally, making the causal relationship between a parameter change and the resulting response change easier to observe.

### Effect of Tuning Parameters — Qualitative Summary

| Parameter Increased | Rise Time | Overshoot | Settling Time | Steady-State Error |
| --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | [Inference] Variable — depends on process | Decreases |
| $T_i$ (integral time) increased (i.e., less integral action) | Increases | Decreases | Increases | Increases (slower to eliminate) |
| $T_d$ (derivative time) increased | [Inference] Minor decrease | Decreases | Decreases | No direct effect |

[Inference] These are general qualitative tendencies drawn from classical control theory rather than fixed numerical rules, since actual behavior depends on the interaction between all three terms and the specific process dynamics; they should be treated as a starting intuition rather than a precise predictive model.

### Implementation Considerations Specific to PLCs

**Key Points**

- The PID function block's execution interval (scan-based or a fixed timed interrupt) directly affects achievable tuning: an execution interval that is too slow relative to the process time constant limits how tightly the loop can be tuned, regardless of parameter selection.
- **Bumpless transfer** between manual and automatic modes must be handled explicitly in most PLC PID implementations — switching to automatic mode should not cause a sudden output jump, which is typically achieved by initializing the integral term to match the current manual output at the moment of transfer.
- Output and integral clamping (anti-windup limits) must be configured consistent with actual physical actuator limits (e.g., valve 0–100% travel) to avoid the windup behavior described under PID theory fundamentals.

**Example (Generic Auto-Tune Sequencing Pseudocode)**

```text
// Simplified relay auto-tune sequence
Mode := MANUAL;
Output := Nominal_Bias;
WaitForSteadyState();

Mode := AUTOTUNE;
LOOP:
    IF PV < Setpoint THEN
        Output := Nominal_Bias + Relay_Amplitude;
    ELSE
        Output := Nominal_Bias - Relay_Amplitude;
    END_IF;
    RecordCycleTiming();
UNTIL StableOscillationDetected();

Ku := ComputeUltimateGain(RecordedAmplitude, Relay_Amplitude);
Pu := ComputeUltimatePeriod(RecordedCycleTimes);

Kp := 0.6 * Ku;
Ti := Pu / 2;
Td := Pu / 8;

Mode := AUTO;
```

### Comparative Summary of Methods

| Method | Requires Live Process Test | Risk to Process | Typical Result Quality |
| --- | --- | --- | --- |
| Ziegler-Nichols (open-loop) | Yes — single step test | Low | Aggressive, some overshoot |
| Ziegler-Nichols (closed-loop) | Yes — sustained oscillation | Higher — full-amplitude oscillation induced | Aggressive, some overshoot |
| Cohen-Coon | Yes — single step test | Low | Aggressive on lag-dominant processes |
| Relay auto-tuning | Yes — small bounded oscillation | Low — amplitude-limited | [Inference] Generally consistent, vendor-dependent |
| Manual heuristic | Iterative, ongoing | Low, if incremental | Variable — depends on operator skill/experience |

**Next Steps**

- Cascade control loop tuning (inner/outer loop interaction)
- Model Predictive Control (MPC) as an alternative to classical PID for multivariable processes
- Smith predictor structures for dead-time-dominant processes
- Gain scheduling for processes with nonlinear or operating-point-dependent dynamics
- Loop performance monitoring and tuning drift detection in production SCADA/historian data