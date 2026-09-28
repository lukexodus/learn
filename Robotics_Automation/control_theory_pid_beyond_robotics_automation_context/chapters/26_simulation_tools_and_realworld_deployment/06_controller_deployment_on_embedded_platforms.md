## Controller Deployment on Embedded Platforms


### Overview

Controller deployment on embedded platforms is the process of translating a control law — designed and validated in a modeling environment (Python/`control`, MATLAB/Simulink, or hand-derived difference equations) — into production firmware running on resource-constrained hardware (microcontrollers, DSPs, FPGAs, or embedded SoCs). This process must preserve the mathematical behavior of the designed controller while respecting fixed-point or limited floating-point arithmetic, memory constraints, real-time scheduling requirements, and peripheral-level I/O timing.

### Deployment Pathways

**Key Points**

- **Manual hand-coding**: The control law is manually translated into C/C++ (or assembly for the most resource-constrained targets), giving full control over code structure and optimization but requiring careful manual verification against the original design.
- **Auto-code generation**: Tools such as Simulink Embedded Coder, PLECS Coder, or open-source equivalents generate C code directly from a block-diagram or model representation, reducing translation errors but requiring validation that the generated code's numerical behavior matches the design-time model (particularly under fixed-point quantization).
- **Model-based deployment with hardware abstraction**: Frameworks like `ros2_control` (for robotics platforms with sufficient compute, e.g., embedded Linux SBCs) separate the control algorithm from the hardware interface, allowing the same controller code to run in simulation and on physical hardware.

### From Continuous Design to Discrete Implementation

A controller designed in continuous time, $C(s)$, must be discretized before implementation on a sampled digital system. Common discretization methods include:

$$\text{Backward Euler (Tustin approximation): } s \approx \frac{2}{T_s}\cdot\frac{z-1}{z+1}$$

**Discrete PID Difference Equation** (positional form, using backward-difference approximations for integral and derivative terms):

$$u[k] = u[k-1] + K_p(e[k]-e[k-1]) + K_i T_s\, e[k] + \frac{K_d}{T_s}\bigl(e[k]-2e[k-1]+e[k-2]\bigr)$$

where $e[k]$ is the error at sample $k$ and $T_s$ is the fixed sampling period established by the RTOS/scheduler.

```c
typedef struct {
    float Kp, Ki, Kd, Ts;
    float e_prev, e_prev2, u_prev;
    float u_min, u_max;  // Output saturation limits
} pid_controller_t;

float pid_update(pid_controller_t *pid, float setpoint, float measurement) {
    float e = setpoint - measurement;

    float u = pid->u_prev
             + pid->Kp * (e - pid->e_prev)
             + pid->Ki * pid->Ts * e
             + (pid->Kd / pid->Ts) * (e - 2.0f*pid->e_prev + pid->e_prev2);

    // Output saturation with anti-windup (clamping method)
    if (u > pid->u_max) u = pid->u_max;
    if (u < pid->u_min) u = pid->u_min;

    pid->e_prev2 = pid->e_prev;
    pid->e_prev  = e;
    pid->u_prev  = u;

    return u;
}
```

**Key Points**

- The incremental (velocity) form shown above computes $u[k]$ relative to $u[k-1]$ rather than recomputing an absolute integral term from scratch each cycle, which inherently limits integral windup growth compared to a naive positional-form implementation without additional anti-windup logic, though explicit output clamping (shown above) is still standard practice.
- Anti-windup is essential in any embedded PID implementation with actuator saturation limits (nearly universal in practice); without it, the integral term can grow unbounded while the actuator is saturated, causing significant overshoot when the error eventually reverses sign.

### Fixed-Point vs. Floating-Point Arithmetic

| Consideration | Fixed-Point | Floating-Point |
| --- | --- | --- |
| Hardware requirement | Works on any integer ALU | Requires FPU (hardware) or software emulation (slow) |
| Execution speed | Generally faster on FPU-less MCUs | Faster on FPU-equipped MCUs (most modern Cortex-M4F/M7, DSPs) |
| Numerical range | Fixed dynamic range, requires careful scaling | Wide dynamic range, less manual scaling effort |
| Precision control | Explicit, deterministic quantization | IEEE 754 rounding behavior, generally well understood |
| Development effort | Higher — requires Q-format scaling analysis | Lower — closer to design-time floating-point model |

For low-cost MCUs lacking a hardware FPU, control laws are often implemented in fixed-point (e.g., Q15 or Q31 formats) for execution speed, at the cost of requiring careful analysis to avoid overflow and unacceptable quantization error — particularly in integrator terms, which accumulate quantization error over time. [Inference: the specific fixed-point format and scaling strategy required depend on the specific signal ranges and target processor architecture.]

### Quantization Effects on Controller Behavior

**Key Points**

- Coefficient quantization (rounding $K_p$, $K_i$, $K_d$ or discretized state-space matrix entries to a finite-precision representation) can shift closed-loop pole locations slightly from the continuous design, potentially degrading stability margins in aggressive designs with poles near the stability boundary.
- Signal quantization (ADC resolution, fixed-point signal representation) introduces quantization noise into the feedback loop, which can excite limit-cycle oscillations in some digital control implementations, particularly with integral action and coarse quantization. [Unverified: limit-cycle susceptibility is design- and quantization-level-dependent; not all quantized implementations exhibit this.]
- Validation of quantized/fixed-point implementations against the original floating-point design (e.g., via SIL/PIL testing, described in Hardware-in-the-Loop Testing) is standard practice before hardware deployment.

### Target Platform Categories

- **Microcontrollers (MCUs)**: ARM Cortex-M series, dsPIC, STM32, TI C2000 — typically running bare-metal loops or a lightweight RTOS (FreeRTOS, Zephyr); common for motor control, small robotics actuators, and single-loop industrial control.
- **Digital Signal Processors (DSPs)**: TI C2000/C6000 family — optimized instruction sets for multiply-accumulate operations common in control and filtering algorithms, often used in power electronics and motor drive applications requiring very fast control loop rates (tens to hundreds of kHz).
- **FPGAs**: Used when control-loop rates exceed what a sequential processor can achieve (e.g., high-bandwidth power converter control), implementing the control law as parallel hardware logic rather than sequential instructions.
- **Embedded Linux SBCs** (Raspberry Pi-class, NVIDIA Jetson, industrial PCs): Used for robotics applications running `ros2_control` or similar frameworks, where higher-level control logic and perception/planning coexist with lower-rate control loops, often paired with a PREEMPT_RT-patched kernel for the control-critical thread.

### Peripheral-Level Timing Considerations

```mermaid
sequenceDiagram
    participant Timer as Hardware Timer/Interrupt
    participant ISR as Control ISR
    participant ADC as ADC Peripheral
    participant PWM as PWM Peripheral
    Timer->>ISR: Fixed-period interrupt (e.g., 1 kHz)
    ISR->>ADC: Trigger/read conversion
    ADC-->>ISR: Sensor value
    ISR->>ISR: Execute control law
    ISR->>PWM: Update duty cycle register
```

A hardware timer interrupt typically triggers the control ISR (Interrupt Service Routine) at a fixed rate, ensuring the sampling period $T_s$ used in the discretization is honored precisely at the hardware level rather than relying on software polling loops, which introduce jitter from variable execution paths elsewhere in the firmware.

**Key Points**

- ADC sampling should ideally be synchronized with the PWM carrier (e.g., sampling at the PWM peak/trough) in motor control applications to avoid switching-noise contamination of the sensed signal — a common hardware/firmware co-design consideration in motor drive controller deployment.
- Double-buffering of PWM duty-cycle registers (updating the "shadow" register that takes effect only at the next PWM period boundary) prevents mid-cycle glitches from a duty-cycle update landing asynchronously within an active PWM period.

### Code Verification Before Deployment

- **Unit testing of the discrete control law**: Comparing the embedded implementation's output against the design-time model (e.g., the Python `control`-based discrete-time simulation) for identical input sequences, verifying numerical agreement within acceptable tolerance.
- **Static analysis / MISRA-C compliance**: Common in automotive and industrial contexts to catch undefined behavior, integer overflow risks, and unsafe coding patterns before deployment.
- **Processor-in-the-Loop (PIL) testing**: Running the actual compiled target code (on real or emulated target hardware) against a simulated plant, verifying the compiled/quantized implementation matches expected behavior before full Hardware-in-the-Loop testing.

### Example: Deployment Checklist Summary

**Output**

1. Discretize the continuous-time control law at the intended sample rate $T_s$.
2. Select fixed-point or floating-point arithmetic based on target MCU capability and required precision.
3. Implement anti-windup and output saturation logic matching actuator physical limits.
4. Validate numerical equivalence against the design-time model via unit tests and/or PIL testing.
5. Configure hardware timer interrupts to enforce the exact sampling period.
6. Synchronize ADC sampling and PWM updates to avoid switching-noise and mid-cycle glitches.
7. Perform Hardware-in-the-Loop validation before field deployment.

### Common Pitfalls

- Implementing the positional-form PID with a naively accumulated integral term and no anti-windup, leading to windup-induced overshoot under actuator saturation.
- Neglecting fixed-point overflow analysis in integrator terms, causing silent wraparound errors that can produce erratic or dangerous actuator commands.
- Running the control law inside a software polling loop rather than a hardware-timer-triggered interrupt, introducing sampling jitter that violates the fixed-$T_s$ assumption underlying the discretization.
- Skipping PIL/numerical-equivalence validation and proceeding directly to full hardware deployment, risking late discovery of quantization-induced behavioral divergence from the design model.

**Next Steps**

- Anti-windup techniques in depth (clamping, back-calculation, conditional integration)
- Fixed-point Q-format arithmetic and scaling analysis for embedded DSP control
- MISRA-C and safety-critical embedded coding standards
- Motor control-specific deployment (field-oriented control on TI C2000/STM32 motor control MCUs)
- Processor-in-the-Loop (PIL) test harness design and automation